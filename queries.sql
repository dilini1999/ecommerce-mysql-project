USE ecommerce_db1;

-- Orders with customer names
SELECT o.order_id, c.name AS customer_name, o.order_date, o.status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

-- Order details (invoice style)
SELECT o.order_id, c.name AS customer, p.product_name, oi.quantity, p.price, (oi.quantity*p.price) AS total_amount
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON oi.product_id = p.product_id;

-- Total sales per order
SELECT o.order_id, SUM(oi.quantity*p.price) AS order_total
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
GROUP BY o.order_id;

-- Total spending per customer
SELECT c.name, SUM(oi.quantity*p.price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.name;

-- Best selling products
SELECT p.product_name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- Low stock alert
SELECT product_name, stock
FROM products
WHERE stock < 20;
