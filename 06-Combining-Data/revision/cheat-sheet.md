# Module 06 – Combining Data: Cheat Sheet

## JOINs

```sql
-- Matching rows
SELECT * FROM A
INNER JOIN B ON A.id = B.id;

-- All rows from A and matches from B
SELECT * FROM A
LEFT JOIN B ON A.id = B.id;

-- All rows from B and matches from A
SELECT * FROM A
RIGHT JOIN B ON A.id = B.id;

-- Every possible pair
SELECT * FROM A
CROSS JOIN B;
```

## Anti join patterns

```sql
-- Rows in A without a match in B
SELECT A.*
FROM A
WHERE NOT EXISTS (
    SELECT 1 FROM B WHERE B.id = A.id
);

-- Alternative LEFT ANTI pattern
SELECT A.*
FROM A
LEFT JOIN B ON A.id = B.id
WHERE B.id IS NULL;
```

## FULL OUTER JOIN equivalent in MySQL

MySQL has no native FULL OUTER JOIN.

```sql
SELECT A.id, B.id
FROM A
LEFT JOIN B ON A.id = B.id

UNION ALL

SELECT A.id, B.id
FROM A
RIGHT JOIN B ON A.id = B.id
WHERE A.id IS NULL;
```

## Set operators

```sql
-- Combine and remove duplicates
SELECT col FROM A
UNION
SELECT col FROM B;

-- Combine and keep duplicates
SELECT col FROM A
UNION ALL
SELECT col FROM B;

-- Common rows (MySQL 8.0.31+)
SELECT col FROM A
INTERSECT
SELECT col FROM B;

-- First result minus second (MySQL 8.0.31+)
SELECT col FROM A
EXCEPT
SELECT col FROM B;
```

## Quick decision table

| Need | Use |
|---|---|
| Matching rows | INNER JOIN |
| Keep all left rows | LEFT JOIN |
| Keep all right rows | RIGHT JOIN |
| Keep both sides | FULL JOIN equivalent with UNION ALL |
| Left rows without a match | LEFT ANTI pattern |
| Right rows without a match | RIGHT ANTI pattern |
| Every possible pair | CROSS JOIN |
| Stack results, remove duplicates | UNION |
| Stack results, keep duplicates | UNION ALL |
| Common result rows | INTERSECT |
| First result minus second | EXCEPT |

## Interview reminders
- JOIN combines columns; set operators combine rows.
- JOIN alone means INNER JOIN.
- Anti joins are patterns, not dedicated MySQL JOIN keywords.
- MySQL does not support native FULL OUTER JOIN.
- INTERSECT and EXCEPT require MySQL 8.0.31+.
- Set operators require compatible SELECT lists.
- Use a non-nullable key for unmatched-row checks.
- One-to-many joins can increase result-row counts.
