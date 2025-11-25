
USE ecommerce;

SELECT
    id_cliente,
    nome,
    email,
    dt_cadastro
FROM cliente;

SELECT
    p.id_pedido,
    c.nome AS nome_cliente,
    p.status,
    p.dt_pedido
FROM pedido p
JOIN cliente c ON c.id_cliente = p.id_cliente
WHERE p.status IN ('ENVIADO', 'PAGO')
ORDER BY p.dt_pedido;

SELECT
    pi.id_pedido,
    pi.id_produto,
    pi.quantidade,
    pi.preco_unitario,
    pi.desconto,
    (pi.quantidade * pi.preco_unitario - pi.desconto) AS valor_total_item
FROM pedido_item pi
ORDER BY pi.id_pedido, pi.id_produto;

SELECT
    p.id_pedido,
    c.nome AS cliente,
    SUM(pi.quantidade * pi.preco_unitario - pi.desconto) AS valor_total_pedido
FROM pedido p
JOIN cliente c    ON c.id_cliente = p.id_cliente
JOIN pedido_item pi ON pi.id_pedido = p.id_pedido
GROUP BY p.id_pedido, c.nome
ORDER BY valor_total_pedido DESC;

SELECT
    c.id_cliente,
    c.nome,
    COUNT(p.id_pedido) AS qtde_pedidos
FROM cliente c
LEFT JOIN pedido p ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
ORDER BY qtde_pedidos DESC, c.nome;

SELECT
    c.id_cliente,
    c.nome,
    COUNT(p.id_pedido) AS qtde_pedidos
FROM cliente c
JOIN pedido p ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente, c.nome
HAVING COUNT(p.id_pedido) > 1
ORDER BY qtde_pedidos DESC;

SELECT
    v.id_vendedor,
    v.nome,
    f.id_fornecedor
FROM vendedor v
JOIN fornecedor f
    ON f.nome = v.nome;

SELECT
    p.id_produto,
    p.nome AS produto,
    f.nome AS fornecedor,
    fp.preco_custo,
    fp.prazo_entrega_dias,
    e.quantidade AS qtd_estoque,
    e.localizacao
FROM produto p
LEFT JOIN fornecedor_produto fp ON fp.id_produto = p.id_produto
LEFT JOIN fornecedor f         ON f.id_fornecedor = fp.id_fornecedor
LEFT JOIN estoque e            ON e.id_produto = p.id_produto
ORDER BY p.nome, fornecedor;

SELECT
    f.nome AS fornecedor,
    p.nome AS produto
FROM fornecedor f
JOIN fornecedor_produto fp ON fp.id_fornecedor = f.id_fornecedor
JOIN produto p             ON p.id_produto = fp.id_produto
ORDER BY f.nome, p.nome;

SELECT
    p.id_pedido,
    c.nome AS cliente,
    e.status_entrega,
    e.codigo_rastreio,
    e.dt_envio,
    e.dt_entrega
FROM pedido p
JOIN cliente c ON c.id_cliente = p.id_cliente
LEFT JOIN entrega e ON e.id_pedido = p.id_pedido
ORDER BY p.id_pedido;

SELECT
    c.id_cliente,
    c.nome,
    pg.id_pagamento,
    pg.tipo,
    pg.descricao,
    pg.dados_mascara
FROM cliente c
LEFT JOIN pagamento pg ON pg.id_cliente = c.id_cliente
ORDER BY c.nome, pg.tipo;

SELECT
    c.id_cliente,
    c.nome,
    SUM(pp.valor) AS total_pago
FROM cliente c
JOIN pedido p          ON p.id_cliente = c.id_cliente
JOIN pedido_pagamento pp ON pp.id_pedido = p.id_pedido
GROUP BY c.id_cliente, c.nome
ORDER BY total_pago DESC;

SELECT
    p.id_produto,
    p.nome,
    SUM(pi.quantidade) AS quantidade_vendida
FROM produto p
JOIN pedido_item pi ON pi.id_produto = p.id_produto
GROUP BY p.id_produto, p.nome
HAVING SUM(pi.quantidade) > 0
ORDER BY quantidade_vendida DESC
LIMIT 3;

SELECT
    p.id_pedido,
    c.nome AS cliente,
    p.dt_pedido,
    p.status
FROM pedido p
JOIN cliente c ON c.id_cliente = p.id_cliente
WHERE p.dt_pedido > '2025-11-11'
ORDER BY p.dt_pedido;
