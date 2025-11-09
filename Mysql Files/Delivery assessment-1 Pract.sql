create database deliveryass;
use deliveryass;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Price DECIMAL(10,2)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    OrderDate DATE,
    Quantity INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Customers VALUES
(1, 'Customer_1', 'New York'),
(2, 'Customer_2', 'New York'),
(3, 'Customer_3', 'New York'),
(4, 'Customer_4', 'Chicago'),
(5, 'Customer_5', 'Chicago'),
(6, 'Customer_6', 'New York'),
(7, 'Customer_7', 'New York'),
(8, 'Customer_8', 'New York'),
(9, 'Customer_9', 'New York'),
(10, 'Customer_10', 'Chicago'),
(11, 'Customer_11', 'Houston'),
(12, 'Customer_12', 'Phoenix'),
(13, 'Customer_13', 'Houston'),
(14, 'Customer_14', 'Chicago'),
(15, 'Customer_15', 'Chicago'),
(16, 'Customer_16', 'Phoenix'),
(17, 'Customer_17', 'Houston'),
(18, 'Customer_18', 'Chicago'),
(19, 'Customer_19', 'Los Angeles'),
(20, 'Customer_20', 'Phoenix'),
(21, 'Customer_21', 'Chicago'),
(22, 'Customer_22', 'Los Angeles'),
(23, 'Customer_23', 'Phoenix'),
(24, 'Customer_24', 'New York'),
(25, 'Customer_25', 'Houston');



INSERT INTO Products VALUES
(1, 'Product_1', 29.75),
(2, 'Product_2', 12.86),
(3, 'Product_3', 19.00),
(4, 'Product_4', 68.60),
(5, 'Product_5', 77.10),
(6, 'Product_6', 29.08),
(7, 'Product_7', 25.74),
(8, 'Product_8', 37.62),
(9, 'Product_9', 59.06),
(10, 'Product_10', 98.14),
(11, 'Product_11', 38.13),
(12, 'Product_12', 90.97),
(13, 'Product_13', 17.88),
(14, 'Product_14', 70.26),
(15, 'Product_15', 24.75),
(16, 'Product_16', 85.02),
(17, 'Product_17', 28.75),
(18, 'Product_18', 74.40),
(19, 'Product_19', 71.02),
(20, 'Product_20', 23.62),
(21, 'Product_21', 29.79),
(22, 'Product_22', 31.25),
(23, 'Product_23', 96.69),
(24, 'Product_24', 77.87),
(25, 'Product_25', 34.99);



INSERT INTO Orders VALUES
(1,12,1,'2025-09-30',5),
(2,7,2,'2025-03-29',4),
(3,6,13,'2025-01-24',5),
(4,3,5,'2025-05-10',3),
(5,17,9,'2025-08-15',1),
(6,19,17,'2024-11-13',4),
(7,16,14,'2025-09-19',4),
(8,21,16,'2024-11-10',4),
(9,18,5,'2025-02-23',2),
(10,25,20,'2025-02-20',5),
(11,18,20,'2025-01-02',4),
(12,25,1,'2025-06-17',5),
(13,18,8,'2025-05-12',2),
(14,12,16,'2025-10-31',3),
(15,20,4,'2024-11-16',3),
(16,9,16,'2025-02-04',1),
(17,6,18,'2024-11-11',1),
(18,18,18,'2025-03-24',3),
(19,14,13,'2025-08-28',1),
(20,21,14,'2024-12-28',4),
(21,1,9,'2025-08-12',4),
(22,2,12,'2024-12-24',5),
(23,17,14,'2025-05-22',2),
(24,25,25,'2024-12-28',2),
(25,5,17,'2025-10-03',1);



-- 1. List all orders with customer names and product names
SELECT o.OrderID, c.CustomerName, p.ProductName, o.Quantity, o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON o.ProductID = p.ProductID;

-- 2. Find all customers who placed an order for "Product_14"
SELECT DISTINCT c.CustomerName
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON o.ProductID = p.ProductID
WHERE p.ProductName = 'Product_14';

-- 3. Show total quantity ordered per customer
SELECT c.CustomerName, SUM(o.Quantity) AS TotalQuantity
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerName;

-- 4. List customers who have never placed an order
SELECT c.CustomerName
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

-- 5. Find products that have never been ordered
SELECT p.ProductName
FROM Products p
LEFT JOIN Orders o ON p.ProductID = o.ProductID
WHERE o.OrderID IS NULL;

-- 6. Show total revenue per product (Price × Quantity)
SELECT p.ProductName, SUM(p.Price * o.Quantity) AS TotalRevenue
FROM Orders o
JOIN Products p ON o.ProductID = p.ProductID
GROUP BY p.ProductName;

-- 7. Orders placed in the last 90 days
SELECT o.OrderID, c.CustomerName, p.ProductName, o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON o.ProductID = p.ProductID
WHERE o.OrderDate >= DATE_SUB(CURDATE(), INTERVAL 90 DAY);

-- 8. Most frequently ordered product
SELECT p.ProductName, COUNT(*) AS OrderCount
FROM Orders o
JOIN Products p ON o.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY OrderCount DESC
LIMIT 1;

-- 9. Customers who ordered more than 3 different products
SELECT c.CustomerName
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerName
HAVING COUNT(DISTINCT o.ProductID) > 3;

-- 10. Cities with total number of orders placed
SELECT c.City, COUNT(o.OrderID) AS TotalOrders
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.City;

-- 11. Customers who ordered products priced above 50
SELECT DISTINCT c.CustomerName
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON o.ProductID = p.ProductID
WHERE p.Price > 50;

-- 12. Products ordered by customers from Chicago
SELECT DISTINCT p.ProductName
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON o.ProductID = p.ProductID
WHERE c.City = 'Chicago';

-- 13. Customers who ordered the same product more than once
SELECT c.CustomerName, o.ProductID, COUNT(*) AS TimesOrdered
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerName, o.ProductID
HAVING COUNT(*) > 1;

-- 14. Latest order date for each customer
SELECT c.CustomerName, MAX(o.OrderDate) AS LatestOrder
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerName;

-- 15. Top 3 customers by total spending
SELECT c.CustomerName, SUM(p.Price * o.Quantity) AS TotalSpent
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON o.ProductID = p.ProductID
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC
LIMIT 3;

-- 16. Products ordered by more than 5 different customers
SELECT p.ProductName, COUNT(DISTINCT o.CustomerID) AS CustomerCount
FROM Orders o
JOIN Products p ON o.ProductID = p.ProductID
GROUP BY p.ProductName
HAVING COUNT(DISTINCT o.CustomerID) > 5;

-- 17. Average quantity ordered per product
SELECT p.ProductName, AVG(o.Quantity) AS AvgQty
FROM Orders o
JOIN Products p ON o.ProductID = p.ProductID
GROUP BY p.ProductName;

-- 18. Customers who ordered both "Product_1" and "Product_25"
SELECT c.CustomerName
FROM Customers c
WHERE c.CustomerID IN (
    SELECT CustomerID FROM Orders o JOIN Products p ON o.ProductID = p.ProductID WHERE p.ProductName = 'Product_1'
)
AND c.CustomerID IN (
    SELECT CustomerID FROM Orders o JOIN Products p ON o.ProductID = p.ProductID WHERE p.ProductName = 'Product_25'
);

-- 19. All orders with product price and total cost
SELECT o.OrderID, c.CustomerName, p.ProductName, p.Price, (p.Price * o.Quantity) AS TotalCost
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON o.ProductID = p.ProductID;

-- 20. (Bonus: Future extension when product location is added)
-- For now, just a placeholder
SELECT c.CustomerName
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID;



-- 1. Customers who placed the highest quantity order
SELECT c.CustomerName
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
WHERE o.Quantity = (SELECT MAX(Quantity) FROM Orders);

-- 2. Products with price above average price
SELECT ProductName, Price
FROM Products
WHERE Price > (SELECT AVG(Price) FROM Products);

-- 3. Customers whose total spending is above average spending
SELECT c.CustomerName, SUM(p.Price * o.Quantity) AS TotalSpent
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON o.ProductID = p.ProductID
GROUP BY c.CustomerName
HAVING TotalSpent > (
    SELECT AVG(total)
    FROM (
        SELECT SUM(p.Price * o.Quantity) AS total
        FROM Orders o
        JOIN Products p ON o.ProductID = p.ProductID
        GROUP BY o.CustomerID
    ) AS t
);

-- 4. Most expensive product ordered
SELECT p.ProductName, p.Price
FROM Products p
WHERE p.Price = (
    SELECT MAX(p2.Price)
    FROM Orders o2
    JOIN Products p2 ON o2.ProductID = p2.ProductID
);

-- 5. Customers who ordered the cheapest product
SELECT DISTINCT c.CustomerName
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Products p ON o.ProductID = p.ProductID
WHERE p.Price = (SELECT MIN(Price) FROM Products);



