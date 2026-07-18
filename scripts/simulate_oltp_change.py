"""Simula alteracoes no banco transacional (OLTP), como um ERP real faria.

Cada alteracao aqui e o "gatilho" que a proxima execucao dos flows Prefect
(src/flows/etl_dim_*_scd2.py) vai detectar e transformar numa nova versao
na dimensao correspondente do DW (SCD Type 2).

Uso:
    python -m scripts.simulate_oltp_change listar

    python -m scripts.simulate_oltp_change cliente-endereco 5
    python -m scripts.simulate_oltp_change cliente-email 6
    python -m scripts.simulate_oltp_change cliente-telefone 7
    python -m scripts.simulate_oltp_change cliente-novo

    python -m scripts.simulate_oltp_change produto-preco 3 65
    python -m scripts.simulate_oltp_change vendedor-cargo 12 gerente
    python -m scripts.simulate_oltp_change loja-categoria 1 hiper
"""
from __future__ import annotations

import argparse

from faker import Faker
from sqlalchemy import text

from src.db import get_oltp_engine

fake = Faker("pt_BR")


def listar_clientes() -> None:
    engine = get_oltp_engine()
    with engine.connect() as conn:
        rows = (
            conn.execute(text("SELECT id_cliente, nome, email, telefone, endereco FROM cliente ORDER BY id_cliente"))
            .mappings()
            .all()
        )
    for row in rows:
        print(f"{row['id_cliente']:>3} | {row['nome']:<20} | {row['email']:<30} | {row['telefone']:<15} | {row['endereco']}")


def _atualizar_campo(tabela: str, pk_coluna: str, pk_valor: int, campo: str, valor) -> None:
    engine = get_oltp_engine()
    with engine.begin() as conn:
        resultado = conn.execute(
            text(f"UPDATE {tabela} SET {campo} = :valor WHERE {pk_coluna} = :pk_valor"),
            {"valor": valor, "pk_valor": pk_valor},
        )
    if resultado.rowcount == 0:
        raise ValueError(f"Nenhum registro encontrado em {tabela} com {pk_coluna}={pk_valor}")


# --- cliente -----------------------------------------------------------------

def alterar_endereco_cliente(id_cliente: int) -> None:
    novo_endereco = fake.street_address()
    _atualizar_campo("cliente", "id_cliente", id_cliente, "endereco", novo_endereco)
    print(f"[OK] cliente {id_cliente} - novo endereco: {novo_endereco}")


def alterar_email_cliente(id_cliente: int) -> None:
    novo_email = fake.unique.email()
    _atualizar_campo("cliente", "id_cliente", id_cliente, "email", novo_email)
    print(f"[OK] cliente {id_cliente} - novo email: {novo_email}")


def alterar_telefone_cliente(id_cliente: int) -> None:
    novo_telefone = fake.msisdn()[:11]
    _atualizar_campo("cliente", "id_cliente", id_cliente, "telefone", novo_telefone)
    print(f"[OK] cliente {id_cliente} - novo telefone: {novo_telefone}")


def novo_cliente() -> None:
    engine = get_oltp_engine()
    nome = fake.name()
    email = fake.unique.email()
    telefone = fake.msisdn()[:11]
    endereco = fake.street_address()
    with engine.begin() as conn:
        novo_id = conn.execute(
            text(
                """
                INSERT INTO cliente (nome, email, telefone, endereco)
                VALUES (:nome, :email, :telefone, :endereco)
                RETURNING id_cliente
                """
            ),
            {"nome": nome, "email": email, "telefone": telefone, "endereco": endereco},
        ).scalar_one()
    print(f"[OK] novo cliente inserido no OLTP - id_cliente={novo_id} nome={nome}")


# --- produto -------------------------------------------------------------------

def alterar_preco_produto(id_produto: int, novo_preco: float) -> None:
    _atualizar_campo("produto", "id_produto", id_produto, "preco", novo_preco)
    print(f"[OK] produto {id_produto} - novo preco: {novo_preco}")


def alterar_categoria_produto(id_produto: int, nova_categoria: str) -> None:
    _atualizar_campo("produto", "id_produto", id_produto, "categoria", nova_categoria)
    print(f"[OK] produto {id_produto} - nova categoria: {nova_categoria}")


# --- vendedor -------------------------------------------------------------------

def alterar_cargo_vendedor(id_vendedor: int, novo_cargo: str) -> None:
    _atualizar_campo("vendedor", "id_vendedor", id_vendedor, "cargo", novo_cargo)
    print(f"[OK] vendedor {id_vendedor} - novo cargo: {novo_cargo}")


def alterar_turno_vendedor(id_vendedor: int, novo_turno: str) -> None:
    _atualizar_campo("vendedor", "id_vendedor", id_vendedor, "turno", novo_turno)
    print(f"[OK] vendedor {id_vendedor} - novo turno: {novo_turno}")


# --- loja -------------------------------------------------------------------

def alterar_categoria_loja(id_loja: int, nova_categoria: str) -> None:
    _atualizar_campo("loja", "id_loja", id_loja, "categoria", nova_categoria)
    print(f"[OK] loja {id_loja} - nova categoria: {nova_categoria}")


def alterar_endereco_loja(id_loja: int, novo_endereco: str) -> None:
    _atualizar_campo("loja", "id_loja", id_loja, "endereco", novo_endereco)
    print(f"[OK] loja {id_loja} - novo endereco: {novo_endereco}")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    subparsers = parser.add_subparsers(dest="comando", required=True)

    subparsers.add_parser("listar", help="Lista o estado atual dos clientes no OLTP")

    p = subparsers.add_parser("cliente-endereco", help="Altera o endereco de um cliente")
    p.add_argument("id_cliente", type=int)

    p = subparsers.add_parser("cliente-email", help="Altera o email de um cliente")
    p.add_argument("id_cliente", type=int)

    p = subparsers.add_parser("cliente-telefone", help="Altera o telefone de um cliente")
    p.add_argument("id_cliente", type=int)

    subparsers.add_parser("cliente-novo", help="Insere um cliente novo (ainda nao existe no DW)")

    p = subparsers.add_parser("produto-preco", help="Altera o preco de um produto")
    p.add_argument("id_produto", type=int)
    p.add_argument("novo_preco", type=float)

    p = subparsers.add_parser("produto-categoria", help="Altera a categoria de um produto")
    p.add_argument("id_produto", type=int)
    p.add_argument("nova_categoria", type=str)

    p = subparsers.add_parser("vendedor-cargo", help="Altera o cargo de um vendedor (ex: promocao)")
    p.add_argument("id_vendedor", type=int)
    p.add_argument("novo_cargo", type=str)

    p = subparsers.add_parser("vendedor-turno", help="Altera o turno de um vendedor")
    p.add_argument("id_vendedor", type=int)
    p.add_argument("novo_turno", type=str)

    p = subparsers.add_parser("loja-categoria", help="Altera a categoria de uma loja")
    p.add_argument("id_loja", type=int)
    p.add_argument("nova_categoria", type=str)

    p = subparsers.add_parser("loja-endereco", help="Altera o endereco de uma loja (ex: mudanca de filial)")
    p.add_argument("id_loja", type=int)
    p.add_argument("novo_endereco", type=str)

    args = parser.parse_args()

    if args.comando == "listar":
        listar_clientes()
    elif args.comando == "cliente-endereco":
        alterar_endereco_cliente(args.id_cliente)
    elif args.comando == "cliente-email":
        alterar_email_cliente(args.id_cliente)
    elif args.comando == "cliente-telefone":
        alterar_telefone_cliente(args.id_cliente)
    elif args.comando == "cliente-novo":
        novo_cliente()
    elif args.comando == "produto-preco":
        alterar_preco_produto(args.id_produto, args.novo_preco)
    elif args.comando == "produto-categoria":
        alterar_categoria_produto(args.id_produto, args.nova_categoria)
    elif args.comando == "vendedor-cargo":
        alterar_cargo_vendedor(args.id_vendedor, args.novo_cargo)
    elif args.comando == "vendedor-turno":
        alterar_turno_vendedor(args.id_vendedor, args.novo_turno)
    elif args.comando == "loja-categoria":
        alterar_categoria_loja(args.id_loja, args.nova_categoria)
    elif args.comando == "loja-endereco":
        alterar_endereco_loja(args.id_loja, args.novo_endereco)


if __name__ == "__main__":
    main()
