-- Tarefa 4.
-- Encontre clientes que fizeram pelo menos dois pedidos em dezembro de 2023,
-- com cada pedido totalizando mais de R$ 100. Exiba seus nomes e o número de pedidos qualificados.

USE vendas_lab2_db;

SELECT * FROM clientes;
SELECT * FROM pedidos;

SELECT c.nome_cliente,
	COUNT(p.total) AS total_pedidos
FROM clientes AS c
INNER JOIN pedidos AS p
	ON c.id_cliente = p.id_cliente
WHERE p.total > 100
	AND p.data_pedido >= '2023-12-01'
    AND p.data_pedido <= '2023-12-31'
GROUP BY c.nome_cliente, c.id_cliente
HAVING COUNT(p.total) >= 2;