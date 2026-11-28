-- Module 06 sample database. Run this script first.
CREATE DATABASE IF NOT EXISTS sql_module_06;
USE sql_module_06;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS archived_customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT NULL
);

CREATE TABLE archived_customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
);

INSERT INTO customers VALUES
(1, 'Asha', 'Delhi'),
(2, 'Ravi', 'Mumbai'),
(3, 'Neha', 'Pune'),
(4, 'Kabir', 'Delhi');

INSERT INTO orders VALUES
(101, 1, '2026-01-10', 1200.00),
(102, 2, '2026-01-11', 800.00),
(103, 2, '2026-01-15', 500.00),
(104, 5, '2026-01-16', 900.00);

INSERT INTO products VALUES
(201, 'Keyboard', 'Accessories', 750.00),
(202, 'Mouse', 'Accessories', 450.00),
(203, 'Monitor', 'Electronics', 8500.00),
(204, 'USB Cable', 'Accessories', 150.00);

INSERT INTO order_items VALUES
(1, 101, 201, 1, 750.00),
(2, 101, 202, 1, 450.00),
(3, 102, 203, 1, 800.00),
(4, 103, 202, 1, 500.00);

INSERT INTO departments VALUES
(10, 'Engineering'),
(20, 'Sales'),
(30, 'HR');

INSERT INTO employees VALUES
(1, 'Arjun', 10),
(2, 'Meera', 20),
(3, 'Dev', 10),
(4, 'Isha', NULL),
(5, 'Karan', 40);

INSERT INTO archived_customers VALUES
(2, 'Ravi'),
(3, 'Neha'),
(6, 'Tara');

SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM order_items;
