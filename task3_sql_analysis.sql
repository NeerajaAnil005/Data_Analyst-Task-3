INSERT INTO Customers VALUES
(1,'John','New York','USA'),
(2,'Alice','London','UK'),
(3,'David','Toronto','Canada');

INSERT INTO Products VALUES
(101,'Laptop','Electronics',50000),
(102,'Mouse','Electronics',800),
(103,'Chair','Furniture',3000);

INSERT INTO Orders VALUES
(1001,1,'2024-01-10',50800),
(1002,2,'2024-01-15',3000),
(1003,1,'2024-02-01',800);

INSERT INTO OrderDetails VALUES
(1,1001,101,1),
(2,1001,102,1),
(3,1002,103,1),
(4,1003,102,1);

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT *
FROM Products
WHERE Price > 1000;
SELECT ProductName, Price
FROM Products
ORDER BY Price DESC;
SELECT CustomerID,
COUNT(*) AS TotalOrders
FROM Orders
GROUP BY CustomerID;
SELECT SUM(TotalAmount) AS TotalSales
FROM Orders;
SELECT AVG(TotalAmount) AS AverageOrderValue
FROM Orders;
SELECT
Customers.CustomerName,
Orders.OrderID,
Orders.TotalAmount
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;
SELECT
Customers.CustomerName,
Orders.OrderID
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;
SELECT CustomerID, TotalAmount
FROM Orders
WHERE TotalAmount >
(
SELECT AVG(TotalAmount)
FROM Orders
);
CREATE VIEW CustomerOrderSummary AS
SELECT
Customers.CustomerName,
COUNT(Orders.OrderID) AS TotalOrders,
SUM(Orders.TotalAmount) AS TotalSpent
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CustomerName;
SELECT * FROM CustomerOrderSummary;
CREATE INDEX idx_customer
ON Orders(CustomerID);
