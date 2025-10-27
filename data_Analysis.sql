PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    name TEXT,
    email TEXT,
    signup_date DATE
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    name TEXT,
    category TEXT,
    price REAL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    order_date DATE,
    status TEXT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO users VALUES
(1, 'Aman', 'aman@example.com', '2025-01-10'),
(2, 'Bina', 'bina@example.com', '2025-02-12'),
(3, 'Chetan', 'chetan@example.com', '2025-03-03'),
(4, 'Deepa', 'deepa@example.com', '2025-03-22');

INSERT INTO products VALUES
(101, 'T-shirt', 'Apparel', 499.00),
(102, 'Jeans', 'Apparel', 1199.00),
(103, 'Coffee Mug', 'Home', 299.00),
(104, 'Headphones', 'Electronics', 1499.00);

INSERT INTO orders VALUES
(201, 1, '2025-04-01', 'Delivered'),
(202, 2, '2025-04-05', 'Delivered'),
(203, 3, '2025-04-07', 'Cancelled'),
(204, 4, '2025-04-08', 'Delivered');

INSERT INTO order_items VALUES
(301, 201, 101, 2),
(302, 201, 104, 1),
(303, 202, 103, 3),
(304, 202, 102, 1),
(305, 203, 101, 1),
(306, 204, 104, 2);


SELECT * FROM users;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;


SELECT users.name AS customer_name, orders.order_id, orders.status
FROM users
INNER JOIN orders ON users.user_id = orders.user_id;

SELECT user_id, COUNT(order_id) AS total_orders
FROM orders
GROUP BY user_id
HAVING total_orders >= 1;


SELECT name
FROM users
WHERE user_id IN (
    SELECT orders.user_id
    FROM orders
    JOIN order_items ON orders.order_id = order_items.order_id
    JOIN products ON order_items.product_id = products.product_id
    GROUP BY orders.user_id
    HAVING SUM(products.price * order_items.quantity) > 1000
);

SELECT ROUND(SUM(products.price * order_items.quantity) / COUNT(DISTINCT orders.user_id), 2) AS average_revenue_per_user
FROM orders
JOIN order_items ON orders.order_id = order_items.order_id
JOIN products ON order_items.product_id = products.product_id;


CREATE VIEW user_spending AS
SELECT orders.user_id, SUM(products.price * order_items.quantity) AS total_spent
FROM orders
JOIN order_items ON orders.order_id = order_items.order_id
JOIN products ON order_items.product_id = products.product_id
GROUP BY orders.user_id;

SELECT * FROM user_spending;


SELECT COALESCE(status, 'Unknown') AS updated_status FROM orders;


CREATE INDEX idx_user_id ON orders(user_id);

