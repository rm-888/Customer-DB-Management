
CREATE DATABASE CustomerDB;

USE CustomerDB;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    SignupDate DATE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    ProductName VARCHAR(100),
    Quantity INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


INSERT INTO Customers (FirstName, LastName, Email, SignupDate)
VALUES 
('Rujula', 'Malhotra', 'rujula@example.com', '2025-01-10'),
('John', 'Doe', 'john@example.com', '2025-02-15'),
('Jane', 'Smith', 'jane@example.com', '2025-03-20');


INSERT INTO Orders (CustomerID, ProductName, Quantity, OrderDate)
VALUES 
(1, 'Laptop', 1, '2025-04-01'),
(2, 'Mouse', 2, '2025-04-02'),
(1, 'Keyboard', 1, '2025-04-03');


-- Query 1: List all customers
SELECT * FROM Customers;

-- Query 2: Orders placed by a specific customer
SELECT o.OrderID, o.ProductName, o.Quantity, o.OrderDate
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
WHERE c.FirstName = 'Rujula';

-- Query 3: Count of orders per customer
SELECT c.FirstName, c.LastName, COUNT(o.OrderID) AS TotalOrders
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID;
