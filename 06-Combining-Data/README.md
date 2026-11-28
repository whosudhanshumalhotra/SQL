# Module 06: Combining Data (MySQL)

A GitHub-ready learning module covering JOINs and set operators.

## Learning objectives
- Combine related tables with INNER, LEFT, RIGHT and CROSS JOIN.
- Identify unmatched rows with anti-join patterns.
- Emulate FULL OUTER JOIN in MySQL.
- Join three or more tables.
- Combine query results with UNION, UNION ALL, INTERSECT and EXCEPT.

## Folder structure
```text
06-Combining-Data/
├── README.md
├── notes/
│   ├── 01-joins.md
│   └── 02-set-operators.md
├── sql/
│   ├── 01-create-sample-database.sql
│   ├── 02-basic-joins.sql
│   ├── 03-advanced-joins.sql
│   ├── 04-multiple-table-joins.sql
│   └── 05-set-operators.sql
├── exercises/exercises.md
├── solutions/solutions.sql
├── interview/interview-questions.md
└── revision/cheat-sheet.md
```

## How to use
1. Run `sql/01-create-sample-database.sql` first.
2. Read the notes in order.
3. Run each SQL script and inspect the output.
4. Complete the exercises before checking solutions.
5. Revise with the cheat sheet and interview questions.

## MySQL compatibility
- MySQL supports INNER, LEFT, RIGHT and CROSS JOIN.
- MySQL does not support native FULL OUTER JOIN. This module emulates it with LEFT JOIN, RIGHT JOIN and UNION ALL.
- INTERSECT and EXCEPT are supported from MySQL 8.0.31.
- Set-operator queries must return the same number of columns, in corresponding order, with compatible data types.

## JOIN vs Set Operators
- JOIN combines columns from related tables (horizontally).
- Set operators combine rows from compatible SELECT results (vertically).

## Completion checklist
- [ ] Basic JOINs
- [ ] Anti-join patterns
- [ ] FULL OUTER JOIN emulation
- [ ] Multiple-table JOINs
- [ ] UNION and UNION ALL
- [ ] INTERSECT and EXCEPT
- [ ] Exercises and interview questions
