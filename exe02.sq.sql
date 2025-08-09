-- banco de dados criar/deletar/usar
CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;
DROP DATABASE db_pizzaria_legal;

-- tabela de categorias
CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao TEXT
);

-- tabela de pizzas com chave estrangeira para categorias
CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    preco DECIMAL(5,2),
    tamanho VARCHAR(20),
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- preenchendo tabela tb_categorias
INSERT INTO tb_categorias (nome, descricao) VALUES
('Tradicional', 'Sabores clássicos como calabresa e mussarela'),
('Especiais', 'Combinações gourmet e ingredientes premium'),
('Doces', 'Pizzas com recheios doces e frutas');

-- preenchendo tabela tb_pizzas
INSERT INTO tb_pizzas (nome, preco, tamanho, categoria_id) VALUES
('Calabresa', 39.90, 'Grande', 1),
('Mussarela', 35.90, 'Média', 1),
('Portuguesa', 50.50, 'Grande', 1),
('Quatro Queijos', 101.00, 'Grande', 2),
('Frango com Catupiry', 110.90, 'Média', 2),
('Brigadeiro', 49.90, 'Pequena', 3),
('Banana com Canela', 51.50, 'Pequena', 3),
('Morango com Nutella', 80.90, 'Média', 3),
('Chocolate Branco', 65.00, 'Grande', 3);

-- Consultas solicitadas

-- valor maior que R$ 45,00
SELECT * FROM tb_pizzas
WHERE preco > 45.00;

-- entre R$ 50,00 e R$ 100,00
SELECT * FROM tb_pizzas
WHERE preco BETWEEN 50.00 AND 100.00;

-- busca com a letra "M" no nome
SELECT * FROM tb_pizzas
WHERE nome LIKE '%M%';

-- INNER JOIN entre tb_pizzas e tb_categorias
SELECT tb_pizzas.id, tb_pizzas.nome AS pizza, tb_pizzas.preco, tb_categorias.nome AS categoria
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id;

-- INNER JOIN filtrando por categoria "Doces"
SELECT tb_pizzas.id, tb_pizzas.nome AS pizza, tb_pizzas.preco, tb_categorias.nome AS categoria
FROM tb_pizzas
INNER JOIN tb_categorias
ON tb_pizzas.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = 'Doces';