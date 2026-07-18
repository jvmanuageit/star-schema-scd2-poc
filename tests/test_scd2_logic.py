"""Testes da logica pura de deteccao de mudanca para SCD Type 2.

Nao dependem de banco de dados - testam apenas src/utils/scd2.py.
"""
from src.utils.scd2 import RegistroVigente, TipoMudanca, classificar_mudanca, compute_row_hash

COLUNAS = ["nome", "email", "telefone", "endereco"]

CLIENTE_BASE = {
    "nome": "Maria da Silva",
    "email": "maria@gmail.com",
    "telefone": "11911111111",
    "endereco": "Rua das Flores",
}


def test_compute_row_hash_e_deterministico():
    hash1 = compute_row_hash(CLIENTE_BASE, COLUNAS)
    hash2 = compute_row_hash(dict(CLIENTE_BASE), COLUNAS)
    assert hash1 == hash2


def test_compute_row_hash_ignora_maiusculas_minusculas_e_espacos():
    variacao = {**CLIENTE_BASE, "email": "  MARIA@GMAIL.COM  "}
    assert compute_row_hash(CLIENTE_BASE, COLUNAS) == compute_row_hash(variacao, COLUNAS)


def test_compute_row_hash_muda_quando_atributo_versionado_muda():
    alterado = {**CLIENTE_BASE, "endereco": "Rua Nova, 123"}
    assert compute_row_hash(CLIENTE_BASE, COLUNAS) != compute_row_hash(alterado, COLUNAS)


def test_classificar_mudanca_cliente_novo():
    hash_origem = compute_row_hash(CLIENTE_BASE, COLUNAS)
    resultado = classificar_mudanca(hash_origem, vigente=None)
    assert resultado is TipoMudanca.NOVO


def test_classificar_mudanca_sem_alteracao():
    hash_origem = compute_row_hash(CLIENTE_BASE, COLUNAS)
    vigente = RegistroVigente(chave_substituta=1, hash_atributos=hash_origem)
    resultado = classificar_mudanca(hash_origem, vigente)
    assert resultado is TipoMudanca.SEM_ALTERACAO


def test_classificar_mudanca_alterado():
    hash_vigente = compute_row_hash(CLIENTE_BASE, COLUNAS)
    cliente_alterado = {**CLIENTE_BASE, "endereco": "Rua Nova, 123"}
    hash_origem = compute_row_hash(cliente_alterado, COLUNAS)

    vigente = RegistroVigente(chave_substituta=1, hash_atributos=hash_vigente)
    resultado = classificar_mudanca(hash_origem, vigente)
    assert resultado is TipoMudanca.ALTERADO


def test_classificar_mudanca_idempotente_apos_alteracao():
    """Depois que uma mudanca e aplicada, rodar de novo com o mesmo dado nao deve reclassificar como alterado."""
    cliente_alterado = {**CLIENTE_BASE, "endereco": "Rua Nova, 123"}
    hash_novo = compute_row_hash(cliente_alterado, COLUNAS)

    vigente_apos_scd2 = RegistroVigente(chave_substituta=2, hash_atributos=hash_novo)
    resultado = classificar_mudanca(hash_novo, vigente_apos_scd2)
    assert resultado is TipoMudanca.SEM_ALTERACAO
