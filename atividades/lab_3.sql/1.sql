-- Tarefa 1.
-- Obtenha todos os pedidos de produtos que custam mais de R$ 25,
-- exibindo id_pedido, id_produto, quantidade e total.

USE vendas_lab2_db;

SELECT * FROM produtos;
SELECT * FROM pedidos;
SELECT * FROM clientes;

SELECT pe.id_pedido, pe.id_produto, pe.quantidade, pe.total
FROM produtos AS pr INNER JOIN pedidos AS pe
ON pr.id_produto = pe.id_produto
WHERE pr.preco > 25;