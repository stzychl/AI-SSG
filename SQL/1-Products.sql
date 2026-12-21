
-- =====================================================
-- QUESTION 1: E-COMMERCE PRODUCT MANAGEMENT
-- Database: SQL_Management
-- Table: Products
-- =====================================================

-- STEP 1: Create and select database

CREATE DATABASE IF NOT EXISTS SQL_Management;

USE SQL_Management;


-- STEP 2: Create Products table
-- DROP TABLE resets this table whenever the script is rerun.

DROP TABLE IF EXISTS Products;

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT,
    Rating DECIMAL(2,1),
    Discount DECIMAL(5,2)
);


-- STEP 3: Insert the given records

INSERT INTO Products
(ProductID, ProductName, Category, Price, Stock, Rating, Discount)
VALUES
(101, 'Samsung Phone', 'Electronics', 25000, 15, 4.5, 10),
(102, 'Nike Shoes', 'Fashion', 3500, 25, 4.2, 15),
(103, 'Apple iPhone', 'Electronics', 75000, 8, 4.8, NULL),
(104, 'Puma T-Shirt', 'Fashion', 1200, 40, 3.9, 20),
(105, 'Dell Laptop', 'Electronics', 55000, 5, 4.6, 5),
(106, 'Wooden Chair', 'Furniture', 4500, 12, 4.1, NULL),
(107, 'Samsung TV', 'Electronics', 42000, 0, 4.3, 12),
(108, 'Office Table', 'Furniture', 8500, 10, 4.0, 8),
(109, 'Adidas Shoes', 'Fashion', 5000, 18, 4.7, 10),
(110, 'HP Laptop', 'Electronics', 48000, 7, 4.4, NULL);


-- STEP 4: Display original records

SELECT * FROM Products;


-- =====================================================
-- QUESTION A
-- Display ProductName, Price and Rating of products
-- belonging to Electronics or Fashion.
-- Price between 3000 and 60000.
-- Rating above 4.2 and Stock greater than zero.
-- Sort by Rating in descending order.
-- =====================================================

SELECT ProductName, Price, Rating
FROM Products
WHERE Category IN ('Electronics', 'Fashion')
AND Price BETWEEN 3000 AND 60000
AND Rating > 4.2
AND Stock > 0
ORDER BY Rating DESC;


-- =====================================================
-- QUESTION B
-- Display the top three most expensive products
-- that are available in stock and not Furniture.
-- =====================================================

SELECT *
FROM Products
WHERE Stock > 0
AND Category <> 'Furniture'
ORDER BY Price DESC
LIMIT 3;


-- =====================================================
-- QUESTION C
-- Calculate minimum price, maximum price,
-- average price and total stock of Electronics
-- products whose discount is not NULL.
-- =====================================================

SELECT
    MIN(Price) AS Minimum_Price,
    MAX(Price) AS Maximum_Price,
    AVG(Price) AS Average_Price,
    SUM(Stock) AS Total_Stock
FROM Products
WHERE Category = 'Electronics'
AND Discount IS NOT NULL;


-- =====================================================
-- QUESTION D
-- Display products whose names start with 'S'
-- OR end with 'Laptop'.
-- Exclude products whose stock is zero.
-- =====================================================

SELECT *
FROM Products
WHERE (ProductName LIKE 'S%' OR ProductName LIKE '%Laptop')
AND Stock <> 0;


-- =====================================================
-- QUESTION E
-- Increase price by 10% for Electronics products
-- whose rating is greater than 4.4 and whose
-- discount is NULL or less than 10%.
-- =====================================================

UPDATE Products
SET Price = Price * 1.10
WHERE Category = 'Electronics'
AND Rating > 4.4
AND (Discount IS NULL OR Discount < 10);

-- Verify updated prices

SELECT * FROM Products;


-- =====================================================
-- QUESTION F
-- Delete products whose stock is zero OR whose
-- rating is below 4.0 AND price is less than 1500.
-- =====================================================

DELETE FROM Products
WHERE Stock = 0
OR (Rating < 4.0 AND Price < 1500);

-- Display remaining records

SELECT * FROM Products;
