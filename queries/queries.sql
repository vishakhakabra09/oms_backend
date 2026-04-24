-- ===============================
-- 1. BASIC SELECT QUERIES
-- ===============================

-- Get all users
SELECT * FROM users;

-- Get all products
SELECT * FROM products;

-- Get all orders
SELECT * FROM orders;


-- ===============================
-- 2. CRUD OPERATIONS
-- ===============================

-- INSERT (Create new product)
INSERT INTO products (name, price)
VALUES ('Smart Watch', 5000);

-- INSERT (Create new order)
INSERT INTO orders (user_id, product_id, quantity, total_amount)
VALUES (1, 3, 2, 4000);


-- UPDATE (Update order)
UPDATE orders
SET quantity = 2,
    total_amount = 100000
WHERE id = 1;


-- DELETE (Delete order)
DELETE FROM orders
WHERE id = 7;


-- ===============================
-- 3. JOIN QUERIES 
-- ===============================

-- Get all orders with user and product details
SELECT 
    users.name AS user_name,
    products.name AS product_name,
    orders.quantity,
    orders.total_amount,
    orders.created_at
FROM orders
JOIN users ON users.id = orders.user_id
JOIN products ON products.id = orders.product_id;


-- ===============================
-- 4. FILTER QUERIES
-- ===============================

-- Get orders for a specific user (user_id = 1)
SELECT 
    users.name,
    products.name AS product_name,
    orders.quantity,
    orders.total_amount
FROM orders
JOIN users ON users.id = orders.user_id
JOIN products ON products.id = orders.product_id
WHERE users.id = 1;


-- Search products by name
SELECT * FROM products
WHERE name ILIKE '%mobile%';


-- ===============================
-- 5. AGGREGATION QUERIES
-- ===============================

-- Total amount spent by each user
SELECT 
    users.name,
    SUM(orders.total_amount) AS total_spent
FROM orders
JOIN users ON users.id = orders.user_id
GROUP BY users.name;


-- Top-selling products (based on quantity)
SELECT 
    products.name,
    SUM(orders.quantity) AS total_sold
FROM orders
JOIN products ON products.id = orders.product_id
GROUP BY products.name
ORDER BY total_sold DESC;


-- ===============================
-- 6. ADVANCED QUERIES
-- ===============================

-- Most expensive product ordered
SELECT 
    products.name,
    MAX(products.price) AS max_price
FROM products
JOIN orders ON products.id = orders.product_id
GROUP BY products.name
ORDER BY max_price DESC
LIMIT 1;


-- Get latest orders
SELECT * FROM orders
ORDER BY created_at DESC
LIMIT 5;