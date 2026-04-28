# API Usage (Conceptual Flow)

## Flow

Client → API Layer → Business Logic → Database → Response

---

## Products Mapping

GET /products  
→ Fetch all products from database

GET /products/{id}  
→ Fetch single product by ID

POST /products  
→ Create new product in database

PATCH /products/{id}  
→ Update product details (partial update)

DELETE /products/{id}  
→ Remove product from database

---

## Orders Mapping

GET /orders  
→ Fetch all orders

GET /orders/{id}  
→ Fetch order by ID

GET /orders?user_id=1  
→ Fetch orders for specific user

POST /orders  
→ Create new order  
→ System calculates total amount internally

PATCH /orders/{id}  
→ Update order (e.g., quantity)

DELETE /orders/{id}  
→ Delete order

---

## Detailed Order View (JOIN Concept)

GET /orders/{id}/details  

→ Combine data from:
- Users (user info)
- Products (product info)
- Orders (quantity, total)

→ Return a single structured response

---

## Search Example

GET /products?search=phone  

→ Filter products based on keyword  
→ Supports flexible search

---

## Summary

- API request → processed by backend logic  
- Backend logic → interacts with database  
- Database → returns data  
- API → sends structured JSON response to client