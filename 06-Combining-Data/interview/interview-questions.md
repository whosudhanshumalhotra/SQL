# Module 06 – SQL Interview Questions

## Fundamentals

**1. What is a JOIN?**  
A JOIN combines columns from related rows in two or more tables using a join condition.

**2. INNER JOIN vs LEFT JOIN?**  
INNER JOIN returns matching rows only. LEFT JOIN keeps every left-side row and supplies NULL for missing right-side matches.

**3. Is JOIN the same as INNER JOIN in MySQL?**  
Yes. JOIN without a type means INNER JOIN.

**4. LEFT JOIN vs RIGHT JOIN?**  
LEFT JOIN preserves all rows from the left table; RIGHT JOIN preserves all rows from the right table.

**5. Does MySQL support FULL OUTER JOIN?**  
No native syntax. Emulate it using LEFT JOIN plus unmatched right-side rows with UNION ALL.

## Advanced JOINs

**6. What is an anti join?**  
A pattern that returns rows for which no matching row exists in another table. Use NOT EXISTS or an outer join with an IS NULL test.

**7. How do you find customers without orders?**  
Use NOT EXISTS, or LEFT JOIN orders and filter on the orders primary key being NULL.

**8. What is CROSS JOIN?**  
It returns the Cartesian product. M rows joined to N rows produce M × N combinations.

**9. What happens if the join condition is omitted?**  
A Cartesian product may result, potentially producing many more rows than expected.

**10. Why can a JOIN return repeated-looking rows?**  
One-to-many or many-to-many relationships can legitimately produce multiple rows for one row on the other side.

**11. How do you join more than two tables?**  
Chain JOIN clauses with a condition for each related table.

**12. Why test a non-nullable key in an anti join?**  
A matched row may have NULL in a regular data column. A primary key cannot be NULL, so it reliably identifies an unmatched row.

## Set Operators

**13. What are set operators?**  
Operators that combine rows from compatible SELECT results.

**14. UNION vs UNION ALL?**  
UNION removes duplicate rows; UNION ALL preserves them.

**15. Which is generally faster?**  
UNION ALL is generally faster because it does not need to remove duplicates.

**16. What does INTERSECT do?**  
Returns distinct rows common to both results. MySQL supports it from 8.0.31.

**17. What does EXCEPT do?**  
Returns distinct rows from the first result that are absent from the second. MySQL supports it from 8.0.31.

**18. What are set-operator requirements?**  
Same number of columns, same logical order and compatible corresponding data types.

**19. Can UNION combine different column names?**  
Yes. Corresponding columns are matched by position, not by name.

**20. JOIN vs UNION?**  
JOIN combines columns horizontally; UNION combines rows vertically.

## Scenario Questions

**21. Need all customers, even those without orders?**  
LEFT JOIN, with customers on the left.

**22. Need all orders, even if the customer record is missing?**  
RIGHT JOIN with orders on the right, or reverse the table order and use LEFT JOIN.

**23. Need customers with no orders?**  
Use NOT EXISTS or LEFT JOIN with a NULL check on the orders primary key.

**24. Combine current and archived lists without duplicates?**  
UNION.

**25. Preserve every row from both lists, including duplicates?**  
UNION ALL.
