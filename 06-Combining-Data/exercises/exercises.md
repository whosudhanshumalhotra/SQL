# Module 06 – Practice Exercises

Run `sql/01-create-sample-database.sql` before attempting these questions. Try them independently before checking `solutions/solutions.sql`.

## A. Basic JOINs
1. Display each customer's name and order ID. Include only customers who have orders.
2. Display all customers and their order IDs, including customers without orders.
3. Display all orders and matching customer names, including orders whose customer is missing.
4. Generate every possible customer-product combination.
5. Emulate a FULL OUTER JOIN between customers and orders.

## B. Advanced JOINs
6. Find customers who have never placed an order.
7. Find orders without a matching customer.
8. Return unmatched rows from both customers and orders.
9. Why is checking `o.order_id IS NULL` safer than checking `o.amount IS NULL` in a LEFT ANTI JOIN?

## C. Multiple-table JOINs
10. Display order ID, customer name, product name, quantity and line total.
11. Display every employee with their department name, including employees without a matching department.
12. Find products that have never been ordered.

## D. Set Operators
13. Combine customer IDs from customers and archived_customers, removing duplicates.
14. Combine the same IDs while retaining duplicates.
15. Find IDs common to both tables using INTERSECT (MySQL 8.0.31+).
16. Find IDs in customers absent from archived_customers using EXCEPT (MySQL 8.0.31+).
17. Write EXISTS and NOT EXISTS alternatives for questions 15 and 16.

## E. Conceptual
18. Explain JOINs versus set operators.
19. Explain UNION versus UNION ALL.
20. Why does MySQL require an emulation for FULL OUTER JOIN?
21. What requirements apply to SELECT statements combined by set operators?
22. What can happen if a join condition is missing or incorrect?
