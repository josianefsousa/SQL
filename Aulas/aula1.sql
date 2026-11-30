-- Cria um novo banco de dados chamado "db_vendas" para organizar as tabelas do projeto
CREATE DATABASE db_vendas;

-- Seleciona o banco de dados "db_vendas" como o contexto ativo para os próximos comandos
USE db_vendas;

-- Lista todas as tabelas existentes dentro do banco de dados selecionado atualmente
SHOW TABLES;

-- Cria a tabela "tb_clientes" para armazenar o cadastro de clientes
CREATE TABLE tb_clientes (
    id_cliente    INT AUTO_INCREMENT PRIMARY KEY, -- Identificador único gerado automaticamente a cada novo registro
    nome          VARCHAR(100)  NOT NULL,         -- Nome do cliente (obrigatório: não aceita valor vazio/nulo)
    email         VARCHAR(120),                   -- Endereço de e-mail (opcional)
    cidade        VARCHAR(60),                    -- Cidade de residência do cliente
    estado        VARCHAR(2),                     -- Sigla da unidade federativa (ex.: SP, MG, RJ)
    data_cadastro DATE                          -- Data de cadastro no formato padrão 'AAAA-MM-DD'
);

-- Insere cinco registros iniciais de clientes na tabela "tb_clientes"
-- (a coluna "id_cliente" é omitida porque é preenchida automaticamente pelo AUTO_INCREMENT)
INSERT INTO tb_clientes (nome, email, cidade, estado, data_cadastro)
VALUES ('Carla Mendes',  'carla.mendes@email.com',  'Belo Horizonte', 'MG', '2024-02-20'),
       ('Diego Ramos',   'diego.ramos@email.com',   'Curitiba',       'PR', '2024-03-08'),
       ('Elisa Prado',   'elisa.prado@email.com',   'São Paulo',      'SP', '2024-03-25'),
       ('Fábio Nunes',   'fabio.nunes@email.com',   'Salvador',       'BA', '2024-04-10'),
       ('Giovana Reis',  'giovana.reis@email.com',  'Recife',         'PE', '2024-05-02');

-- Consulta e exibe todas as colunas e todas as linhas armazenadas em "tb_clientes"
SELECT * FROM tb_clientes;

-- Consulta apenas duas colunas específicas ("nome" e "cidade") de todos os registros da tabela
SELECT nome, cidade FROM tb_clientes;

-- Filtra e exibe "nome" e "cidade" apenas dos clientes cujo estado seja igual a 'PE'
SELECT nome, cidade FROM tb_clientes WHERE estado = 'PE';

-- Ordena todos os registros pela coluna "cidade" em ordem crescente (A -> Z), que é o padrão (ASC) do ORDER BY
SELECT * FROM tb_clientes ORDER BY cidade;

-- Ordena todos os registros pela coluna "cidade" em ordem decrescente (Z -> A) usando DESC
SELECT * FROM tb_clientes ORDER BY cidade DESC;

-- Atualiza o campo "email" apenas do cliente com id_cliente = 2
-- (atenção: sempre use WHERE no UPDATE para não alterar a tabela inteira por engano)
UPDATE tb_clientes
SET email = 'bruno.lima@email.com'
WHERE id_cliente = 2;

-- Remove permanentemente da tabela o registro correspondente ao cliente com id_cliente = 2
-- (atenção: sempre use WHERE no DELETE para evitar apagar todos os dados da tabela)
DELETE FROM tb_clientes
WHERE id_cliente = 2;
