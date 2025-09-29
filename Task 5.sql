DROP DATABASE shopdb;
CREATE DATABASE shopdb;
USE shopdb;
 create table customers(cust_id INT PRIMARY KEY,
 name varchar(50),
 city varchar(70)
 );
 
 CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    cust_id INT,
    product VARCHAR(100),
    amount INT,
    FOREIGN KEY (cust_id) REFERENCES Customers(cust_id)
);
INSERT INTO Customers (cust_id, name, city) VALUES
(1, 'Alice', 'Delhi'),
(2, 'Bob', 'Mumbai'),
(3, 'Charlie', 'Bangalore'),
(4, 'Diana', 'Pune');
INSERT INTO Orders (order_id, cust_id, product, amount) VALUES
(101, 1, 'Laptop', 50000),
(102, 1, 'Mouse', 500),
(103, 2, 'Keyboard', 1500),
(104, 3, 'Monitor', 8000);
SELECT c.name, c.city, o.product, o.amount
FROM Customers c
INNER JOIN Orders o ON c.cust_id = o.cust_id;
SELECT c.name, c.city, o.product, o.amount
FROM Customers c
LEFT JOIN Orders o ON c.cust_id = o.cust_id;
SELECT c.name, c.city, o.product, o.amount
FROM Customers c
RIGHT JOIN Orders o ON c.cust_id = o.cust_id;
SELECT c.name, c.city, o.product, o.amount
FROM Customers c
FULL JOIN Orders o ON c.cust_id = o.cust_id;