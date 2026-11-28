# Module 07 – Interview Questions

## Fundamentals

**1. What is a row-level function?**  
A function that processes input value(s) from an individual row and returns a result for that row.

**2. What is the difference between single-row and multi-row functions?**  
Single-row functions return a result for each row. Aggregate functions summarize multiple rows; window functions calculate across a related set of rows while retaining row-level output.

## String functions

**3. What is the difference between `CONCAT()` and `REPLACE()`?**  
`CONCAT()` joins strings. `REPLACE()` substitutes occurrences of a substring.

**4. What is the difference between `LENGTH()` and `CHAR_LENGTH()` in MySQL?**  
`LENGTH()` returns bytes; `CHAR_LENGTH()` returns characters.

**5. What does `TRIM()` do?**  
It removes leading and trailing spaces by default.

**6. What is the difference between `LEFT()`, `RIGHT()`, and `SUBSTRING()`?**  
They extract text from the left, right, or a specified position respectively.

## Number functions

**7. What does `ROUND(value, 2)` do?**  
Rounds a number to two decimal places.

**8. What is the purpose of `ABS()`?**  
Returns the absolute, non-negative magnitude of a number.

## Date and time functions

**9. What is the difference between `NOW()` and `CURRENT_DATE()`?**  
`NOW()` returns the current date and time; `CURRENT_DATE()` returns only the current date.

**10. What does `DATEDIFF(date1, date2)` return in MySQL?**  
The number of days from `date2` to `date1`.

**11. What is the difference between `DATE_ADD()` and `DATEDIFF()`?**  
`DATE_ADD()` adds an interval to a date. `DATEDIFF()` calculates the difference in days between two dates.

**12. What does `LAST_DAY()` return?**  
The last calendar date of the month containing the supplied date.

**13. Does `DATE_FORMAT()` change the stored date type?**  
No. It returns a formatted string; it does not change the stored value.

## NULL handling

**14. What is `NULL`?**  
A marker for missing or unknown data. It is not the same as zero or an empty string.

**15. What is the difference between `IFNULL()` and `COALESCE()`?**  
`IFNULL(expr, replacement)` accepts two expressions. `COALESCE()` returns the first non-`NULL` expression from its argument list.

**16. What does `NULLIF(a, b)` do?**  
Returns `NULL` when `a` equals `b`; otherwise returns `a`.

**17. Why should we use `IS NULL` instead of `= NULL`?**  
`NULL` represents an unknown value, so ordinary equality comparison does not test it correctly. Use `IS NULL` or `IS NOT NULL`.

**18. How can you avoid division by zero?**  
Use `NULLIF(denominator, 0)` so a zero denominator becomes `NULL`.

## CASE

**19. What is a CASE expression?**  
Conditional logic that returns a value based on the first matching `WHEN` condition.

**20. What is the difference between simple CASE and searched CASE?**  
Simple CASE compares one expression with values. Searched CASE evaluates independent conditions.

**21. Is ELSE mandatory?**  
No. If omitted and no condition matches, CASE returns `NULL`.

**22. Does CASE stop after a matching WHEN?**  
It returns the result for the first matching condition.

## Practical interview task

Write a query to:
- Show each order's ID and amount.
- Replace a missing discount with zero.
- Calculate the net amount.
- Categorize the order as High (>= 1500), Medium (>= 700), or Low.

```sql
SELECT
    order_id,
    total_amount,
    IFNULL(discount, 0) AS discount,
    total_amount - IFNULL(discount, 0) AS net_amount,
    CASE
        WHEN total_amount >= 1500 THEN 'High'
        WHEN total_amount >= 700 THEN 'Medium'
        ELSE 'Low'
    END AS category
FROM orders;
```
