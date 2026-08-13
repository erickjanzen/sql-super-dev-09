CREATE TABLE estados(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(40) NOT NULL,
    sigla CHAR(2) NOT NULL
);

INSERT INTO estados (nome, sigla) VALUES
("Paraná", "PR"),
("São Paulo", "SP");

CREATE TABLE cidades(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(40) NOT NULL,
    quantidade_habitantes INT NOT NULL,
    id_estados INT NOT NULL,

    FOREIGN KEY (id_estados) REFERENCES estados(id)
);

INSERT INTO cidades (id_estados, nome, quantidade_habitantes) VALUES
(1, "Witmarsum", 4255),
(1, "Curitiba", 1830795),
(2, "Itapevi", 232513),
(2, "São Carlos", 266000);

CREATE TABLE bairros(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(60) NOT NULL,
    id_cidades INT NOT NULL,

    FOREIGN KEY (id_cidades) REFERENCES cidades(id)
);

INSERT INTO bairros (id_cidades, nome) VALUES
(1, "Vila Katarina"),
(1, "Museu Heimat"),
(2, "Xaxim"),
(2, "Boqueirão"),
(3, "Amador Bueno"),
(3, "Jardim Vitápolis"),
(4, "Santa Felícia"),
(4, "Jardim Lutfalla");

CREATE TABLE enderecos(
    id INT PRIMARY KEY AUTO_INCREMENT,
    cep CHAR(9) NOT NULL,
    logradouro VARCHAR(100) NOT NULL,
    numero VARCHAR(4) NOT NULL,
    complemento VARCHAR(200),
    id_bairros INT NOT NULL,

    FOREIGN KEY (id_bairros) REFERENCES bairros(id)
);

INSERT INTO enderecos (id_bairros, cep, logradouro, numero, complemento) VALUES
(1, "19293-746", "Rua vila katarina", "12", null),
(1, "19293-789", "Alameda museu heimat", "34", "do lado do museu"),
(2, "58203-474", "Avenida xaxim", "56", "do lado do xaxim"),
(2, "58203-587", "Rua boqueirão", "78", null),
(3, "46582-741", "Via amador bueno", "91", null),
(3, "46582-777", "Alameda jardim vitápolis", "23", "do lado do jardim vitápolis"),
(4, "58634-852", "Rua santa felícia", "45", "na frente da santa felícia"),
(4, "58634-676", "Via jardim lutfalla", "67", null);

SELECT enderecos.id, enderecos.cep, enderecos.logradouro, enderecos.numero, enderecos.complemento, bairros.nome
FROM enderecos
INNER JOIN bairros ON (enderecos.id = bairros.id);