-- Schema do banco transacional (OLTP) simulado - representa o sistema de origem (ERP).
-- Modelo normalizado (3FN), sem historico - cada tabela guarda apenas o estado atual.
-- O historico de mudancas (SCD Type 2) e responsabilidade exclusiva do Data Warehouse,
-- construido pelo pipeline de ETL/Prefect a partir dos dados aqui presentes.

CREATE TABLE IF NOT EXISTS cliente (
    id_cliente     SERIAL PRIMARY KEY,
    nome           VARCHAR(120) NOT NULL,
    email          VARCHAR(120) NOT NULL,
    telefone       VARCHAR(20),
    endereco       VARCHAR(200),
    data_cadastro  DATE NOT NULL DEFAULT CURRENT_DATE,
    status_ativo   BOOLEAN NOT NULL DEFAULT TRUE,
    atualizado_em  TIMESTAMP NOT NULL DEFAULT now()
);
COMMENT ON TABLE cliente IS 'Fonte de origem para dim_cliente (SCD Type 2) no DW. id_cliente corresponde a id_cliente_erp.';

CREATE TABLE IF NOT EXISTS loja (
    id_loja        SERIAL PRIMARY KEY,
    numero_filial  INTEGER NOT NULL UNIQUE,
    categoria      VARCHAR(50),
    endereco       VARCHAR(200),
    cidade         VARCHAR(100),
    estado         CHAR(2),
    atualizado_em  TIMESTAMP NOT NULL DEFAULT now()
);
COMMENT ON TABLE loja IS 'Fonte de origem para dim_loja no DW.';

CREATE TABLE IF NOT EXISTS produto (
    id_produto     SERIAL PRIMARY KEY,
    nome           VARCHAR(120) NOT NULL,
    categoria      VARCHAR(80),
    preco          NUMERIC(10,2) NOT NULL,
    atualizado_em  TIMESTAMP NOT NULL DEFAULT now()
);
COMMENT ON TABLE produto IS 'Fonte de origem para dim_produto no DW.';

CREATE TABLE IF NOT EXISTS vendedor (
    id_vendedor    SERIAL PRIMARY KEY,
    nome           VARCHAR(120) NOT NULL,
    cargo          VARCHAR(50),
    departamento   VARCHAR(50),
    data_admissao  DATE,
    endereco       VARCHAR(200),
    tem_filhos     BOOLEAN DEFAULT FALSE,
    turno          VARCHAR(20),
    atualizado_em  TIMESTAMP NOT NULL DEFAULT now()
);
COMMENT ON TABLE vendedor IS 'Fonte de origem para dim_vendedor no DW.';

CREATE TABLE IF NOT EXISTS venda (
    id_venda       SERIAL PRIMARY KEY,
    id_cliente     INTEGER NOT NULL REFERENCES cliente(id_cliente),
    id_loja        INTEGER NOT NULL REFERENCES loja(id_loja),
    id_vendedor    INTEGER NOT NULL REFERENCES vendedor(id_vendedor),
    data_venda     DATE NOT NULL DEFAULT CURRENT_DATE,
    criado_em      TIMESTAMP NOT NULL DEFAULT now()
);
COMMENT ON TABLE venda IS 'Cabecalho da venda (pedido). Junto com item_venda, origina a fato_vendas no DW.';

CREATE TABLE IF NOT EXISTS item_venda (
    id_item         SERIAL PRIMARY KEY,
    id_venda        INTEGER NOT NULL REFERENCES venda(id_venda) ON DELETE CASCADE,
    id_produto      INTEGER NOT NULL REFERENCES produto(id_produto),
    quantidade      INTEGER NOT NULL CHECK (quantidade > 0),
    valor_unitario  NUMERIC(10,2) NOT NULL,
    valor_total     NUMERIC(10,2) GENERATED ALWAYS AS (quantidade * valor_unitario) STORED
);
COMMENT ON TABLE item_venda IS 'Linhas de produto de cada venda. Grao equivalente a uma linha da fato_vendas.';

CREATE INDEX IF NOT EXISTS idx_venda_id_cliente ON venda(id_cliente);
CREATE INDEX IF NOT EXISTS idx_venda_data_venda ON venda(data_venda);
CREATE INDEX IF NOT EXISTS idx_item_venda_id_venda ON item_venda(id_venda);
CREATE INDEX IF NOT EXISTS idx_item_venda_id_produto ON item_venda(id_produto);

-- Mantem "atualizado_em" em dia a cada UPDATE, simulando o rastro de auditoria
-- que um ERP real ofereceria para suportar extracao incremental (CDC-like).
CREATE OR REPLACE FUNCTION fn_set_atualizado_em() RETURNS TRIGGER AS $$
BEGIN
    NEW.atualizado_em = now();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_cliente_atualizado_em
    BEFORE UPDATE ON cliente
    FOR EACH ROW EXECUTE FUNCTION fn_set_atualizado_em();

CREATE TRIGGER trg_loja_atualizado_em
    BEFORE UPDATE ON loja
    FOR EACH ROW EXECUTE FUNCTION fn_set_atualizado_em();

CREATE TRIGGER trg_produto_atualizado_em
    BEFORE UPDATE ON produto
    FOR EACH ROW EXECUTE FUNCTION fn_set_atualizado_em();

CREATE TRIGGER trg_vendedor_atualizado_em
    BEFORE UPDATE ON vendedor
    FOR EACH ROW EXECUTE FUNCTION fn_set_atualizado_em();
