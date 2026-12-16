# Week 1: NULL, CASE, dates, join types

Write your answers in `docs/phase-1/my_week1.sql`, starting with `SET search_path TO diagnostic;`. Try each exercise alone first. Searching is allowed: note what you looked up.

## Setup

Add the week-1 columns (`customers.email` and `orders.delivered_date`, with NULLs) from the repo root:

```bash
Get-Content docs\phase-1\setup_week1.sql | docker compose exec -T db psql -U YOUR_USER -d YOUR_DB
```

## Concepts

**NULL means "unknown", not zero or empty.** Comparing with `=` never works: `email = NULL` is never true. Use `IS NULL` and `IS NOT NULL`.

**COUNT(*) vs COUNT(column).** `COUNT(*)` counts rows. `COUNT(column)` counts rows where that column is not NULL.

**COALESCE(a, b)** returns the first value that is not NULL, so it replaces missing values.

**CASE** is SQL's if/else:

```sql
CASE WHEN condition THEN value
     WHEN other_condition THEN other_value
     ELSE fallback
END
```

**Dates.** Subtracting two `DATE` values in Postgres gives the number of days as an integer. `DATE_TRUNC('month', d)` cuts a date down to the first day of its month.

**Anti-join** ("rows with no match") is a `LEFT JOIN` followed by `WHERE right_table.key IS NULL`. A condition placed in `ON` filters which rows may match. A condition placed in `WHERE` filters the final result. They are not the same thing.

## Exercises

1. List the customers that have no email.
2. In one query, return the total number of customers and the number of customers with an email.
3. Show every customer's name and email, replacing a missing email with `'no email on file'`.
4. For each order that has a `delivered_date`, show `order_id` and the days it took to deliver.
5. Label every order as `'fast'` (5 days or fewer), `'slow'` (more than 5) or `'not delivered'` (no delivery date). Then count orders per label.
6. List the customers who never had a `cancelled` order.
7. Redo diagnostic tasks 4 and 5 properly: group task 4 by customer id and order by name. For task 5, return a single month column with `DATE_TRUNC` and order chronologically.

## Self-check values

- Exercise 2: 6 customers, 3 with an email.
- Exercise 4: seven orders, with delivery times of 4 to 7 days.
- Exercise 5: 5 fast, 2 slow, 3 not delivered.
- Exercise 6: four customers.

If your numbers differ, find out why before moving on. That is the exercise.

## When you finish

Commit your file, then send me your queries, the places where you looked something up, and a short note on what you learned.
