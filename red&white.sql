create table customers;

 CREATE TABLE customers (
    customer_id INT PRIMARY KEY ,
    name VARCHAR(120) NOT NULL,
    email VARCHAR(30) UNIQUE,
    address VARCHAR(100)
    );
    
    
INSERT INTO customers (customer_id , name, email, address)
VALUES
(101, 'Nisha', 'nisha@gmail.com', 'Ahmedabad'),
(102 , 'Alice', 'ankita@gmail.com' , 'Mumbai'),
(103, 'Sanjana', 'sanju@gmail.com' ,'Jamnagar'),
(104, 'Alice', 'arzulalani22@gmail.com' , 'Rajkot'),
(105, 'Mahek', 'mahek10@yahoo.com' , 'Una');

select * from customers;

update customers 
SET 
address = 'porbandar' 
WHERE customer_id = 102;

select * from customers where name= 'Alice';

create table orders;


create table orders( 
order_id varchar(10) primary key,
customer_id int,
OrderDate date ,
totalAmount decimal ,

FOREIGN KEY (CustomerID)
REFERENCES customers(customer_id)
);

INSERT INTO orders (order_id , customer_iD, OrderDate, totalAmount)
VALUES
('ORD001' ,101, '2026-05-01', 2500.00),
('ORD002', 105, '2026-05-02', 1800.50),
('ORD003',103, '2026-05-03', 3200.75),
('ORD004',101, '2026-05-04', 1500.00),
('ORD005',102, '2026-05-05', 2750.25),
('ORD006',104, '2026-05-06', 4100.00),
('ORD007',101, '2026-05-07', 2200.50),
('ORD008',105, '2026-05-08', 1999.99),
('ORD009',105, '2026-05-09', 3500.00),
('ORD010',102, '2026-05-10', 2800.75);



SELECT * FROM orders;

SELECT * FROM orders
WHERE CustomerID = 101;

UPDATE orders
SET totalAmount = 2000.00
WHERE OrderID = 'ORD005';


DELETE FROM orders
WHERE OrderID = 'ORD009';

SELECT * FROM orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

select
	max(totalAmount) AS higestAmount,
    min(totalAmount) AS lowestAmount,
    avg(totalAmount) AS averageAmount
from orders;

	
create table products;
    
CREATE TABLE products (
ProductID VARCHAR(10) PRIMARY KEY,
ProductName VARCHAR(100),
Price DECIMAL,
Stock INT
);

INSERT INTO products (ProductID, ProductName, Price, Stock)
VALUES
('P001', 'Laptop', 55000.00, 10),
('P002', 'Mouse', 700.00, 50),
('P003', 'Keyboard', 1200.00, 30),
('P004', 'Monitor', 8500.00, 15),
('P005', 'Headphones', 1800.00, 25),
('P006', 'USB Drive', 600.00, 40),
('P007', 'Printer', 9500.00, 8),
('P008', 'Webcam', 1500.00, 20),
('P009', 'Speaker', 2200.00, 12),
('P010', 'Router', 3000.00, 0);

SELECT * FROM products
ORDER BY Price DESC;

UPDATE products
SET Price = 60000.00
WHERE ProductID = 'P007';

DELETE FROM products
WHERE Stock = 0;

SELECT * FROM products ##chatgpt
WHERE Price BETWEEN 500 AND 2000;

##or

SELECT * from products
WHERE Price < 500 AND Price >1200;

SELECT 
    max(Price) AS mostExpensive,
    min(Price) AS cheapest
FROM products;

SELECT * FROM products;


CREATE TABLE orderDetails (
    OrderDetail_ID VARCHAR(10) PRIMARY KEY,
    order_id VARCHAR(10),
    ProductID VARCHAR(10),
    Quantity INT,
    SubTotal DECIMAL(10,2),

    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (ProductID) REFERENCES products(ProductID)
);

INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity, SubTotal)
VALUES
('OD001', 'ORD001', 'P001', 1, 55000.00),
('OD002', 'ORD002', 'P002', 2, 1400.00),
('OD003', 'ORD003', 'P003', 1, 1200.00),
('OD004', 'ORD004', 'P004', 1, 8500.00),
('OD005', 'ORD005', 'P005', 2, 3600.00),
('OD006', 'ORD006', 'P002', 3, 2100.00),
('OD007', 'ORD007', 'P003', 2, 2400.00),
('OD008', 'ORD008', 'P001', 1, 55000.00),
('OD009', 'ORD009', 'P006', 4, 2400.00),
('OD010', 'ORD010', 'P005', 1, 1800.00);


SELECT * FROM OrderDetails
WHERE order_id = 'ORD001';

SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

SELECT ProductID, COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 'P002'
GROUP BY ProductID;

SELECT * FROM OrderDetails;









    
















