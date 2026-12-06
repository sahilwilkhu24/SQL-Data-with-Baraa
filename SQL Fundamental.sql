SELECT TOP (1000) [id]
      ,[first_name]
      ,[country]
      ,[score]
  FROM [MyDatabase].[dbo].[customers]

  SELECT  TOP 2 * FROM customers ORDER BY score ASC

  SELECT country, SUM(score) AS total_score, count(id) AS total_customers FROM customers GROUP BY country HAVING count(id)>1

 SELECT country, AVG(score) as avg_score FROM customers WHERE score>0 GROUP BY country HAVING AVG(score)>430 ORDER BY AVG(score) DESC


  SELECT  TOP 2 * FROM orders ORDER BY order_date DESC

  SELECT id, country, 'phone_no' AS telephone_no FROM customers;

  SELECT order_id, sales, 'revenue'  FROM orders;


  CREATE TABLE persons(
  id INT NOT NULL,
  person_name VARCHAR(50),
  birth_date DATE NOT NULL,
  phone VARCHAR(15) NOT NULL,
  CONSTRAINT p_name PRIMARY KEY (id)
  )

DELETE FROM persons;

DROP TABLE persons;

SELECT TOP (1000) [id]
      ,[first_name]
      ,[country]
      ,[score]
  FROM [MyDatabase].[dbo].[customers]


INSERT INTO persons (id, person_name, emails, address)
SELECT id, first_name, 'UNKNOWN' AS email, 'NOTKNOWN' AS address FROM customers

SELECT * FROM customers;

SELECT * FROM customers WHERE score BETWEEN 400 AND 500;
SELECT * FROM customers WHERE id BETWEEN 3 AND 5;

SELECT * FROM customers WHERE id IN(2, 4, 6);
SELECT * FROM customers WHERE id IN(1, 3, 5);

SELECT * FROM customers WHERE country IN('Germany', 'IND');

SELECT * FROM customers WHERE first_name IN(' John','Sahil');

SELECT * FROM customers WHERE first_name =' John' AND score>400;

SELECT * FROM customers WHERE country IN('UK','IND');