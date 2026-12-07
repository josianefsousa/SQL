-- ===============================================================
-- Tarefa 1.
-- Obtenha todos os pedidos de produtos que custam mais de R$ 25,
-- exibindo id_pedido, id_produto, quantidade e total.
-- ===============================================================

USE vendas_lab2_db;

SELECT * FROM produtos;
SELECT * FROM pedidos;
SELECT * FROM clientes;

SELECT pe.id_pedido, pe.id_produto, pe.quantidade, pe.total
FROM produtos AS pr INNER JOIN pedidos AS pe
ON pr.id_produto = pe.id_produto
WHERE pr.preco > 25;

-- =================================================================
-- Tarefa 2.
--  Liste cada cliente e a quantidade total de produtos solicitados,
-- ordenados pela maior quantidade total.
-- =================================================================

SELECT
	c.nome_cliente,
	SUM(p.quantidade) AS quantidade_total
FROM clientes AS c
INNER JOIN pedidos AS p
	ON c.id_cliente = p.id_cliente
GROUP BY c.id_cliente, c.nome_cliente
ORDER BY quantidade_total DESC;

-- =====================================================================================
-- Tarefa 3.
-- Exiba o nome de cada produto, seu total de vendas e classifique-o como “Receita Alta”
-- se o total de vendas exceder R$ 300, caso contrário, “Receita Baixa”.
-- =====================================================================================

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

-- ============================================================================
-- Tarefa 4.
-- Encontre clientes que fizeram pelo menos dois pedidos em dezembro de 2023,
-- com cada pedido totalizando mais de R$ 100.
-- Exiba seus nomes e o número de pedidos qualificados.
-- ============================================================================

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

-- =======================================================================
-- Tarefa 5.
-- Liste cada pedido com os três primeiros caracteres do nome do cliente,
-- o nome do produto e o valor total do pedido.
-- =======================================================================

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

-- ======================================================================================
-- Tarefa 6.
-- Agrupe os pedidos pelo nome do produto, converta os nomes dos produtos para minúsculas
-- e mostre a quantidade total pedida para cada produto, ordenando pelo nome do produto.
-- ======================================================================================

SELECT
	LOWER(pr.nome_produto) AS nome_produto_minusculo,
    SUM(pe.quantidade) AS quantidade_total_pedida
FROM produtos AS pr
INNER JOIN pedidos AS pe
	ON pr.id_produto = pe.id_produto
GROUP BY pr.id_produto, pr.nome_produto
ORDER BY nome_produto_minusculo;