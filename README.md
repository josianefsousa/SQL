<p align="center">
  <img src="imagens/SQL.png" alt="Ícone SQL" height="110" />
      
  <img src="imagens/MySQL_Workbench.jpeg" alt="Ícone MySQL Workbench" height="110" />
</p>

# Jornada de Estudos em SQL com MySQL Workbench

Bem-vindo(a) ao meu repositório de estudos sobre **SQL**! 🚀

Este espaço foi criado para documentar e compartilhar tudo o que estou aprendendo na prática sobre bancos de dados relacionais utilizando o **MySQL Workbench**. Mais do que guardar comandos isolados, cada arquivo desta pasta foi escrito como um guia comentado linha a linha — explicando **o que** cada instrução faz, **por que** ela funciona assim e **quais cuidados** devemos ter no dia a dia da análise de dados.

## Conteúdo dos Arquivos

- `database/db_vendas.sql`: Criação do banco `db_vendas` e das tabelas dimensionais e fato para simular cenários reais de vendas.
- `queries/aula_02.sql`: Explicações e exemplos de criação de tabelas, inserção e consulta de dados, ordenação, atualização e exclusão de registros.
- `queries/aula_03.sql`: Explicações e exemplos de filtros condicionais, operadores lógicos, intervalos, valores nulos, buscas por padrão de texto e desafios práticos.
- `queries/aula_04.sql`: Explicações e exemplos de funções de agregação e métricas resumidas sobre os dados.

## O que você vai encontrar nesta pasta

```text
SQL/
├── README.md              # Guia didático com o resumo do repositório
├── Aulas/                 # Compilado das aulas de SQL e guia detalhado de estudo
│   ├── README.md          # Resumo aprofundado de funções, atalhos e conceitos das aulas
│   ├── aula_01.sql        # Primeiros passos: banco, tabelas e CRUD básico
│   ├── aula_02.sql        # Exploração de dados, operadores, filtros e desafios
│   └── aula_03.sql        # Agregações, agrupamentos e formatação
├── database/              # Scripts de criação e carga da base de dados
│   └── db_vendas.sql      # Base dimensional usada nas práticas
└── imagens/               # Recursos visuais do repositório
    ├── SQL.png
    └── MySQL_Workbench.jpeg
```

## Como Usar Este Material

1. Rode primeiro o script da base (`database/db_vendas.sql`) no MySQL Workbench para criar as tabelas e os dados de exemplo.
2. Abra os arquivos da pasta `queries/` na sequência das aulas para acompanhar as explicações comentadas e testar as consultas.
