# 01 – Joining Data

A JOIN combines columns from rows in two or more tables using a related column or join condition.

Assume these example tables:

**customers**

| customer_id | customer_name |
|---:|---|
| 1 | Asha |
| 2 | Ravi |
| 3 | Neha |
| 4 | Kabir |

**orders**

| order_id | customer_id | amount |
|---:|---:|---:|
| 101 | 1 | 1200 |
| 102 | 2 | 800 |
| 103 | 2 | 500 |
| 104 | 5 | 900 |

Customer 3 and 4 have no orders. Order 104 has no matching customer.

## 1. INNER JOIN
Returns only rows with a match in both tables.

```sql
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

Use it when only matching records are needed. In MySQL, `JOIN` alone means `INNER JOIN`.

## 2. LEFT JOIN
Returns every row from the left table and matching rows from the right table. Unmatched right-side columns are NULL.

```sql
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

Use it when all customers must remain in the result, including customers without orders.

### LEFT ANTI JOIN
Returns left-side rows with no match. This is a query pattern, not a separate MySQL JOIN keyword.

```sql
SELECT c.customer_id, c.customer_name
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
```

Check a right-side non-nullable key, such as its primary key.

## 3. RIGHT JOIN
Returns every row from the right table and matching rows from the left table.

```sql
SELECT c.customer_id, c.customer_name, o.order_id, o.amount
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id;
```

### RIGHT ANTI JOIN
Returns right-side rows without a matching left-side row.

```sql
SELECT o.order_id, o.customer_id, o.amount
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;
```

## 4. FULL OUTER JOIN
Returns matched rows plus unmatched rows from both sides.

MySQL has no native `FULL OUTER JOIN` syntax. Emulate it as follows:

```sql
SELECT c.customer_id, c.customer_name, o.order_id, o.customer_id AS order_customer_id, o.amount
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id

UNION ALL

SELECT c.customer_id, c.customer_name, o.order_id, o.customer_id AS order_customer_id, o.amount
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;
```

The second SELECT includes only unmatched right-side rows, so `UNION ALL` does not repeat the matched rows.

## 5. FULL ANTI JOIN
Returns unmatched rows from either table.

```sql
SELECT
    c.customer_id,
    c.customer_name,
    CAST(NULL AS SIGNED) AS order_id,
    CAST(NULL AS DECIMAL(10, 2)) AS amount
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1 FROM orders AS o
    WHERE o.customer_id = c.customer_id
)

UNION ALL

SELECT
    CAST(NULL AS SIGNED) AS customer_id,
    CAST(NULL AS CHAR(100)) AS customer_name,
    o.order_id,
    o.amount
FROM orders AS o
WHERE NOT EXISTS (
    SELECT 1 FROM customers AS c
    WHERE c.customer_id = o.customer_id
);
```

The casts keep corresponding output columns compatible. Adjust them if your schema uses different types.

## 6. CROSS JOIN
Returns every possible pair of rows (Cartesian product).

```sql
SELECT c.customer_name, p.product_name
FROM customers AS c
CROSS JOIN products AS p;
```

If one table has 4 rows and another has 3, the result has 4 × 3 = 12 rows. Use it only when every combination is required.

## 7. Joining multiple tables
Chain JOIN clauses to combine related data from three or more tables.

```sql
SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS line_total
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id;
```

## 8. How to choose the right JOIN

| Requirement | Pattern |
|---|---|
| Only matching records | INNER JOIN |
| Every left row plus matches | LEFT JOIN |
| Every right row plus matches | RIGHT JOIN |
| All rows from both sides | FULL OUTER JOIN equivalent |
| Left rows with no match | LEFT ANTI JOIN pattern |
| Right rows with no match | RIGHT ANTI JOIN pattern |
| Unmatched rows from either side | FULL ANTI JOIN pattern |
| Every possible pair | CROSS JOIN |

## Common mistakes
1. Forgetting the join condition can create an unintended Cartesian product.
2. Filtering right-table columns in WHERE after a LEFT JOIN can remove unmatched left rows. Put such conditions in ON when unmatched left rows must remain.
3. Testing a nullable data column for NULL can confuse a matched NULL with an unmatched row. Prefer a non-nullable key.
4. One-to-many joins can naturally produce multiple rows per parent row.
5. `FULL OUTER JOIN` is not valid native MySQL syntax.
