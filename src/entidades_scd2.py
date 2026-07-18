"""Configuracao de cada dimensao sincronizada via SCD Type 2 (src/scd2_engine.py).

Cada EntidadeSCD2 mapeia: tabela/coluna de origem no OLTP <-> tabela/colunas
de destino no DW, quais colunas sao versionadas (entram no hash de
comparacao) e quais transformacoes sao necessarias para que o valor do OLTP
fique no mesmo formato/tipo ja usado no DW.
"""
from __future__ import annotations

from src.scd2_engine import EntidadeSCD2

CLIENTE = EntidadeSCD2(
    nome="cliente",
    oltp_tabela="cliente",
    oltp_chave="id_cliente",
    dw_tabela="dim_cliente",
    dw_chave_substituta="sk_cliente",
    dw_chave_natural="id_cliente_erp",
    colunas_versionadas=["nome", "email", "telefone", "endereco"],
    colunas_extras=["data_cadastro"],
)

LOJA = EntidadeSCD2(
    nome="loja",
    oltp_tabela="loja",
    oltp_chave="id_loja",
    dw_tabela="dim_loja",
    dw_chave_substituta="chave_loja",
    dw_chave_natural="id_loja_erp",
    colunas_versionadas=["numero_filial", "categoria", "endereco", "cidade", "estado"],
)

PRODUTO = EntidadeSCD2(
    nome="produto",
    oltp_tabela="produto",
    oltp_chave="id_produto",
    dw_tabela="dim_produto",
    dw_chave_substituta="chave_produto",
    dw_chave_natural="id_produto_erp",
    colunas_versionadas=["nome", "categoria", "preco"],
    # O OLTP guarda preco com centavos (numeric); o DW guarda como inteiro.
    # Convertendo aqui na extracao para o hash comparar valores equivalentes.
    transformacoes_origem={"preco": "CAST(preco AS INTEGER) AS preco"},
)

VENDEDOR = EntidadeSCD2(
    nome="vendedor",
    oltp_tabela="vendedor",
    oltp_chave="id_vendedor",
    dw_tabela="dim_vendedor",
    dw_chave_substituta="chave_vendedor",
    dw_chave_natural="id_vendedor_erp",
    colunas_versionadas=["nome", "cargo", "departamento", "endereco", "tem_filhos", "turno"],
    colunas_extras=["data_admissao"],
    # O OLTP guarda tem_filhos como boolean; o DW guarda como texto 'Sim'/'Nao'.
    transformacoes_origem={
        "tem_filhos": "CASE WHEN tem_filhos THEN 'Sim' ELSE 'N\u00e3o' END AS tem_filhos"
    },
)

TODAS = [CLIENTE, LOJA, PRODUTO, VENDEDOR]
