-- NORMALIZAÇÂO
CREATE TABLE categoria_agregacao (
    id_categoria BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE produto_normalizado (
    id_produto BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco NUMERIC(10,2) NOT NULL CHECK (preco >= 0),
    estoque INTEGER NOT NULL DEFAULT 0 CHECK (estoque >= 0),
    id_categoria BIGINT NOT NULL,

    CONSTRAINT fk_produto_categoria_agregacao
        FOREIGN KEY (id_categoria)
        REFERENCES categoria_agregacao(id_categoria)
);

INSERT INTO categoria_agregacao (nome)
SELECT DISTINCT categoria
FROM produto_agregacao;


INSERT INTO categoria_agregacao (nome)
VALUES ('Limpeza');


INSERT INTO produto_normalizado (nome, preco, estoque, id_categoria)
SELECT pa.nome, pa.preco, pa.estoque, c.id_categoria
FROM produto_agregacao pa
JOIN categoria_agregacao c
    ON c.nome = pa.categoria;


-- 18
SELECT c.nome AS categoria, COUNT(p.id_produto) AS total_produtos
FROM categoria_agregacao c
LEFT JOIN produto_normalizado p
    ON p.id_categoria = c.id_categoria
GROUP BY c.id_categoria, c.nome;

-- 19
SELECT c.nome AS categoria
FROM categoria_agregacao c
LEFT JOIN produto_normalizado p
    ON p.id_categoria = c.id_categoria
WHERE p.id_produto IS NULL;

-- 20
SELECT c.nome AS categoria,
       COUNT(p.id_produto) AS qtd_produtos,
       ROUND(AVG(p.preco), 2) AS preco_medio,
       COALESCE(SUM(p.estoque * p.preco), 0) AS val_estoque
FROM categoria_agregacao c
LEFT JOIN produto_normalizado p
    ON p.id_categoria = c.id_categoria
GROUP BY c.id_categoria, c.nome;