# Aulas de SQL — Guia de Conceitos, Funções e Atalhos

Esta pasta reúne os scripts comentados das aulas de SQL no **MySQL Workbench** (compatível com **MySQL 8.x**), organizados para consolidar a base teórica e prática da análise de dados com a base **`db_vendas`** (**Compre+**, modelo *Star Schema*).

---

## Conteúdo das Aulas

- **`aula_01.sql`**: Criação e seleção de banco e tabela (`CREATE DATABASE`, `USE`, `SHOW TABLES`, `CREATE TABLE`), restrições (`PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`), operações básicas (`INSERT INTO`, `SELECT`, `WHERE`, `ORDER BY`, `UPDATE`, `DELETE`) e comandos DDL (`ALTER TABLE` com `ADD`, `MODIFY`, `RENAME` e `DROP COLUMN`, além de `DROP TABLE` e `DROP DATABASE`).
- **`aula_02_03.sql`**: Inspeção e amostragem (`SHOW TABLES`, `DESCRIBE`, `LIMIT`), regras de comparação de texto (`@@collation_database`, `ALTER DATABASE`, `ALTER TABLE ... COLLATE` / `CONVERT TO`), apelidos (`AS`), operadores aritméticos (`+`, `-`, `*`, `/`, `DIV`, `%`), lógicos (`AND`, `OR`, `NOT`, `<>`, `!=`), filtros (`IN`, `NOT IN`, `BETWEEN`, `IS NULL`, `LIKE` com `%` e `_`) e contagem inicial com `COUNT`.
- **`aula_04.sql`**: Funções de agregação (`COUNT`, `SUM`, `AVG`, `ROUND`, `MAX`, `MIN`, `COUNT(DISTINCT)`), agrupamentos (`GROUP BY`), diferença entre filtragem de linhas (`WHERE`) e de grupos (`HAVING`), e formatação de valores e datas (`FORMAT`, `CONCAT`, `REPLACE`, `DATE_FORMAT`).
- **`aula_05.sql`**: Junções de tabelas (`INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`), apelidos de tabela (`AS`), filtros sobre colunas de tabelas relacionadas, *anti-join* com `IS NULL` para localizar registros sem correspondência e simulação de `FULL OUTER JOIN` com `UNION` / `UNION ALL`.
- **`aula_06.sql`**: Combinação de `JOIN` com agregação e `GROUP BY` em colunas de dimensões, construção de rankings (`ORDER BY` + `LIMIT`), `HAVING`, consultas de 2 a 4 tabelas no *Star Schema* (incluindo `dim_calendario`), `LEFT JOIN` com agregação (`COUNT(*)` vs. `COUNT(coluna)`) e substituição de `NULL` (`COALESCE`, `IFNULL`).
- **`aula_07.sql`**: Lógica condicional com `CASE` na forma pesquisada (`WHEN ... THEN ... ELSE ... END`), precedência pela ordem das condições, condições compostas com `AND`, `CASE` com `IN`, `CASE` aninhado, `CASE` simples no `ORDER BY` para ordenação personalizada, `IF()` e `IFNULL()`.
- **`aula_08.sql`**: Subconsultas escalares no `WHERE` e no `HAVING`, `IN` com subconsulta, subconsultas correlacionadas com `EXISTS` e `NOT EXISTS`, CTEs (`WITH`) encadeadas com função de janela `ROW_NUMBER() OVER`, combinação de rankings com `UNION` e quantificadores `ANY` e `ALL`.

---

## Compilado de Funções, Comandos e Estruturas

### Estrutura, Manipulação e DDL
| Comando / Recurso | O que faz | Cuidados / Observações |
| :--- | :--- | :--- |
| `CREATE DATABASE` / `USE` / `SHOW TABLES` | Cria o banco, seleciona o contexto ativo e lista tabelas | Confira sempre o banco ativo antes de executar alterações |
| `CREATE TABLE` / `DESCRIBE` | Define estrutura e restrições (`PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`) ou inspeciona colunas | Use `DESCRIBE` para verificar tipos, chaves e nulidade antes de filtrar ou juntar tabelas |
| `INSERT` / `UPDATE` / `DELETE` | Insere, altera ou remove linhas (DML) | Em `UPDATE` e `DELETE`, revise o `WHERE` para não alterar ou apagar a tabela inteira |
| `ALTER TABLE` (`ADD`, `MODIFY`, `RENAME`, `DROP COLUMN`) | Altera a estrutura da tabela preservando os dados existentes | `RENAME COLUMN` aplica-se ao MySQL 8.0+; em versões antigas usa-se `CHANGE` |
| `DROP TABLE` / `DROP DATABASE` | Remove definitivamente a tabela ou o banco inteiro (DDL) | Não pede confirmação e não tem desfazer; use com máxima cautela |

### Consulta, Filtros, Collation e Texto
| Recurso | Para que serve | Exemplo / Cuidado |
| :--- | :--- | :--- |
| `SELECT` / `AS` / `ORDER BY` / `LIMIT` | Seleciona colunas ou expressões, cria apelidos, ordena (`ASC` / `DESC`) e limita linhas | `LIMIT` facilita inspecionar tabelas grandes como `fato_vendas`; `AS` em tabelas (`fato_vendas AS f`) deixa a origem clara |
| Operadores de comparação e aritméticos | Compara (`=`, `<>`, `!=`, `>`, `<`, `>=`, `<=`) e calcula expressões (`+`, `-`, `*`, `/`, `DIV`, `%`) | `/` pode retornar decimais; `DIV` retorna parte inteira e `%` retorna o resto no MySQL |
| Operadores lógicos (`AND`, `OR`, `NOT`) | Combina (exige todas em `AND`; ao menos uma em `OR`) ou inverte condições (`NOT`) | Use parênteses para deixar explícita a precedência entre `OR` e `AND` |
| `IN` / `NOT IN` / `BETWEEN` | Verifica pertinência a listas ou intervalos inclusivos | `BETWEEN a AND b` inclui os limites `a` e `b` |
| `IS NULL` / `IS NOT NULL` | Identifica ou exclui valores ausentes ou desconhecidos (`NULL`) | Nunca compare com `= NULL`; use `IS NULL` ou `IS NOT NULL` |
| `LIKE` (`%` e `_`) | Busca padrões de texto (`%` = 0 ou mais caracteres; `_` = 1 caractere) | Ex.: `nome LIKE 'S%'`, `nome LIKE 'ma%'` ou `estado LIKE 'S_'` |
| `@@collation_database` / `ALTER ... COLLATE` / `CONVERT TO` | Consulta ou ajusta regras de comparação de caixa e acento | `CONVERT TO` altera colunas existentes; `COLLATE` na tabela/banco afeta novas definições |

### Agregação, Junções, Condicionais e Subconsultas
| Recurso | Para que serve | Exemplo / Dica |
| :--- | :--- | :--- |
| `COUNT(*)` / `COUNT(DISTINCT col)` | Conta linhas ou valores distintos não nulos | Compare `COUNT(*)` antes e depois do `JOIN` para checar se há duplicação de chaves; use `COUNT(DISTINCT id_cliente)` para evitar contar o mesmo cliente repetido |
| `SUM` / `AVG` / `ROUND` / `MIN` / `MAX` | Calcula soma, média, arredondamento e extremos | `ROUND(AVG(valor_total), 2)` padroniza médias monetárias com 2 casas decimais |
| `GROUP BY` + `HAVING` | Agrupa linhas (`GROUP BY`) e filtra grupos após a agregação (`HAVING`) | Fluxo clássico: `FROM/JOIN` → `WHERE` (linhas) → `GROUP BY` → `HAVING` (grupos) → `SELECT` → `ORDER BY` |
| `FORMAT` / `CONCAT` / `REPLACE` / `DATE_FORMAT` | Formata números, monta strings e formata datas | `CONCAT('R$ ', FORMAT(SUM(valor_total), 2, 'pt_BR'))` e `DATE_FORMAT(data_venda, '%d/%m/%Y')` |
| `INNER JOIN` / `LEFT JOIN` / `RIGHT JOIN` / `UNION` | Combina tabelas por chaves; `UNION` / `UNION ALL` empilha resultados (e simula `FULL OUTER JOIN`) | Esquerda e direita dependem da ordem das tabelas (`FROM`/`JOIN`), não do `ON`; em `UNION ALL` para órfãos, use `WHERE <chave_sem_null> IS NULL` |
| `COALESCE` / `IFNULL` | Substitui valores `NULL` por um valor alternativo | `COALESCE(c.nome, 'Cliente não identificado')` em vendas sem cliente |
| `CASE` / `IF` | Aplica lógica condicional em projeções, filtros ou ordenações | No `CASE` pesquisado, o primeiro `WHEN` verdadeiro vence; coloque condições mais restritivas primeiro |
| Subconsultas (`=`, `IN`, `EXISTS`, `ANY`, `ALL`) e CTE (`WITH`) | Encapsula consultas internas, testa existência ou organiza etapas intermediárias com `ROW_NUMBER() OVER` | Subconsulta escalar em comparação (`>`, `=`) deve retornar uma única linha e uma única coluna |

---

## Uso de Símbolos no SQL (e no MySQL)

| Símbolo | Papel no SQL / MySQL | Onde aparece / Exemplo e cuidado |
| :--- | :--- | :--- |
| `,` (vírgula) | Separa itens em listas: colunas no `SELECT` ou `GROUP BY`, valores no `INSERT`, colunas/definições no `CREATE TABLE`, argumentos de funções e múltiplas CTEs | `SELECT id_venda, valor_total FROM fato_vendas;` (evite vírgula sobrando antes de `FROM`) |
| `.` (ponto) | Qualifica nomes de objetos (`banco.tabela` ou `tabela.coluna`) e separa casas decimais em literais numéricos | `f.id_venda`, `dim_cliente.id_cliente` e `768.52` |
| `()` (parênteses) | Agrupa expressões e define precedência, envolve argumentos de funções, delimita listas (`IN`), subconsultas, CTEs (`WITH`) e colunas do `INSERT`/`CREATE TABLE` | `WHERE (estado = 'SP' OR estado = 'RJ') AND genero = 'Feminino'`, `COUNT(*)`, `WHERE id_cliente IN (1, 3, 5)` |
| `[]` (colchetes) | Não é delimitador padrão no MySQL (é comum em SQL Server/T-SQL para identificadores); em documentação, costuma indicar parte opcional | Em scripts MySQL, prefira crase (`` ` ``) se precisar delimitar identificadores; em documentação, `[WHERE ...]` indica cláusula opcional |
| `{}` (chaves) | Não faz parte da sintaxe padrão do MySQL; aparece em templates de documentação, placeholders ou interpolação em linguagens hospedeiras (ex.: Python) | Em SQL puro, evite `{}` em consultas; use apenas como marcador em textos explicativos ou templates |
| `''` (aspas simples) | Delimita literais de texto (`VARCHAR`/`CHAR`) e datas/horas em comparações | `WHERE cidade = 'São Paulo'` e `WHERE data_venda >= '2025-01-01'` |
| `""` (aspas duplas) | Em muitos SGBDs delimita identificadores; no MySQL pode delimitar strings ou identificadores conforme o `SQL_MODE` (`ANSI_QUOTES`) | Para literais de texto no MySQL, prefira aspas simples (`''`) por clareza e portabilidade |
| `` ` `` (crase / *backtick*) | Delimita identificadores (nomes de bancos, tabelas ou colunas) no MySQL, especialmente quando contêm espaços, acentos ou palavras reservadas | Ex.: `` `data` `` ou `` `order` ``; use com parcimônia para manter nomes limpos em `snake_case` |
| `;` (ponto e vírgula) | Encerra uma instrução SQL e separa comandos em um script | `USE db_vendas; SHOW TABLES;` |
| `*` (asterisco — uso em código) | Em `SELECT *`, projeta todas as colunas da(s) tabela(s); em `COUNT(*)`, conta todas as linhas (incluindo linhas com valores `NULL` nas colunas) | `SELECT * FROM dim_loja LIMIT 5;` e `COUNT(*)` vs. `COUNT(f.id_venda)` no `LEFT JOIN` |
| `--` e `/* ... */` | Comentários de linha (`-- ` com espaço após os traços) e comentários de bloco ou multilinha (`/* ... */`) | Documentam decisões de consulta e desativam trechos temporariamente durante testes |
| `@` e `@@` | `@var` indica variável de usuário/sessão no MySQL; `@@var` consulta variáveis de sistema do servidor | `SELECT @@collation_database;` |
| `%` e `_` | Caracteres curinga usados com `LIKE` (`%` = zero, um ou vários caracteres; `_` = exatamente um caractere) | `WHERE nome LIKE 'ma%'` e `WHERE estado LIKE 'S_'` |

---

## Atalhos Úteis no MySQL Workbench (Windows)

- **`Ctrl + Enter`**: executa a consulta atual ou o trecho selecionado.
- **`Ctrl + Shift + Enter`**: executa a instrução onde o cursor está posicionado.
- **`Ctrl + Space`**: abre o autocompletar de comandos, tabelas e colunas.
- **`Ctrl + /`**: comenta ou descomenta a linha ou seleção marcada (muito útil para anotar explicações).
- **`Ctrl + D`**: duplica a linha atual ou a seleção.
- **`Ctrl + Shift + L`**: exclui a linha atual.
- **`Ctrl + Shift + U`**: converte o texto selecionado para **MAIÚSCULAS** (bom para padronizar palavras-chave SQL).
- **`Ctrl + Alt + Shift + U`**: converte o texto selecionado para **minúsculas**.
- **`Ctrl + B`**: formata/organiza o código SQL selecionado.
- **`Ctrl + F`** / **`Ctrl + H`**: busca ou substitui trechos no script.
- **`Ctrl + G`**: salta para um número de linha específico.
- **`Ctrl + S`**: salva o script atual.
- **`Ctrl + T`**: abre uma nova aba de consulta (*SQL Query*).
- **`Ctrl + W`**: fecha a aba atual.

---

## Boas Práticas para Consolidar o Aprendizado

1. **Leia a estrutura antes de consultar:** use `DESCRIBE` e `SELECT ... LIMIT` para conhecer colunas, chaves, tipos e possíveis `NULL`s antes de escrever junções, filtros ou agregações.
2. **Construa consultas por etapas:** siga a ordem lógica (`FROM/JOIN` → `WHERE` → `GROUP BY` → `HAVING` → `SELECT` → `ORDER BY`) e valide cada parte separadamente para garantir que a granulação e os filtros estão no ponto certo.
3. **Documente o "porquê":** manter comentários explicando escolhas (como a ordem dos `WHEN`, o uso de `LEFT JOIN` com `IS NULL`, a comparação de contagens antes/depois do `JOIN` ou a diferença entre `COUNT(*)` e `COUNT(coluna)`) torna o script mais claro para revisão e portfólio.

1. **Leia a estrutura antes de consultar:** use `DESCRIBE` e `SELECT ... LIMIT 5` para conhecer as colunas e o formato dos dados antes de escrever filtros ou agregações.
2. **Teste por partes:** ao montar consultas com `WHERE`, parênteses, `GROUP BY` e `HAVING`, valide cada etapa para ter certeza de que o filtro está no lugar certo.
3. **Documente o "porquê":** manter comentários explicando decisões (como o uso de parênteses ou `IS NULL`) transforma o script em um ótimo material de revisão futura e portfólio.
