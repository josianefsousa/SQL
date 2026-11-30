-- Seleciona o banco de dados "db_vendas" para executar as consultas seguintes
USE db_vendas;

-- Conta o total de registros (linhas) cadastrados na tabela "dim_cliente"
SELECT COUNT(*) FROM dim_cliente;

-- Conta quantos clientes estão no estado 'SP' e nomeia a coluna de saída como "total_clientes_SP"
SELECT COUNT(*) AS total_clientes_SP
FROM dim_cliente WHERE estado = 'SP';

-- Soma todos os valores da coluna "valor_total" na tabela "fato_vendas" (receita bruta/geral da base)
SELECT SUM(valor_total) AS receita_total
FROM fato_vendas;

-- Soma o "valor_total" apenas das vendas cujo "status_pedido" seja 'Devolvido'
SELECT SUM(valor_total) AS receita_total
FROM fato_vendas
WHERE status_pedido = 'Devolvido';

-- Exibe a estrutura da tabela "fato_vendas" para conferir nomes e tipos de colunas (como "data_venda")
DESCRIBE fato_vendas;

-- Soma a receita total das vendas ocorridas no ano de 2025:
-- usar ">= '2025-01-01' AND data_venda < '2026-01-01'" pega todo o ano de 2025 com segurança mesmo se houver horário
SELECT SUM(valor_total) AS receita_total
FROM fato_vendas
WHERE data_venda >= '2025-01-01'
AND data_venda < '2026-01-01';

-- Calcula a média aritmética de "valor_total" (ticket médio por venda) sem arredondamento
SELECT AVG(valor_total) AS ticket_medio
FROM fato_vendas;

-- Calcula o ticket médio com AVG(valor_total) e usa ROUND(valor, casas_decimais) para arredondar em 2 casas decimais.
-- A vírgula (,) em SQL separa os argumentos/parâmetros da função: o 1º é o valor a arredondar e o 2º é o número de casas decimais.
-- Entre os principais SGBDs (MySQL, PostgreSQL, SQL Server e SQLite), a vírgula é o separador padrão de argumentos de função.
SELECT ROUND(AVG(valor_total), 2) AS ticket_medio
FROM fato_vendas;

-- Retorna na mesma consulta o maior valor de venda (MAX) e o menor valor de venda (MIN)
SELECT MAX(valor_total) AS maior_venda,
MIN(valor_total) AS menor_venda
FROM fato_vendas;

-- Conta quantos clientes distintos ("id_cliente" únicos) aparecem em "fato_vendas",
-- evitando contar repetidamente um mesmo cliente que fez várias compras
SELECT COUNT(DISTINCT id_cliente) AS clientes_que_compraram
FROM fato_vendas;

-- Agrupa os clientes por "estado", conta quantos existem em cada um, ordena do maior para o menor volume
-- (com desempate por estado em ordem alfabética) e exibe apenas os 5 primeiros estados.
-- Aqui a vírgula (,) separa múltiplos itens em lista (e não argumentos de função):
-- no SELECT, separa as colunas/expressões retornadas; no ORDER BY, separa os critérios de ordenação
-- (primeiro por quantidade decrescente e, em caso de empate, por estado crescente).
SELECT estado, COUNT(*) AS quantidade_clientes
FROM dim_cliente
GROUP BY estado
ORDER BY quantidade_clientes DESC, estado ASC
LIMIT 5;

-- Para saber as 5 lojas que mais tiveram receita:
-- agrupa por "id_loja", soma "valor_total", ordena da maior para a menor receita e limita aos 5 primeiros
SELECT id_loja, SUM(valor_total) AS receita
FROM fato_vendas
GROUP BY id_loja
ORDER BY receita DESC
LIMIT 5;

-- Repetição da consulta anterior para listar as 5 lojas com maior receita total em "fato_vendas"
SELECT id_loja, SUM(valor_total) AS receita
FROM fato_vendas
GROUP BY id_loja
ORDER BY receita DESC
LIMIT 5;

-- Filtra primeiro clientes do gênero 'Feminino' (WHERE), agrupa por "estado" (GROUP BY)
-- e filtra apenas os estados que têm mais de 15 clientes femininas (HAVING sobre a agregação)
SELECT estado, COUNT(*) AS quantidade_clientes
FROM dim_cliente
WHERE genero = 'Feminino'
GROUP BY estado
HAVING COUNT(*) > 15;

-- Exibe a estrutura da tabela "dim_cliente" para verificar as colunas disponíveis (como "email")
DESCRIBE dim_cliente;

-- Igual à consulta anterior, mas adicionando no WHERE a condição "email <> ''" para desconsiderar e-mails vazios
SELECT estado, COUNT(*) AS quantidade_clientes
FROM dim_cliente
WHERE genero = 'Feminino' AND email <> ''
GROUP BY estado
HAVING COUNT(*) > 15;

-- Agrupa as vendas por "id_loja", calcula a receita total e exibe apenas as lojas com receita acima de 300.000
SELECT id_loja, SUM(valor_total) AS receita
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;

-- Mesma lógica de receita acima de 300.000 por loja, formatando o valor como moeda em português ('pt_BR')
-- e prefixando 'R$' com CONCAT (o resultado vira texto formatado para visualização)
SELECT id_loja,
CONCAT('R$', FORMAT(SUM(valor_total), 2, 'pt_BR')) AS receita
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;

-- Repetição da consulta que formata a receita por loja com 'R$' e padrão 'pt_BR' para lojas acima de 300.000
SELECT id_loja,
CONCAT('R$', FORMAT(SUM(valor_total), 2, 'pt_BR')) AS receita
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;

-- Alternativa manual de formatação para o padrão brasileiro (ponto nos milhares e vírgula nos centavos)
-- usando FORMAT com 2 casas decimais e trocas encadeadas com REPLACE via caractere temporário '@'
SELECT id_loja,
CONCAT('R$ ', REPLACE(REPLACE(REPLACE(FORMAT(SUM(valor_total),2),'.', '@'), ',','.'),'@',',')) AS receita
FROM fato_vendas
GROUP BY id_loja
HAVING SUM(valor_total) > 300000;

-- Exibe novamente a estrutura de "fato_vendas" para conferir os campos antes de formatar a data
DESCRIBE fato_vendas;

-- Exibe os 5 primeiros registros mostrando "id_produto" e "data_venda" formatada no padrão brasileiro DD/MM/AAAA
SELECT id_produto, DATE_FORMAT(data_venda, '%d/%m/%Y') AS data_venda
FROM fato_vendas
LIMIT 5;