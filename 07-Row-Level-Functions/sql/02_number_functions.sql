-- NUMBER FUNCTIONS
USE sql_module_07;

-- 1. ROUND: round to a specified number of decimal places.
SELECT
    total_amount,
    ROUND(total_amount) AS rounded_whole_number,
    ROUND(total_amount, 1) AS rounded_one_decimal
FROM orders;

-- 2. ABS: return the absolute (non-negative) value.
SELECT ABS(-125) AS absolute_value;

-- 3. CEIL / CEILING: smallest integer greater than or equal to a value.
SELECT CEIL(12.2) AS ceiling_value;

-- 4. FLOOR: largest integer less than or equal to a value.
SELECT FLOOR(12.8) AS floor_value;

-- 5. MOD: remainder after division.
SELECT MOD(17, 5) AS remainder;

-- 6. POWER: raise a number to a power.
SELECT POWER(2, 3) AS power_result;

-- Practical calculation.
SELECT
    order_id,
    total_amount,
    discount,
    ROUND(total_amount - IFNULL(discount, 0), 2) AS amount_after_discount
FROM orders;
