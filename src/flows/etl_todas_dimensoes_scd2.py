"""Flow "master": sincroniza todas as dimensoes (cliente, loja, produto,
vendedor) via SCD Type 2 numa unica execucao, chamando os flows individuais
como subflows do Prefect.
"""
from __future__ import annotations

from typing import Any

from prefect import flow, get_run_logger

from src.flows.etl_dim_cliente_scd2 import etl_dim_cliente_scd2
from src.flows.etl_dim_loja_scd2 import etl_dim_loja_scd2
from src.flows.etl_dim_produto_scd2 import etl_dim_produto_scd2
from src.flows.etl_dim_vendedor_scd2 import etl_dim_vendedor_scd2


@flow(name="etl-todas-dimensoes-scd2")
def etl_todas_dimensoes_scd2() -> dict[str, dict[str, Any]]:
    logger = get_run_logger()
    resultados = {
        "cliente": etl_dim_cliente_scd2(),
        "loja": etl_dim_loja_scd2(),
        "produto": etl_dim_produto_scd2(),
        "vendedor": etl_dim_vendedor_scd2(),
    }
    logger.info("Sincronizacao de todas as dimensoes concluida: %s", resultados)
    return resultados


if __name__ == "__main__":
    resultado = etl_todas_dimensoes_scd2()
    print(resultado)
