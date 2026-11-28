-- NULL FUNCTIONS
USE sql_module_07;

-- NULL means missing/unknown; it is not the same as 0 or an empty string.

-- 1. IS NULL / IS NOT NULL: test for missing values.
SELECT *
FROM customers
WHERE city IS NULL;

SELECT *
FROM customers
WHERE email IS NOT NULL;

-- 2. IFNULL: return replacement when the first expression is NULL.
SELECT
    order_id,
    discount,
    IFNULL(discount, 0) AS discount_with_default
FROM orders;

-- 3. COALESCE: return the first non-NULL expression.
SELECT
    order_id,
    COALESCE(shipped_date, order_date) AS available_date
FROM orders;

-- Example with multiple possible contact/location values.
SELECT
    customer_id,
    COALESCE(city, 'City not provided') AS city_display
FROM customers;

-- 4. NULLIF: return NULL if two expressions are equal;
-- otherwise return the first expression.
SELECT NULLIF(10, 10) AS result_when_equal;      -- NULL
SELECT NULLIF(10, 5) AS result_when_different;  -- 10

-- Avoid division by zero using NULLIF.
SELECT
    order_id,
    total_amount / NULLIF(discount, 0) AS amount_discount_ratio
FROM orders;

-- NULL, empty string, and blank spaces are different.
SELECT
    NULL IS NULL AS is_null,       -- 1
    '' = '' AS is_empty_string,    -- 1
    TRIM('   ') = '' AS is_blank;  -- 1

-- Find NULL, empty, or whitespace-only email values.
SELECT customer_id, email
FROM customers
WHERE email IS NULL
   OR TRIM(email) = '';
