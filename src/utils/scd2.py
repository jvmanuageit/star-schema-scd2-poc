"""Logica pura de deteccao de mudanca para SCD Type 2.

Isolada da camada de banco/Prefect de proposito, para poder ser testada com
pytest sem precisar de nenhuma conexao real (ver tests/test_scd2_logic.py).
"""
from __future__ import annotations

import hashlib
from dataclasses import dataclass
from enum import Enum
from typing import Any, Mapping, Sequence


def compute_row_hash(record: Mapping[str, Any], columns: Sequence[str]) -> str:
    """Calcula um hash SHA-256 estavel dos valores das colunas versionadas.

    Usado tanto para o registro de origem (OLTP) quanto para a versao vigente
    no DW, permitindo compara-los sem depender de comparar campo a campo.
    """
    valores = [str(record.get(coluna, "")).strip().lower() for coluna in columns]
    bruto = "|".join(valores)
    return hashlib.sha256(bruto.encode("utf-8")).hexdigest()


class TipoMudanca(str, Enum):
    NOVO = "novo"
    ALTERADO = "alterado"
    SEM_ALTERACAO = "sem_alteracao"


@dataclass(frozen=True)
class RegistroVigente:
    """Representa a versao vigente (status_ativo=true) de uma entidade no DW."""

    chave_substituta: int
    hash_atributos: str


def classificar_mudanca(
    hash_origem: str,
    vigente: RegistroVigente | None,
) -> TipoMudanca:
    """Classifica a mudanca de um registro de origem comparado ao DW.

    - Sem versao vigente no DW -> NOVO (precisa de INSERT)
    - Versao vigente com hash igual -> SEM_ALTERACAO (nenhuma acao)
    - Versao vigente com hash diferente -> ALTERADO (expira + insere nova versao)
    """
    if vigente is None:
        return TipoMudanca.NOVO
    if vigente.hash_atributos == hash_origem:
        return TipoMudanca.SEM_ALTERACAO
    return TipoMudanca.ALTERADO
