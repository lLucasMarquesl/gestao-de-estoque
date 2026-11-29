CREATE DATABASE trabalhoPI;

USE trabalhopi;


CREATE TABLE local(
    ID INT PRIMARY KEY AUTO_INCREMENT,
    local VARCHAR(20) NOT NULL,
    numeração INT
);

INSERT INTO local(local, numeração)
VALUES
    ('Galpão', 1),
    ('Galpão', 2),
    ('Galpão', 3),
    ('Galpão', 4),
    ('Galpão', 5);

 
 SELECT * FROM local;

CREATE TABLE produtos(
    ID INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(20) NOT NULL,
    medida VARCHAR(20) NOT NULL
);
 
INSERT INTO produtos(nome, medida)
VALUES
     ('Colchão', 'Solteiro 88x188'),
     ('Colchão', 'Casal  138x188'),
     ('Colchão', 'Queen 158x198'),
     ('Colchão', 'King  193x203'),
     ('Travesseiro', '50x70CM'),
     ('Lençol', 'Casal'),
     ('Edredom', 'King');

SELECT * FROM produtos;

CREATE TABLE estoque(
    ID_local INT,
    id_produtos INT,
    quantidade INT NOT NULL,

    PRIMARY KEY (ID_local, ID_produtos),

    FOREIGN KEY (ID_local) REFERENCES local(ID),
    FOREIGN KEY (ID_Produtos) REFERENCES produtos(ID) 
);

INSERT INTO estoque(id_local, id_produtos, quantidade)
VALUES
     (1,1,10),
     (2,2,5),
     (3,3,8),
     (4,5,10),
     (5,6,12),
     (5,7,6);

SELECT * FROM estoque;

SELECT
   produtos.nome,
   produtos.medida,
   estoque.quantidade

   FROM estoque

   INNER JOIN produtos
   ON estoque.id_produtos = produtos.ID;

   SELECT
       local.local,
       local.numeração,
       produtos.nome,
       produtos.medida,
      estoque.quantidade

    FROM estoque

    INNER JOIN produtos
    ON estoque.id_produtos = produtos.ID

    INNER JOIN local
    ON estoque.ID_local = local.ID

    WHERE local.numeração = 5;

    SELECT
       local.numeração,
       SUM(estoque.quantidade) AS total_produtos

       FROM estoque 

       INNER JOIN local
       ON estoque.ID_local = local.ID

       GROUP BY local.numeração


    ORDER BY total_produtos DESC;

    INSERT INTO estoque (id_local, id_produtos, quantidade)
VALUES (4, 4, 5);
