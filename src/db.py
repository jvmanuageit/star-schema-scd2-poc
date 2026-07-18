"""Conexoes reutilizaveis com o banco transacional (OLTP) e o Data Warehouse (DW).

As credenciais vem do arquivo .env (ver .env.example), carregado via python-dotenv.
Os engines sao criados uma unica vez por processo (padrao singleton simples).
"""
from __future__ import annotations

import os
from functools import lru_cache

from dotenv import load_dotenv
from sqlalchemy import Engine, create_engine

load_dotenv()


def _build_url(prefix: str) -> str:
    user = os.environ[f"{prefix}_POSTGRES_USER"]
    password = os.environ[f"{prefix}_POSTGRES_PASSWORD"]
    database = os.environ[f"{prefix}_POSTGRES_DB"]
    port = os.environ[f"{prefix}_HOST_PORT"]
    host = os.environ.get(f"{prefix}_HOST", "localhost")
    return f"postgresql+psycopg2://{user}:{password}@{host}:{port}/{database}"


@lru_cache(maxsize=1)
def get_oltp_engine() -> Engine:
    return create_engine(_build_url("OLTP"))


@lru_cache(maxsize=1)
def get_dw_engine() -> Engine:
    return create_engine(_build_url("DW"))
