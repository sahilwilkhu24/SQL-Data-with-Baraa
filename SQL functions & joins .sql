
SELECT 
OrderID, 
CreationTime,
FORMAT(CreationTime, 'dd') days,
FORMAT(CreationTime, 'ddd') day_name,
FORMAT(CreationTime,'MMMM') month,
DATEPART(QUARTER, CreationTime) quaters,
FORMAT(CreationTime, 'yyyy') year,
FORMAT(CreationTime, 'HH:mm:ss') time
FROM Sales.OrdersArchive

SELECT OrderID, CreationTime, 'Day  '+ FORMAT(CreationTime,'ddd  MMMM')+ '  Q'+ DATENAME(QUARTER, CreationTime)+ '  '+ FORMAT(CreationTime, 'yyyy  hh:mm:ss  tt') AS Custom_Format FROM Sales.OrdersArchive


SELECT  DATETRUNC(HOUR,CreationTime) creation_time, COUNT(*) orders FROM Sales.OrdersArchive GROUP BY DATETRUNC(HOUR,CreationTime)

SELECT FORMAT(CreationTime, 'yyyy - MMM - hh tt') AS creation_time, COUNT(*) AS orders FROM Sales.OrdersArchive GROUP BY FORMAT(CreationTime, 'yyyy - MMM - hh tt')

SELECT CONVERT(INT, '345') [String to int]

SELECT CONVERT(text, '456') [Int TO text]

SELECT  CreationTime AS date_time, CONVERT(date, CreationTime) [datetime to date] FROM Sales.OrdersArchive 

SELECT CreationTime, CONVERT(VARCHAR , CreationTime) [Date_time to varchar] FROM Sales.OrdersArchive

SELECT CreationTime, FORMAT(CreationTime, 'yyyy-MMM-ddd', 'zh-CH') new_format FROM Sales.OrdersArchive


SELECT CAST('123' AS INT) [STRING TO INT],
       CAST('345' AS varchar) [INT TO STRING],
       CAST(OrderDate AS varchar) [DATE TO STRING],
       CAST(CreationTime AS date) [DATE_TIME TO DATE]
FROM Sales.OrdersArchive

SELECT * FROM Sales.OrdersArchive

SELECT OrderDate, 
       DATEADD(YEAR, 2, OrderDate) AS [YEAR ADDITION],
       DATEADD(YEAR, -3, OrderDate) [YEAR SUBSTRACTION],
       DATEADD(MONTH, 4, OrderDate) [MONTH ADDITION],
       DATEADD(MONTH, -2, OrderDate) [MONTH SUBSTRACTION],
       DATEADD(DAY, 7, OrderDate) [DAY ADDITION]

FROM Sales.OrdersArchive

SELECT EmployeeID, FirstName, BirthDate, GETDATE() [PRESENT DATE], DATEDIFF(YEAR, BirthDate, GETDATE()) [AGE OF THE EMPLOYEE]  FROM Sales.Employees ORDER BY DATEDIFF(YEAR, BirthDate, GETDATE()) 
SELECT * FROM Sales.Orders


SELECT FORMAT(OrderDate, 'MMMM' ) [ORDER DATE],  AVG(DATEDIFF(DAY, OrderDate, ShipDate)) [AVG SHIPPING TIME IN DAYS] FROM Sales.OrdersArchive GROUP BY FORMAT(OrderDate, 'MMMM')

SELECT  AVG(DATEDIFF(DAY, OrderDate, ShipDate)) [SHIPPED DATE] FROM Sales.OrdersArchive GROUP BY AVG(DATEDIFF(DAY, OrderDate, ShipDate))

SELECT OrderID, OrderDate, LAG(OrderDate) OVER (ORDER BY OrderDate) [PREVIOUS DATE], DATEDIFF(DAY, LAG(OrderDate) OVER (ORDER BY OrderDate), OrderDate ) [DIFFERENCE BETWEEN ORDER AND PREVIOUS DATE] FROM SALES.Orders

SELECT EmployeeID,  BirthDate, GETDATE() [PRESENT DATE], DATEDIFF(YEAR,  BirthDate, GETDATE()) [AGE OF THE EMPLOYEE] FROM Sales.Employees

SELECT FORMAT(OrderDate, 'yyyy MMMM') [ORDER DATE], AVG(DATEDIFF(DAY,OrderDate,ShipDate)) [AVG SHIPPING DURATION IN DAYS] FROM Sales.Orders GROUP BY FORMAT(OrderDate, 'yyyy MMMM')

SELECT FORMAT(OrderDate, 'MMMM') [MONTHS], COUNT(*) [NO OF ORDERS] FROM Sales.OrdersArchive GROUP BY FORMAT(OrderDate, 'MMMM')

SELECT OrderDate, LAG(OrderDate) OVER (ORDER BY OrderDate) [Previous Date], DATEDIFF(DAY, LAG(OrderDate) OVER (ORDER BY OrderDate),OrderDate) [DIFFERENCE IN DAYS] FROM SALES.OrdersArchive

SELECT ISDATE(234) [DATE CHECK],
       ISDATE(2025) [DATE CHECK],
       ISDATE(2025-02-24) [DATE CHECK],
       ISDATE(24-02-2025) [DATE CHECK]


SELECT CustomerID, FirstName, LastName,  CONCAT(FirstName,'  ' ,LastName) [Full Name], Score, COALESCE(Score, '0') + 10 [Scores With Bonus] FROM Sales.Customers
SELECT CustomerID, COALESCE(Score, '0') [Scores] FROM Sales.Customers ORDER BY COALESCE(Score, '0') DESC

SELECT CustomerID, Score, COALESCE(Score, 100000) FROM Sales.Customers ORDER BY COALESCE(Score, 100000)


SELECT CustomerID, 
Score
FROM Sales.Customers ORDER BY CASE WHEN SCORE IS NULL THEN 1 ELSE 0 END ASC
SELECT OrderID, Quantity, Sales FROM Sales.Orders


 SELECT OrderID, Quantity, Sales, Sales/NULLIF(Quantity, '0') [Price]  FROM Sales.Orders

 SELECT * FROM Sales.Customers WHERE Score IS NULL

 SELECT * FROM Sales.Customers WHERE SCORE IS NOT NULL

 SELECT * FROM Sales.Customers
 SELECT * FROM Sales.Orders


 SELECT c.*, o.OrderID
 FROM Sales.Customers AS c
 LEFT JOIN Sales.Orders AS o
 ON c.CustomerID=o.CustomerID
 WHERE o.OrderID IS NULL

 SELECT * 
 FROM Sales.Customers c
 LEFT JOIN Sales.Orders o
 ON c.CustomerID=o.CustomerID
 WHERE o.CustomerID IS NOT NULL



SELECT  Score,  AVG(Score)[AVG SCORE OF CUSTOMERS]  FROM Sales.Customers GROUP BY SCORE


      SELECT CustomerID, Score, AVG(SCORE) OVER () [Avg Scores] FROM Sales.Customers
      
      SELECT 
      CustomerID,
      Score [Score 1],
      AVG(Score) OVER () [Avg Score 1],
      ISNULL(Score, '0') [Score 2], 
      AVG(ISNULL(Score, '0')) OVER () [Avg Scores 2] 
      FROM Sales.Customers

      
   SELECT ISNULL(LastName, 'UNKNOWN') FROM Sales.Employees

  SELECT REPLACE(BirthDate, '-', '/') AS new_date FROM Sales.Employees


  SELECT * FROM Sales.Employees

  SELECT EmployeeID, UPPER(FirstName) AS first_name, LOWER(LastName) AS last_name, UPPER(CONCAT(FirstName,'  ', LastName)) AS full_name FROM Sales.Employees

    SELECT BirthDate, REPLACE(BirthDate, '-', '/') AS new_birth_date FROM Sales.Employees


      SELECT LastName, ISNULL(LastName, 0) AS new_last_name FROM Sales.Employees

      SELECT 435.872 AS num, ROUND(435.872, 1) AS r_1


      SELECT 435.872 AS num, ROUND(435.872, 0) AS r_0
       
       SELECT ABS(127.09) AS absolute_value
