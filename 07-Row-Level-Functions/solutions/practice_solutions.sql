-- MODULE 07: PRACTICE SOLUTIONS
USE sql_module_07;

-- 1
SELECT customer_id, CONCAT(TRIM(first_name), ' ', TRIM(last_name)) AS full_name
FROM customers;

-- 2
SELECT LOWER(email) AS lowercase_email
FROM customers
WHERE email IS NOT NULL;

-- 3
SELECT customer_id, first_name
FROM customers
WHERE first_name <> TRIM(first_name);

-- 4
SELECT city, LEFT(city, 3) AS first_three
FROM customers
WHERE city IS NOT NULL;

-- 5
SELECT REPLACE(email, 'example.com', 'company.in') AS updated_email
FROM customers
WHERE email IS NOT NULL;

-- 6
SELECT first_name, CHAR_LENGTH(first_name) AS character_count
FROM customers;

-- 7
SELECT order_id, ROUND(total_amount) AS rounded_amount
FROM orders;

-- 8
SELECT order_id,
       ROUND(total_amount - IFNULL(discount, 0), 2) AS amount_after_discount
FROM orders;

-- 9
SELECT ABS(-250) AS absolute_value;

-- 10
SELECT order_id, MOD(order_id, 2) AS remainder
FROM orders;

-- 11
SELECT order_date, YEAR(order_date) AS order_year,
       MONTH(order_date) AS order_month
FROM orders;

-- 12
SELECT order_date, DATE_FORMAT(order_date, '%d-%m-%Y') AS formatted_date
FROM orders;

-- 13
SELECT order_id, DATEDIFF(shipped_date, order_date) AS shipping_days
FROM orders
WHERE shipped_date IS NOT NULL;

-- 14
SELECT order_date, DATE_ADD(order_date, INTERVAL 10 DAY) AS date_after_10_days
FROM orders;

-- 15
SELECT order_date, LAST_DAY(order_date) AS month_end
FROM orders;

-- 16
SELECT CURRENT_DATE() AS today, NOW() AS current_datetime;

-- 17
SELECT customer_id, COALESCE(city, 'City not provided') AS city
FROM customers;

-- 18
SELECT order_id, IFNULL(discount, 0) AS discount
FROM orders;

-- 19
SELECT order_id, COALESCE(shipped_date, order_date) AS available_date
FROM orders;

-- 20
SELECT customer_id, email
FROM customers
WHERE email IS NULL OR TRIM(email) = '';

-- 21
SELECT order_id, total_amount / NULLIF(discount, 0) AS ratio
FROM orders;

-- 22
SELECT order_id, total_amount,
       CASE
           WHEN total_amount >= 1500 THEN 'High'
           WHEN total_amount >= 700 THEN 'Medium'
           ELSE 'Low'
       END AS order_category
FROM orders;

-- 23
SELECT order_id, status,
       CASE
           WHEN status IN ('Shipped', 'Delivered') THEN 'Completed'
           WHEN status = 'Processing' THEN 'In Progress'
           WHEN status = 'Cancelled' THEN 'Not Completed'
           ELSE 'Other'
       END AS status_category
FROM orders;

-- 24
SELECT customer_id,
       CASE WHEN city IS NULL THEN 'City Missing'
            ELSE 'City Available'
       END AS city_status
FROM customers;

-- 25
SELECT
    SUM(CASE WHEN status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_count,
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_count
FROM orders;

-- Challenge
SELECT
    o.order_id,
    CONCAT(TRIM(c.first_name), ' ', TRIM(c.last_name)) AS customer_name,
    DATE_FORMAT(o.order_date, '%d-%m-%Y') AS formatted_order_date,
    ROUND(o.total_amount - IFNULL(o.discount, 0), 2) AS amount_after_discount,
    CASE
        WHEN o.total_amount >= 1500 THEN 'High'
        WHEN o.total_amount >= 700 THEN 'Medium'
        ELSE 'Low'
    END AS order_category
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id;
