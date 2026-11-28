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

![DER da Morelli Eletrônicos](der-morelli-eletronicos.png)

Os identificadores estão sublinhados. A elipse dupla indica que o cliente pode ter vários telefones. A elipse tracejada indica que o total é calculado a partir dos itens. O Item do Pedido é a entidade associativa que liga Pedido e Produto.
