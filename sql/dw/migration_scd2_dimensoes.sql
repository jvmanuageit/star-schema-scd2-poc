-- Estende o padrao SCD Type 2 (ja usado em dim_cliente) para dim_loja,
-- dim_produto e dim_vendedor. Cada dimensao passa a ter:
--   id_*_erp     -> chave natural do OLTP
--   data_inicio  -> inicio de vigencia da versao
--   data_fim     -> fim de vigencia (null = vigente)
--   status_ativo -> true = versao vigente
--
-- Os registros ja existentes foram carregados originalmente em 2026-07-03
-- (mesma data da primeira carga da dim_cliente), por isso usamos essa data
-- como data_inicio da "versao 1" de cada linha ja existente.

ALTER TABLE dim_loja
    ADD COLUMN IF NOT EXISTS id_loja_erp  INTEGER,
    ADD COLUMN IF NOT EXISTS data_inicio  DATE,
    ADD COLUMN IF NOT EXISTS data_fim     DATE,
    ADD COLUMN IF NOT EXISTS status_ativo BOOLEAN DEFAULT true;

UPDATE dim_loja
SET id_loja_erp = chave_loja,
    data_inicio = '2026-07-03',
    status_ativo = true
WHERE id_loja_erp IS NULL;

ALTER TABLE dim_produto
    ADD COLUMN IF NOT EXISTS id_produto_erp INTEGER,
    ADD COLUMN IF NOT EXISTS data_inicio    DATE,
    ADD COLUMN IF NOT EXISTS data_fim       DATE,
    ADD COLUMN IF NOT EXISTS status_ativo   BOOLEAN DEFAULT true;

UPDATE dim_produto
SET id_produto_erp = chave_produto,
    data_inicio = '2026-07-03',
    status_ativo = true
WHERE id_produto_erp IS NULL;

ALTER TABLE dim_vendedor
    ADD COLUMN IF NOT EXISTS id_vendedor_erp INTEGER,
    ADD COLUMN IF NOT EXISTS data_inicio     DATE,
    ADD COLUMN IF NOT EXISTS data_fim        DATE,
    ADD COLUMN IF NOT EXISTS status_ativo    BOOLEAN DEFAULT true;

UPDATE dim_vendedor
SET id_vendedor_erp = chave_vendedor,
    data_inicio = '2026-07-03',
    status_ativo = true
WHERE id_vendedor_erp IS NULL;
