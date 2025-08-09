-- banco de dados criar/apagar/usar
CREATE DATABASE db_generation_game_online;
DROP DATABASE db_generation_game_online;
USE db_generation_game_online;
SELECT * FROM db_generation_game_online;

-- Criar a tabela tb_classes
CREATE TABLE tb_classes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    tipo_ataque VARCHAR(30) NOT NULL,
    nivel_dificuldade INT
);

-- Criar a tabela tb_personagens
CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    poder_ataque INT,
    poder_defesa INT,
    nivel INT,
    classe_id BIGINT,
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

-- preenchendo classes 
INSERT INTO tb_classes (nome, tipo_ataque, nivel_dificuldade) VALUES
('Guerreiro', 'Físico', 2),
('Mago', 'Mágico', 4),
('Arqueiro', 'À distância', 3),
('Paladino', 'Físico/Mágico', 5),
('Assassino', 'Físico', 4);

-- preenchendo personagens
INSERT INTO tb_personagens (nome, poder_ataque, poder_defesa, nivel, classe_id) VALUES
('Thorgar', 2100, 1800, 10, 1),
('Elandra', 950, 1200, 12, 2),
('Kael', 2300, 900, 9, 3),
('Lunara', 850, 1500, 11, 2),
('Drax', 2200, 1700, 13, 1),
('Sylas', 650, 1100, 8, 5),
('Aurion', 750, 1300, 10, 4),
('Nyx', 880, 1400, 12, 5);


SELECT * FROM tb_personagens;
SELECT * FROM tb_classes;
-- com poder de ataque > 2000
SELECT * FROM tb_personagens
WHERE poder_ataque > 2000;

-- Personagens com poder de defesa entre 1000 e 2000
SELECT * FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

-- Personagens com a letra "k" no nome 
SELECT * FROM tb_personagens
WHERE nome LIKE '%k%';

-- INNER JOIN entre tb_personagens e tb_classes
SELECT tb_personagens.nome AS personagem, tb_classes.nome AS classe
FROM tb_personagens
INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id;

-- INNER JOIN filtrando apenas personagens da classe "Arqueiro"
SELECT tb_personagens.nome AS personagem, tb_classes.nome AS classe
FROM tb_personagens
INNER JOIN tb_classes ON tb_personagens.classe_id = tb_classes.id
WHERE tb_classes.nome = 'Assassino';

