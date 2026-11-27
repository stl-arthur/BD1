-- 13
SELECT categoria, COUNT(preco) FILTER (WHERE preco > 100) AS produto_100
FROM produto_agregacao
GROUP BY categoria;

-- 14
SELECT categoria, COUNT(*) as produto
FROM produto_agregacao
GROUP BY categoria
HAVING COUNT(*) >= 3;

-- 15
SELECT categoria, ROUND(AVG(preco), 2) AS preco_medio
FROM produto_agregacao
GROUP BY categoria
HAVING AVG(preco) > 500;

-- 16
SELECT categoria, SUM(estoque * preco) AS val_estoque
FROM produto_agregacao
GROUP BY categoria
HAVING SUM(estoque * preco) > 10000;