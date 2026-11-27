-- 9
SELECT c.nome AS categoria, p.nome AS produto,
       p.preco
FROM categoria AS c
LEFT JOIN produtos AS p
ON p.id_categoria = c.id_categoria


SELECT c.nome AS categoria, p.nome AS produto,
       p.preco
FROM categoria AS c
INNER JOIN produtos AS p
ON p.id_categoria = c.id_categoria

-- 10

SELECT c.nome AS categoria, p.nome AS produto,
       p.preco
FROM produtos AS p
RIGHT JOIN categoria AS c
ON p.id_categoria = c.id_categoria