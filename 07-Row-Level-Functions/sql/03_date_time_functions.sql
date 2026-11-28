-- DATE AND TIME FUNCTIONS
USE sql_module_07;

-- Current date and time.
SELECT
    CURRENT_DATE() AS today,
    CURRENT_TIME() AS current_time,
    NOW() AS current_datetime,
    CURRENT_TIMESTAMP() AS current_timestamp_value;

-- Part extraction: YEAR, MONTH, DAY.
SELECT
    order_date,
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    DAY(order_date) AS order_day
FROM orders;

-- EXTRACT: obtain a date/time part.
SELECT
    order_date,
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month
FROM orders;

-- Weekday number/name. DAYOFWEEK: 1=Sunday ... 7=Saturday.
SELECT
    order_date,
    DAYOFWEEK(order_date) AS weekday_number,
    DAYNAME(order_date) AS weekday_name,
    MONTHNAME(order_date) AS month_name
FROM orders;

-- DATE_FORMAT: return a formatted string.
-- %d = day, %m = month number, %M = month name, %Y = four-digit year.
SELECT
    order_date,
    DATE_FORMAT(order_date, '%d-%m-%Y') AS formatted_date,
    DATE_FORMAT(order_date, '%M %Y') AS month_and_year
FROM orders;

-- DATE_ADD and DATE_SUB: add/subtract an interval.
SELECT
    order_date,
    DATE_ADD(order_date, INTERVAL 7 DAY) AS seven_days_later,
    DATE_SUB(order_date, INTERVAL 1 MONTH) AS one_month_earlier
FROM orders;

-- DATEDIFF: difference in days (first date minus second date).
SELECT
    order_id,
    DATEDIFF(shipped_date, order_date) AS days_to_ship
FROM orders
WHERE shipped_date IS NOT NULL;

-- LAST_DAY: last date of the month.
SELECT
    order_date,
    LAST_DAY(order_date) AS month_end
FROM orders;

-- TIMESTAMPDIFF: difference in a chosen unit.
SELECT
    order_id,
    TIMESTAMPDIFF(DAY, order_date, shipped_date) AS shipping_days
FROM orders
WHERE shipped_date IS NOT NULL;

-- Parse a date string with STR_TO_DATE.
SELECT STR_TO_DATE('29-11-2026', '%d-%m-%Y') AS parsed_date;

-- MySQL has no direct ISDATE() equivalent.
-- STR_TO_DATE() can parse a value, but strict validation should also
-- check the original string's exact format and calendar validity.
SELECT
    '2025-08-20' AS input_text,
    STR_TO_DATE('2025-08-20', '%Y-%m-%d') AS parsed_date;
