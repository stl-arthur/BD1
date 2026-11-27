-- 1
SELECT p.nome AS produto, 
       c.nome AS categoria
FROM produtos AS p
INNER JOIN categoria AS c
ON p.id_categoria = c.id_categoria;

-- 2
SELECT p.nome AS produto, 
       p.preco,
       c.nome AS categoria
FROM produtos AS p
INNER JOIN categoria AS c
ON p.id_categoria = c.id_categoria
ORDER BY p.preco DESC;

-- 3
SELECT p.nome AS produto, 
       p.preco,
       c.nome AS categoria
FROM produtos AS p
INNER JOIN categoria AS c
ON p.id_categoria = c.id_categoria
WHERE c.nome = 'Informatica';

-- 4
SELECT p.nome AS produto, 
       p.preco,
       c.nome AS categoria
FROM produtos AS p
INNER JOIN categoria AS c
ON p.id_categoria = c.id_categoria
AND p.preco > 500;

-- 5
SELECT p.nome AS produto, 
       p.preco,
       c.nome AS categoria
FROM produtos AS p
INNER JOIN categoria AS c
ON p.id_categoria = c.id_categoria
WHERE c.nome = 'Informatica' OR c.nome = 'Móveis'
ORDER BY c.nome;