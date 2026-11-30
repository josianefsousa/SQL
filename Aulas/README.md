<p align="center">
  <img src="imagens/SQL.png" alt="Ícone SQL" height="110" />
      
  <img src="imagens/MySQL_Workbench.jpeg" alt="Ícone MySQL Workbench" height="110" />
</p>

# Aulas de SQL — Guia de Conceitos, Funções e Atalhos

Esta pasta reúne os scripts comentados das aulas de SQL no **MySQL Workbench**, organizados para consolidar a base teórica e prática da análise de dados com o banco `db_vendas`.

---

## Conteúdo das Aulas

* **`aula_01.sql`**: Criação de banco e tabela (`CREATE DATABASE`, `USE`, `SHOW TABLES`, `CREATE TABLE`), chaves e restrições (`PRIMARY KEY`, `AUTO_INCREMENT`, `NOT NULL`), além das operações básicas (`INSERT INTO`, `SELECT`, `WHERE`, `ORDER BY`, `UPDATE` e `DELETE`)[cite: 8].
* **`aula_02.sql`**: Inspeção de estrutura e amostragem (`DESCRIBE`, `LIMIT`), *collation* (`@@collation_database`), apelidos (`AS`), operadores aritméticos e lógicos (`AND`, `OR`, `NOT`, `<>`), filtros (`IN`, `NOT IN`, `BETWEEN`, `IS NULL`, `LIKE`) e desafios práticos[cite: 9].
* **`aula_03.sql`**: Funções de agregação (`COUNT`, `SUM`, `AVG`, `ROUND`, `MIN`, `MAX`, `COUNT(DISTINCT)`), agrupamentos (`GROUP BY`), filtros pós-agregação (`HAVING`) e formatação de moeda e datas (`FORMAT`, `CONCAT`, `REPLACE`, `DATE_FORMAT`)[cite: 10].

---

## Compilado de Funções e Comandos Vistos

### Estrutura, Consulta e Manipulação
| Comando / Função | O que faz | Cuidados / Observações |
| :--- | :--- | :--- |
| `CREATE DATABASE` / `USE` | Cria o banco e define o banco ativo para execução | Sempre confira qual banco está selecionado antes de rodar scripts |
| `DESCRIBE <tabela>` | Mostra colunas, tipos de dados, chaves e nulidade | Ótimo para conferir nomes exatos e tipos antes de filtrar ou formatar |
| `SELECT` / `LIMIT` | Seleciona colunas e limita a quantidade de linhas exibidas | `LIMIT` ajuda a inspecionar tabelas grandes com rapidez |
| `WHERE` | Filtra linhas de acordo com condições | Avaliado **antes** do `GROUP BY` |
| `ORDER BY` (`ASC` / `DESC`) | Ordena resultados de forma crescente (`ASC`) ou decrescente (`DESC`) | Pode receber mais de uma coluna para critérios de desempate |
| `INSERT` / `UPDATE` / `DELETE` | Insere, altera ou remove registros | Em `UPDATE` e `DELETE`, sempre revise o `WHERE` para não afetar toda a tabela |

### Operadores, Filtros e Texto
| Recurso | Para que serve | Exemplo de uso |
| :--- | :--- | :--- |
| `AND` / `OR` / `NOT` | Combina ou nega condições lógicas | Use parênteses para deixar clara a precedência entre `OR` e `AND` |
| `IN` / `NOT IN` | Verifica se um valor está (ou não está) em uma lista | `estado IN ('SP', 'RJ', 'MG')` |
| `BETWEEN` | Filtra valores dentro de um intervalo (inclusivo nas pontas) | `custo BETWEEN 100 AND 300` |
| `IS NULL` | Identifica valores ausentes/nulos | Nunca use `= NULL`; use `IS NULL` ou `IS NOT NULL` |
| `LIKE` (`%` e `_`) | Busca padrões de texto (`%` = vários caracteres; `_` = 1 caractere) | `nome LIKE 'ma%'` ou `estado LIKE 'S_'` |
| `@@collation_database` | Mostra a regra de comparação de texto do banco | Explica por que buscas podem ignorar acentos (`_ai`) e caixa (`_ci`) |

### Agregação e Formatação
| Função | O que faz | Exemplo / Dica |
| :--- | :--- | :--- |
| `COUNT(*)` / `COUNT(DISTINCT col)` | Conta total de linhas ou valores únicos distintos | `COUNT(DISTINCT id_cliente)` evita contar o mesmo cliente repetido |
| `SUM(col)` / `AVG(col)` | Soma valores ou calcula a média aritmética | Combine `AVG` com `ROUND(valor, 2)` para limitar casas decimais |
| `MIN(col)` / `MAX(col)` | Retorna o menor e o maior valor encontrado | Útil para faixas de preço, datas ou valores de venda |
| `GROUP BY` + `HAVING` | Agrupa dados e filtra **após** a agregação | `HAVING SUM(valor_total) > 300000` |
| `FORMAT` / `CONCAT` / `REPLACE` | Formata números e monta textos (ex.: padrão `R$`) | `CONCAT('R$', FORMAT(SUM(valor_total), 2, 'pt_BR'))` |
| `DATE_FORMAT(data, '%d/%m/%Y')` | Formata datas para visualização | Converte datas para o padrão `DD/MM/AAAA` |

---

## Atalhos Úteis no MySQL Workbench (Windows)

* **`Ctrl + Enter`**: executa a consulta atual ou o trecho selecionado.
* **`Ctrl + Shift + Enter`**: executa a instrução onde o cursor está posicionado.
* **`Ctrl + /`**: comenta ou descomenta a linha ou seleção marcada (muito útil para anotar explicações).
* **`Ctrl + B`**: formata/organiza o código SQL selecionado.
* **`Ctrl + S`**: salva o script atual.
* **`Ctrl + T`**: abre uma nova aba de consulta (*SQL Query*).

---

## Boas Práticas para Consolidar o Aprendizado

1. **Leia a estrutura antes de consultar:** use `DESCRIBE` e `SELECT ... LIMIT 5` para conhecer as colunas e o formato dos dados antes de escrever filtros ou agregações.
2. **Teste por partes:** ao montar consultas com `WHERE`, parênteses, `GROUP BY` e `HAVING`, valide cada etapa para ter certeza de que o filtro está no lugar certo.
3. **Documente o "porquê":** manter comentários explicando decisões (como o uso de parênteses ou `IS NULL`) transforma o script em um ótimo material de revisão futura e portfólio.
