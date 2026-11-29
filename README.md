# Morelli Eletrônicos - Banco de Dados

## 1. Cenário

A Morelli Eletrônicos é uma loja online fictícia de Franca (SP) que vende fones, teclados, mouses e outros acessórios. A equipe usa planilhas separadas para controlar clientes, pedidos, estoque e pagamentos. Isso dificulta saber quais pedidos já foram pagos, quais produtos foram vendidos e quanto foi cobrado em cada compra. O banco vai reunir esses dados para facilitar o controle das vendas.

### Entidades e atributos

| Entidade | Atributos |
|---|---|
| Cliente | ID do cliente, nome, e-mail, endereço e telefones |
| Pedido | ID do pedido, data e total |
| Produto | ID do produto, nome, preço atual e quantidade em estoque |
| Item do Pedido | ID do item, quantidade e preço unitário cobrado na compra |
| Pagamento | ID do pagamento, data de confirmação e forma de pagamento |

### Tipos de atributos

- **Simples.** Nome do cliente.
- **Composto.** O endereço é formado por rua, número, cidade, estado e CEP.
- **Multivalorado.** Um cliente pode ter mais de um telefone.
- **Derivado.** O total do pedido é calculado multiplicando a quantidade pelo preço unitário de cada item e somando os resultados.
- **Chave primária.** Cada entidade tem um ID que identifica seu registro.

### Relacionamentos

- **1:1 — Pedido e Pagamento.** Um pedido pode ter zero ou um pagamento confirmado. Cada pagamento pertence a um único pedido.
- **1:N — Cliente e Pedido.** Um cliente pode ter zero ou vários pedidos. Cada pedido pertence a um único cliente.
- **N:N — Pedido e Produto.** Um pedido tem um ou mais produtos. Um produto pode aparecer em zero ou vários pedidos. O Item do Pedido liga um pedido a um produto e guarda a quantidade e o preço cobrado.

## 2. Modelagem Conceitual

![DER da Morelli Eletrônicos em notação Chen](der-morelli-chen.png)

Os números 1 e N indicam a cardinalidade máxima. A linha dupla indica participação obrigatória. Os identificadores estão sublinhados. A elipse dupla indica que o cliente pode ter vários telefones. A elipse tracejada indica que o total é calculado. Item do Pedido é a entidade associativa que liga Pedido e Produto.

## 3. Modelagem Lógica

![Modelo lógico relacional da Morelli Eletrônicos](modelo-logico-morelli.png)

PK é a chave primária. FK é a chave estrangeira. No diagrama, as setas vão da FK até a PK referenciada.

| Tabela | Campos |
|---|---|
| cliente | id_cliente INT (PK), nome VARCHAR(100), email VARCHAR(120), rua VARCHAR(120), numero VARCHAR(10), cidade VARCHAR(80), estado CHAR(2), cep CHAR(8) |
| telefone_cliente | id_telefone INT (PK), telefone VARCHAR(20), id_cliente INT (FK → cliente.id_cliente) |
| pedido | id_pedido INT (PK), data_pedido DATE, id_cliente INT (FK → cliente.id_cliente) |
| produto | id_produto INT (PK), nome VARCHAR(100), preco_atual DECIMAL(10,2), quantidade_estoque INT |
| item_pedido | id_item INT (PK), quantidade INT, preco_unitario DECIMAL(10,2), id_pedido INT (FK → pedido.id_pedido), id_produto INT (FK → produto.id_produto) |
| pagamento | id_pagamento INT (PK), data_confirmacao DATE, forma_pagamento VARCHAR(20), id_pedido INT (FK → pedido.id_pedido, UNIQUE) |

O endereço foi dividido em colunas. Os telefones ficaram em uma tabela própria porque um cliente pode ter vários números.

A tabela `item_pedido` liga pedidos e produtos e guarda o preço cobrado na compra. O total do pedido é calculado somando a quantidade vezes o preço unitário de cada item.

Em `pagamento`, a regra `UNIQUE` impede que o mesmo pedido tenha dois pagamentos registrados. Um pedido que aguarda pagamento ainda não tem registro nessa tabela.

## 4. Modelagem Física

As seis tabelas foram criadas no Supabase com chaves primárias, chaves estrangeiras e restrições.

Cada pedido deve ter pelo menos um item. Na carga, os pedidos e seus itens são gravados na mesma transação. O SQL de criação permite salvar pedidos sem itens.

[Script de criação](01-criacao.sql)

![Execução do SQL no Supabase](supabase-criacao.png)

![Estrutura das tabelas no Supabase](supabase-estrutura.jpg)

## 5. Dados

Foram inseridos 500 clientes, 600 telefones, 500 produtos, 550 pedidos, 1.100 itens e 500 pagamentos. Cada pedido tem dois itens e 50 pedidos aguardam pagamento.

[Script de inserção e conferência dos dados](02-dados.sql)

## 6. CRUD

No Supabase, cadastrei a cliente Marina Teste, consultei o cadastro, alterei o número do endereço de 120 para 125 e excluí o registro de teste.

[Script do CRUD](03-crud.sql)

![INSERT — cadastro da cliente](crud-insert.png)

![SELECT — consulta do cadastro](crud-select.png)

![UPDATE — alteração do número do endereço](crud-update.png)

![DELETE — exclusão do cadastro de teste](crud-delete.png)

## 7. Relatórios

As 10 consultas mostram informações sobre pedidos, clientes, produtos, estoque e pagamentos.

[Script com as 10 consultas](04-relatorios.sql)
