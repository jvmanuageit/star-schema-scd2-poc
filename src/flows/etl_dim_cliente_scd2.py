"""Flow Prefect que implementa o SCD Type 2 da dim_cliente.

Le a tabela cliente do OLTP, compara com a versao vigente de cada cliente na
dim_cliente do DW e aplica a logica de SCD Type 2 (ver src/scd2_engine.py):

- cliente sem versao vigente no DW  -> INSERT (nova versao "1")
- cliente com atributos alterados   -> UPDATE (expira a versao antiga) + INSERT (nova versao)
- cliente sem alteracao             -> nenhuma acao (idempotente)
"""
from __future__ import annotations

from typing import Any

from prefect import flow, get_run_logger, task

from src.db import get_dw_engine, get_oltp_engine
from src.entidades_scd2 import CLIENTE
from src.scd2_engine import apply_scd2, extract_dw_vigente, extract_origem


@task(name="extract-clientes-oltp")
def extract_clientes_oltp():
    return extract_origem(get_oltp_engine(), CLIENTE)


@task(name="extract-dim-cliente-vigente")
def extract_dim_cliente_vigente():
    return extract_dw_vigente(get_dw_engine(), CLIENTE)


@task(name="apply-scd2-dim-cliente")
def apply_scd2_dim_cliente(df_origem, vigentes) -> dict[str, Any]:
    return apply_scd2(get_dw_engine(), CLIENTE, df_origem, vigentes)


@task(name="log-resumo-execucao")
def log_resumo_execucao(resumo: dict[str, Any]) -> None:
    logger = get_run_logger()
    logger.info(
        "SCD2 %s concluido - novos=%s alterados=%s sem_alteracao=%s",
        resumo["entidade"],
        resumo["novos"],
        resumo["alterados"],
        resumo["sem_alteracao"],
    )
    for detalhe in resumo["detalhes"]:
        logger.info("  -> chave_natural=%s tipo=%s", detalhe["chave_natural"], detalhe["tipo"])


@flow(name="etl-dim-cliente-scd2")
def etl_dim_cliente_scd2() -> dict[str, Any]:
    """Flow principal: OLTP.cliente -> SCD Type 2 -> DW.dim_cliente."""
    df_origem = extract_clientes_oltp()
    vigentes = extract_dim_cliente_vigente()
    resumo = apply_scd2_dim_cliente(df_origem, vigentes)
    log_resumo_execucao(resumo)
    return resumo


if __name__ == "__main__":
    resultado = etl_dim_cliente_scd2()
    print(resultado)
