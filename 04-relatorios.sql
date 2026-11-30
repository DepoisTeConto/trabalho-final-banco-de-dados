-- 1. Quais pedidos foram feitos em setembro de 2026 e por quais clientes?
SELECT p.id_pedido, c.nome AS cliente, p.data_pedido
FROM pedido p
JOIN cliente c ON c.id_cliente = p.id_cliente
WHERE p.data_pedido >= '2026-09-01' AND p.data_pedido < '2026-10-01'
ORDER BY p.data_pedido, p.id_pedido;

-- 2. Quais produtos foram comprados no pedido 25?
SELECT pr.nome AS produto, i.quantidade, i.preco_unitario,
       i.quantidade * i.preco_unitario AS subtotal
FROM item_pedido i
JOIN produto pr ON pr.id_produto = i.id_produto
WHERE i.id_pedido = 25
ORDER BY pr.nome, i.id_item;

-- 3. Qual é o total de cada pedido do cliente 1?
SELECT p.id_pedido, p.data_pedido,
       SUM(i.quantidade * i.preco_unitario) AS total_pedido
FROM pedido p
JOIN item_pedido i ON i.id_pedido = p.id_pedido
WHERE p.id_cliente = 1
GROUP BY p.id_pedido, p.data_pedido
ORDER BY p.data_pedido, p.id_pedido;

-- 4. Quais pedidos estão aguardando pagamento e de quem são?
SELECT p.id_pedido, c.nome AS cliente, p.data_pedido
FROM pedido p
JOIN cliente c ON c.id_cliente = p.id_cliente
LEFT JOIN pagamento pg ON pg.id_pedido = p.id_pedido
WHERE pg.id_pagamento IS NULL
ORDER BY p.data_pedido, p.id_pedido;

-- 5. Quais pedidos tiveram pagamento confirmado por Pix?
SELECT p.id_pedido, c.nome AS cliente, pg.data_confirmacao
FROM pagamento pg
JOIN pedido p ON p.id_pedido = pg.id_pedido
JOIN cliente c ON c.id_cliente = p.id_cliente
WHERE pg.forma_pagamento = 'Pix'
ORDER BY pg.data_confirmacao DESC, p.id_pedido;

-- 6. Quais foram os 10 produtos mais vendidos em pedidos com pagamento confirmado a partir de setembro de 2026?
SELECT pr.id_produto, pr.nome, SUM(i.quantidade) AS unidades_vendidas
FROM produto pr
JOIN item_pedido i ON i.id_produto = pr.id_produto
JOIN pagamento pg ON pg.id_pedido = i.id_pedido
WHERE pg.data_confirmacao >= '2026-09-01'
GROUP BY pr.id_produto, pr.nome
ORDER BY unidades_vendidas DESC, pr.id_produto
LIMIT 10;

-- 7. Quais produtos têm estoque de até 5 unidades e já saíram em pedidos pagos?
SELECT DISTINCT pr.id_produto, pr.nome, pr.quantidade_estoque
FROM produto pr
JOIN item_pedido i ON i.id_produto = pr.id_produto
JOIN pagamento pg ON pg.id_pedido = i.id_pedido
WHERE pr.quantidade_estoque <= 5
ORDER BY pr.quantidade_estoque, pr.nome, pr.id_produto;

-- 8. Quais são os telefones dos clientes com pedidos aguardando pagamento?
SELECT DISTINCT c.id_cliente, c.nome, t.telefone
FROM cliente c
JOIN telefone_cliente t ON t.id_cliente = c.id_cliente
JOIN pedido p ON p.id_cliente = c.id_cliente
LEFT JOIN pagamento pg ON pg.id_pedido = p.id_pedido
WHERE pg.id_pagamento IS NULL
ORDER BY c.nome, c.id_cliente, t.telefone;

-- 9. Quais clientes cadastrados ainda não fizeram pedidos?
SELECT c.id_cliente, c.nome, c.email
FROM cliente c
LEFT JOIN pedido p ON p.id_cliente = c.id_cliente
WHERE p.id_pedido IS NULL
ORDER BY c.nome, c.id_cliente;

-- 10. Quanto a loja recebeu por forma de pagamento em setembro de 2026?
SELECT pg.forma_pagamento,
       SUM(i.quantidade * i.preco_unitario) AS total_recebido
FROM pagamento pg
JOIN item_pedido i ON i.id_pedido = pg.id_pedido
WHERE pg.data_confirmacao >= '2026-09-01'
  AND pg.data_confirmacao < '2026-10-01'
GROUP BY pg.forma_pagamento
ORDER BY total_recebido DESC, pg.forma_pagamento;

![Consultas SQL 1 a 4](relatorios-01-a-04.png)

![Consultas SQL 5 a 8](relatorios-05-a-08.png)

![Consultas SQL 9 e 10](relatorios-09-a-10.png)
