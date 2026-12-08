# Projeto-SQL-Banco-de-Dados-de-Livros
Este projeto foi desenvolvido como atividade prática de Banco de Dados, com o objetivo de aplicar comandos SQL para criação, manipulação e consulta de dados.  O banco de dados simula o gerenciamento de uma biblioteca, permitindo cadastrar livros, consultar informações, atualizar registros e realizar análises utilizando funções de agregação.

Tecnologias utilizadas
SQL
MySQL (sintaxe utilizada no script)
Banco de dados relacional

Estrutura do banco de dados
Banco de dados: aula10
Tabela: tb_livros

A tabela possui os seguintes campos:
Campo
Tipo
Descrição
id
INT
Identificador único do livro (chave primária)
titulo
VARCHAR(100)
Título do livro
autor
VARCHAR(100)
Nome do autor
ano_publicacao
INT
Ano de publicação
disponivel
BOOLEAN
Disponibilidade para empréstimo

📖 Dados cadastrados
O projeto contém 71 registros de livros, incluindo obras de autores nacionais e internacionais.

Exemplos:
Dom Casmurro – Machado de Assis
O Cortiço – Aluísio Azevedo
Harry Potter – J.K. Rowling
O Senhor dos Anéis – J.R.R. Tolkien
1984 – George Orwell
💻 Conteúdos e comandos SQL praticados

1. Criação e estruturação
CREATE DATABASE
CREATE TABLE
DROP TABLE
PRIMARY KEY
Definição de tipos de dados

2. Inserção de dados
INSERT INTO
Cadastro de múltiplos registros

3. Atualização de dados
UPDATE
SET
WHERE
START TRANSACTION
COMMIT
ROLLBACK

4. Consultas e análises
SELECT
WHERE
ORDER BY
GROUP BY
COUNT()
AVG()
LIKE
Subconsultas
Funções de agregação

Objetivos de aprendizagem
Compreender a estrutura de um banco de dados relacional.
Praticar a criação e manipulação de tabelas.
Aprender a inserir e atualizar registros.
Desenvolver consultas utilizando filtros e agrupamentos.
Aplicar funções de agregação para análise de dados.
Compreender o controle de transações no banco de dados.

 Arquivo do projeto

Aula_20_10.sql

O arquivo contém os comandos de criação do banco, estruturação da tabela, inserção de dados e exercícios práticos de UPDATE e SELECT, organizados em diferentes níveis de dificuldade.

Como executar

Clone ou baixe este repositório.

Abra o MySQL Workbench ou outra ferramenta compatível.

Importe o arquivo Aula_20_10.sql.

Execute o script para criar o banco de dados e inserir os registros.

Desenvolva e execute os exercícios propostos.

Observação: o script contém um comando DROP TABLE IF EXISTS, que remove a tabela existente antes de recriá-la. Utilize com atenção para não perder dados anteriores.

Projeto desenvolvido para fins acadêmicos e de aprendizado em Banco de Dados.
