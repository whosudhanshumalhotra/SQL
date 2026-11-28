USE sql_module_06;

-- INNER JOIN: matching rows only
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers AS c
INNER JOIN orders AS o ON c.customer_id = o.customer_id;

-- LEFT JOIN: all customers
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id;

-- RIGHT JOIN: all orders
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers AS c
RIGHT JOIN orders AS o ON c.customer_id = o.customer_id;

-- FULL OUTER JOIN equivalent in MySQL
SELECT c.customer_id, c.customer_name, o.order_id, o.customer_id AS order_customer_id, o.amount
FROM customers AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id
UNION ALL
SELECT c.customer_id, c.customer_name, o.order_id, o.customer_id AS order_customer_id, o.amount
FROM customers AS c
RIGHT JOIN orders AS o ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;

-- CROSS JOIN: every customer-product combination
SELECT c.customer_name, p.product_name
FROM customers AS c
CROSS JOIN products AS p;
