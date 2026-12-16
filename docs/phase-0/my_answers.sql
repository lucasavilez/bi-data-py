SET search_path TO diagnostic;
-- Task 1: customers from Sao Paulo, ordered by name
SELECT *
FROM diagnostic.customers
WHERE city = 'Sao Paulo'
ORDER BY name;

-- Task 2: orders exist for each status
SELECT orders.status,
       COUNT(orders.order_id) AS OrdersbyStatus
FROM diagnostic.orders
GROUP BY status;

-- Task 3: total revenue (`quantity * unit_price`) of **delivered** orders
SELECT o.status,SUM(oi.quantity*oi.unit_price) AS RevenueDelivered
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.status='delivered'
GROUP BY o.status;

-- Task 4: Every customer's name and their number of orders. Customers with no orders must appear with 0.
SELECT customers.name, COUNT(orders.order_id) AS CountOrders
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY name;

-- Task 5: Revenue of delivered orders per month
SELECT
  EXTRACT(YEAR FROM orders.order_date)  AS OrderYear,
  EXTRACT(MONTH FROM orders.order_date) AS OrderMonth,
  SUM(order_items.quantity * order_items.unit_price) AS RevenueDelivered
FROM orders
JOIN order_items 
ON orders.order_id = order_items.order_id
WHERE orders.status = 'delivered'
GROUP BY OrderYear, OrderMonth;

-- Task 6: Which customers have delivered orders totalling more than 1000?
SELECT
    c.customer_id,
    c.name,
    SUM(oi.quantity * oi.unit_price) AS RevenueDelivered
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status = 'delivered'
GROUP BY
    c.customer_id,
    c.name
HAVING SUM(oi.quantity * oi.unit_price) > 1000;
-- Task 7: Using a CTE, which product has the highest revenue across delivered orders?
WITH ProductRevenue AS (
    SELECT
        oi.product,
        SUM(oi.quantity * oi.unit_price) AS TotalRevenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.status = 'delivered'
    GROUP BY oi.product
)

SELECT
    product,
    TotalRevenue
FROM ProductRevenue
ORDER BY TotalRevenue DESC
LIMIT 1;

-- Task 8: For each delivered order, show a running total of revenue per customer, ordered by order date.
-- AI-assisted
SELECT
    c.customer_id,
    c.name,
    o.order_id,
    o.order_date,
    SUM(oi.quantity * oi.unit_price) AS OrderRevenue,

    SUM(SUM(oi.quantity * oi.unit_price)) OVER (
        PARTITION BY c.customer_id
        ORDER BY o.order_date, o.order_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningTotalRevenue

FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.status = 'delivered'

GROUP BY
    c.customer_id,
    c.name,
    o.order_id,
    o.order_date

ORDER BY
    c.customer_id,
    o.order_date,
    o.order_id;