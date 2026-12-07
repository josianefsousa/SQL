-- Tarefa 3.
-- Exiba o nome de cada produto, seu total de vendas e classifique-o como “Receita Alta”
-- se o total de vendas exceder R$ 300, caso contrário, “Receita Baixa”.

USE vendas_lab2_db;

SELECT * FROM produtos;
SELECT * FROM pedidos;

SELECT 
	pr.nome_produto,
	SUM(pe.total) AS total_vendas,
    CASE 
		WHEN SUM(pe.total) > 300.00 THEN 'Receita Alta'
        ELSE 'Receita Baixa'
	END AS categoria_receita
FROM produtos AS pr
INNER JOIN pedidos AS pe
	ON pr.id_produto = pe.id_produto
GROUP BY pe.id_produto, pr.nome_produto;