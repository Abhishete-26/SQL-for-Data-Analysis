-- Create Tables
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    amount REAL,
    order_date TEXT
);

-- Insert Data
INSERT INTO customers VALUES (1, 'Rahul', 'Mumbai');
INSERT INTO customers VALUES (2, 'Priya', 'Delhi');

INSERT INTO orders VALUES (101, 1, 5000, '2024-01-10');
INSERT INTO orders VALUES (102, 2, 3000, '2024-02-15');
INSERT INTO orders VALUES (103, 1, 2000, '2024-03-01');

-- SELECT + WHERE + ORDER BY
SELECT *
FROM orders
WHERE amount > 2500
ORDER BY amount DESC;

-- GROUP BY + SUM
SELECT customer_id, SUM(amount) AS total_spent
FROM orders
GROUP BY customer_id;

-- INNER JOIN
SELECT customers.name, orders.amount
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

-- LEFT JOIN
SELECT customers.name, orders.amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;

-- Subquery
SELECT name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE amount > 4000
);

-- Create View
CREATE VIEW customer_summary AS
SELECT customers.name, SUM(orders.amount) AS total_spent
FROM customers
JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY customers.name;

-- Check View
SELECT * FROM customer_summary;

-- Create Index
CREATE INDEX idx_orders_customer
ON orders(customer_id);
