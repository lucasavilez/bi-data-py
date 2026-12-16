-- Phase 0 diagnostic: tiny practice schema. Safe to re-run.
DROP SCHEMA IF EXISTS diagnostic CASCADE;
CREATE SCHEMA diagnostic;

CREATE TABLE diagnostic.customers (
    customer_id INT PRIMARY KEY,
    name        TEXT NOT NULL,
    city        TEXT NOT NULL,
    signup_date DATE NOT NULL
);

CREATE TABLE diagnostic.orders (
    order_id    INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES diagnostic.customers (customer_id),
    order_date  DATE NOT NULL,
    status      TEXT NOT NULL
);

CREATE TABLE diagnostic.order_items (
    item_id    INT PRIMARY KEY,
    order_id   INT NOT NULL REFERENCES diagnostic.orders (order_id),
    product    TEXT NOT NULL,
    quantity   INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL
);

INSERT INTO diagnostic.customers VALUES
    (1, 'Ana',   'Sao Paulo',      '2023-11-05'),
    (2, 'Bruno', 'Rio de Janeiro', '2023-12-12'),
    (3, 'Carla', 'Sao Paulo',      '2024-01-03'),
    (4, 'Diego', 'Belo Horizonte', '2024-01-20'),
    (5, 'Elisa', 'Rio de Janeiro', '2024-02-02'),
    (6, 'Fabio', 'Sao Paulo',      '2024-02-15');

INSERT INTO diagnostic.orders VALUES
    (101, 1, '2024-01-05', 'delivered'),
    (102, 1, '2024-02-10', 'delivered'),
    (103, 2, '2024-01-15', 'delivered'),
    (104, 3, '2024-01-25', 'cancelled'),
    (105, 3, '2024-02-20', 'delivered'),
    (106, 4, '2024-02-05', 'shipped'),
    (107, 1, '2024-03-01', 'delivered'),
    (108, 2, '2024-03-12', 'cancelled'),
    (109, 5, '2024-03-18', 'delivered'),
    (110, 4, '2024-03-25', 'delivered');

INSERT INTO diagnostic.order_items VALUES
    (1,  101, 'Notebook', 1, 3500.00),
    (2,  101, 'Mouse',    2,   80.00),
    (3,  102, 'Keyboard', 1,  250.00),
    (4,  103, 'Monitor',  2,  900.00),
    (5,  104, 'Notebook', 1, 3500.00),
    (6,  105, 'Mouse',    1,   80.00),
    (7,  105, 'Keyboard', 2,  250.00),
    (8,  106, 'Monitor',  1,  900.00),
    (9,  107, 'Headset',  1,  300.00),
    (10, 107, 'Mouse',    3,   80.00),
    (11, 108, 'Keyboard', 1,  250.00),
    (12, 109, 'Notebook', 1, 3500.00),
    (13, 110, 'Headset',  2,  300.00),
    (14, 110, 'Monitor',  1,  900.00);
