# Module 07: Row-Level Functions (MySQL)

> **Database:** MySQL 8.0+  
> **Repository:** `sql-from-zero-to-advanced`

Row-level (single-row) functions process values from individual rows and return a result for each row. They are useful for transforming, cleaning, formatting, validating, and categorizing data during analysis.

## Learning objectives

By the end of this module, you should be able to:
- Clean and manipulate text with string functions.
- Perform common numeric operations.
- Extract, format, and calculate date/time values.
- Handle `NULL` values safely.
- Build conditional categories with `CASE`.
- Combine functions inside real analytical queries.

## Topics

| Topic | Key MySQL functions / syntax | Typical use |
|---|---|---|
| String | `CONCAT`, `LOWER`, `UPPER`, `TRIM`, `REPLACE`, `LEFT`, `RIGHT`, `SUBSTRING`, `LENGTH`, `CHAR_LENGTH` | Clean and extract text |
| Number | `ROUND`, `ABS`, `CEIL`, `FLOOR`, `MOD`, `POWER` | Numeric transformations |
| Date & time | `NOW`, `CURRENT_DATE`, `CURRENT_TIMESTAMP`, `YEAR`, `MONTH`, `DAY`, `EXTRACT`, `DATE_FORMAT`, `DATE_ADD`, `DATEDIFF`, `LAST_DAY` | Work with dates |
| NULL handling | `IFNULL`, `COALESCE`, `NULLIF`, `IS NULL`, `IS NOT NULL` | Handle missing values |
| Conditional logic | `CASE WHEN ... THEN ... ELSE ... END` | Create categories |

## Repository structure

```text
07-Row-Level-Functions/
├── README.md
├── sql/
│   ├── 00_setup.sql
│   ├── 01_string_functions.sql
│   ├── 02_number_functions.sql
│   ├── 03_date_time_functions.sql
│   ├── 04_null_functions.sql
│   └── 05_case_statement.sql
├── exercises/
│   └── practice_questions.md
├── solutions/
│   └── practice_solutions.sql
├── interview/
│   └── interview_questions.md
└── revision/
    └── cheat_sheet.md
```

## How to run

1. Open MySQL Workbench or your MySQL client.
2. Run `sql/00_setup.sql` to create and populate the practice tables.
3. Run the topic scripts in numerical order.
4. Attempt `exercises/practice_questions.md` before checking the solutions.
5. Use `revision/cheat_sheet.md` for quick revision.

## 1. What is a function?

A function is a built-in SQL operation that:
1. Accepts an input value (or values).
2. Processes the input.
3. Returns a result.

Example:

```sql
SELECT UPPER('mysql') AS result;
-- MYSQL
```

## 2. Row-level vs. multi-row functions

### Row-level (single-row) functions
Work on values from a row and return a result for each row.

```sql
SELECT first_name, UPPER(first_name) AS name_upper
FROM customers;
```

### Multi-row functions
Work across multiple rows, such as aggregate functions (`SUM`, `AVG`, `COUNT`) and window functions (`ROW_NUMBER`, `LAG`, `LEAD`).

> `LAG()` is a window function, not a row-level function. It is listed here only as a distinction because it appears in the broader function roadmap.

## 3. Important MySQL dialect notes

The handwritten notes include syntax from more than one SQL dialect. This repository standardizes everything on MySQL:

| Syntax in some other SQL dialects | MySQL approach |
|---|---|
| `LEN(value)` | `CHAR_LENGTH(value)` or `LENGTH(value)` |
| `ISNULL(value, replacement)` (SQL Server) | `IFNULL(value, replacement)` |
| `GETDATE()` | `NOW()` or `CURRENT_TIMESTAMP` |
| `DATEPART(part, date)` | `EXTRACT(part FROM date)`, `YEAR()`, `MONTH()`, `DAY()` |
| `DATENAME(part, date)` | `DATE_FORMAT()` |
| `DATEADD(part, n, date)` | `DATE_ADD(date, INTERVAL n part)` |
| `CONVERT(type, value)` | `CAST(value AS type)`; use `DATE_FORMAT()` for date display |
| `FORMAT(date, pattern)` | `DATE_FORMAT(date, pattern)` |
| `ISDATE(value)` | No direct built-in equivalent; parse with `STR_TO_DATE()` and validate input carefully |

**Length distinction:** MySQL `LENGTH()` counts bytes; `CHAR_LENGTH()` counts characters. For ordinary ASCII text they often return the same result, but they can differ for multibyte characters.

**Formatting distinction:** `DATE_FORMAT()` returns formatted text. It does not change the underlying date value. `CAST()` changes a value's data type.

## 4. Practical examples

The SQL folder contains runnable examples using the sample `customers` and `orders` tables. A few examples:

```sql
-- Clean a name
SELECT TRIM(first_name) AS cleaned_name
FROM customers;

-- Extract a year
SELECT order_date, YEAR(order_date) AS order_year
FROM orders;

-- Replace a missing discount with zero
SELECT IFNULL(discount, 0) AS discount
FROM orders;

-- Categorize order value
SELECT
    order_id,
    total_amount,
    CASE
        WHEN total_amount >= 1000 THEN 'High'
        WHEN total_amount >= 500 THEN 'Medium'
        ELSE 'Low'
    END AS order_category
FROM orders;
```

## 5. Best practices

- Use `TRIM()` when cleaning unwanted leading/trailing spaces.
- Prefer `CHAR_LENGTH()` when you mean number of characters.
- Keep dates as date/time data types for calculations; format them only for presentation.
- Use `COALESCE()` when you need the first non-`NULL` value from multiple expressions.
- Use `NULLIF()` to turn a particular value (often zero) into `NULL`, such as when preventing division by zero.
- Make `CASE` conditions ordered from most specific to least specific.
- Give calculated columns clear aliases.

## Module checklist

- [ ] Understand row-level functions.
- [ ] Practice string manipulation and extraction.
- [ ] Practice numeric functions.
- [ ] Extract and format date/time values.
- [ ] Calculate date differences and intervals.
- [ ] Handle `NULL` values with `IFNULL`, `COALESCE`, and `NULLIF`.
- [ ] Write simple and searched `CASE` expressions.
- [ ] Complete all exercises without looking at solutions.
- [ ] Revise the interview questions and cheat sheet.

## Next module

Continue with the next topic in your SQL roadmap after completing and committing this module.
