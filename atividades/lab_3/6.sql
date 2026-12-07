-- Tarefa 6.
-- Agrupe os pedidos pelo nome do produto, converta os nomes dos produtos para minúsculas
-- e mostre a quantidade total pedida para cada produto, ordenando pelo nome do produto.

USE vendas_lab2_db;

SELECT * FROM produtos;
SELECT * FROM pedidos;

SELECT
	LOWER(pr.nome_produto) AS nome_produto_minusculo,
    SUM(pe.quantidade) AS quantidade_total_pedida
FROM produtos AS pr
INNER JOIN pedidos AS pe
	ON pr.id_produto = pe.id_produto
GROUP BY pr.id_produto, pr.nome_produto
ORDER BY nome_produto_minusculo;