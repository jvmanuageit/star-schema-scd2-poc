"""Fabrica de flows Prefect para sincronizar uma dimensao via SCD Type 2.

O flow de dim_cliente (src/flows/etl_dim_cliente_scd2.py) foi escrito por
extenso, como referencia didatica. As demais dimensoes (loja, produto,
vendedor) sao estruturalmente identicas - a unica diferenca e qual
EntidadeSCD2 (src/entidades_scd2.py) e usada - por isso usam esta fabrica
em vez de repetir a mesma definicao de flow/tasks 3 vezes.
"""
from __future__ import annotations

from typing import Any, Callable

from prefect import flow, get_run_logger, task

from src.db import get_dw_engine, get_oltp_engine
from src.scd2_engine import EntidadeSCD2, apply_scd2, extract_dw_vigente, extract_origem


def criar_flow_scd2(entidade: EntidadeSCD2, flow_name: str | None = None) -> Callable[[], dict[str, Any]]:
    """Cria (e retorna) um flow Prefect completo de SCD2 para a entidade dada."""
    nome_flow = flow_name or f"etl-dim-{entidade.nome}-scd2"

    @task(name=f"extract-{entidade.nome}-oltp")
    def _extract_origem():
        return extract_origem(get_oltp_engine(), entidade)

    @task(name=f"extract-dim-{entidade.nome}-vigente")
    def _extract_vigente():
        return extract_dw_vigente(get_dw_engine(), entidade)

    @task(name=f"apply-scd2-dim-{entidade.nome}")
    def _apply(df_origem, vigentes):
        return apply_scd2(get_dw_engine(), entidade, df_origem, vigentes)

    @task(name=f"log-resumo-{entidade.nome}")
    def _log(resumo: dict[str, Any]) -> None:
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

    @flow(name=nome_flow)
    def _flow() -> dict[str, Any]:
        df_origem = _extract_origem()
        vigentes = _extract_vigente()
        resumo = _apply(df_origem, vigentes)
        _log(resumo)
        return resumo

    return _flow
