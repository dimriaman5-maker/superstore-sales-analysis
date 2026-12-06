 -- ==========================================
-- SQL DATA ANALYST PROJECT DATABASE
-- ==========================================

-- 1. Create database
DROP DATABASE IF EXISTS analyst_practice;

CREATE DATABASE analyst_practice;

USE analyst_practice;


-- ==========================================
-- 2. Create Customers table
-- ==========================================

CREATE TABLE Customers (
    CustomerID VARCHAR(10) PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50),
    Segment VARCHAR(30)
);


-- ==========================================
-- 3. Insert Customers
-- ==========================================

INSERT INTO Customers (CustomerID, CustomerName, City, Segment)
VALUES
('C001', 'Aman', 'Delhi', 'Consumer'),
('C002', 'Rahul', 'Mumbai', 'Corporate'),
('C003', 'Priya', 'Jaipur', 'Consumer'),
('C004', 'Neha', 'Pune', 'Home Office'),
('C005', 'Arjun', 'Delhi', 'Consumer'),
('C006', 'Sneha', 'Bangalore', 'Corporate');


-- ==========================================
-- 4. Create Orders table
-- ==========================================

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID VARCHAR(10),
    Category VARCHAR(30),
    Product VARCHAR(50),
    Sales DECIMAL(10,2),
    Profit DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(5,2)
);


-- ==========================================
-- 5. Insert Orders
-- ==========================================

INSERT INTO Orders
(OrderID, CustomerID, Category, Product, Sales, Profit, Quantity, Discount)
VALUES
(1001, 'C001', 'Technology', 'Laptop', 5000.00, 800.00, 2, 0.10),
(1002, 'C002', 'Furniture', 'Chair', 1200.00, 250.00, 4, 0.20),
(1003, 'C001', 'Office Supplies', 'Printer Paper', 500.00, 100.00, 10, 0.05),
(1004, 'C003', 'Technology', 'Monitor', 3000.00, 600.00, 3, 0.15),
(1005, 'C004', 'Furniture', 'Table', 2500.00, 400.00, 2, 0.25),
(1006, 'C005', 'Technology', 'Keyboard', 800.00, 150.00, 5, 0.10),
(1007, 'C002', 'Office Supplies', 'Notebook', 300.00, 60.00, 12, 0.05),
(1008, 'C003', 'Furniture', 'Desk', 4000.00, 700.00, 2, 0.10),
(1009, 'C006', 'Technology', 'Phone', 4500.00, 900.00, 3, 0.20),
(1010, 'C001', 'Furniture', 'Chair', 1500.00, 300.00, 5, 0.15),
(1011, 'C005', 'Office Supplies', 'Pen Set', 200.00, 40.00, 20, 0.00),
(1012, 'C006', 'Technology', 'Tablet', 3500.00, 650.00, 2, 0.10);


-- ==========================================
-- 6. Create a second table for JOIN practice
-- ==========================================

CREATE TABLE Products (
    ProductID VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(30),
    UnitPrice DECIMAL(10,2)
);


-- ==========================================
-- 7. Insert Products
-- ==========================================

INSERT INTO Products (ProductID, ProductName, Category, UnitPrice)
VALUES
('P001', 'Laptop', 'Technology', 5000.00),
('P002', 'Chair', 'Furniture', 300.00),
('P003', 'Printer Paper', 'Office Supplies', 50.00),
('P004', 'Monitor', 'Technology', 1000.00),
('P005', 'Table', 'Furniture', 1250.00),
('P006', 'Keyboard', 'Technology', 160.00),
('P007', 'Notebook', 'Office Supplies', 25.00),
('P008', 'Desk', 'Furniture', 2000.00),
('P009', 'Phone', 'Technology', 1500.00),
('P010', 'Pen Set', 'Office Supplies', 10.00),
('P011', 'Tablet', 'Technology', 1750.00);


-- ==========================================
-- 8. Check that everything was created
-- ==========================================


SELECT * FROM Orders;
SELECT Product , Sales FROM Orders;
SELECT CustomerID , Category , Profit FROM Orders;
SELECT * FROM 	Orders WHERE Category = 'Technology';
SELECT * FROM   Orders WHERE Sales >2000;
SELECT Product , Sales FROM Orders WHERE Category = 'Furniture';
SELECT * FROM Orders  ORDER BY Sales DESC;
SELECT Product , Sales  FROM Orders ORDER BY Sales ASC;
SELECT * FROM Orders WHERE Category ='Technology' ORDER BY Profit DESC;
SELECT * FROM Orders ORDER BY Sales DESC LIMIT 5;
SELECT * FROM Orders ORDER BY Profit DESC LIMIT 3;
SELECT * FROM Orders ORDER BY Sales ASC LIMIT 5;
SELECT SUM(Sales) FROM Orders ; 
SELECT AVG(Sales) FROM Orders;
SELECT MAX(Profit) FROM Orders;
SELECT MIN(Sales) FROM Orders;
SELECT COUNT(*) AS TotalOrders FROM Orders;
SELECT COUNT(CustomerID) FROM Orders;
SELECT Category , SUM(Sales) FROM Orders GROUP BY Category ;
SELECT Category , AVG(Profit) FROM Orders GROUP BY Category;
SELECT Category , COUNT(*) AS Number_Of_Orders FROM  Orders GROUP BY  Category;
SELECT CustomerID , SUM(Sales) FROM Orders GROUP BY CustomerID;
SELECT CustomerID , SUM(Profit) FROM Orders GROUP BY  CustomerID;
SELECT Customers.Segment , AVG(Orders.Sales) FROM Orders INNER JOIN Customers  ON Orders.CustomerID = Customers.CustomerID GROUP BY Customers.Segment;
SELECT Category FROM Orders GROUP BY Category HAVING SUM(Sales)>5000;
SELECT Category FROM Orders GROUP BY Category  HAVING  AVG(Profit)>300;
SELECT CustomerID FROM Orders GROUP BY CustomerID HAVING COUNT(OrderID)>1;
SELECT CustomerID FROM Orders GROUP BY CustomerID HAVING SUM(Sales)>3000;
SELECT Category , AVG(Sales) FROM Orders GROUP BY Category HAVING  AVG(Sales)>1000 ; 
SELECT Orders.OrderID , Customers.CustomerName , Orders.Sales FROM Orders INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID;
SELECT Customers.CustomerName , Customers.City , Orders.Sales , Orders.Profit FROM Orders INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID;
SELECT Customers.CustomerName , Orders.Product , Orders. Sales FROM Orders INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID;
SELECT Customers.CustomerName , Orders.OrderID FROM Customers LEFT JOIN Orders ON Orders.CustomerID = Customers.CustomerID;
SELECT Customers.CustomerName , Orders.OrderID , Orders.Sales  FROM Orders RIGHT JOIN Customers ON Orders.CustomerID = Customers.CustomerID;
SELECT Customers.CustomerName ,SUM(Orders.Sales) AS TotalSales FROM Orders INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID GROUP BY Customers.CustomerName;
SELECT Customers.CustomerName , SUM(Orders.Sales)FROM Orders INNER JOIN  Customers ON Orders.CustomerID = Customers.CustomerID GROUP BY Customers.CustomerName HAVING SUM(Orders.Sales)>3000;
SELECT C.CustomerName , C.City FROM Customers AS C;
SELECT O.Product , O.Sales FROM Orders AS O;
SELECT C.CustomerName , O.Product , O.Sales FROM Orders AS O INNER JOIN Customers AS C On O.CustomerID = C.CustomerID;
SELECT C.CustomerName , SUM(O.Sales) AS TotalSales FROM Orders AS O INNER JOIN Customers AS  C ON C.CustomerID = O.CustomerID GROUP BY  C.CustomerName;
SELECT C.CustomerName , SUM(O.Sales) AS TotalSales FROM Orders AS O INNER JOIN Customers AS C ON O.CustomerID = C.CustomerID GROUP BY C.CustomerName ORDER BY TotalSales DESC LIMIT 3;
SELECT Category  , SUM(Sales)  FROM Orders  WHERE (Sales) >500 GROUP BY Category;
SELECT Category  , AVG(Profit) FROM Orders GROUP BY Category HAVING AVG(Profit) >0 ;
SELECT CustomerID , SUM(Sales) FROM Orders WHERE SUM(Sales)>1000 GROUP BY CustomerID;
SELECT CustomerID , SUM(Sales) FROM Orders GROUP BY CustomerID HAVING SUM(Sales)>3000;
SELECT CustomerID , SUM(Sales) AS TOTALSALES FROM Orders WHERE Sales >500  GROUP BY CustomerID  ORDER BY TOTALSALES DESC LIMIT 3;
SELECT DISTINCT CustomerID FROM Orders;
SELECT COUNT(DISTINCT CustomerID) AS TOTALCUSTOMER FROM Orders;
SELECT DISTINCT Category FROM Orders;
SELECT COUNT(DISTINCT Category) FROM Orders;
SELECT  COUNT(DISTINCT CustomerID) FROM Orders;
SELECT OrderID , Category FROM Orders WHERE Category In ('Technology' , 'Furniture');
SELECT OrderID , Sales FROM Orders WHERE Sales BETWEEN 1000 AND 5000;
SELECT Product , Sales FROM Orders WHERE Category IN ('Technology' , 'Furniture' , 'Office Supplies');
SELECT OrderID , Profit  FROM Orders WHERE Profit BETWEEN 500 AND 2000 ORDER BY Profit DESC;
SELECT Category ,Sales FROM Orders WHERE Category IN ('Technology' , 'Furniture') AND Sales BETWEEN 1000 AND 5000;
SELECT Product ,Sales FROM Orders WHERE Category = 'Technology' AND Sales > 2000;
SELECT Product ,Profit FROM Orders WHERE Category IN ('Technology' , 'Office  Supplies') AND Profit >500 ; 
SELECT OrderID , Category , Sales FROM Orders WHERE Category IN ('Technology' , 'Furniture') AND Sales BETWEEN 1000 AND 5000 ORDER BY Sales DESC;
SELECT CustomerID , Sales , Profit FROM Orders WHERE Sales >2000 AND Profit >500 ;
SELECT Category , Sales FROM Orders WHERE Category IN ('Technology' , 'Furniture') AND Sales BETWEEN 1000 AND 10000 ORDER BY Sales DESC LIMIT 5;
SELECT Category FROM Orders WHERE product LIKE '%Chair%';
SELECT Category  FROM Orders WHERE product LIKE 'Office%';
SELECT Category  FROM Orders WHERE product LIKE '%Phone';
SELECT Category , Sales  FROM Orders WHERE product  LIKE '%Table%' ORDER BY  Sales DESC; 
SELECT Category , Sales FROM Orders WHERE product LIKE '%Book%' AND Sales >500 ;
SELECT Category  FROM Orders WHERE product LIKE '%Desk%'; 
SELECT Category FROM Orders WHERE product LIKE 'Canon%';
SELECT Category FROM Orders WHERE product LIKE '%SET';
SELECT Category , Sales FROM Orders WHERE product LIKE '%phone%' AND Sales >1000 ; 
SELECT Category ,Sales FROM Orders WHERE product LIKE '%Chair%' AND Sales  BETWEEN 500 AND 5000 ORDER BY Sales DESC LIMIT 5;
SELECT CASE WHEN Sales >= 5000 THEN 'HIGH'  WHEN SALES >= 2000 THEN 'MEDIUM' ELSE 'LOW'  END AS SALESLEVEL ,
SUM(Sales) AS TOTALSALES FROM Orders GROUP BY CASE WHEN Sales >= 5000 THEN 'HIGH'  WHEN SALES >= 2000 THEN 'MEDIUM' ELSE 'LOW' END;
SELECT  CASE WHEN Profit >0 THEN 'PROFIT' WHEN Profit <0 THEN 'LOSS' ELSE 'NO PROFIT/LOSS' END AS PROFITSTATUS,
COUNT(*) AS NUMBEROFPROFIT FROM Orders GROUP BY CASE WHEN Profit >0 THEN 'PROFIT' WHEN Profit <0 THEN 'LOSS' ELSE 'NO PROFIT/LOSS'END;
SELECT  CASE WHEN Sales >=3000 THEN 'LARGE' WHEN Sales >= 1000 THEN 'MEDIUM' ELSE 'SMALL' END AS ORDERSIZE ,
COUNT(*) AS NUMBEROFORDERS FROM Orders   GROUP BY CASE WHEN Sales >=3000 THEN 'LARGE' WHEN Sales >= 1000 THEN 'MEDIUM' ELSE 'SMALL'END;
SELECT SUM(CASE WHEN Category = 'Technology' THEN Sales END )AS TECHNOLOGYSALES FROM Orders;
SELECT SUM(CASE WHEN Category = 'Furniture' THEN Sales END )AS FURNITURESALES FROM Orders;
SELECT SUM(CASE WHEN Category = 'Technology' THEN Sales END) AS TECHNOLOGYSALES , SUM(CASE WHEN Category = 'Furniture' THEN Sales END )AS FURNITURESALES FROM Orders;
SELECT SUM(CASE WHEN Category = 'Technology' THEN Sales END )AS TECHNOLOGYSALES ,
SUM(CASE WHEN Category = 'Furniture' THEN Sales END )AS FURNITURESALES ,
SUM(CASE WHEN Category = 'Office Supplies' THEN Sales END) AS OFFICESUPPLIESSALES FROM Orders;
SELECT Category ,SUM(Sales) , SUM(Profit) , COUNT(*) , AVG(Sales) FROM Orders GROUP BY Category;
SELECT Category , SUM(Sales) , SUM(Profit) , COUNT(OrderID) FROM Orders GROUP BY Category HAVING SUM(Sales) > 5000;
SELECT C.CustomerName , SUM(Sales) AS TOTALSALES FROM Orders AS O INNER JOIN Customers AS C ON C.CustomerID = O.CustomerID GROUP BY C.CustomerName  HAVING SUM(Sales) >3000 ORDER BY SUM(Sales) DESC LIMIT 3;
SELECT C.CustomerName ,SUM(Profit) AS TOTALPROFIT FROM Orders AS O INNER JOIN Customers AS C ON C.CustomerID = O.CustomerID GROUP BY C.CustomerName HAVING SUM(Profit) > 500  ORDER BY SUM(Profit) DESC LIMIT 3;
SELECT Category , AVG(Profit) AS AVERAGEPROFIT FROM Orders GROUP BY Category HAVING AVG(Profit) >200  ORDER BY AVG(Profit) DESC LIMIT 3;
SELECT C.CustomerName , SUM(O.Profit) AS TOTALPROFIT FROM Orders AS O INNER JOIN Customers AS C ON C.CustomerID = O.CustomerID  WHERE Sales >1000 GROUP BY C.CustomerName HAVING SUM(O.Profit) >500 ORDER  BY TOTALPROFIT DESC LIMIT 5;
SELECT Category , SUM(Sales) AS TOTALSALES FROM Orders WHERE Profit>0 GROUP BY Category HAVING SUM(Sales) >5000 ORDER BY TOTALSALES DESC LIMIT 3;
SELECT * FROM Orders WHERE Sales > (SELECT  AVG(Sales) FROM Orders );
SELECT * FROM Orders WHERE Profit >( SELECT AVG(Profit) FROM Orders);
SELECT * FROM Orders WHERE Sales <(SELECT MAX(Sales) FROM Orders);
SELECT * FROM Orders WHERE Profit = (SELECT MIN(Profit) FROM Orders);
SELECT OrderID , Product , Sales FROM Orders WHERE Sales > (SELECT AVG(Sales) FROM Orders);
SELECT * FROM Orders WHERE CustomerID IN ( SELECT CustomerID FROM Orders GROUP BY CustomerID HAVING COUNT(*) > 1 );
SELECT * FROM Orders WHERE CustomerID IN (SELECT CustomerID FROM Orders GROUP BY CustomerID HAVING SUM(Sales) >3000);
SELECT * FROM Orders WHERE CustomerID IN (SELECT CustomerID FROM Orders GROUP BY CustomerID HAVING SUM(Profit) >500);
SELECT CustomerID , TOTALSALES FROM (SELECT CustomerID , SUM(Sales) AS TOTALSALES FROM Orders GROUP BY CustomerID ) AS CUSTOMERTOTALS WHERE TOTALSALES >3000;
SELECT CustomerID , AVERAGEPROFIT FROM (SELECT CustomerID , AVG(Profit) AS AVERAGEPROFIT FROM Orders GROUP BY CustomerID) AS CUSTOMERPROFIT WHERE AVERAGEPROFIT >200 ; 
SELECT CustomerID,AVG(Profit) AS AverageProfit FROM Orders GROUP BY CustomerID ORDER BY AverageProfit DESC LIMIT 1;
SELECT CustomerID , AVG(SALES) AS AVERAGESALES FROM Orders GROUP BY CustomerID
HAVING AVG(SALES)>(SELECT AVG(AVERAGESALES) FROM(SELECT CustomerID , AVG(Sales) AS AVERAGESALES FROM Orders  GROUP BY CustomerID ) 
AS CUSTOMERAVERAGES);
WITH CUSTOMERTOTALS AS  (SELECT CustomerID , SUM(Sales) AS TOTALSALES FROM Orders GROUP BY CustomerID) 
SELECT *FROM CUSTOMERTOTALS ;
WITH  CUSTOMERTOTALS AS  ( SELECT CustomerID , SUM(Sales) AS TOTALSALES FROM Orders  GROUP BY CustomerID )
SELECT CUSTOMERID , TOTALSALES FROM CUSTOMERTOTALS WHERE TOTALSALES>3000;
WITH CUSTOMERTOTALS AS ( SELECT CustomerID , SUM(Sales) AS TOTALSALES FROM Orders GROUP BY CustomerID )
SELECT CUSTOMERID , TOTALSALES FROM CUSTOMERTOTALS ORDER BY TOTALSALES DESC LIMIT 3;
WITH CUSTOMERTOTALS AS( SELECT CustomerID ,SUM(Sales) AS TOTALSALES FROM Orders GROUP BY CustomerID)
SELECT CUSTOMERID , TOTALSALES FROM CUSTOMERTOTALS HAVING TOTALSALES >3000 LIMIT 3 ; 
WITH CUSTOMERTOTALS AS ( SELECT CustomerID , SUM(Sales)  AS TOTALSALES FROM Ordes GROUP BY CustomerID)
SELECT CustomerName, TOTALSALES FROM CUSTOMERTOTALS INNER JOIN Customers ON CUSTOMERTOTALS.CUSTOMERID = Customers.CUSTOMERID
ORDER BY TOTALSALES DESC LIMIT 5;
WITH CUSTOMERTOTALS AS ( SELECT CustomerID , SUM(PROFIT) AS TOTALPROFIT FROM Orders GROUP BY CustomerID)
SELECT CustomerName , TOTALPROFIT FROM CUSTOMERTOTALS INNER JOIN Customers ON CUSTOMERTOTALS.CustomerID = Customers.CUSTOMERID 
HAVING TOTALPROFIT >500 ORDER BY TOTALPROFIT DESC LIMIT 3 ;
WITH CATEGORYTOTALS AS ( SELECT CATEGORY, SUM(PROFIT) AS TOTALPROFIT FROM ORDERS GROUP BY CATEGORY)
SELECT CATEGORY , TOTALPROFIT FROM CATEGORYTOTALS WHERE TOTALPROFIT >1000 ORDER BY TOTALPROFIT DESC LIMIT 5;
WITH CUSTOMERTOTALS AS (SELECT CustomerID , SUM(Sales) AS TOTALSALES FROM Orders WHERE PROFIT >0 GROUP BY CustomerID)
SELECT CustomerName , TOTALSALES FROM CUSTOMERTOTALS INNER JOIN Customers  ON CUSTOMERTOTALS.CUSTOMERID = Customers.CUSTOMERID
WHERE TOTALSALES > 3000 ORDER BY TOTALSALES DESC LIMIT 3;
WITH CUSTOMERTOTALS AS (SELECT CustomerID , SUM(Sales) TOTALSALES, SUM(Profit) AS TOTALPROFIT FROM Orders GROUP BY CustomerID)
SELECT CustomerName , TOTALSALES , TOTALPROFIT FROM CUSTOMERTOTALS INNER JOIN Customers ON  CUSTOMERTOTALS.CUSTOMERID = CUSTOMERS.CUSTOMERID
WHERE TOTALSALES > 3000 ORDER BY TOTALSALES DESC LIMIT 3;

SELECT OrderID , Product , Sales , ROW_NUMBER() OVER(ORDER BY Sales DESC) AS ROWNUMBER FROM Orders;
SELECT CustomerID , OrderID , Sales ,ROW_NUMBER() OVER(PARTITION BY CustomerID ORDER BY Sales DESC) AS ROWNUMBER FROM Orders;
WITH RANKEDORDERS AS (SELECT CustomerID , OrderID , Sales ,ROW_NUMBER() OVER(PARTITION BY CustomerID ORDER BY Sales DESC) AS ROWNUMBER FROM Orders )
SELECT CustomerID , OrderID , Sales FROM RANKEDORDERS WHERE ROWNUMBER = 1;
SELECT OrderID , Sales , RANK() OVER (ORDER BY Sales DESC) AS SALESRANK FROM Orders;
SELECT OrderID , Sales , DENSE_RANK() OVER(ORDER BY Sales DESC) AS SALESRANK FROM Orders;
SELECT Category , OrderID , Sales , RANK() OVER( PARTITION BY Category ORDER BY Sales DESC) AS CATEGORYRANK FROM Orders;
WITH CATEGORYTOTALS AS (SELECT Category , OrderID , Sales , RANK () OVER(PARTITION BY Category ORDER BY Sales DESC) AS CATEGORYRANK FROM Orders)
SELECT Category , OrderID , Sales FROM CATEGORYTOTALS WHERE CATEGORYRANK = 1;
WITH CUSTOMERRANK AS ( SELECT CustomerID , OrderID , Profit , RANK() OVER(PARTITION BY CustomerID ORDER BY PROFIT DESC) AS CUSTOMERRANK FROM Orders)
SELECT CustomerID , OrderID , Profit FROM CUSTOMERRANK WHERE CUSTOMERRANK = 1 ;
WITH CATEGORYRANK AS (SELECT Category , OrderID , Profit , DENSE_RANK() OVER(PARTITION BY Category ORDER BY Profit DESC) AS PROFITRANK FROM Orders)
SELECT Category , OrderID , Profit FROM CATEGORYRANK WHERE PROFITRANK<=3 ;
WITH CUSTOMERRANK AS ( SELECT CustomerID , OrderID , Sales , DENSE_RANK() OVER(PARTITION BY CustomerID ORDER BY Sales DESC) AS SALESRANK FROM Orders)
SELECT CustomerID , OrderID , Sales FROM CUSTOMERRANK WHERE SALESRANK<=2;

WITH CUSTOMERRANK AS(SELECT CustomerID , OrderID , Profit , RANK() OVER(PARTITION BY CustomerID ORDER BY Profit DESC) AS PROFITRANK FROM Orders)
SELECT CustomerName , OrderID , Profit FROM CUSTOMERRANK INNER JOIN CUSTOMERS ON CUSTOMERRANK.CUSTOMERID = CUSTOMERS.CUSTOMERID WHERE PROFITRANK = 1  ;

WITH CATEGORYRANK AS ( SELECT Category , Product , Sales , DENSE_RANK() OVER( PARTITION BY Category ORDER BY Sales DESC) AS SALESRANK FROM Orders)
SELECT Category , Product , Sales	 FROM CATEGORYRANK  WHERE SALESRANK <= 2;

SELECT OrderID , Sales , SUM(Sales) OVER (ORDER BY OrderID) AS RUNNINGTOTAL FROM Orders;
SELECT CustomerID , OrderId , Sales , SUM(Sales) OVER ( PARTITION BY CustomerID  ORDER BY OrderID ASC) AS RUNNINGTOTAL FROM  Orders;
SELECT Category , OrderID , Profit , SUM(Profit) OVER ( PARTITION BY Category ORDER BY OrderID ASC) AS RUNNINGTOTAL FROM Orders;
SELECT Customers.CustomerName , Orders.OrderID ,Orders.Sales , SUM(Orders.Sales) OVER (PARTITION BY Orders.CustomerId ORDER BY Orders.OrderID ASC) AS RUNNINGTOTAL 
FROM Orders INNER JOIN CUSTOMERS ON ORDERS.CUSTOMERID = CUSTOMERS.CUSTOMERID;

SELECT OrderID , Sales , AVG(Sales) OVER ( ORDER BY OrderID ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS MOVINGAVERAGE FROM Orders;
SELECT CustomerID , OrderID , Sales , AVG(Sales) OVER ( PARTITION BY CustomerID ORDER BY OrderID ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS MOVINGAVERAGE FROM Orders;
SELECT OrderID , Sales , ( Sales / SUM(Sales) OVER() * 100 ) AS SALESPERCENTAGE FROM Orders;
SELECT Category , OrderID , Sales , Sales/SUM(Sales) OVER (PARTITION BY Category) *100 AS CATEGORYSALESPERCENTAGE FROM Orders;
SELECT CustomerID , OrderId , Sales , Sales / SUM(Sales) OVER ( PARTITION BY CustomerID ) * 100 AS CUSTOMERSALESPERCENTAGE FROM Orders;
SELECT Category , OrderId , Sales , RANK() OVER( PARTITION BY Category ORDER BY Sales DESC) AS CATEGORYRANK , Sales / SUM(Sales) OVER(PARTITION BY Category) * 100 AS CATEGORYSALESPERCENTAGE FROM Orders;
SELECT CustomerID , OrderID , Sales , RANK() OVER( PARTITION BY CustomerID ORDER BY Sales DESC) AS SALESRANK , Sales / SUM(Sales) OVER(PARTITION BY CustomerID) *100 AS SALESPERCENTAGE , 
SUM(Sales) OVER ( PARTITION BY CustomerID ORDER BY  OrderID) AS RUNNINGTOTAL FROM Orders;

SELECT OrderID , OrderDate , YEAR(ORDERDATE)  AS OrderYear, MONTH(ORDERDATE) AS OrderMonth , DAY(ORDERDATE) AS OrderDay FROM Orders;

SELECT ProductName , UPPER(ProductName) FROM Products;
SELECT ProductName , LENGTH(ProductName) FROM Products;
SELECT ProductName , LOWER(ProductName) FROM Products;
SELECT SUBSTR(ProductName , 1, 4) FROM Products;
SELECT CONCAT(' Pen Set' ,' ', 'Office Supplies') FROM Products;
SELECT LEFT( ProductName , 3) FROM Products;
SELECT RIGHT (ProductName, 3) FROM Products;
SELECT TRIM( BOTH ' ' FROM '  OFFICESUPPLIES  ') AS TRIMSPACES FROM Products;
SELECT REPLACE(PRODUCTNAME, 'OFFICE SUPPLIES' , 'DESK' ) AS UPDATED_DESCRIPTION FROM Products;
SELECT ProductName , LENGTH(ProductName) AS PRODUCTLENGTH , LEFT( ProductName, 5 ) AS FIRSTFIVE FROM Products;
SELECT ProductName , CONCAT( ProductName , '-Product') AS PRODUCTLABEL FROM Products;

SELECT Product, COALESCE(Profit , 0) AS PROFIT FROM Orders;
SELECT Product , IFNULL( Discount ,  0) AS DISCOUNT FROM Orders;
SELECT Product , Sales, Profit  , COALESCE( PROFIT , 0) AS PROFITAFTERNULL FROM Orders;
SELECT OrderID , Product , PROFIT  FROM Orders WHERE Profit IS NULL;
SELECT  OrderID , Product , Profit  FROM Orders  WHERE Profit IS NOT NULL ;
SELECT  Sales / NULLIF (Quantity , 0)  AS SALESPERUNIT FROM Orders;
SELECT COALESCE (CustomerID , CustomerName , CustomerPhone)  AS CONTACT FROM Customers;
SELECT COALESCE( AVG(PROFIT) , 0) AS AVERAGEPROFIT  FROM Orders;
SELECT OrderID , Sales, Profit,COALESCE(Profit,0)/NULLIF(Sales, 0)* 100 AS PROFITMARGIN FROM Orders;

SELECT C.CustomerName, O.OrderID , O.Sales FROM Orders AS O INNER JOIN Customers AS C ON O.CustomerID = C.CustomerID;
SELECT C.CustomerName , SUM(O.Sales) AS TOTALSALES FROM Orders AS O INNER JOIN Customers AS C ON O.CustomerID = C.CustomerID GROUP BY CustomerName;
SELECT C.CustomerName , O.CustomerID FROM Customers AS C LEFT JOIN Orders AS O ON C.CustomerID = O.CustomerID WHERE O.OrderID IS NULL ; 
SELECT  DISTINCT C.CustomerName , O.CustomerID FROM Customers AS C INNER JOIN Orders AS O ON C.CustomerID = O.CustomerID ;
SELECT C.CustomerName , COUNT(O.OrderID) AS NUMBEROFORDERS FROM Orders AS O INNER JOIN Customers AS C ON C.CustomerID = O.CustomerID GROUP BY CustomerName ORDER BY NUMBEROFORDERS DESC;
SELECT C.CustomerName , SUM(O.Sales) AS TOTALSALES FROM Orders AS O INNER JOIN Customers AS C ON  O.CustomerID = C.CustomerID GROUP BY CustomerName ORDER BY TOTALSALES DESC LIMIT 5;
SELECT C.CustomerName , SUM(O.Profit) AS TOTALPROFIT  FROM Orders AS O INNER JOIN Customers AS C ON O.CustomerID = C.CustomerID GROUP BY CustomerName HAVING TOTALPROFIT > 500 ORDER  BY TOTALPROFIT DESC LIMIT 3;
SELECT DISTINCT C.CustomerName , O.Category  FROM Orders AS O INNER JOIN Customers AS C ON C.CUSTOMERID = O.CUSTOMERID WHERE O.Category = 'Technology' ;
SELECT C.CustomerName , SUM(O.Sales) AS TOTALSALES , SUM(O.PROFIT) AS TOTALPROFIT FROM Orders AS O INNER JOIN Customers AS C ON  O.CustomerID = C.CustomerID GROUP BY CustomerName HAVING TOTALSALES > 3000 AND TOTALPROFIT < 500  ;
SELECT C.CustomerName , SUM(O.Sales) AS TOTALSALES FROM Orders AS O INNER JOIN Customers AS C ON  O.CustomerID = C.CustomerID WHERE Profit > 0 GROUP BY CustomerName ORDER BY TOTALSALES DESC  LIMIT 5 ;
SELECT CustomerID , CustomerName FROM Customers C WHERE EXISTS ( SELECT 1 FROM Orders O WHERE O.CustomerID = C.CustomerID);
SELECT  CustomerID , CustomerName FROM Customers C WHERE NOT EXISTS( SELECT 1 FROM Orders O WHERE O.CustomerID = C.CustomerID);
SELECT CustomerName  FROM Customers C WHERE EXISTS ( SELECT 1 FROM Orders O WHERE 	O.CustomerID = C.CustomerID AND O.Product = 'Technology');
SELECT CustomerName , CustomerID  FROM Customers WHERE EXISTS ( SELECT 1 FROM Orders  AS O WHERE O.CustomerID = C.CustomerID AND O.Profit > 500) ;
SELECT CustomerName FROM Customers WHERE EXISTS ( SELECT 1 FROM Orders WHERE O.CustomerID = CustomerID AND O.Sales > 1000 );
SELECT CustomerName FROM Customers WHERE NOT EXISTS ( SELECT 1 FROM Orders WHERE O.CustomerID = C.CustomerID AND O.Profit > 0);
SELECT CustomerName FROM Customers WHERE EXISTS (SELECT 1 FROM Orders AS O WHERE O.CustomerID = C.CustomerID AND O.Product = 'Technology' ) AND EXISTS (SELECT 1 FROM Orders O WHERE O.CustomerID = C.CustomerID AND O.Category  = ' Furniture');
SELECT CustomerName FROM Customers WHERE EXISTS (SELECT 1 FROM Orders WHERE O.CustomerID = C.CustomerID AND O.Sales > 3000 AND O.Profit >500);
SELECT CustomerID , CustomerName FROM Customers WHERE EXISTS (SELECT 1 FROM Orders WHERE O.CustomerID = C.CustomerID AND O.Profit > 0) AND NOT EXISTS  ( SELECT 1 FROM Orders WHERE O.CustomerrID = C.CustomerID AND O.Profit < 0);

SELECT O.OrderID , O.CustomerID , O.Sales FROM Orders O WHERE O.Sales > ( SELECT AVG(O2.Sales) FROM Orders O2 WHERE O2.CustomerID = O.CustomerID);
SELECT O.OrderID , O.CustomerID , O.Sales FROM Orders O WHERE O.Sales < ( SELECT AVG(O2.Sales) FROM Orders O2 WHERE O2.CustomerID = O.CustomerID);
SELECT O.OrderID , O.CustomerID , O.Profit FROM Orders O WHERE O.Profit >( SELECT AVG(O2.Profit) FROM Orders O2 WHERE O2.CustomerID = O.CustomerID);
SELECT O.CustomerID , O.OrderID , O.Sales FROM Orders O WHERE O.Sales = (SELECT MAX(O2.Sales) FROM Orders O2 WHERE O2.CustomerID = O.CustomerID);
SELECT O.CustomerID , O.OrderID , O.Profit FROM Orders O WHERE O.Profit = (SELECT MIN(O2.Profit) FROM Orders O2 WHERE O2.CustomerID = O.CustomerID);
SELECT O.CustomerID , O.Sales FROM Orders O WHERE O.Sales >( SELECT AVG(O2.Sales) FROM Orders O2) AND O.Sales > ( SELECT AVG(O2.Sales) FROM Orders O2 WHERE O2.CustomerID = O.CustomerID);
WITH CustomerTotals AS (SELECT CustomerID, SUM(Sales) AS TotalSales FROM Orders GROUP BY CustomerID)SELECT CustomerID, TotalSales FROM CustomerTotals WHERE TotalSales > (SELECT AVG(TotalSales)FROM CustomerTotals);
SELECT CustomerID  FROM Orders GROUP BY CustomerID  HAVING MAX(Sales) > 3000;
SELECT O.OrderID ,O.CustomerID, O.Sales FROM Orders O WHERE O.Sales > (SELECT AVG(O2.Sales)FROM Orders O2 WHERE O2.CustomerID = O.CustomerID AND O2.OrderID <> O.OrderID);