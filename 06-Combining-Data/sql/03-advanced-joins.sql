USE sql_module_06;

-- LEFT ANTI JOIN: customers without orders
SELECT c.customer_id, c.customer_name
FROM customers AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Same result using NOT EXISTS
SELECT c.customer_id, c.customer_name
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1 FROM orders AS o
    WHERE o.customer_id = c.customer_id
);

-- RIGHT ANTI JOIN: orders without a customer
SELECT o.order_id, o.customer_id, o.amount
FROM orders AS o
LEFT JOIN customers AS c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- FULL ANTI JOIN: unmatched rows from either side
SELECT
    c.customer_id,
    c.customer_name,
    CAST(NULL AS SIGNED) AS order_id,
    CAST(NULL AS DECIMAL(10, 2)) AS amount
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1 FROM orders AS o
    WHERE o.customer_id = c.customer_id
)
UNION ALL
SELECT
    CAST(NULL AS SIGNED) AS customer_id,
    CAST(NULL AS CHAR(100)) AS customer_name,
    o.order_id,
    o.amount
FROM orders AS o
WHERE NOT EXISTS (
    SELECT 1 FROM customers AS c
    WHERE c.customer_id = o.customer_id
);
