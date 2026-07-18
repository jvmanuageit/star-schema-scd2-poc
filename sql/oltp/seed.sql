-- Seed inicial do OLTP: representa o estado ATUAL do ERP fonte.
-- Os clientes/ids abaixo foram alinhados de proposito com o estado vigente
-- (status_ativo = true) que ja existe hoje na dim_cliente do DW - ou seja,
-- a primeira execucao do pipeline SCD2 nao deve gerar nenhuma alteracao
-- (cenario "sem alteracao" do checklist). Alteracoes simuladas depois disso
-- (via script de simulacao) e que vao disparar novas versoes no DW.

INSERT INTO cliente (id_cliente, nome, email, telefone, endereco, data_cadastro, status_ativo) VALUES
    (1,  'Maria da Silva',    'mariazinha123@gmail.com', '11911111111',  'Rua das Flores',        '2021-01-01', true),
    (2,  'João Santos',       'JOAO123@gmail.com',       '11922222222',  'Avenida Paulista',      '2020-05-12', true),
    (3,  'Ana Oliveira',      'ola123@gmail.com',        '11933333333',  'Rua das Palmeiras',     '2019-07-21', true),
    (4,  'Pedro Costa',       'pedro123@gmail.com',      '11944444444',  'Avenida Brasil',        '2018-09-30', true),
    (5,  'Juliana Souza',     'juliana@gmail.com',       '11955555555',  'Rua dos Pássaros',      '2021-01-11', true),
    (6,  'Carlos Rodrigues',  'carlos@gmail.com',        '11966666666',  'Rua das Orquídeas',     '2020-06-19', true),
    (7,  'Marcia Almeida',    'marcia@gmail.com',        '11977777777',  'Avenida Rebouças',      '2019-08-02', true),
    (8,  'Luiza Fernandes',   'luiza@gmail.com',         '11988888888',  'Rua dos Jardins',       '2018-10-15', true),
    (9,  'Bruno Perez',       'bruno@gmail.com',         '11999999999',  'Avenida Nove de Julho', '2021-01-23', true),
    (10, 'Beatriz Garcia',    'beatriz@gmail.com',       '119111111110', 'Rua das Rosas',         '2020-07-11', true),
    (11, 'Antonio Smith',     'antonio@gmail.com',       '11912222222',  'Avenida das Américas',  '2019-09-04', true),
    (12, 'Sofia Williams',    'sofia@gmail.com',         '11913333333',  'Rua dos Coqueiros',     '2018-11-08', true),
    (13, 'Gabriel Jones',     'gabriel@gmail.com',       '11914444444',  'Avenida Europa',        '2021-01-30', true),
    (14, 'Juliana Brown',     'juliana@gmail.com',       '11915555555',  'Rua das Aves',          '2020-08-20', true),
    (15, 'Lucas Taylor',      'lucas@gmail.com',         '11916666666',  'Avenida Pacaembu',      '2019-10-10', true),
    (16, 'Ana Davis',         'ana@gmail.com',           '11917777777',  'Rua dos Bicicletas',    '2018-12-01', true),
    (17, 'Ricardo Rodriguez', 'ricardo@gmail.com',       '11918888888',  'Avenida Ibirapuera',    '2021-02-07', true),
    (18, 'Beatriz Martin',    'beatriz@gmail.com',       '11919999999',  'Rua dos Passarinhos',   '2020-09-15', true),
    (19, 'Gabriel Anderson',  'gabriel@gmail.com',       '11921111110',  'Avenida Interlagos',    '2019-11-03', true),
    (20, 'Maria Thompson',    'maria@gmail.com',         '11922222221',  'Rua das Abelhas',       '2018-12-25', true);

INSERT INTO loja (id_loja, numero_filial, categoria, endereco, cidade, estado) VALUES
    (1, 216, 'mega',  'Avenida Rebouças', 'São Paulo', 'SP'),
    (2, 214, 'hiper', 'Avenida Paulista', 'São Paulo', 'SP');

INSERT INTO produto (id_produto, nome, categoria, preco) VALUES
    (1,  'Computador',            'Informática',            2300),
    (2,  'Impressora',            'Informática',             400),
    (3,  'Mouse',                 'Informática',              50),
    (4,  'Celular',               'Eletrônicos',            1200),
    (5,  'Tablet',                'Eletrônicos',             800),
    (6,  'Smart',                 'Eletrônicos',            2200),
    (7,  'TV',                    'Moveis',                  350),
    (8,  'Cadeira de escritório', 'Moveis',                  450),
    (9,  'Mesa de escritório',    'Moveis',                  600),
    (10, 'Armario',               'Eletrodomésticos',        800),
    (11, 'Fogão',                 'Eletrodomésticos',       1200),
    (12, 'Geladeira',             'Eletrodomésticos',        400),
    (13, 'Microondas',            'Eletrodomésticos',        250),
    (14, 'Aspirador de pó',       'Eletrodomésticos',        100),
    (15, 'Batedeira',             'Eletrodomésticos',         80),
    (16, 'Ferro de passar',       'Utensílios',               20),
    (17, 'Faca',                  'Utensílios',               10),
    (18, 'Colher',                'Utensílios',               15),
    (19, 'Garfo',                 'Utensílios',                5),
    (20, 'Prato',                 'Utensílios',                8),
    (21, 'Xícara',                'Utensílios',               30),
    (22, 'Livro',                 'Livros',                    2),
    (23, 'Caneta',                'Material de escritório',    1),
    (24, 'Lápis',                 'Material de escritório',    1),
    (25, 'Borracha',              'Material de escritório',    5),
    (26, 'Caderno',               'Material de escritório',   15),
    (27, 'Agenda',                'Material de escritório',   30),
    (28, 'Mochila',               'Acessórios',                20),
    (29, 'Carteira',              'Acessórios',                 5),
    (30, 'Chaveiro',              'Decoração',                 10);

INSERT INTO vendedor (id_vendedor, nome, cargo, departamento, data_admissao, endereco, tem_filhos, turno) VALUES
    (1,  'Maria da Silva',    'vendedor', 'vendas', '2021-01-01', 'Rua das Flores',       true,  'Manhã'),
    (2,  'João Santos',       'vendedor', 'vendas', '2020-05-12', 'Avenida Paulista',     false, 'Tarde'),
    (3,  'Ana Oliveira',      'vendedor', 'vendas', '2019-07-21', 'Rua das Palmeiras',    false, 'Manhã'),
    (4,  'Pedro Costa',       'vendedor', 'vendas', '2018-09-30', 'Avenida Brasil',       false, 'Tarde'),
    (5,  'Juliana Souza',     'vendedor', 'vendas', '2021-01-11', 'Rua dos Pássaros',     true,  'Manhã'),
    (6,  'Carlos Rodrigues',  'vendedor', 'vendas', '2020-06-19', 'Rua das Orquídeas',    false, 'Tarde'),
    (7,  'Marcia Almeida',    'vendedor', 'vendas', '2019-08-02', 'Avenida Rebouças',     false, 'Manhã'),
    (8,  'Luiza Fernandes',   'vendedor', 'vendas', '2018-10-15', 'Rua dos Jardins',      false, 'Manhã'),
    (9,  'Bruno Perez',       'gerente',  'vendas', '2021-01-23', 'Avenida Nove de Julho', false, 'Manhã'),
    (10, 'Beatriz Garcia',    'gerente',  'vendas', '2020-07-11', 'Rua das Rosas',        false, 'Tarde'),
    (11, 'Antonio Smith',     'gerente',  'vendas', '2019-09-04', 'Avenida das Américas', true,  'Tarde'),
    (12, 'Sofia Williams',    'vendedor', 'vendas', '2018-11-08', 'Rua dos Coqueiros',    true,  'Manhã'),
    (13, 'Gabriel Jones',     'vendedor', 'vendas', '2021-01-30', 'Avenida Europa',       false, 'Tarde'),
    (14, 'Juliana Brown',     'vendedor', 'vendas', '2020-08-20', 'Rua das Aves',         false, 'Manhã'),
    (15, 'Lucas Taylor',      'vendedor', 'vendas', '2019-10-10', 'Avenida Pacaembu',     false, 'Tarde'),
    (16, 'Ana Davis',         'vendedor', 'vendas', '2018-12-01', 'Rua dos Bicicletas',   false, 'Tarde'),
    (17, 'Ricardo Rodriguez', 'vendedor', 'vendas', '2021-02-07', 'Avenida Ibirapuera',   true,  'Tarde'),
    (18, 'Beatriz Martin',    'vendedor', 'vendas', '2020-09-15', 'Rua dos Passarinhos',  false, 'Tarde'),
    (19, 'Gabriel Anderson',  'vendedor', 'vendas', '2019-11-03', 'Avenida Interlagos',   false, 'Tarde'),
    (20, 'Maria Thompson',    'vendedor', 'vendas', '2018-12-25', 'Rua das Abelhas',      true,  'Manhã');

-- Reinicia as sequences para continuar apos os IDs inseridos explicitamente.
SELECT setval('cliente_id_cliente_seq', (SELECT max(id_cliente) FROM cliente));
SELECT setval('loja_id_loja_seq', (SELECT max(id_loja) FROM loja));
SELECT setval('produto_id_produto_seq', (SELECT max(id_produto) FROM produto));
SELECT setval('vendedor_id_vendedor_seq', (SELECT max(id_vendedor) FROM vendedor));

-- Algumas vendas recentes de exemplo, para exercitar o modelo venda/item_venda
-- (o pipeline Prefect desta POC foca inicialmente em dim_cliente; a extensao
-- para fato_vendas via venda/item_venda fica registrada no checklist).
INSERT INTO venda (id_venda, id_cliente, id_loja, id_vendedor, data_venda) VALUES
    (1, 5,  1, 5,  CURRENT_DATE - INTERVAL '9 days'),
    (2, 12, 1, 20, CURRENT_DATE - INTERVAL '8 days'),
    (3, 9,  2, 1,  CURRENT_DATE - INTERVAL '7 days'),
    (4, 17, 2, 15, CURRENT_DATE - INTERVAL '6 days'),
    (5, 3,  1, 3,  CURRENT_DATE - INTERVAL '5 days'),
    (6, 20, 1, 11, CURRENT_DATE - INTERVAL '4 days'),
    (7, 8,  2, 8,  CURRENT_DATE - INTERVAL '3 days'),
    (8, 14, 1, 18, CURRENT_DATE - INTERVAL '2 days'),
    (9, 6,  2, 6,  CURRENT_DATE - INTERVAL '1 day'),
    (10, 19, 1, 19, CURRENT_DATE);

INSERT INTO item_venda (id_venda, id_produto, quantidade, valor_unitario) VALUES
    (1, 16, 2, 20),
    (1, 21, 1, 30),
    (2, 6,  1, 2200),
    (3, 17, 3, 10),
    (4, 3,  1, 50),
    (5, 1,  1, 2300),
    (6, 26, 4, 15),
    (7, 18, 2, 15),
    (8, 26, 1, 15),
    (9, 4,  1, 1200),
    (10, 30, 5, 10);

SELECT setval('venda_id_venda_seq', (SELECT max(id_venda) FROM venda));
