CREATE DATABASE CorporateDataAnalysis;

USE CorporateDataAnalysis;

-- Creating Customers Table
CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(10),
    LastName VARCHAR(15),
    Email VARCHAR(50),
    RegistrationDate DATE
);

-- Inserting Customer Records
INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, RegistrationDate)
VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
(3, 'Michael', 'Brown', 'michael.brown@email.com', '2022-05-10'),
(4, 'Emily', 'Davis', 'emily.davis@email.com', '2023-01-08'),
(5, 'Robert', 'Wilson', 'robert.wilson@email.com', '2023-04-12');

-- Display Customers Table
SELECT * FROM Customers;

-- Creating Orders Table
CREATE TABLE Orders
(
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Inserting Order Records
INSERT INTO Orders
(OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 1, '2023-08-10', 1200.00),
(104, 3, '2023-08-15', 650.00),
(105, 4, '2023-09-01', 450.00),
(106, 5, '2023-09-10', 1100.00);

-- Display Orders Table
SELECT * FROM Orders;

-- Creating Employees Table
CREATE TABLE Employees
(
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(10),
    LastName VARCHAR(20),
    Department VARCHAR(30),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

-- Inserting Employee Records
INSERT INTO Employees
(EmployeeID, FirstName, LastName, Department, HireDate, Salary)
VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
(3, 'David', 'Clark', 'IT', '2019-06-12', 62000.00),
(4, 'Jennifer', 'Taylor', 'Finance', '2022-02-18', 48000.00),
(5, 'Andrew', 'Martin', 'Marketing', '2021-08-25', 53000.00);

-- Display Employees Table
SELECT * FROM Employees;

-- 1. INNER JOIN: Retrieve all orders and customer details where orders exist
SELECT c.CustomerID,
       c.FirstName,
       c.LastName,
       o.OrderID,
       o.OrderDate,
       o.TotalAmount
FROM Customers as c
INNER JOIN Orders as o
ON c.CustomerID = o.CustomerID;

-- 2. LEFT JOIN: Retrieve all customers and their corresponding orders (if any)
SELECT c.CustomerID,
       c.FirstName,
       c.LastName,
       o.OrderID,
       o.OrderDate,
       o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- 3. RIGHT JOIN: Retrieve all orders and their corresponding customers (if any)
SELECT c.CustomerID,
       c.FirstName,
       c.LastName,
       o.OrderID,
       o.OrderDate,
       o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- 4. FULL OUTER JOIN: Retrieve all customers and all orders regardless of matching
SELECT c.CustomerID,
       c.FirstName,
       c.LastName,
       o.OrderID,
       o.OrderDate,
       o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID,
       c.FirstName,
       c.LastName,
       o.OrderID,
       o.OrderDate,
       o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- 5. Find customers who placed orders with amount greater than average order amount
SELECT FirstName,
       LastName
FROM Customers
WHERE CustomerID IN
(
    SELECT CustomerID
    FROM Orders
    WHERE TotalAmount >
    (
        SELECT AVG(TotalAmount)
        FROM Orders
    )
);

-- 6. Find employees whose salary is above average salary
SELECT EmployeeID,
       FirstName,
       LastName,
       Salary
FROM Employees
WHERE Salary >
(
    SELECT AVG(Salary)
    FROM Employees
);

-- 7. Extract year and month from OrderDate
SELECT OrderID,
       YEAR(OrderDate) AS Order_Year,
       MONTH(OrderDate) AS Order_Month
FROM Orders;

-- 8. Calculate difference in days between OrderDate and current date
SELECT OrderID,
       OrderDate,
       DATEDIFF(CURDATE(), OrderDate) AS Days_Difference
FROM Orders;

-- 9. Format OrderDate as DD-MMM-YYYY
SELECT OrderID,
       DATE_FORMAT(OrderDate,'%d-%b-%Y') AS Formatted_Date
FROM Orders;

-- 10. Concatenate FirstName and LastName into full name
SELECT CustomerID,
       CONCAT(FirstName,' ',LastName) AS Full_Name
FROM Customers;

-- 11. Replace 'John' with 'Jonathan'
SELECT CustomerID,
       REPLACE(FirstName,'John','Jonathan') AS Updated_Name
FROM Customers;

-- 12. Convert FirstName to uppercase and LastName to lowercase
SELECT UPPER(FirstName) AS FirstName_Upper,
       LOWER(LastName) AS LastName_Lower
FROM Customers;

-- 13. Trim extra spaces from Email field
SELECT CustomerID,
       TRIM(Email) AS Clean_Email
FROM Customers;

-- 14. Calculate running total of TotalAmount for each order
SELECT OrderID,
       OrderDate,
       TotalAmount,
       SUM(TotalAmount)
       OVER(ORDER BY OrderDate) AS Running_Total
FROM Orders;

-- 15. Rank orders based on TotalAmount
SELECT OrderID,
       TotalAmount,
       RANK() OVER(ORDER BY TotalAmount DESC) AS Order_Rank
FROM Orders;

-- 16. Assign discount based on TotalAmount
SELECT OrderID,
       TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN '10% Discount'
           WHEN TotalAmount > 500 THEN '5% Discount'
           ELSE 'No Discount'
       END AS Discount
FROM Orders;

-- 17. Categorize employee salaries as High, Medium or Low

SELECT EmployeeID,
       FirstName,
       LastName,
       Salary,
       CASE
           WHEN Salary >= 55000 THEN 'High'
           WHEN Salary >= 50000 THEN 'Medium'
           ELSE 'Low'
       END AS Salary_Category
FROM Employees;