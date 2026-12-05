Create Database Module09_SQL;

Use Module09_SQL;

Drop Table If Exists Orders;
Drop Table If Exists Customers;

-- Customers Table

Create Table Customers (
Customer_ID INT Not Null Primary Key,
Customer_Name Varchar (250) Not Null,
City Varchar (50) Not Null
);

-- Orders Table

Create Table Orders (
Order_ID INT Not Null Primary Key,
Customer_ID INT Not Null,
Product Varchar (50) Not Null,
Quantity INT Not Null,
Price Decimal (10, 2) Not Null,
Constraint FK_Orders_Customers
Foreign Key (Customer_ID) References Customers (Customer_ID)
);

-- 12 Customer Records

Insert INTO Customers (Customer_ID,Customer_Name,City) Values

(1, 'Rahim Islam', 'Dhaka'),
(2, 'Kabir Molla', 'Chittagong'),
(3, 'Nusrat Jahan', 'Sylhet'),
(4, 'Tanvir Islam', 'Khulna'),
(5, 'Fahim Kabir', 'Rajshahi'),
(6, 'Habib Rahman', 'Barishal'),
(7, 'Mintu Miya', 'Dhaka'),
(8, 'Jamil Iqbal', 'Mymensingh'),
(9, 'Rubel Gazi', 'Cumilla'),
(10, 'Labib Siddiq', 'Gazipur'),
(11, 'Sumaiya Islam', 'Rangpur'),
(12, 'Moniya Begum', 'Rangpur');


-- 20 Order Records

Insert INTO Orders (Order_ID, Customer_ID, Product, Quantity, Price) Values

(101, 1,  'Laptop',     2, 85000.00),
(102, 1,  'Mouse',      3,   850.00),
(103, 2,  'Smartphone', 1, 35000.00),
(104, 2,  'Headphones', 2,  4500.00),
(105, 3,  'Monitor',    2, 28000.00),
(106, 3,  'Keyboard',   2,  2500.00),
(107, 4,  'Laptop',     1, 95000.00),
(108, 4,  'Printer',    1, 42000.00),
(109, 5,  'Smartphone', 2, 65000.00),
(110, 5,  'Mouse',      2,   1500.00),
(111, 6,  'Monitor',    1, 18000.00),
(112, 6,  'Router',     2,  7500.00),
(113, 7,  'Headphones', 3,  4500.00),
(114, 7,  'Keyboard',   1,  4500.00),
(115, 8,  'Laptop',     1, 105000.00),
(116, 8,  'Smartphone', 1, 110000.00),
(117, 9,  'Printer',    2, 22000.00),
(118, 9,  'Router',     1,  6500.00),
(119, 10, 'Monitor',    1, 38000.00),
(120, 10, 'Smartphone', 1, 75000.00);



-- Inner Join

-- Only Customers who have Orders appear

Select c.Customer_Name,
       c.City,
       o.Product,
       o.Quantity,
       o.Price
From Customers AS c
Inner Join Orders AS o
ON c.Customer_ID = o.Customer_ID;


-- Left Join

-- All Customers apperars; Customers with no Orders show Null in the order colums

Select c.Customer_ID,
       c.Customer_Name,
       c.City,
       o.Order_ID,
       o.Product,
       o.Quantity,
       o.Price
From Customers AS c
Left Join Orders AS o
ON c.Customer_ID = o.Customer_ID
Order BY c.Customer_ID;


-- Product-Wise Sales Analysis

-- Total Sales = Quantity * Price (Highest to Lowest)

Select Product,
       SUM(Quantity * Price) AS Total_Sales
From Orders
Group BY Product
Order BY Total_Sales DESC;


-- Product-Wise Quantity Analysis

Select Product,
       SUM(Quantity) AS Total_Quantity
From Orders
Group BY Product;

-- Filter Grouped Results

-- Products with Total Sales greater than 100,000 (Having filters groups)

Select Product,
       SUM(Quantity * Price) AS Total_Sales
From Orders
Group BY Product
Having SUM(Quantity * Price) > 100000;

--  Customer-wise Sales Analysis

Select c.Customer_Name,
       SUM(o.Quantity * o.Price) AS Total_Sales
From Customers AS c
Inner Join Orders AS o
ON c.Customer_ID = o.Customer_ID
Group BY c.Customer_ID,c.Customer_Name
Order BY Total_Sales DESC;

-- Subquery Practice

-- Customers whose total sales are above the average total sales per customer

-- The subquery first totals sales for each customer, then averages those totals

Select c.Customer_Name,
       SUM(o.Quantity * o.Price) AS Total_Sales
From Customers AS c
Inner Join Orders AS o
ON c.Customer_ID = o.Customer_ID
Group BY c.Customer_ID,c.Customer_Name
Having SUM(o.Quantity * o.Price) > (
   
   Select AVG(Customer_Total) 
   From (
   Select SUM(Quantity * Price) AS Customer_Total
   From Orders
   Group BY Customer_ID
   ) AS Customer_Total
)
Order BY Total_Sales DESC;


-- Final SQL Query

-- Customer Name, Product and Total Sales using JOIN, SUM(), GROUP BY, ORDER BY

Select c.Customer_Name,
       o.Product,
       SUM(o.Quantity * o.Price) AS Total_Sales
From Customers AS c
Inner Join Orders AS o
ON c.Customer_ID = o.Customer_ID
Group BY c.Customer_Name, o.Product
Order BY Total_Sales DESC;