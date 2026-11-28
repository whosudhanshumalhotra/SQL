# Module 07 – Row-Level Functions Cheat Sheet (MySQL)

## String functions

| Function | Purpose | Example |
|---|---|---|
| `CONCAT(a,b)` | Join strings | `CONCAT(first_name, ' ', last_name)` |
| `LOWER(s)` | Lowercase | `LOWER(email)` |
| `UPPER(s)` | Uppercase | `UPPER(city)` |
| `TRIM(s)` | Remove leading/trailing spaces | `TRIM(first_name)` |
| `REPLACE(s,a,b)` | Replace substring | `REPLACE(email, 'old', 'new')` |
| `LEFT(s,n)` | First n characters | `LEFT(email, 3)` |
| `RIGHT(s,n)` | Last n characters | `RIGHT(email, 4)` |
| `SUBSTRING(s,pos,len)` | Extract substring | `SUBSTRING(email, 1, 5)` |
| `LENGTH(s)` | Number of bytes | `LENGTH(name)` |
| `CHAR_LENGTH(s)` | Number of characters | `CHAR_LENGTH(name)` |

## Number functions

| Function | Purpose |
|---|---|
| `ROUND(n,d)` | Round to d decimal places |
| `ABS(n)` | Absolute value |
| `CEIL(n)` / `CEILING(n)` | Round upward to an integer |
| `FLOOR(n)` | Round downward to an integer |
| `MOD(a,b)` | Remainder |
| `POWER(a,b)` | a raised to power b |

## Date and time functions

| Function | Purpose |
|---|---|
| `NOW()` | Current date and time |
| `CURRENT_DATE()` | Current date |
| `CURRENT_TIME()` | Current time |
| `YEAR(d)` | Year part |
| `MONTH(d)` | Month number |
| `DAY(d)` | Day of month |
| `EXTRACT(part FROM d)` | Extract a date/time part |
| `DAYNAME(d)` | Weekday name |
| `MONTHNAME(d)` | Month name |
| `DATE_FORMAT(d, format)` | Format date as text |
| `DATE_ADD(d, INTERVAL n DAY)` | Add interval |
| `DATE_SUB(d, INTERVAL n DAY)` | Subtract interval |
| `DATEDIFF(d1,d2)` | Difference in days (d1 - d2) |
| `TIMESTAMPDIFF(unit,d1,d2)` | Difference in selected unit |
| `LAST_DAY(d)` | Last date of month |
| `STR_TO_DATE(s, format)` | Parse string into date |

### Common `DATE_FORMAT()` specifiers

| Specifier | Meaning |
|---|---|
| `%d` | Day, 01–31 |
| `%e` | Day, 1–31 |
| `%m` | Month number, 01–12 |
| `%M` | Full month name |
| `%b` | Abbreviated month name |
| `%Y` | Four-digit year |
| `%y` | Two-digit year |
| `%H` | Hour, 00–23 |
| `%i` | Minutes |
| `%s` | Seconds |

Example: `DATE_FORMAT(order_date, '%d-%m-%Y')`

## NULL functions

| Function / syntax | Purpose |
|---|---|
| `IFNULL(value, replacement)` | Replace NULL with a value |
| `COALESCE(v1,v2,...)` | First non-NULL value |
| `NULLIF(v1,v2)` | NULL if values are equal |
| `value IS NULL` | Test for NULL |
| `value IS NOT NULL` | Test for non-NULL |

### Remember

- `NULL` is not `0`.
- `NULL` is not `''` (empty string).
- `NULL` is not `' '` (blank space).
- Use `IS NULL`, not `= NULL`.
- `NULLIF(x, 0)` is useful to prevent division by zero.

## CASE statement

```sql
CASE
    WHEN condition_1 THEN result_1
    WHEN condition_2 THEN result_2
    ELSE default_result
END
```

- Simple CASE: `CASE column WHEN value THEN result ... END`
- Searched CASE: `CASE WHEN condition THEN result ... END`
- Conditions are checked in order.
- `ELSE` is optional; without a match and without ELSE, result is `NULL`.

## MySQL dialect reminders

| Avoid using as MySQL syntax | Use instead |
|---|---|
| `GETDATE()` | `NOW()` |
| `LEN(x)` | `CHAR_LENGTH(x)` |
| `ISNULL(x, y)` (SQL Server) | `IFNULL(x, y)` |
| `DATEPART(part, d)` | `EXTRACT(part FROM d)` |
| `DATENAME(part, d)` | `DATE_FORMAT()` / `DAYNAME()` / `MONTHNAME()` |
| `DATEADD(part, n, d)` | `DATE_ADD(d, INTERVAL n part)` |
| `FORMAT(date, pattern)` | `DATE_FORMAT(date, pattern)` |

`CAST()` converts data types, while `DATE_FORMAT()` produces formatted date text. MySQL does not provide a direct `ISDATE()` equivalent.
