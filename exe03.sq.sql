-- banco de dados criar/deletar/usar
CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;
DROP DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

-- Criar a tabela de categorias
CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao TEXT
);

-- tabela de produtos com chave estrangeira para categorias
CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(6,2),
    fabricante VARCHAR(100),
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- preenche tabela tb_categorias
INSERT INTO tb_categorias (nome, descricao) VALUES
('Medicamentos', 'Produtos farmacêuticos para tratamento de doenças'),
('Higiene', 'Produtos de cuidados pessoais e limpeza'),
('Dermocosméticos', 'Produtos para cuidados com a pele'),
('Vitaminas', 'Suplementos vitamínicos e minerais');

-- Preenchendo tabela tb_produtos
INSERT INTO tb_produtos (nome, preco, fabricante, categoria_id) VALUES
('Paracetamol 500mg', 12.90, 'Medley', 1),
('Sabonete Líquido Antisséptico', 18.50, 'Granado', 2),
('Protetor Solar FPS 50', 49.90, 'La Roche-Posay', 3),
('Vitamina C 1g', 29.90, 'Neo Química', 4),
('Ibuprofeno 400mg', 15.75, 'EMS', 1),
('Shampoo Anticaspa', 22.30, 'Head & Shoulders', 2),
('Creme Anti-idade', 89.90, 'Vichy', 3),
('Multivitamínico A-Z', 39.90, 'Centrum', 4);

-- valor maior que R$ 50,00
SELECT * FROM tb_produtos
WHERE preco > 50.00;

-- valor entre R$ 5,00 e R$ 60,00
SELECT * FROM tb_produtos
WHERE preco BETWEEN 5.00 AND 60.00;

-- com a letra "C" no nome
SELECT * FROM tb_produtos
WHERE nome LIKE '%C%';

-- INNER JOIN entre tb_produtos e tb_categorias
SELECT tb_produtos.id, tb_produtos.nome AS produto, tb_produtos.preco, tb_categorias.nome AS categoria
FROM tb_produtos
INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id;

-- INNER JOIN filtrando por categoria "Dermocosméticos"
SELECT tb_produtos.id, tb_produtos.nome AS produto, tb_produtos.preco, tb_categorias.nome AS categoria
FROM tb_produtos
INNER JOIN tb_categorias
ON tb_produtos.categoria_id = tb_categorias.id
WHERE tb_categorias.nome = 'Dermocosméticos';
