/*(Exercício 1) Conte quantos clientes da tabela sales.customers tem menos de 30 anos*/
SELECT count(*)
FROM sales.customers
WHERE (current_date - birth_date)/365 < 30

/*Informe a idade do cliente mais velho e mais novo da tabela sales.customers*/

SELECT 
       max(current_date - birth_date)/365 as idade
	   FROM sales.customers
SELECT 
       min(current_date - birth_date)/365 as idade
	   FROM sales.customers
	   
/*Selecione todas as informações do cliente mais rico da tabela sales.customers
-- (possívelmente a resposta contém mais de um cliente)*/
SELECT *
FROM sales.customers
WHERE income = (select max(income) from sales.customers)

/*
-- (Exercício 4) Conte quantos veículos de cada marca tem registrado na tabela sales.products
-- Ordene o resultado pelo nome da marca*/
SELECT brand, count(*) as total
FROM sales.products
GROUP BY brand
ORDER BY  brand ASC


/*-- (Exercício 5) Conte quantos veículos existem registrados na tabela sales.products
-- por marca e ano do modelo. Ordene pela nome da marca e pelo ano do veículo*/

SELECT brand, 
		model_year, 
		count(*) AS total
FROM sales.products
GROUP BY model_year , brand



/*(Exercício 6) Conte quantos veículos de cada marca tem registrado na tabela sales.products
-- e mostre apenas as marcas que contém mais de 10 veículos registrados*/
SELECT brand,
		count(*) as total_model
FROM sales.products
GROUP BY brand
HAVING COUNT (*) >10