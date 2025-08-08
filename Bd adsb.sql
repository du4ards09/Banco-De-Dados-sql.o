-- é um comentário !

/* bloco de comentário */

-- Modelo de Dados do tipo Relacional
-- Tabelas que se relacionam entre elas
-- Tabelas são compostas por colunas, linhas

-- Todos os comandos são em inglês
-- Todos os comandos terminam com ;

-- CRIAR O BANCO DE DADOS ADSB
CREATE DATABASE adsb;

-- UTILIZAR/SELECIONAR/USAR O BD CRIADO 
USE adsb;

-- toda tabela tem que ter uma coluna que torna aquela linha
-- essa coluna é chamada de CHAVE PRIMÁRIA

-- CRIAR A TABELA EMPRESA 
CREATE TABLE empresa (
id INT PRIMARY KEY,
nome VARCHAR(30), -- CHARACTER
responsavel VARCHAR(25)
);

-- DESCREVER OS CAMPOS DA TABELA
DESCRIBE empresa;
DESC empresa; 


-- INSERIR AS EMPRESAS 
INSERT INTO empresa VALUES 
	(1, 'Accenture', 'Willian');


-- EXIBIR OS DADOS DAS EMPRESAS 
SELECT id, nome, responsavel FROM empresa;
SELECT nome, responsavel FROM empresa;
SELECT responsavel, nome FROM empresa;
SELECT nome FROM empresa;
SELECT responsavel FROM empresa;

-- PUXA TODOS OS DADOS DA TABELA DE UMA ÚNICA VEZ
SELECT * FROM empresa;

-- INSERIR AS OUTRAS EMPRESAS 
INSERT INTO empresa VALUES 
	(2, 'Minsait', 'Yasmin'),
    (3, 'Stefanini', 'Ariel');
    
SELECT * FROM empresa;

-- EXIBIR APENAS OS DADOS DA EMPRESA STEFANINI
SELECT * FROM empresa
	WHERE nome = 'Stefanini';
    
-- EXIBIR AS EMPRESAS DIFERENTES DE STEFANINI 
SELECT * FROM empresa
	WHERE nome != 'Stefanini';
    
SELECT * FROM empresa
	WHERE nome <> 'Stefanini';

-- EXIBIR AS EMPRESAS QUE COMEÇAM COM A LETRA S 
SELECT nome FROM empresa
	WHERE nome LIKE 'S%'; -- Mostra como começa a palavra
    
-- EXIBIR AS EMPRESAS QUE TERMINAM COM A LETRA I 
SELECT nome FROM empresa
	 WHERE nome LIKE '%I'; -- Mostra como termina a palavra

-- EXIBIR AS EMPRESAS QUE CONTEM A LETRA I 
SELECT nome FROM empresa
	WHERE nome LIKE '%i%';


-- EXIBIR AS EMPRESAS ONDE A SEGUNA LETRA É T
SELECT nome FROM empresa
	WHERE nome LIKE '_i%';
    
-- EXIBIR AS EMPRESAS ONDE A PENULTIMA LETRA É N
SELECT nome FROM empresa
	WHERE nome LIKE '%n_';
    
    
-- EXIBIR AS EMPRESAS EM ORDEM CRESCENTE PELO NOME
SELECT * FROM empresa ORDER BY nome;
SELECT * FROM empresa ORDER BY responsavel ASC;

-- DECRESCENTE
SELECT * FROM empresa ORDER BY nome DESC;
SELECT * FROM empresa ORDER BY responsavel DESC;
