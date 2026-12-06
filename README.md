<p align="center">
  <img src="imagens/SQL.png" alt="Ícone SQL" height="110" />
      
  <img src="imagens/MySQL_Workbench.jpeg" alt="Ícone MySQL Workbench" height="110" />
</p>

# Jornada de Estudos em SQL com MySQL Workbench

Bem-vindo(a) ao meu repositório de estudos sobre **SQL**! 🚀

Este espaço foi criado para documentar e compartilhar tudo o que estou aprendendo na prática sobre bancos de dados relacionais utilizando o **MySQL Workbench**. Mais do que guardar comandos isolados, cada arquivo desta pasta foi escrito como um guia comentado linha a linha — explicando **o que** cada instrução faz, **por que** ela funciona assim e **quais cuidados** devemos ter no dia a dia da análise de dados.

## Conteúdo dos Arquivos

- `database/db_vendas.sql`: Criação do banco `db_vendas` e das tabelas dimensionais e fato para simular cenários reais de vendas.
- `Aulas/aula_01.sql`: Criação de banco e tabela (`CREATE DATABASE`, `USE`, `SHOW TABLES`, `CREATE TABLE`), restrições (`PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`), operações básicas (`INSERT`, `SELECT`, `WHERE`, `ORDER BY`, `UPDATE`, `DELETE`) e comandos DDL (`ALTER TABLE`, `DROP TABLE`, `DROP DATABASE`).
- `Aulas/aula_02_03.sql`: Inspeção (`DESCRIBE`, `LIMIT`), *collation* (`@@collation_database`, `ALTER`), apelidos (`AS`), operadores aritméticos e lógicos (`AND`, `OR`, `NOT`, `<>`), filtros (`IN`, `NOT IN`, `BETWEEN`, `IS NULL`, `LIKE`), `COUNT` e exploração inicial do `db_vendas`.
- `Aulas/aula_04.sql`: Funções de agregação (`COUNT`, `SUM`, `AVG`, `ROUND`, `MAX`, `MIN`, `COUNT(DISTINCT)`), agrupamentos (`GROUP BY`), filtragem pós-agregação (`HAVING` vs. `WHERE`) e formatação (`FORMAT`, `CONCAT`, `REPLACE`, `DATE_FORMAT`).
- `Aulas/aula_05.sql`: Junções (`INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`), *anti-join* com `IS NULL`, simulação de `FULL OUTER JOIN` com `UNION`, apelidos em tabelas e filtros sobre colunas de tabelas relacionadas.
- `Aulas/aula_06.sql`: Junções combinadas com agregação e `GROUP BY` em colunas de dimensões, rankings (`ORDER BY` + `LIMIT`), `HAVING`, consultas com 2 a 4 tabelas no *Star Schema* (incluindo `dim_calendario`), `LEFT JOIN` com agregação e tratamento de nulos (`COALESCE`, `IFNULL`).
- `Aulas/aula_07.sql`: Lógica condicional em consultas com `CASE` (pesquisado, condições compostas com `AND`, `IN`, aninhado e simples no `ORDER BY`), `IF()` e `IFNULL()`.
- `Aulas/aula_08.sql`: Subconsultas escalares (`WHERE` e `HAVING`), `IN`, subconsultas correlacionadas (`EXISTS` e `NOT EXISTS`), CTEs (`WITH`) encadeadas com função de janela `ROW_NUMBER() OVER`, combinação de rankings com `UNION` e quantificadores `ANY` e `ALL`.
- `Aulas/aula_09.sql`: Funções de texto (`LOWER`, `UPPER`, `TRIM`, `LEFT`, `RIGHT`, `POSITION`, `SUBSTRING`, `CHAR_LENGTH`), conversão (`CAST`), funções de data (`NOW`, `CURDATE`, `DATEDIFF`, `YEAR`, `MONTH`, `DAY`) e faxina completa de dados (*backup* via `CREATE TABLE AS SELECT`, `SQL_SAFE_UPDATES`, padronização com `UPDATE` + `CASE` + `COLLATE`, separação de código/nome, `ALTER TABLE` com `NOT NULL` e `UNIQUE` e criação do cliente sentinela `-1` para eliminar `NULL`s).


## Estrutura do Diretório

```text
SQL/
├── README.md                  # Visão geral do repositório e guia de uso
├── Aulas/                     # Scripts comentados e guia de consulta rápida
│   ├── README.md              # Compilado de funções, comandos, atalhos e boas práticas
│   ├── aula_01.sql            # Banco, tabelas, CRUD e DDL (ALTER / DROP)
│   ├── aula_02_03.sql         # Estrutura, collation, operadores, filtros e LIKE
│   ├── aula_04.sql            # Agregações, GROUP BY, HAVING e formatação
│   ├── aula_05.sql            # INNER, LEFT, RIGHT JOIN, anti-join e UNION
│   ├── aula_06.sql            # JOIN + agregação, Star Schema, COALESCE e IFNULL
│   ├── aula_07.sql            # CASE, IF e IFNULL
│   └── aula_08.sql            # Subconsultas, EXISTS, CTE, ROW_NUMBER(), ANY e ALL
│   └── aula_09.sql            # Funções de texto/data, CAST e faxina completa dos dados
├── atividades/                # Exercícios e práticas complementares
├── database/                  # Base Compre+ (db_vendas) e documentação (sem alterações)
│   ├── README.md              # Documentação do modelo dimensional Compre+
│   ├── db_vendas.sql          # Script de criação e carga do banco
│   └── logo_compre_mais.png   # Logo da marca Compre+
└── imagens/                   # Imagens usadas no README principal
    ├── MySQL_Workbench.jpeg
    └── SQL.png
```

## Como Usar Este Material

1. Rode primeiro o script da base (`database/db_vendas.sql`) no MySQL Workbench para criar as tabelas e os dados de exemplo.
2. Abra os arquivos da pasta `queries/` na sequência das aulas para acompanhar as explicações comentadas e testar as consultas.
