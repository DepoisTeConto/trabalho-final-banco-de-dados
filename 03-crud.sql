INSERT INTO cliente (nome, email, rua, numero, cidade, estado, cep)
VALUES ('Marina Teste', 'crud.morelli@example.com', 'Rua das Flores',
        '120', 'Franca', 'SP', '14400000')
RETURNING id_cliente, nome, email, numero;

SELECT id_cliente, nome, email, numero
FROM cliente
WHERE email = 'crud.morelli@example.com';

UPDATE cliente
SET numero = '125'
WHERE email = 'crud.morelli@example.com'
RETURNING id_cliente, nome, email, numero;

DELETE FROM cliente
WHERE email = 'crud.morelli@example.com'
RETURNING id_cliente, nome, email, numero;
