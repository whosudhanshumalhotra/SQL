-- STRING FUNCTIONS
USE sql_module_07;

-- 1. CONCAT: combine multiple strings.
SELECT
    first_name,
    last_name,
    CONCAT(TRIM(first_name), ' ', TRIM(last_name)) AS full_name
FROM customers;

-- 2. LOWER and UPPER: change letter case.
SELECT
    LOWER(email) AS lowercase_email,
    UPPER(city) AS uppercase_city
FROM customers;

-- 3. TRIM: remove leading and trailing spaces.
SELECT
    first_name,
    TRIM(first_name) AS cleaned_first_name
FROM customers;

-- Find names containing leading/trailing spaces.
SELECT first_name
FROM customers
WHERE first_name <> TRIM(first_name);

-- 4. REPLACE: replace occurrences of a substring.
SELECT
    email,
    REPLACE(email, 'example.com', 'company.in') AS updated_email
FROM customers
WHERE email IS NOT NULL;

-- 5. LEFT and RIGHT: extract characters from either end.
SELECT
    email,
    LEFT(email, 5) AS first_five_characters,
    RIGHT(email, 4) AS last_four_characters
FROM customers
WHERE email IS NOT NULL;

-- 6. SUBSTRING: extract part of a string (positions start at 1).
SELECT
    email,
    SUBSTRING(email, 1, 5) AS first_five_characters
FROM customers
WHERE email IS NOT NULL;

-- 7. LENGTH vs CHAR_LENGTH.
SELECT
    first_name,
    LENGTH(first_name) AS bytes_count,
    CHAR_LENGTH(first_name) AS characters_count
FROM customers;

-- Combined data-cleaning example.
SELECT
    customer_id,
    CONCAT(
        UPPER(LEFT(TRIM(first_name), 1)),
        LOWER(SUBSTRING(TRIM(first_name), 2))
    ) AS normalized_first_name
FROM customers;
