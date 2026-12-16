# Phase 0 diagnostic

A baseline, not an exam. Do each task alone, without AI or search first. Note which ones you could not do and what you tried. "I got stuck here" is the useful answer.

## Setup

Load the practice schema (schema `diagnostic`, tables `customers`, `orders`, `order_items`). From the repo root in PowerShell, using your own user and database from `.env`:

```bash
Get-Content docs\phase-0\setup.sql | docker compose exec -T db psql -U YOUR_USER -d YOUR_DB
```

Open an interactive SQL session with:

```bash
docker compose exec db psql -U YOUR_USER -d YOUR_DB
```

Tables live in the `diagnostic` schema, so write `diagnostic.orders`, or run `SET search_path TO diagnostic;` once per session. Leave a session with `\q`.

## SQL (write each query yourself)

1. List the customers from Sao Paulo, ordered by name.
2. How many orders exist for each status?
3. What is the total revenue (`quantity * unit_price`) of **delivered** orders?
4. Show every customer's name and their number of orders. Customers with no orders must appear with 0.
5. What is the revenue of delivered orders per month?
6. Which customers have delivered orders totalling more than 1000?
7. Using a CTE, which product has the highest revenue across delivered orders?
8. For each delivered order, show a running total of revenue per customer, ordered by order date.

## Python (write each one yourself)

1. Write a function `evens(numbers)` that returns only the even numbers of a list.
2. With pandas, load the `diagnostic.orders` table into a DataFrame (reuse your `check_connection.py` engine) and count the orders per status.
3. In your own words: what is the difference between a list and a dictionary, and when would you use each?

## Also answer

- Which tasks felt easy, which felt impossible, and which did you solve by guessing?
- Rate yourself 1-5 on: SQL joins, SQL aggregation, SQL window functions, Python basics, pandas, Git.

Send me your queries, your Python code, and the notes. We use them to shape Phase 1.
