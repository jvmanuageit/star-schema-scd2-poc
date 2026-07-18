"""Flow Prefect que implementa o SCD Type 2 da dim_produto (ver src/scd2_engine.py)."""
from src.entidades_scd2 import PRODUTO
from src.flows._scd2_flow_factory import criar_flow_scd2

etl_dim_produto_scd2 = criar_flow_scd2(PRODUTO)

if __name__ == "__main__":
    print(etl_dim_produto_scd2())
