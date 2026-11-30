BEGIN;

INSERT INTO cliente (id_cliente, nome, email, rua, numero, cidade, estado, cep)
SELECT n,
       (ARRAY['Ana', 'Bruno', 'Camila', 'Diego', 'Elisa'])[(n - 1) % 5 + 1]
           || ' ' || (ARRAY['Silva', 'Santos', 'Costa', 'Lima'])[(n - 1) % 4 + 1]
           || ' ' || n,
       'cliente' || n || '@example.com',
       (ARRAY['Rua das Flores', 'Rua das Palmeiras', 'Rua do Comércio'])[(n - 1) % 3 + 1],
       (10 + n)::text,
       'Franca', 'SP', '14400000'
FROM generate_series(1, 500) AS g(n);

INSERT INTO telefone_cliente (telefone, id_cliente)
SELECT '(16) 90000-' || LPAD(n::text, 4, '0'), (n - 1) % 500 + 1
FROM generate_series(1, 600) AS g(n);

INSERT INTO fornecedor (razao_social, email)
SELECT 'Distribuidora Eletrônica ' || n, 'fornecedor' || n || '@example.com'
FROM generate_series(1, 500) AS g(n)
ORDER BY n;

INSERT INTO produto (id_produto, nome, preco_atual, quantidade_estoque, id_fornecedor)
SELECT n,
       (ARRAY['Fone', 'Teclado', 'Mouse', 'Webcam', 'Cabo USB'])[(n - 1) % 5 + 1]
           || ' - Modelo ' || n,
       29.90 + (n % 80) * 5,
       n % 60,
       (n - 1) % 450 + 1
FROM generate_series(1, 500) AS g(n);

INSERT INTO pedido (id_pedido, data_pedido, id_cliente)
SELECT n, DATE '2026-09-01' + ((n - 1) % 60), (n - 1) % 450 + 1
FROM generate_series(1, 550) AS g(n);

INSERT INTO item_pedido (quantidade, preco_unitario, id_pedido, id_produto)
SELECT 1 + (p.id_pedido + i.posicao) % 3,
       pr.preco_atual,
       p.id_pedido,
       pr.id_produto
FROM pedido p
CROSS JOIN (VALUES (0), (1)) AS i(posicao)
JOIN produto pr
  ON pr.id_produto = (p.id_pedido - 1 + i.posicao * 137) % 500 + 1;

INSERT INTO pagamento (data_confirmacao, forma_pagamento, id_pedido)
SELECT data_pedido + 1,
       (ARRAY['Pix', 'Cartão', 'Boleto'])[(id_pedido - 1) % 3 + 1],
       id_pedido
FROM pedido
WHERE id_pedido <= 500;

-- Os próximos IDs automáticos começam depois dos IDs inseridos acima.
ALTER TABLE cliente ALTER COLUMN id_cliente RESTART WITH 501;
ALTER TABLE produto ALTER COLUMN id_produto RESTART WITH 501;
ALTER TABLE pedido ALTER COLUMN id_pedido RESTART WITH 551;

COMMIT;

SELECT 'cliente' AS tabela, COUNT(*) AS total FROM cliente
UNION ALL SELECT 'telefone_cliente', COUNT(*) FROM telefone_cliente
UNION ALL SELECT 'fornecedor', COUNT(*) FROM fornecedor
UNION ALL SELECT 'produto', COUNT(*) FROM produto
UNION ALL SELECT 'pedido', COUNT(*) FROM pedido
UNION ALL SELECT 'item_pedido', COUNT(*) FROM item_pedido
UNION ALL SELECT 'pagamento', COUNT(*) FROM pagamento
ORDER BY tabela;

