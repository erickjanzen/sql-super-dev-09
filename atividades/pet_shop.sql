CREATE DATABASE pet_shop;

CREATE TABLE clientes(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    observacao VARCHAR(200) NOT NULL
);

INSERT INTO clientes(nome, observacao) VALUES   
("Erick", "Cachorro está falando"),
("Arthur", "Tosa completa mas cuidar com a patinha"),
("Maria", "Pintar o rabo de verde"),
("Ana", "Pintar as unhas da pata direita de azul");

ALTER TABLE clientes ADD COLUMN sobrenome VARCHAR(100) NOT NULL;

UPDATE clientes SET sobrenome = "Janzen" WHERE id = 1;
UPDATE clientes SET sobrenome = "Dantas" WHERE id = 2;
UPDATE clientes SET sobrenome = "Luiza" WHERE id = 3;
UPDATE clientes SET sobrenome = "Clara" WHERE id = 4;

ALTER TABLE clientes ADD COLUMN telefone VARCHAR(13) NOT NULL;

UPDATE clientes SET telefone = "47 99235-4439" WHERE id = 1;
UPDATE clientes SET telefone = "48 92251-4358" WHERE id = 2;
UPDATE clientes SET telefone = "48 92569-4121" WHERE id = 3;
UPDATE clientes SET telefone = "47 92718-5087" WHERE id = 4;


CREATE TABLE especies(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL
);

INSERT INTO especies(nome) VALUES
("Gato"),
("Cachorro"),
("Coelho"),
("Ave");


CREATE TABLE racas(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    id_especie INT NOT NULL,

    FOREIGN KEY (id_especie) REFERENCES especies(id)
);

INSERT INTO racas(id_especie, nome) VALUES
(1, "Persa"),
(1, "Siamês"),
(2, "Salsicha"),
(2, "Vira-lata"),
(3, "Angorá"),
(3, "Mini Lop"),
(4, "Bico de ferro"),
(4, "Bem-te-vi");

SELECT
    racas.nome AS "Raça",
    especies.nome AS "Espécie"
FROM racas INNER JOIN especies ON (racas.id = especies.id);

CREATE TABLE pets(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(30) NOT NULL,
    data_nascimento DATE NOT NULL,
    id_cliente INT NOT NULL,
    id_raca INT NOT NULL,

    FOREIGN KEY (id_cliente) REFERENCES clientes(id),
    FOREIGN KEY (id_raca) REFERENCES racas(id)
);

INSERT INTO pets(id_cliente, id_raca, nome, data_nascimento) VALUES
(1, 1, "Garfield", "2015-12-08"),
(2, 1, "Maurício", "2022-08-20"),
(3, 2, "Anão", "2020-03-13"),
(1, 2, "Tobby", "2020-02-10"),
(4, 3, "Bola peluda", "2025-10-25"),
(2, 3, "Jabulani", "2010-12-02"),
(3, 4, "Assobiador", "2021-05-29"),
(4, 4, "Ilegal", "2026-02-28");

SELECT id, id_cliente, id_raca, nome, data_nascimento FROM pets;


SELECT 
    pets.nome,
    pets.data_nascimento,
    clientes.nome
FROM pets INNER JOIN clientes ON (pets.id = clientes.id);

INNER JOIN pets (pets.id = raca.id);