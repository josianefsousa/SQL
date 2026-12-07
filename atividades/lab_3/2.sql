-- Tarefa 2.
--  Liste cada cliente e a quantidade total de produtos solicitados,
-- ordenados pela maior quantidade total.
USE vendas_lab2_db;

SELECT * FROM clientes;
SELECT * FROM pedidos;

SELECT
	c.nome_cliente,
	SUM(p.quantidade) AS quantidade_total
FROM clientes AS c
INNER JOIN pedidos AS p
	ON c.id_cliente = p.id_cliente
GROUP BY c.id_cliente, c.nome_cliente
ORDER BY quantidade_total DESC;