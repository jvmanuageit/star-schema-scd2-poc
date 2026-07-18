"""Engine generico de sincronizacao SCD Type 2, reutilizavel entre dimensoes.

Cada dimensao (cliente, loja, produto, vendedor) e descrita por uma
EntidadeSCD2 (ver src/entidades_scd2.py); a logica de extract/transform/load
abaixo e compartilhada por todas elas. Isso evita reescrever a mesma logica
de comparacao/expiracao/insercao 4 vezes.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from datetime import date
from typing import Any

import pandas as pd
from sqlalchemy import Engine, text

from src.utils.scd2 import RegistroVigente, TipoMudanca, classificar_mudanca, compute_row_hash


@dataclass(frozen=True)
class EntidadeSCD2:
    """Descreve como sincronizar uma dimensao especifica via SCD Type 2."""

    nome: str
    oltp_tabela: str
    oltp_chave: str
    dw_tabela: str
    dw_chave_substituta: str
    dw_chave_natural: str
    colunas_versionadas: list[str]
    colunas_extras: list[str] = field(default_factory=list)
    transformacoes_origem: dict[str, str] = field(default_factory=dict)
    """Expressao SQL alternativa por coluna, usada ao ler do OLTP (ex: converter
    tipo/formato para bater com a representacao ja usada no DW)."""


def _expressao_coluna(entidade: EntidadeSCD2, coluna: str) -> str:
    return entidade.transformacoes_origem.get(coluna, coluna)


def extract_origem(engine: Engine, entidade: EntidadeSCD2) -> pd.DataFrame:
    """Extrai o estado atual da entidade no banco transacional (OLTP)."""
    colunas = [entidade.oltp_chave, *entidade.colunas_versionadas, *entidade.colunas_extras]
    expressoes = [_expressao_coluna(entidade, c) for c in colunas]
    query = text(f"SELECT {', '.join(expressoes)} FROM {entidade.oltp_tabela} ORDER BY {entidade.oltp_chave}")
    with engine.connect() as conn:
        return pd.read_sql(query, conn)


def extract_dw_vigente(engine: Engine, entidade: EntidadeSCD2) -> dict[int, RegistroVigente]:
    """Extrai a versao vigente (status_ativo=true) de cada registro no DW."""
    colunas = [entidade.dw_chave_substituta, entidade.dw_chave_natural, *entidade.colunas_versionadas]
    query = text(f"SELECT {', '.join(colunas)} FROM {entidade.dw_tabela} WHERE status_ativo = true")
    with engine.connect() as conn:
        df = pd.read_sql(query, conn)

    vigentes: dict[int, RegistroVigente] = {}
    for _, row in df.iterrows():
        hash_atual = compute_row_hash(row.to_dict(), entidade.colunas_versionadas)
        vigentes[int(row[entidade.dw_chave_natural])] = RegistroVigente(
            chave_substituta=int(row[entidade.dw_chave_substituta]),
            hash_atributos=hash_atual,
        )
    return vigentes


def apply_scd2(
    engine: Engine,
    entidade: EntidadeSCD2,
    df_origem: pd.DataFrame,
    vigentes: dict[int, RegistroVigente],
) -> dict[str, Any]:
    """Aplica a logica de SCD Type 2 registro a registro, dentro de uma transacao."""
    hoje = date.today()
    resumo: dict[str, Any] = {
        "entidade": entidade.nome,
        "novos": 0,
        "alterados": 0,
        "sem_alteracao": 0,
        "detalhes": [],
    }

    colunas_insert = [*entidade.colunas_versionadas, *entidade.colunas_extras]
    placeholders = ", ".join(f":{c}" for c in colunas_insert)

    insert_stmt = text(
        f"""
        INSERT INTO {entidade.dw_tabela}
            ({', '.join(colunas_insert)}, {entidade.dw_chave_natural}, data_inicio, data_fim, status_ativo)
        VALUES
            ({placeholders}, :chave_natural, :data_inicio, NULL, true)
        """
    )
    expira_stmt = text(
        f"""
        UPDATE {entidade.dw_tabela}
        SET data_fim = :data_fim, status_ativo = false
        WHERE {entidade.dw_chave_substituta} = :chave_substituta
        """
    )

    with engine.begin() as conn:
        for _, origem in df_origem.iterrows():
            chave_natural = int(origem[entidade.oltp_chave])
            hash_origem = compute_row_hash(origem.to_dict(), entidade.colunas_versionadas)
            vigente = vigentes.get(chave_natural)

            tipo = classificar_mudanca(hash_origem, vigente)

            if tipo is TipoMudanca.SEM_ALTERACAO:
                resumo["sem_alteracao"] += 1
                continue

            if tipo is TipoMudanca.ALTERADO:
                conn.execute(expira_stmt, {"data_fim": hoje, "chave_substituta": vigente.chave_substituta})
                resumo["alterados"] += 1
            else:
                resumo["novos"] += 1

            params = {coluna: origem[coluna] for coluna in colunas_insert}
            params["chave_natural"] = chave_natural
            params["data_inicio"] = hoje
            conn.execute(insert_stmt, params)
            resumo["detalhes"].append({"chave_natural": chave_natural, "tipo": tipo.value})

    return resumo


def sincronizar(engine_oltp: Engine, engine_dw: Engine, entidade: EntidadeSCD2) -> dict[str, Any]:
    """Executa o ciclo completo extract -> transform -> load (SCD2) para uma entidade."""
    df_origem = extract_origem(engine_oltp, entidade)
    vigentes = extract_dw_vigente(engine_dw, entidade)
    return apply_scd2(engine_dw, entidade, df_origem, vigentes)
