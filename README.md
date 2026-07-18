# POC - Star Schema com SCD Type 2 (Vendas)

## Objetivo

Simular, de forma pratica, o fluxo de dados de um ambiente real:

```
Banco Transacional (OLTP)  --->  ETL orquestrado com Prefect  --->  Data Warehouse (Star Schema)
      (simula o ERP)                 (extracao, transformacao,          (dim_cliente, dim_produto,
                                       aplicacao do SCD Type 2)           dim_loja, dim_vendedor,
                                                                          dim_data, fato_vendas)
```

O Data Warehouse (star schema) ja existia e contempla as seguintes tabelas:

- `dim_cliente` (ja tinha SCD Type 2 implementado)
- `dim_data`
- `dim_loja`
- `dim_produto`
- `dim_vendedor`
- `fato_vendas`

> A dimensao `mini_dim` existia no dump original, mas foi removida do `dw_db` — decisao explicita de nao usa-la nesta POC.

Este projeto adiciona a peca que faltava: um **banco transacional simulado** (representando o sistema de origem/ERP) e um **pipeline em Python + Prefect** que extrai os dados desse banco, detecta alteracoes e aplica a logica de **SCD Type 2** no data warehouse. O padrao foi implementado primeiro em `dim_cliente` (prova de conceito) e depois estendido para `dim_loja`, `dim_produto` e `dim_vendedor`.

## Modelo de referencia (padrao SCD Type 2)

Todas as dimensoes com SCD2 seguem a mesma estrutura de colunas:

| Coluna                                  | Tipo        | Papel                                                                |
|------------------------------------------|-------------|-----------------------------------------------------------------------|
| chave substituta (`sk_cliente`, `chave_loja`, ...) | integer PK | Surrogate key (chave tecnica, uma por versao do registro)   |
| *(atributos versionados)*                | varios      | Atributos de negocio comparados a cada execucao do pipeline           |
| `id_*_erp` (`id_cliente_erp`, `id_loja_erp`, ...) | integer | Chave natural/de negocio (chave do sistema transacional de origem) |
| `data_inicio`                             | date        | Inicio de vigencia da versao                                          |
| `data_fim`                                | date/null   | Fim de vigencia da versao (`null` = versao vigente)                   |
| `status_ativo`                            | boolean     | `true` = versao vigente, `false` = versao historica                   |

`dim_loja`, `dim_produto` e `dim_vendedor` ja existiam sem essas colunas de controle; elas foram adicionadas via migracao (`sql/dw/migration_scd2_dimensoes.sql`), populando os registros existentes como a "versao 1" vigente de cada um.

## Infraestrutura (OLTP e DW isolados)

Para refletir um ambiente real (onde OLTP e DW nao devem compartilhar a mesma conexao/instancia), a POC provisiona **dois containers Postgres separados** via `docker-compose.yml`:

| Servico   | Papel                              | Host / Porta        | Database |
|-----------|-------------------------------------|----------------------|----------|
| `oltp_db` | Banco transacional (ERP simulado)   | `localhost:5434`     | `oltp`   |
| `dw_db`   | Data Warehouse (star schema)        | `localhost:5433`     | `dw`     |

> A porta do `oltp_db` foi definida como `5434` (em vez de `5432`) porque a instancia nativa do PostgreSQL no Windows (que hospeda o DW atual) ja ocupa a porta `5432` no host e deve continuar rodando.

### Como subir o ambiente

```bash
cp .env.example .env
docker-compose up -d
```

Depois, conecte-se via pgAdmin (ou outra ferramenta) usando `localhost` como host e a porta correspondente a cada banco (`5434` para o `oltp_db`, `5433` para o `dw_db`).

## Migracao do DW existente para o container `dw_db` (concluida)

O DW original roda numa instancia nativa do PostgreSQL 18 (`localhost:5432`, banco `vendas`). A migracao para o container `dw_db` (`localhost:5433`) foi feita assim:

1. `pg_dump` do banco `vendas` (schema `public`, sem owner/privilegios) gerando `sql/dw/dw_dump.sql`
2. Ajuste da imagem dos containers para `postgres:18` (mesma major version da instancia nativa — necessario porque o dump usa recursos do PG18, incompativeis com `postgres:16`)
3. `psql` restaurando `sql/dw/dw_dump.sql` dentro do `dw_db`
4. Validacao das tabelas e contagem de linhas — tudo confere com o banco original:

| Tabela         | Linhas |
|----------------|--------|
| `dim_cliente`  | 24     |
| `dim_data`     | 2922   |
| `dim_loja`     | 2      |
| `dim_produto`  | 30     |
| `dim_vendedor` | 20     |
| `fato_vendas`  | 100    |

> Nota tecnica: a partir do PostgreSQL 18, a imagem Docker oficial passou a exigir o volume montado em `/var/lib/postgresql` (nao mais em `/var/lib/postgresql/data`), para suportar o layout de diretorios do `pg_ctlcluster`. Isso ja esta refletido no `docker-compose.yml`.

## Banco Transacional (OLTP) - modelo do ERP simulado

O `oltp_db` (`localhost:5434`, database `oltp`) foi modelado de forma normalizada (3FN), sem historico - cada tabela guarda apenas o estado atual, exatamente como um ERP real se comportaria. O historico (SCD Type 2) e responsabilidade exclusiva do DW, construido pelo pipeline de ETL.

```
cliente ----< venda >---- loja
                |
           item_venda >---- produto

venda >---- vendedor
```

| Tabela        | Chave natural equivalente no DW    | Observacao                                   |
|---------------|--------------------------------------|-----------------------------------------------|
| `cliente`     | `id_cliente_erp` (`dim_cliente`)     | SCD2 (`etl_dim_cliente_scd2`)                  |
| `loja`        | `id_loja_erp` (`dim_loja`)           | SCD2 (`etl_dim_loja_scd2`)                     |
| `produto`     | `id_produto_erp` (`dim_produto`)     | SCD2 (`etl_dim_produto_scd2`)                  |
| `vendedor`    | `id_vendedor_erp` (`dim_vendedor`)   | SCD2 (`etl_dim_vendedor_scd2`)                 |
| `venda`       | -                                     | Cabecalho da venda (pedido) — ainda nao tem pipeline para o DW (ver secao "Extensao pendente") |
| `item_venda`  | -                                     | Linha de produto da venda; junto com `venda`, origina `fato_vendas` |

Todas as tabelas de "cadastro" (`cliente`, `loja`, `produto`, `vendedor`) tem uma coluna `atualizado_em` mantida automaticamente por trigger a cada `UPDATE` - simula o rastro de auditoria que um ERP real ofereceria para suportar extracao incremental (CDC-like) no futuro.

O seed inicial (`sql/oltp/seed.sql`) povoa `cliente`, `loja`, `produto` e `vendedor` com os **mesmos dados da versao vigente** que ja existia no DW antes da POC. Isso e intencional: a primeira execucao de cada pipeline SCD2 detecta "nenhuma alteracao" (idempotencia). As mudancas que disparam novas versoes no DW sao provocadas pelo script de simulacao (`scripts/simulate_oltp_change.py`), que altera diretamente os dados no `oltp_db`.

## Pipeline SCD Type 2 (Python + Prefect)

A logica de SCD2 foi escrita uma unica vez, de forma generica, e reutilizada pelas 4 dimensoes:

- `src/utils/scd2.py` - logica pura (sem dependencia de banco/Prefect): hash SHA-256 das colunas versionadas e classificacao da mudanca (`novo` / `alterado` / `sem_alteracao`)
- `src/scd2_engine.py` - engine generico de extract/transform/load, parametrizado por uma `EntidadeSCD2` (tabela/colunas de origem e destino)
- `src/entidades_scd2.py` - a configuracao de cada dimensao (`CLIENTE`, `LOJA`, `PRODUTO`, `VENDEDOR`), incluindo conversoes de tipo/formato quando o OLTP e o DW representam o mesmo atributo de forma diferente (ex: `preco` chega como `numeric` no OLTP e e comparado como `integer`, como no DW; `tem_filhos` chega como `boolean` no OLTP e e comparado como texto `'Sim'/'Nao'`, como no DW)
- `src/flows/etl_dim_cliente_scd2.py` - flow Prefect de referencia, escrito por extenso (didatico)
- `src/flows/_scd2_flow_factory.py` + `etl_dim_loja_scd2.py` / `etl_dim_produto_scd2.py` / `etl_dim_vendedor_scd2.py` - os outros 3 flows, gerados por uma fabrica (mesma estrutura, mudando so a entidade)
- `src/flows/etl_todas_dimensoes_scd2.py` - flow "master" que roda as 4 sincronizacoes numa unica execucao

Cada flow segue os mesmos passos:

1. **Extract** - le a tabela de origem no OLTP e a versao vigente (`status_ativo = true`) de cada registro na dimensao do DW
2. **Transform** - calcula um hash SHA-256 das colunas versionadas de cada lado, para comparar sem depender de campo a campo
3. **Load (SCD2)** - para cada registro da origem:
   - sem versao vigente no DW -> `INSERT` (nova versao "1")
   - hash diferente da versao vigente -> `UPDATE` expira a versao antiga (`data_fim = hoje`, `status_ativo = false`) + `INSERT` da nova versao
   - hash igual -> nenhuma acao (idempotente)

### Como executar

```bash
# 1) ambiente
python -m venv .venv
.venv\Scripts\activate          # Windows
pip install -r requirements.txt

# 2) rodar um flow especifico
python -m src.flows.etl_dim_cliente_scd2
python -m src.flows.etl_dim_loja_scd2
python -m src.flows.etl_dim_produto_scd2
python -m src.flows.etl_dim_vendedor_scd2

# 2b) ou rodar todas as dimensoes de uma vez
python -m src.flows.etl_todas_dimensoes_scd2

# 3) rodar os testes da logica de deteccao de mudanca
pytest -v
```

### Simulando alteracoes no OLTP (`scripts/simulate_oltp_change.py`)

```bash
python -m scripts.simulate_oltp_change listar                      # mostra o estado atual dos clientes

python -m scripts.simulate_oltp_change cliente-endereco 5           # altera o endereco do cliente 5
python -m scripts.simulate_oltp_change cliente-email 6              # altera o email do cliente 6
python -m scripts.simulate_oltp_change cliente-telefone 7           # altera o telefone do cliente 7
python -m scripts.simulate_oltp_change cliente-novo                 # insere um cliente novo

python -m scripts.simulate_oltp_change produto-preco 3 65            # altera o preco do produto 3
python -m scripts.simulate_oltp_change produto-categoria 3 Perifericos

python -m scripts.simulate_oltp_change vendedor-cargo 12 Gerente     # promove o vendedor 12
python -m scripts.simulate_oltp_change vendedor-turno 12 Noite

python -m scripts.simulate_oltp_change loja-categoria 1 Hiper        # altera a categoria da loja 1
python -m scripts.simulate_oltp_change loja-endereco 1 "Nova Rua, 100"
```

Depois de qualquer uma dessas alteracoes, rode o flow correspondente (ou `etl_todas_dimensoes_scd2`) para ver o SCD2 em acao.

### Demonstracao do SCD2 (executada e validada)

**`dim_cliente`:**

1. Primeira execucao do flow (OLTP e DW ja alinhados de proposito): `sem_alteracao=20`
2. `cliente-endereco 5` -> altera o endereco do cliente `id_cliente_erp=5` no OLTP
3. Nova execucao do flow: `alterados=1`, `sem_alteracao=19`

   | sk_cliente | endereco            | data_inicio | data_fim   | status_ativo |
   |------------|----------------------|-------------|------------|---------------|
   | 5          | Rua dos Pássaros     | 2026-07-03  | 2026-07-18 | false (expirado) |
   | 25         | Quadra de Silva, 4   | 2026-07-18  | *(null)*   | true (vigente)   |

4. `cliente-novo` -> insere um cliente novo no OLTP; nova execucao do flow: `novos=1`
5. Reexecutar o flow sem novas alteracoes -> sempre volta a `alterados=0` (idempotencia garantida)

**`dim_produto`, `dim_vendedor` e `dim_loja`** (mesmo padrao, validado via `etl_todas_dimensoes_scd2`):

1. Primeira execucao: `sem_alteracao=2` (loja), `sem_alteracao=30` (produto), `sem_alteracao=20` (vendedor) — nenhuma alteracao, como esperado
2. Simulacoes: `produto-preco 3 65`, `vendedor-cargo 12 Gerente`, `loja-categoria 1 Hiper`
3. Nova execucao: `alterados=1` em cada uma das 3 dimensoes

   | Dimensao       | Chave natural | Antes                         | Depois                         |
   |----------------|---------------|--------------------------------|----------------------------------|
   | `dim_produto`  | `id_produto_erp=3`  | `chave_produto=3`, preco=50, expirado em 2026-07-18   | `chave_produto=31`, preco=65, vigente |
   | `dim_vendedor` | `id_vendedor_erp=12`| `chave_vendedor=12`, cargo=vendedor, expirado em 2026-07-18 | `chave_vendedor=21`, cargo=Gerente, vigente |
   | `dim_loja`     | `id_loja_erp=1`     | `chave_loja=1`, categoria=mega, expirado em 2026-07-18 | `chave_loja=3`, categoria=Hiper, vigente |

4. Reexecutar sem novas mudancas -> `alterados=0` nas 4 dimensoes (idempotencia confirmada)

## Extensao pendente: `fato_vendas` via `venda`/`item_venda`

O `oltp_db` ja tem as tabelas `venda` (cabecalho) e `item_venda` (linha de produto), que representam a transacao de venda no sistema de origem, usando as chaves de negocio do ERP. A `fato_vendas` do DW tem a mesma granularidade, mas referencia as chaves substitutas do DW.

Estender o pipeline significaria: ler as vendas novas de `venda` + `item_venda` e, para cada linha, fazer o lookup da chave substituta correta em cada dimensao — **usando a versao que estava vigente na data da venda**, e nao necessariamente a versao atual:

```sql
SELECT sk_cliente FROM dim_cliente
WHERE id_cliente_erp = :id_cliente
  AND :data_venda BETWEEN data_inicio AND COALESCE(data_fim, 'infinity')
```

Isso preserva a correcao historica dos fatos: se um cliente mudou de endereco depois de uma venda, o fato continua referenciando a versao do cliente que era vigente na epoca da venda.

Decisoes que ainda precisam ser tomadas antes de implementar:

- Como evitar reprocessar vendas ja carregadas no DW (ex: coluna de controle em `venda`, ou tabela de watermark)
- Como tratar uma venda que referencia um cliente/produto ainda nao sincronizado no DW (ordem de dependencia: sincronizar as dimensoes antes do fato)

## Estrutura do projeto

```
star-schema-scd2-poc/
|-- README.md
|-- CHECKLIST.md
|-- docker-compose.yml                      # provisiona oltp_db (5434) e dw_db (5433) separados
|-- .env.example                            # variaveis de conexao dos dois bancos
|-- requirements.txt
|-- pytest.ini
|-- sql/
|   |-- oltp/
|   |   |-- schema.sql                      # DDL: cliente, loja, produto, vendedor, venda, item_venda
|   |   `-- seed.sql                        # dados iniciais coerentes com o estado atual do DW
|   `-- dw/
|       |-- dw_dump.sql                     # dump do star schema original, ja restaurado no dw_db
|       `-- migration_scd2_dimensoes.sql    # adiciona colunas SCD2 em dim_loja/produto/vendedor
|-- src/
|   |-- db.py                               # conexoes (SQLAlchemy) com OLTP e DW
|   |-- scd2_engine.py                      # engine generico de SCD2 (extract/transform/load)
|   |-- entidades_scd2.py                   # configuracao de cada dimensao (cliente/loja/produto/vendedor)
|   |-- flows/
|   |   |-- etl_dim_cliente_scd2.py         # flow Prefect de referencia (escrito por extenso)
|   |   |-- _scd2_flow_factory.py           # fabrica de flows usada pelas 3 dimensoes abaixo
|   |   |-- etl_dim_loja_scd2.py
|   |   |-- etl_dim_produto_scd2.py
|   |   |-- etl_dim_vendedor_scd2.py
|   |   `-- etl_todas_dimensoes_scd2.py     # flow master (roda as 4 dimensoes)
|   `-- utils/
|       `-- scd2.py                         # logica pura de hash e deteccao de mudanca
|-- scripts/
|   `-- simulate_oltp_change.py             # simula alteracoes no OLTP (gatilho do SCD2)
`-- tests/
    `-- test_scd2_logic.py                  # testes automatizados (pytest) da deteccao de mudanca
```

## Proximos passos

Veja o arquivo [`CHECKLIST.md`](./CHECKLIST.md) com as atividades planejadas para este POC.
