-- 6
SELECT c.nome AS categoria
FROM categoria AS c
LEFT JOIN produtos AS p
ON p.id_categoria = c.id_categoria;

-- 7
SELECT c.nome AS categoria -- aqui poderia ter um p.nome AS produto, isso faria com que aparecesse tanto a categoria sem produtos como o NULL
FROM categoria AS c
LEFT JOIN produtos AS p
ON p.id_categoria = c.id_categoria
WHERE p.nome IS NULL;

-- 8
SELECT c.nome AS categoria, p.nome AS produto,
       p.preco
FROM categoria AS c
LEFT JOIN produtos AS p
ON p.id_categoria = c.id_categoria
AND p.preco > 100;
