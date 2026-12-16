-- Week 1 practice data: adds columns with NULLs to the diagnostic tables. Safe to re-run.
ALTER TABLE diagnostic.customers ADD COLUMN IF NOT EXISTS email TEXT;
ALTER TABLE diagnostic.orders    ADD COLUMN IF NOT EXISTS delivered_date DATE;

UPDATE diagnostic.customers SET email = NULL;
UPDATE diagnostic.customers SET email = 'ana@example.com'   WHERE customer_id = 1;
UPDATE diagnostic.customers SET email = 'bruno@example.com' WHERE customer_id = 2;
UPDATE diagnostic.customers SET email = 'diego@example.com' WHERE customer_id = 4;

UPDATE diagnostic.orders SET delivered_date = NULL;
UPDATE diagnostic.orders SET delivered_date = '2024-01-10' WHERE order_id = 101;
UPDATE diagnostic.orders SET delivered_date = '2024-02-15' WHERE order_id = 102;
UPDATE diagnostic.orders SET delivered_date = '2024-01-22' WHERE order_id = 103;
UPDATE diagnostic.orders SET delivered_date = '2024-02-25' WHERE order_id = 105;
UPDATE diagnostic.orders SET delivered_date = '2024-03-08' WHERE order_id = 107;
UPDATE diagnostic.orders SET delivered_date = '2024-03-23' WHERE order_id = 109;
UPDATE diagnostic.orders SET delivered_date = '2024-03-29' WHERE order_id = 110;
