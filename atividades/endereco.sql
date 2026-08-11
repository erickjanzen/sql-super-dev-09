    CREATE TABLE estado(
        id INT PRIMARY KEY AUTO_INCREMENT,
        nome VARCHAR(40) NOT NULL,
        sigla CHAR(2) NOT NULL
    );

INSERT INTO estado (nome, sigla) VALUES
("Paraná", "PR"),
("São Paulo", "SP");

CREATE TABLE cidades(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(40) NOT NULL,
    quantidade_habitantes INT NOT NULL,
    id_estado INT NOT NULL,

    FOREIGN KEY (id_estado) REFERENCES estado(id)
);

INSERT INTO cidades (id_estado, nome, quantidade_habitantes) VALUES
(1, "Witmarsum", 4255),
(1, "Curitiba", 1830795),
(2, "Itapevi", 232513),
(2, "São Carlos", 266000)
