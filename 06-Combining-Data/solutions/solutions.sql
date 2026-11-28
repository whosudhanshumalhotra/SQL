USE sql_module_06;

-- 1. Customers with orders
SELECT c.customer_name, o.order_id
FROM customers AS c
INNER JOIN orders AS o ON c.customer_id = o.customer_id;

-- 2. All customers, including those without orders
SELECT c.customer_name, o.order_id
FROM customers AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id;

-- 3. All orders, including those without a matching customer
SELECT o.order_id, c.customer_name
FROM customers AS c
RIGHT JOIN orders AS o ON c.customer_id = o.customer_id;

-- 4. Every customer-product combination
SELECT c.customer_name, p.product_name
FROM customers AS c
CROSS JOIN products AS p;

-- 5. FULL OUTER JOIN equivalent
SELECT c.customer_id, c.customer_name, o.order_id, o.customer_id AS order_customer_id, o.amount
FROM customers AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id
UNION ALL
SELECT c.customer_id, c.customer_name, o.order_id, o.customer_id AS order_customer_id, o.amount
FROM customers AS c
RIGHT JOIN orders AS o ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;

-- 6. Customers without orders
SELECT c.customer_id, c.customer_name
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1 FROM orders AS o WHERE o.customer_id = c.customer_id
);

-- 7. Orders without a matching customer
SELECT o.order_id, o.customer_id, o.amount
FROM orders AS o
WHERE NOT EXISTS (
    SELECT 1 FROM customers AS c WHERE c.customer_id = o.customer_id
);

-- 8. Full anti join
SELECT c.customer_id, c.customer_name,
       CAST(NULL AS SIGNED) AS order_id,
       CAST(NULL AS DECIMAL(10, 2)) AS amount
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1 FROM orders AS o WHERE o.customer_id = c.customer_id
)
UNION ALL
SELECT CAST(NULL AS SIGNED), CAST(NULL AS CHAR(100)), o.order_id, o.amount
FROM orders AS o
WHERE NOT EXISTS (
    SELECT 1 FROM customers AS c WHERE c.customer_id = o.customer_id
);

-- 10. Join four tables
SELECT o.order_id, c.customer_name, p.product_name, oi.quantity,
       oi.quantity * oi.unit_price AS line_total
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
INNER JOIN order_items AS oi ON o.order_id = oi.order_id
INNER JOIN products AS p ON oi.product_id = p.product_id;

-- 11. Employees and departments
SELECT e.employee_id, e.employee_name, d.department_name
FROM employees AS e
LEFT JOIN departments AS d ON e.department_id = d.department_id;

-- 12. Products never ordered
SELECT p.product_id, p.product_name
FROM products AS p
WHERE NOT EXISTS (
    SELECT 1 FROM order_items AS oi WHERE oi.product_id = p.product_id
);

-- 13. UNION
SELECT customer_id FROM customers
UNION
SELECT customer_id FROM archived_customers;

-- 14. UNION ALL
SELECT customer_id FROM customers
UNION ALL
SELECT customer_id FROM archived_customers;

-- 15. INTERSECT (MySQL 8.0.31+)
SELECT customer_id FROM customers
INTERSECT
SELECT customer_id FROM archived_customers;

-- 16. EXCEPT (MySQL 8.0.31+)
SELECT customer_id FROM customers
EXCEPT
SELECT customer_id FROM archived_customers;

-- 17. Compatible alternatives for earlier MySQL versions
SELECT DISTINCT c.customer_id
FROM customers AS c
WHERE EXISTS (
    SELECT 1 FROM archived_customers AS a WHERE a.customer_id = c.customer_id
);

SELECT c.customer_id
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1 FROM archived_customers AS a WHERE a.customer_id = c.customer_id
);
