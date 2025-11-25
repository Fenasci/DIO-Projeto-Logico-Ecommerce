USE ecommerce;

INSERT INTO cliente (nome, email, telefone)
VALUES
('João Silva',         'joao@teste.com',         '11999990001'), -- id 1
('Maria Souza',        'maria@teste.com',        '11999990002'), -- id 2
('Loja XPTO',          'contato@lojaxpto.com',   '1133334444'),  -- id 3
('Carlos Pereira',     'carlos@teste.com',       '11999990003'), -- id 4
('Ana Lima',           'ana@teste.com',          '11999990004'), -- id 5
('Tech Imports Ltda',  'contato@techimports.com','1144445555');  -- id 6

INSERT INTO cliente_pf (id_cliente, cpf, data_nascimento, sexo)
VALUES
(1, '12345678901', '1990-05-10', 'M'),
(2, '98765432100', '1988-03-20', 'F'),
(4, '45678912300', '1992-09-15', 'M'),
(5, '32165498700', '1995-12-01', 'F');

INSERT INTO cliente_pj (id_cliente, cnpj, razao_social, inscricao_estadual)
VALUES
(3, '11222333000199', 'Loja XPTO LTDA',      '1234567890'),
(6, '99887766000155', 'Tech Imports LTDA',   '9876543210');

INSERT INTO endereco (id_cliente, logradouro, numero, bairro, cidade, estado, cep, tipo_endereco)
VALUES
(1, 'Rua A',  '100', 'Centro',      'São Paulo',   'SP', '01000000','ENTREGA'),
(1, 'Rua A',  '100', 'Centro',      'São Paulo',   'SP', '01000000','FATURAMENTO'),
(2, 'Rua B',  '200', 'Jardins',     'São Paulo',   'SP', '01400000','ENTREGA'),
(3, 'Av. das Empresas', '500', 'Industrial','Guarulhos', 'SP', '07100000','FATURAMENTO'),
(4, 'Rua C',  '50',  'Vila Nova',   'Osasco',      'SP', '06200000','ENTREGA'),
(5, 'Rua D',  '77',  'Centro',      'Mairiporã',   'SP', '07600000','ENTREGA'),
(6, 'Av. Importadores','900','Portuário','Santos', 'SP', '11000000','FATURAMENTO');

INSERT INTO fornecedor (nome, cnpj, telefone, email)
VALUES
('Fornecedor Alpha', '55667788000111', '1130303030', 'alpha@forn.com'), -- id 1
('Fornecedor Beta',  '66778899000122', '1140404040', 'beta@forn.com'),  -- id 2
('Global Suppliers', '77889900000133', '1150505050', 'global@forn.com');-- id 3

INSERT INTO vendedor (nome, cpf, telefone, email)
VALUES
('Carlos Vendedor', '22233344455', '11911112222', 'carlos@empresa.com'),   -- id 1
('Fornecedor Alpha','11122233344', '11933334444', 'alpha@forn.com'),       -- id 2
('Mariana Vendas',  '99988877766', '11955556666', 'mariana@empresa.com');  -- id 3

INSERT INTO produto (nome, descricao, preco)
VALUES
('Notebook',          'Notebook 15 polegadas',          3500.00), -- id 1
('Mouse Gamer',       'Mouse 6 botoes',                   150.00), -- id 2
('Teclado Mecânico',  'Teclado ABNT2',                    450.00), -- id 3
('Headset Gamer',     'Headset com som surround',         300.00), -- id 4
('Monitor 24"',       'Monitor LED 24 polegadas',         900.00), -- id 5
('Cadeira Gamer',     'Cadeira ergonômica reclinável',   1200.00), -- id 6
('Webcam HD',         'Webcam 1080p para videoconferencia', 250.00), -- id 7
('Mousepad Grande',   'Mousepad estendido para setup',     80.00); -- id 8

INSERT INTO estoque (id_produto, quantidade, localizacao)
VALUES
(1, 10, 'CD-SP'),
(2, 50, 'CD-SP'),
(3, 20, 'CD-RJ'),
(4, 30, 'CD-SP'),
(5, 15, 'CD-RJ'),
(6, 8,  'CD-SP'),
(7, 40, 'CD-MG'),
(8, 100,'CD-SP');

INSERT INTO fornecedor_produto (id_fornecedor, id_produto, preco_custo, prazo_entrega_dias)
VALUES
(1, 1, 2800.00, 5),
(1, 2,   90.00, 4),
(1, 4,  220.00, 5),
(1, 5,  700.00, 6),
(2, 2,   95.00, 3),
(2, 3,  320.00, 7),
(2, 7,  180.00, 6),
(3, 5,  720.00, 4),
(3, 6,  900.00, 8),
(3, 8,   50.00, 3);

INSERT INTO pagamento (id_cliente, tipo, descricao, dados_mascara)
VALUES
(1, 'CARTAO', 'Cartão Crédito João',        '**** **** **** 1111'), -- id_pagamento 1
(1, 'PIX',    'PIX João',                   'chave_joao@banco.com'),-- id_pagamento 2
(2, 'CARTAO', 'Cartão Crédito Maria',       '**** **** **** 2222'), -- id_pagamento 3
(3, 'BOLETO', 'Boleto Loja XPTO',           NULL),                  -- id_pagamento 4
(4, 'CARTAO', 'Cartão Crédito Carlos',      '**** **** **** 3333'), -- id_pagamento 5
(5, 'PIX',    'PIX Ana',                    'chave_ana@banco.com'), -- id_pagamento 6
(6, 'TRANSFERENCIA', 'Conta Tech Imports',  'ag 0001 cc 12345-6');  -- id_pagamento 7

INSERT INTO pedido (id_cliente, id_vendedor, status, dt_pedido)
VALUES
(1, 1, 'PAGO',     '2025-11-10 10:00:00'), -- id_pedido 1
(1, 2, 'ENVIADO',  '2025-11-11 11:00:00'), -- id_pedido 2
(2, 1, 'ABERTO',   '2025-11-11 12:30:00'), -- id_pedido 3
(3, 2, 'ENTREGUE', '2025-11-09 09:15:00'), -- id_pedido 4
(4, 1, 'PAGO',     '2025-11-12 15:45:00'), -- id_pedido 5
(5, 3, 'PAGO',     '2025-11-13 16:10:00'), -- id_pedido 6
(6, 2, 'ENVIADO',  '2025-11-13 17:20:00'); -- id_pedido 7

INSERT INTO pedido_item (id_pedido, id_produto, quantidade, preco_unitario, desconto)
VALUES
-- Pedido 1 (João)
(1, 1, 1, 3500.00,   0.00),
(1, 2, 2,  150.00,  10.00),

-- Pedido 2 (João)
(2, 2, 1,  150.00,   0.00),
(2, 3, 1,  450.00,   0.00),
(2, 8, 2,   80.00,   0.00),

-- Pedido 3 (Maria)
(3, 5, 1,  900.00,  50.00),

-- Pedido 4 (Loja XPTO)
(4, 1, 1, 3400.00, 100.00),
(4, 7, 2,  250.00,  20.00),

-- Pedido 5 (Carlos)
(5, 4, 1,  300.00,   0.00),
(5, 6, 1, 1200.00, 100.00),

-- Pedido 6 (Ana)
(6, 3, 1,  450.00,   0.00),
(6, 2, 1,  150.00,   0.00),
(6, 8, 1,   80.00,   0.00),

-- Pedido 7 (Tech Imports)
(7, 5, 2,  900.00,  80.00),
(7, 7, 5,  250.00,  50.00);

INSERT INTO pedido_pagamento (id_pedido, id_pagamento, valor, dt_pagamento)
VALUES
(1, 1, 3800.00, '2025-11-10 10:05:00'),
(2, 1,  400.00, '2025-11-11 11:15:00'),
(2, 2,  380.00, '2025-11-11 11:16:00'),
(4, 4, 3400.00, '2025-11-09 09:20:00'),
(5, 5, 1400.00, '2025-11-12 16:00:00'),
(6, 6,  680.00, '2025-11-13 16:20:00'),
(7, 7, 2500.00, '2025-11-13 17:30:00');

INSERT INTO entrega (id_pedido, status_entrega, codigo_rastreio, dt_envio, dt_entrega)
VALUES
(1, 'EM_TRANSPORTE', 'BR123456789BR', '2025-11-10 18:00:00', NULL),
(2, 'EM_TRANSPORTE', 'BR987654321BR', '2025-11-11 19:30:00', NULL),
(4, 'ENTREGUE',      'BR111222333BR', '2025-11-09 14:00:00', '2025-11-10 09:00:00'),
(5, 'PENDENTE',      'BR444555666BR', NULL, NULL),
(7, 'EM_TRANSPORTE', 'BR777888999BR', '2025-11-13 20:00:00', NULL);
