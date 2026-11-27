-- 8
SELECT categoria, COUNT(*) as produto_categoria
FROM produto_agregacao
GROUP BY categoria;

-- 9
SELECT categoria, SUM(estoque) as estoque_categoria
FROM produto_agregacao
GROUP BY categoria;

-- 10
SELECT categoria, ROUND(AVG(preco), 2) as preco_medio_categoria,
       ROUND(MIN(preco), 2) as menor_preco_categoria,
       ROUND(MAX(preco), 2) as maior_preco_categoria
FROM produto_agregacao
GROUP BY categoria;

-- 11
SELECT categoria, SUM(estoque * preco) AS valor_estoque_categoria
FROM produto_agregacao
GROUP BY categoria;

-- 12
SELECT categoria, ARRAY_AGG(nome ORDER BY nome) AS produtos_categorias
FROM produto_agregacao
GROUP BY categoria;