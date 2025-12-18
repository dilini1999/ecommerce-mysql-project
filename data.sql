USE ecommerce_db1;

-- Insert customers
INSERT INTO customers (name, phone, email)
VALUES
('Dilini', '0773740884', 'sandunika38@gmail.com'),
('Amal', '0712345678', 'amal@gmail.com'),
('Nimal', '0723456789', 'nimal@gmail.com');

-- Insert products
INSERT INTO products (product_name, price, stock)
VALUES
('Laptop', 250000.00, 10),
('Mouse', 2500.00, 100),
('Keyboard', 4500.00, 50);

-- Insert orders
INSERT INTO orders (customer_id, order_date, status)
VALUES
(1, '2025-12-16', 'Pending'),
(2, '2025-12-16', 'Completed');

-- Insert order items
INSERT INTO order_items (order_id, product_id, quantity)
VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1);

-- Insert payments
INSERT INTO payments (order_id, payment_method, amount)
VALUES
(1, 'Credit Card', 255000.00),
(2, 'Cash', 4500.00);
