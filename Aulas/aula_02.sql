-- Seleciona o banco de dados "db_vendas" para que todas as consultas sejam executadas nele
USE db_vendas;

-- Lista todas as tabelas existentes no banco de dados ativo (no modelo dimensional: tabelas fato e dimensão)
SHOW TABLES;

-- Exibe a estrutura da tabela "dim_loja" (nomes das colunas, tipos de dados, nulidade e chaves)
DESCRIBE dim_loja;

-- Consulta todas as colunas e registros da tabela "dim_loja"
SELECT * FROM dim_loja;

-- Consulta apenas as colunas "nome_loja" e "cidade" da tabela "dim_loja"
SELECT nome_loja, cidade FROM dim_loja;

-- Filtra lojas cuja cidade seja 'SAO PAULO'
-- (funciona mesmo sem acento e em maiúsculas devido à collation padrão do banco, que ignora caixa e acentuação)
SELECT * FROM dim_loja WHERE cidade = 'SAO PAULO';

-- Verifica a collation (regra de comparação e ordenação de textos) configurada no banco de dados atual
-- Sufixos como "_ai_ci" significam Accent Insensitive (ignora acentos) e Case Insensitive (ignora maiúsculas/minúsculas)
SELECT @@collation_database;

-- Filtra as lojas de 'São Paulo' e ordena o resultado pela coluna "canal" em ordem crescente (A -> Z)
SELECT * FROM dim_loja WHERE cidade = 'São Paulo' ORDER BY canal ASC;

-- Filtra as lojas de 'São Paulo' e ordena o resultado pela coluna "canal" em ordem decrescente (Z -> A)
SELECT * FROM dim_loja WHERE cidade = 'São Paulo' ORDER BY canal DESC;

-- Exibe apenas as 5 primeiras linhas da tabela "fato_vendas" (boa prática para inspecionar tabelas grandes)
SELECT * FROM fato_vendas LIMIT 5;

-- Exibe a estrutura (colunas e tipos de dados) da tabela "dim_produto"
DESCRIBE dim_produto;

-- Realiza uma operação aritmética somando 10 ao "custo" e cria um apelido (alias) "custo_mais_dez" para a coluna calculada
SELECT nome_produto, custo, custo + 10 AS custo_mais_dez FROM dim_produto LIMIT 5;

-- Filtra produtos cujo custo somado a 10 seja menor que 500, limitando a exibição aos 50 primeiros registros
SELECT nome_produto, custo, custo + 10 AS custo_mais_dez FROM dim_produto
WHERE (custo + 10) < 500
LIMIT 50;

-- Demonstra operadores aritméticos no MySQL sobre a coluna "quantidade":
-- "/" realiza divisão decimal comum; "DIV" retorna apenas a parte inteira; "%" retorna o resto da divisão (módulo)
SELECT id_venda, quantidade,
       quantidade / 2   AS divisao,
       quantidade DIV 2 AS divisao_inteira,
       quantidade % 2   AS resto
FROM fato_vendas
LIMIT 5;

-- Filtra lojas cujo canal de venda seja diferente (<>) de 'Física'
SELECT nome_loja, canal
FROM dim_loja
WHERE canal <> 'Física';

-- Operadores lógicos para combinar ou inverter condições no WHERE:
-- AND (E): exige que todas as condições sejam verdadeiras
-- OR (OU): exige que pelo menos uma condição seja verdadeira
-- NOT (Negação): inverte o resultado lógico da condição

-- Retorna clientes que moram em 'SP' E são do gênero 'Feminino' (ambas as condições precisam ser verdadeiras)
SELECT * FROM dim_cliente
WHERE estado = 'SP' AND genero = 'Feminino';

-- Retorna clientes que moram em 'SP' OU no 'RJ' (basta atender a um dos dois estados)
SELECT * FROM dim_cliente
WHERE estado = 'SP' OR estado = 'RJ';

-- Retorna todos os clientes cujo estado NÃO seja 'SP'
SELECT * FROM dim_cliente
WHERE NOT estado = 'SP';

-- Combina OR e AND usando parênteses para garantir a precedência correta:
-- primeiro filtra clientes de SP ou RJ, e depois restringe ao gênero 'Feminino', ordenando pelo nome (A -> Z)
SELECT * FROM dim_cliente
WHERE (estado = 'SP' OR estado = 'RJ') AND genero = 'Feminino'
ORDER BY nome;

-- COUNT(*) é uma função de agregação que conta o total de registros que atendem ao filtro
-- (os parênteses garantem que o filtro de estado seja avaliado antes do AND; o ORDER BY aqui não altera o resultado por haver apenas 1 linha totalizada)
SELECT COUNT(*) FROM dim_cliente
WHERE (estado = 'SP' OR estado = 'RJ')
AND genero = 'Feminino'
ORDER BY nome;

-- Filtra clientes cujo "id_cliente" esteja dentro da lista específica (1, 3, 5 ou 50) usando IN
SELECT * FROM dim_cliente
WHERE id_cliente IN(1, 3, 5, 50);

-- Filtra clientes cujo "id_cliente" esteja no intervalo inclusivo de 1 até 50 usando BETWEEN
SELECT * FROM dim_cliente
WHERE id_cliente BETWEEN 1 AND 50;

-- Filtra lojas cujo estado NÃO esteja na lista ('SP', 'RJ', 'MG') usando NOT IN
SELECT nome_loja, estado
FROM dim_loja
WHERE estado NOT IN ('SP', 'RJ', 'MG');

-- Busca vendas sem cliente identificado (valores nulos); em SQL, valores ausentes devem ser testados com IS NULL
SELECT id_venda, id_cliente, valor_total
FROM fato_vendas
WHERE id_cliente IS NULL
LIMIT 5;

-- Exemplo de armadilha comum em SQL: comparar "= NULL" nunca retorna registros, pois NULL representa ausência de valor (desconhecido)
SELECT id_venda, id_cliente
FROM fato_vendas
WHERE id_cliente = NULL;

-- LIKE realiza buscas por padrões em colunas de texto (VARCHAR, CHAR, TEXT) usando caracteres coringa:
-- '%' representa zero, um ou vários caracteres quaisquer
-- '_' representa exatamente um único caractere qualquer
-- 'ma%'  -> textos que começam com "ma"
-- '%ma%' -> textos que contêm "ma" em qualquer posição
-- '%ma'  -> textos que terminam com "ma"

-- Busca nomes de clientes que começam com "ma"
SELECT nome
FROM dim_cliente
WHERE nome LIKE 'ma%';

-- Busca nomes de clientes que possuem "ma" em qualquer parte do texto
SELECT nome
FROM dim_cliente
WHERE nome LIKE '%ma%';

-- Busca nomes de clientes que terminam com "ma"
SELECT nome
FROM dim_cliente
WHERE nome LIKE '%ma';

-- Busca estados com exatamente 2 caracteres que comecem com a letra 'S' (ex.: 'SP', 'SC', 'SE')
SELECT nome_loja, estado FROM dim_loja
WHERE estado LIKE 'S_';

-- Busca os 5 primeiros clientes cujo telefone começa com abre parênteses '(' (ex.: DDD '(11)...')
SELECT nome, telefone
FROM dim_cliente
WHERE telefone LIKE '(%'
LIMIT 5;

-- Desafio 1: liste nome_produto e custo dos produtos da subcategoria 'Calçados'
-- com custo entre 100 e 300, do mais barato para o mais caro.
-- (Filtra subcategoria e intervalo inclusivo com BETWEEN — equivalente a custo >= 100 AND custo <= 300 — e ordena do menor para o maior custo)
SELECT nome_produto, custo
FROM dim_produto
WHERE subcategoria = 'Calçados'
AND custo BETWEEN 100 AND 300
ORDER BY custo ASC;

-- Desafio 2: liste nome e estado das clientes (gênero Feminino) de SP ou do RJ.
-- Mostre só as 10 primeiras, em ordem alfabética.
-- (Usa parênteses para isolar a condição OR dos estados antes do AND de gênero, ordena por nome de A a Z e limita aos 10 primeiros resultados)
SELECT nome, estado
FROM dim_cliente
WHERE (estado = 'SP' OR estado = 'RJ') AND (genero = 'Feminino')
ORDER BY nome ASC
LIMIT 10;

/* ==================
     PARA PRATICAR
   ================== */
-- Cenário: A equipe comercial quer fazer uma campanha para clientes cadastrados sem telefone (telefone nulo) que morem em São Paulo (SP) ou Minas Gerais (MG), mas não sejam do gênero 'Masculino'.
-- Tarefa: Liste o id_cliente, nome e estado dessas pessoas, ordenados pelo nome de A a Z, mostrando apenas os 15 primeiros registros.

SELECT id_cliente, nome, estado
FROM dim_cliente
WHERE telefone IS NULL
AND (estado = 'SP' OR estado = 'MG')
AND genero NOT IN ('Masculino')
ORDER BY nome ASC
LIMIT 15;
