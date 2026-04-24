# API Usage

## Flow

Client → API → SQL → Database → Response

---

## Mapping

POST /products  
→ INSERT INTO products

GET /products  
→ SELECT * FROM products

POST /orders  
→ INSERT INTO orders

GET /orders  
→ SELECT * FROM orders

PUT /orders/{id}  
→ UPDATE orders

DELETE /orders/{id}  
→ DELETE FROM orders

---

## JOIN Example

GET /orders/details

SQL:

SELECT users.name, products.name, orders.quantity
FROM orders
JOIN users ON users.id = orders.user_id
JOIN products ON products.id = orders.product_id;

---

## Summary

- API request → SQL query
- SQL query → DB operation
- Result → API response