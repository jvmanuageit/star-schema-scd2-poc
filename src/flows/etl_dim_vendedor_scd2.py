"""Flow Prefect que implementa o SCD Type 2 da dim_vendedor (ver src/scd2_engine.py)."""
from src.entidades_scd2 import VENDEDOR
from src.flows._scd2_flow_factory import criar_flow_scd2

etl_dim_vendedor_scd2 = criar_flow_scd2(VENDEDOR)

if __name__ == "__main__":
    print(etl_dim_vendedor_scd2())
