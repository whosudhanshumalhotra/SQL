-- Module 07: Row-Level Functions
-- MySQL 8.0+
-- Run this file first.

CREATE DATABASE IF NOT EXISTS sql_module_07;
USE sql_module_07;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);

INSERT INTO customers
(customer_id, first_name, last_name, email, city, signup_date)
VALUES
(1, '  Aditi  ', 'Sharma', 'ADITI@EXAMPLE.COM', 'Delhi', '2024-01-15'),
(2, 'rahul', 'Verma', 'rahul@example.com', 'Mumbai', '2023-11-20'),
(3, 'NEHA', 'Gupta', 'neha@example.com', NULL, '2024-06-05'),
(4, '  arjun', 'Mehta  ', 'arjun@example.com', 'Pune', '2022-08-10'),
(5, 'Priya', 'Singh', NULL, 'Jaipur', '2025-02-28'),
(6, 'Kabir', 'Khan', 'kabir@example.com', 'Chandigarh', '2025-01-01');

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    shipped_date DATE,
    total_amount DECIMAL(10, 2),
    discount DECIMAL(6, 2),
    status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders
(order_id, customer_id, order_date, shipped_date, total_amount, discount, status)
VALUES
(101, 1, '2025-01-05', '2025-01-08', 1250.50, 50.00, 'Shipped'),
(102, 2, '2025-01-12', NULL, 450.00, NULL, 'Processing'),
(103, 1, '2025-02-14', '2025-02-18', 780.75, 30.00, 'Shipped'),
(104, 3, '2025-03-01', '2025-03-04', 2100.00, 100.00, 'Delivered'),
(105, 4, '2025-03-15', NULL, 320.00, 0.00, 'Cancelled'),
(106, 5, '2025-04-20', '2025-04-25', 999.99, NULL, 'Delivered'),
(107, 6, '2025-05-10', '2025-05-11', 1500.00, 75.00, 'Delivered');

-- Verify the sample data.
SELECT * FROM customers;
SELECT * FROM orders;
