# Module 07 – Practice Exercises

Run `sql/00_setup.sql` before attempting these questions. Use the `customers` and `orders` tables.

## A. String functions

1. Display each customer's full name with leading/trailing spaces removed.
2. Display all customer emails in lowercase.
3. Find customers whose first names contain unwanted leading or trailing spaces.
4. Show the first three characters of each customer's city.
5. Replace `example.com` with `company.in` in each available email.
6. Display the character count of each first name.

## B. Number functions

7. Show each order amount rounded to the nearest whole number.
8. Calculate the amount after discount. Treat a `NULL` discount as zero.
9. Display the absolute value of `-250`.
10. Find the remainder when each `order_id` is divided by 2.

## C. Date and time functions

11. Extract the year and month from each order date.
12. Display order dates in `DD-MM-YYYY` format.
13. Calculate the number of days between order date and shipped date. Exclude orders not yet shipped.
14. Add 10 days to every order date.
15. Display the last day of each order's month.
16. Display the current date and current date-time.

## D. NULL functions

17. Display each customer's city, replacing `NULL` with `City not provided`.
18. Display each order's discount, replacing `NULL` with zero.
19. Return the first available date from `shipped_date` and `order_date`.
20. Find customers with missing emails or empty/whitespace-only emails.
21. Use `NULLIF()` to avoid division by zero in a calculation.

## E. CASE statement

22. Categorize orders: `High` for amounts >= 1500, `Medium` for amounts >= 700, otherwise `Low`.
23. Categorize statuses as `Completed`, `In Progress`, or `Not Completed`.
24. Categorize customers with a missing city as `City Missing`; otherwise `City Available`.
25. Count delivered and cancelled orders using `SUM(CASE WHEN ...)`.

**Challenge:** Create one query showing order ID, customer full name, formatted order date, amount after discount, and a High/Medium/Low order category. Join `orders` with `customers`.
