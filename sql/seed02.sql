-- USERS
INSERT INTO users (name, email) VALUES
('Venkey', 'venkey@gmail.com'),
('Vishakha', 'vishakha@gmail.com'),
('Shubh', 'shubh@gmail.com'),
('Ashu', 'ashu@gmail.com'),
('Shree', 'shree@gmail.com'),
('himani', 'himani@gmail.com');


-- PRODUCTS
INSERT INTO products (name, price) VALUES
('Laptop', 50000),
('Mobile', 20000),
('Headphones', 2000),
('Earbuds', 3000),
('Tablet', 10000),
('TV', 20000);




-- ORDERS
INSERT INTO orders (user_id, product_id, quantity, total_amount) VALUES
(1, 1, 1, 50000),
(1, 2, 2, 40000),
(2, 3, 3, 6000),
(3, 4, 1, 3000),
(4, 5, 2, 20000),
(5, 6, 1, 20000),
(6, 1, 1, 50000);



