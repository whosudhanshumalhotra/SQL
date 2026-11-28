USE sql_module_06;

-- UNION: removes duplicates
SELECT customer_id FROM customers
UNION
SELECT customer_id FROM archived_customers;

-- UNION ALL: retains duplicates
SELECT customer_id FROM customers
UNION ALL
SELECT customer_id FROM archived_customers;

-- INTERSECT: MySQL 8.0.31+
SELECT customer_id FROM customers
INTERSECT
SELECT customer_id FROM archived_customers;

-- EXCEPT: MySQL 8.0.31+
SELECT customer_id FROM customers
EXCEPT
SELECT customer_id FROM archived_customers;

-- Pre-8.0.31 alternative to INTERSECT
SELECT DISTINCT c.customer_id
FROM customers AS c
WHERE EXISTS (
    SELECT 1 FROM archived_customers AS a
    WHERE a.customer_id = c.customer_id
);

-- Pre-8.0.31 alternative to EXCEPT
SELECT c.customer_id
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1 FROM archived_customers AS a
    WHERE a.customer_id = c.customer_id
);
