-- CASE STATEMENT
USE sql_module_07;

-- CASE evaluates conditions and returns the result for the first match.

-- 1. Searched CASE: conditions can use comparisons and expressions.
SELECT
    order_id,
    total_amount,
    CASE
        WHEN total_amount >= 1500 THEN 'High Value'
        WHEN total_amount >= 700 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_category
FROM orders;

-- 2. Simple CASE: compare one expression with listed values.
SELECT
    customer_id,
    city,
    CASE city
        WHEN 'Delhi' THEN 'North'
        WHEN 'Chandigarh' THEN 'North'
        WHEN 'Mumbai' THEN 'West'
        WHEN 'Pune' THEN 'West'
        WHEN 'Jaipur' THEN 'North-West'
        ELSE 'Unknown / Other'
    END AS region
FROM customers;

-- 3. Categorize order status.
SELECT
    order_id,
    status,
    CASE
        WHEN status IN ('Shipped', 'Delivered') THEN 'Completed'
        WHEN status = 'Processing' THEN 'In Progress'
        WHEN status = 'Cancelled' THEN 'Not Completed'
        ELSE 'Other'
    END AS status_category
FROM orders;

-- 4. CASE with NULL handling.
SELECT
    customer_id,
    city,
    CASE
        WHEN city IS NULL THEN 'Missing City'
        ELSE city
    END AS city_status
FROM customers;

-- 5. Conditional aggregation-style counting using CASE.
SELECT
    SUM(CASE WHEN status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders
FROM orders;
