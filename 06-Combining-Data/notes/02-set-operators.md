# 02 – Set Operators

Set operators combine rows returned by two or more SELECT statements. Unlike JOINs, they do not combine columns side by side.

## Requirements
The SELECT statements must:
1. Return the same number of columns.
2. Return corresponding columns in the same logical order.
3. Have compatible data types in corresponding positions.

The final result's column names are generally taken from the first SELECT.

## 1. UNION
Combines rows and removes duplicate result rows.

```sql
SELECT customer_id FROM customers
UNION
SELECT customer_id FROM archived_customers;
```

Use UNION when duplicate rows should appear only once.

## 2. UNION ALL
Combines rows and retains duplicates.

```sql
SELECT customer_id FROM customers
UNION ALL
SELECT customer_id FROM archived_customers;
```

Use UNION ALL when duplicates are meaningful or should be preserved. It generally avoids duplicate-removal work.

## 3. INTERSECT
Returns distinct rows that appear in both results.

```sql
SELECT customer_id FROM customers
INTERSECT
SELECT customer_id FROM archived_customers;
```

Supported by MySQL starting with version 8.0.31.

## 4. EXCEPT
Returns distinct rows from the first result that do not appear in the second.

```sql
SELECT customer_id FROM customers
EXCEPT
SELECT customer_id FROM archived_customers;
```

Supported by MySQL starting with version 8.0.31.

## Comparison

| Operator | Result | Duplicate handling |
|---|---|---|
| UNION | Rows from both queries | Removes duplicates |
| UNION ALL | Rows from both queries | Keeps duplicates |
| INTERSECT | Common rows | Removes duplicates |
| EXCEPT | First result minus second | Removes duplicates |

## ORDER BY
Sort the final combined result by placing ORDER BY after the final SELECT.

```sql
SELECT customer_id FROM customers
UNION
SELECT customer_id FROM archived_customers
ORDER BY customer_id;
```

## Alternatives before MySQL 8.0.31

INTERSECT-like result:

```sql
SELECT DISTINCT c.customer_id
FROM customers AS c
WHERE EXISTS (
    SELECT 1 FROM archived_customers AS a
    WHERE a.customer_id = c.customer_id
);
```

EXCEPT-like result:

```sql
SELECT c.customer_id
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1 FROM archived_customers AS a
    WHERE a.customer_id = c.customer_id
);
```

## JOIN vs Set Operators

| JOIN | Set operator |
|---|---|
| Combines columns | Combines rows |
| Usually uses a join condition | Requires compatible SELECT lists |
| Results appear side by side | Results are stacked vertically |
| Example: customer with order details | Example: current and archived customer lists |
