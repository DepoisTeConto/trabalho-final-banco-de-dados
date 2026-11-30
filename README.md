# Morelli Eletrônicos - Banco de Dados

## 1. Cenário

A Morelli Eletrônicos é uma loja online fictícia de Franca (SP) que vende fones, teclados, mouses e outros acessórios. A equipe usa planilhas separadas para controlar clientes, pedidos, estoque e pagamentos. Isso dificulta saber quais pedidos já foram pagos, quais produtos foram vendidos e quanto foi cobrado em cada compra. A loja também precisa saber quem fornece cada produto para facilitar a reposição do estoque. O banco reúne esses dados para facilitar o controle das vendas.

### Entidades e atributos

| Entidade | Atributos |
|---|---|
| Cliente | ID do cliente, nome, e-mail, endereço e telefones |
| Pedido | ID do pedido, data e total |
| Produto | ID do produto, nome, preço atual e quantidade em estoque |
| Pagamento | ID do pagamento, data de confirmação e forma de pagamento |
| Fornecedor | ID do fornecedor, razão social e e-mail |
| Item do Pedido (associativa) | ID do item, quantidade e preço unitário cobrado na compra |

### Tipos de atributos

- **Simples.** Nome do cliente.
- **Composto.** O endereço é formado por rua, número, cidade, estado e CEP.
- **Multivalorado.** Um cliente pode ter mais de um telefone.
- **Derivado.** O total do pedido é a soma da quantidade vezes o preço unitário de cada item.
- **Chave primária.** Cada entidade tem um ID que identifica o registro.

### Relacionamentos

- **1:N — Cliente realiza Pedido.** Um cliente pode ter zero ou vários pedidos `(0,N)`. Cada pedido pertence a um único cliente `(1,1)`.
- **1:N — Pedido possui Item do Pedido.** Um pedido deve ter um ou mais itens `(1,N)`. Cada item pertence a um único pedido `(1,1)`.
- **1:N — Produto e Item do Pedido.** Um produto pode aparecer em zero ou vários itens `(0,N)`. Cada item referencia um único produto `(1,1)`.
- **1:1 — Pedido recebe Pagamento.** Um pedido pode ter zero ou um pagamento confirmado `(0,1)`. Cada pagamento pertence a um único pedido `(1,1)`.
- **1:N — Fornecedor fornece Produto.** Um fornecedor pode fornecer zero ou vários produtos `(0,N)`. Cada produto tem um único fornecedor `(1,1)`.
- **N:N — Pedido e Produto.** Um pedido pode conter vários produtos, e um produto pode aparecer em vários pedidos. Item do Pedido faz essa ligação e guarda a quantidade e o preço cobrado.

## 2. Modelagem Conceitual

![DER da Morelli Eletrônicos](der-morelli-fornecedor.png)

O par `(mínimo,máximo)` ao lado de cada entidade indica quantas vezes um registro dela pode participar do relacionamento. `N` indica vários. Os identificadores estão sublinhados. A elipse dupla indica um atributo multivalorado e a elipse tracejada indica um atributo derivado.

O DER tem cinco entidades principais. Item do Pedido é a entidade associativa que representa a relação N:N entre Pedido e Produto.

## 3. Modelagem Lógica

![Modelo lógico relacional da Morelli Eletrônicos](modelo-logico-fornecedor.png)

PK é a chave primária. FK é a chave estrangeira. As setas vão da FK até a PK referenciada.

| Tabela | Campos |
|---|---|
| cliente | id_cliente INT (PK), nome VARCHAR(100), email VARCHAR(120), rua VARCHAR(120), numero VARCHAR(10), cidade VARCHAR(80), estado CHAR(2), cep CHAR(8) |
| telefone_cliente | id_telefone INT (PK), telefone VARCHAR(20), id_cliente INT (FK → cliente.id_cliente) |
| pedido | id_pedido INT (PK), data_pedido DATE, id_cliente INT (FK → cliente.id_cliente) |
| fornecedor | id_fornecedor INT (PK), razao_social VARCHAR(120), email VARCHAR(120) |
| produto | id_produto INT (PK), nome VARCHAR(100), preco_atual DECIMAL(10,2), quantidade_estoque INT, id_fornecedor INT (FK → fornecedor.id_fornecedor) |
| item_pedido | id_item INT (PK), quantidade INT, preco_unitario DECIMAL(10,2), id_pedido INT (FK → pedido.id_pedido), id_produto INT (FK → produto.id_produto) |
| pagamento | id_pagamento INT (PK), data_confirmacao DATE, forma_pagamento VARCHAR(20), id_pedido INT (FK → pedido.id_pedido, UNIQUE) |

O endereço foi dividido em colunas. Os telefones ficaram em uma tabela própria porque um cliente pode ter vários números.

A tabela `item_pedido` liga pedidos e produtos e guarda o preço cobrado na compra. O total do pedido é calculado a partir dos itens. Em `pagamento`, a regra `UNIQUE` garante que cada pedido tenha no máximo um pagamento.

## 4. Modelagem Física

O modelo físico tem sete tabelas no Supabase, com chaves primárias, chaves estrangeiras e restrições. A migração criou a tabela `fornecedor` e vinculou os produtos existentes aos fornecedores.

Cada pedido deve ter pelo menos um item. Na carga, os pedidos e seus itens são gravados na mesma transação. O SQL de criação permite salvar pedidos sem itens.

[Script de criação para banco vazio](01-criacao.sql)

[Script de migração da base já preenchida](05-migracao-fornecedor.sql)

![Execução da migração no Supabase](supabase-criacao.png)

![Estrutura das sete tabelas no Supabase](supabase-estrutura.png)

## 5. Dados

A base tem 500 clientes, 600 telefones, 500 fornecedores, 500 produtos, 550 pedidos, 1.100 itens e 500 pagamentos. Cada pedido tem dois itens, e 50 pedidos aguardam pagamento. Todos os produtos estão vinculados a um fornecedor.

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

![Consultas SQL 1 a 4](relatorios-01-a-04.png)

![Consultas SQL 5 a 8](relatorios-05-a-08.png)

![Consultas SQL 9 e 10](relatorios-09-a-10.png)
