# Checklist - POC Star Schema com SCD Type 2

> Legenda: `[ ]` pendente - `[x]` concluido - `[~]` em andamento

## 1. Banco Transacional (OLTP) - simulacao do ERP

- [x] Definir o SGBD do ambiente transacional -> **PostgreSQL 18**, container `oltp_db` (`localhost:5434`), separado do DW
- [x] Modelar as tabelas de origem, com chaves naturais equivalentes as usadas nas dimensoes:
  - [x] `cliente` (PK `id_cliente`, corresponde a `id_cliente_erp` na `dim_cliente`)
  - [x] `produto` (PK `id_produto`, corresponde a `id_produto_erp` na `dim_produto`)
  - [x] `vendedor` (PK `id_vendedor`, corresponde a `id_vendedor_erp` na `dim_vendedor`)
  - [x] `loja` (PK `id_loja`, corresponde a `id_loja_erp` na `dim_loja`)
  - [x] `venda` / `item_venda` (tabelas transacionais que originam a `fato_vendas`)
- [x] Escrever o DDL do banco transacional (`sql/oltp/schema.sql`) — inclui triggers de `atualizado_em` (auditoria/CDC-like) em `cliente`, `loja`, `produto` e `vendedor`
- [x] Escrever script de seed inicial (`sql/oltp/seed.sql`) coerente com o estado atual das dimensoes: os 20 clientes (`id_cliente` 1-20) foram semeados com os MESMOS dados da versao vigente (`status_ativo = true`) no DW — de proposito, para que a primeira execucao do pipeline SCD2 nao gere nenhuma alteracao (cenario "sem alteracao"). `loja` (2), `produto` (30) e `vendedor` (20) tambem semeados com os mesmos dados do DW. Incluidas 10 vendas/11 itens de exemplo em `venda`/`item_venda`
- [x] Escrever script/rotina para **simular alteracoes** nos dados de origem (`scripts/simulate_oltp_change.py`) - isso e o gatilho que vai disparar o SCD2:
  - [x] Cliente: `cliente-endereco`, `cliente-email`, `cliente-telefone`, `cliente-novo`, `listar`
  - [x] Produto: `produto-preco`, `produto-categoria`
  - [x] Vendedor: `vendedor-cargo`, `vendedor-turno`
  - [x] Loja: `loja-categoria`, `loja-endereco`

## 2. Infraestrutura e ambiente

- [x] Decidir topologia dos bancos -> **duas instancias Postgres separadas** (`oltp_db` na porta `5434` e `dw_db` na porta `5433`), simulando o isolamento real entre OLTP e DW
- [x] Criar `docker-compose.yml` para provisionar os bancos localmente
- [x] Criar `.env.example` com as strings de conexao (OLTP e DW)
- [x] Ajustar a porta do `oltp_db` para `5434` (a `5432` ja e usada pela instancia nativa do Postgres que hospeda o DW atual)
- [x] Subir os containers (`docker-compose up -d`) — `poc_oltp_db` (`5434`) e `poc_dw_db` (`5433`), ambos `postgres:18` (mesma versao major da instancia nativa, para evitar incompatibilidade no dump/restore) e `healthy`
- [x] Migrar o DW existente (`localhost:5432`, banco `vendas`, instancia nativa) para dentro do container `dw_db` via `pg_dump`/`psql` — dump salvo em `sql/dw/dw_dump.sql`. Validado: tabelas restauradas (`dim_cliente`=24, `dim_data`=2922, `dim_loja`=2, `dim_produto`=30, `dim_vendedor`=20, `fato_vendas`=100 linhas). A `mini_dim` foi restaurada junto no dump original, mas removida do `dw_db` (ver secao 4) por nao ser usada nesta POC
- [x] Validar conexao via pgAdmin em `localhost:5434` (oltp) e `localhost:5433` (dw)
- [x] Criar ambiente Python (venv em `.venv/`, Python 3.14) e `requirements.txt`:
  - [x] `prefect`
  - [x] `sqlalchemy` / `psycopg2-binary`
  - [x] `pandas`
  - [x] `faker` (geracao de dados fake)
  - [x] `python-dotenv`

## 3. Orquestracao com Prefect

- [x] Instalar e configurar o Prefect (perfil local / servidor efemero `prefect.flow`, sem necessidade de servidor dedicado para a POC)
- [x] Criar modulo de conexao reutilizavel (`src/db.py`) para OLTP e DW
- [x] Criar engine generico de SCD2 (`src/scd2_engine.py`), reutilizavel entre todas as dimensoes, com as etapas:
  - [x] **Extract** - `extract_origem` (le a tabela de origem no OLTP) e `extract_dw_vigente` (le a versao vigente de cada registro no DW)
  - [x] **Transform** - hash/checksum das colunas versionadas via `src/utils/scd2.py::compute_row_hash`, incluindo conversoes de tipo/formato quando o OLTP e o DW representam o mesmo atributo de forma diferente (`transformacoes_origem` em `src/entidades_scd2.py` - ex: `preco` numeric -> integer, `tem_filhos` boolean -> texto 'Sim'/'Nao')
  - [x] **Load (SCD2)** - `apply_scd2`: registro novo -> `INSERT` (`data_inicio = hoje`, `data_fim = null`, `status_ativo = true`); registro alterado -> `UPDATE` da versao antiga (expira) + `INSERT` da nova versao; sem alteracao -> nenhuma acao
- [x] Criar o flow principal `etl_dim_cliente_scd2` (`src/flows/etl_dim_cliente_scd2.py`), com tasks nomeadas explicitamente sobre o engine generico, e uma task de log/auditoria (`log_resumo_execucao`)
- [x] Estender o mesmo padrao para as demais dimensoes, via fabrica de flows (`src/flows/_scd2_flow_factory.py`):
  - [x] `etl_dim_loja_scd2` (`src/flows/etl_dim_loja_scd2.py`)
  - [x] `etl_dim_produto_scd2` (`src/flows/etl_dim_produto_scd2.py`)
  - [x] `etl_dim_vendedor_scd2` (`src/flows/etl_dim_vendedor_scd2.py`)
- [x] Criar flow "master" (`etl_todas_dimensoes_scd2`, `src/flows/etl_todas_dimensoes_scd2.py`) que executa a sincronizacao das 4 dimensoes como subflows numa unica chamada

## 4. Extensao do padrao SCD2 para outras dimensoes

- [x] Adicionar colunas de SCD2 (`id_*_erp`, `data_inicio`, `data_fim`, `status_ativo`) em `dim_loja`, `dim_produto` e `dim_vendedor` (`sql/dw/migration_scd2_dimensoes.sql`), populando os registros ja existentes como "versao 1" vigente
- [x] Aplicar o mesmo padrao SCD2 em `dim_loja`, `dim_produto` e `dim_vendedor` (ver secao 3)
- [x] Remover a `mini_dim` do `dw_db` (`DROP TABLE`) - decisao: nao usar essa dimensao nesta POC
- [ ] Estender o pipeline para carregar `fato_vendas` a partir de `venda`/`item_venda` (lookup das chaves substitutas vigentes **na data da venda**, nao a versao atual) - **pendente**: explicado ao usuario, aguardando decisao de como avancar (ver README, secao "Extensao pendente: fato_vendas")

## 5. Testes e validacao

- [x] Cenario "novo registro" -> gera 1 `INSERT` (validado para `cliente`: `simulate_oltp_change cliente-novo` + flow -> `novos=1`)
- [x] Cenario "alteracao de atributo" -> expira versao antiga e cria nova versao, validado em todas as 4 dimensoes:
  - [x] `cliente`: `cliente-endereco 5` -> `alterados=1`, `sk_cliente` 5 expirado e `sk_cliente` 25 criado
  - [x] `produto`: `produto-preco 3 65` -> `alterados=1`, `chave_produto` 3 expirado e `chave_produto` 31 criado (preco 50 -> 65)
  - [x] `vendedor`: `vendedor-cargo 12 Gerente` -> `alterados=1`, `chave_vendedor` 12 expirado e `chave_vendedor` 21 criado (cargo vendedor -> Gerente)
  - [x] `loja`: `loja-categoria 1 Hiper` -> `alterados=1`, `chave_loja` 1 expirado e `chave_loja` 3 criado (categoria mega -> Hiper)
- [x] Cenario "sem alteracao" -> nenhuma acao e executada (idempotencia), validado nas 4 dimensoes: 1a execucao com `sem_alteracao` = total de registros em cada dimensao; apos simular mudancas e resincronizar, reexecutar o flow sem novas mudancas volta a `alterados=0` em todas
- [ ] Validar que `fato_vendas` sempre referencia a chave substituta vigente no momento da venda - pendente (depende da extensao do pipeline para `venda`/`item_venda`, ver item 4)
- [x] Testes automatizados (`pytest`) para a funcao de deteccao de mudanca (hash/checksum) - `tests/test_scd2_logic.py`, 7 testes, todos passando (logica generica, usada pelas 4 dimensoes)

## 6. Observabilidade e documentacao

- [x] Habilitar logs/observabilidade das execucoes no Prefect (logs da execucao via `get_run_logger`, visiveis no console; servidor efemero em `http://127.0.0.1:<porta>` durante a execucao)
- [ ] Diagrama do fluxo de dados (OLTP -> Extract/Transform -> SCD2 -> DW)
- [x] Atualizar `README.md` com instrucoes de setup e execucao
- [x] Registrar exemplo de execucao (antes/depois) para demonstracao - ver secao "Demonstracao do SCD2" no README

## 7. Apresentacao da POC

- [x] Roteiro de demonstracao: alterar o endereco de um cliente no OLTP e mostrar a nova versao sendo criada na `dim_cliente` - documentado e validado (cliente `id_cliente_erp=5`: `sk_cliente` 5 -> expirado em 2026-07-18, `sk_cliente` 25 -> nova versao vigente)
- [x] Query de validacao: historico completo de versoes de um cliente (`SELECT * FROM dim_cliente WHERE id_cliente_erp = ? ORDER BY data_inicio`)
- [ ] Resumo/slide com arquitetura, decisoes tomadas e resultados obtidos
