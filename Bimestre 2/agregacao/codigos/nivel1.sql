-- 1
SELECT COUNT(*) AS total_prod
FROM produto_agregacao;


-- 2
SELECT COUNT(DISTINCT categoria) AS categorias
FROM produto_agregacao;


-- 3
SELECT SUM(estoque) AS total_estoque
FROM produto_agregacao;

-- 4
SELECT SUM(estoque * preco) AS val_total_estoque
FROM produto_agregacao;

-- 5
SELECT ROUND(AVG(preco), 2) AS media_preco
FROM produto_agregacao;

-- 6
SELECT MIN(preco) AS menor_preco,
       MAX(preco) AS maior_preco
FROM produto_agregacao;

-- 7
SELECT nome, preco
FROM produto_agregacao
WHERE preco = (SELECT MIN(preco) FROM produto_agregacao);
