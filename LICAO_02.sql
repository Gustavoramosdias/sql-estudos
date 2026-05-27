-- Setup: copie e execute no PostgreSQL antes de resolver

DROP TABLE IF EXISTS pedidos CASCADE;

CREATE TABLE pedidos (
    id          SERIAL PRIMARY KEY,
    cliente     VARCHAR(50),
    produto     VARCHAR(50),
    valor       NUMERIC(10,2),
    criado_em   DATE
);

INSERT INTO pedidos (cliente, produto, valor, criado_em) VALUES
('Ana Lima',      'Notebook',  3500.00, '2024-01-05'),
('Bruno Melo',    'Monitor',    950.00, '2024-01-08'),
('Carla Souza',   'Teclado',    180.00, '2024-01-08'),
('Daniel Faria',  'Notebook',  3200.00, '2024-02-10'),
('Eduarda Reis',  'Mouse',       75.00, '2024-02-14'),
('Felipe Costa',  'Monitor',   1100.00, '2024-03-01'),
('Gisele Torres', 'Teclado',    220.00, '2024-03-15'),
('Hugo Mendes',   'Notebook',  3800.00, '2024-03-20'),
('Iara Pinto',    'Mouse',       90.00, '2024-04-02'),
('João Saraiva',  'Monitor',    870.00, '2024-04-18');

SELECT *
FROM pedidos;


-- Retorne os 5 pedidos mais antigos, mostrando apenas o cliente, o produto e a data. Renomeie criado_em para "Data".
SELECT 
	cliente,
	produto,
	criado_em AS Data
FROM pedidos
ORDER BY Data ASC
LIMIT 5;

-- Uma tela de sistema precisa exibir pedidos em páginas de 4 itens, ordenados por valor decrescente. 
-- Escreva a query que retorna a segunda página (itens 5 a 8). Exiba cliente, produto e valor com alias "Valor Pago".

SELECT
    cliente  AS "Cliente",
    produto  AS "Produto",
    valor    AS "Valor Pago"
FROM pedidos
ORDER BY valor DESC
LIMIT 4
OFFSET 4;


-- Você precisa gerar um relatório de ranking de teclados e mouses (apenas esses dois produtos), 
-- ordenado primeiro por produto em ordem alfabética e, dentro de cada produto, pelo valor do mais barato ao mais caro. Exiba: produto, cliente,
-- e uma coluna calculada chamada "Valor com Frete" que é o valor original acrescido de R$ 15,00 de frete fixo. Mostre apenas os 4 primeiros resultados desse ranking.

SELECT 
	produto,
	cliente,
	valor + 15 AS "Valor com Frete"
FROM pedidos
WHERE produto IN ('Mouse','Teclado')
ORDER BY produto ASC, valor ASC
LIMIT 4;
