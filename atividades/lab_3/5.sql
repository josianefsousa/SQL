-- Tarefa 5.
-- Liste cada pedido com os três primeiros caracteres do nome do cliente,
-- o nome do produto e o valor total do pedido.

USE vendas_lab2_db;

SELECT * FROM clientes;
SELECT * FROM pedidos;
SELECT * FROM produtos;

SELECT
	pe.id_pedido,
    LEFT(cl.nome_cliente, 3) AS nome_cliente_abreviado,
    pr.nome_produto,
    pe.total
FROM pedidos AS pe
INNER JOIN clientes AS cl
	ON pe.id_cliente = cl.id_cliente
INNER JOIN produtos AS pr
	ON pe.id_produto = pr.id_produto
ORDER BY pr.nome_produto, pe.id_pedido;