# REST API Design

## Base URL
/api/v1

---

## Resources
- Users
- Products
- Orders

---

## Users

GET /users  
GET /users/{id}  
POST /users  
PATCH /users/{id}  
DELETE /users/{id}

---

## Products

GET /products  
GET /products/{id}  
GET /products?search=phone  

POST /products  
Request:
{
  "name": "Laptop",
  "price": 50000
}

Response:
204 No Content

---

PATCH /products/{id}
Request:
{
  "price": 48000
}

---

DELETE /products/{id}

---

## Orders

GET /orders  
GET /orders/{id}  
GET /orders?user_id=1  

---

POST /orders

Request:
{
  "user_id": 1,
  "product_id": 2,
  "quantity": 2,
  "total_amount": 40000
}

Response:
204 No Content

---

PATCH /orders/{id}

Request:
{
  "quantity": 3
}

---

DELETE /orders/{id}

---

## Status Codes

- 200 OK
- 204 No Content
- 400 Bad Request
- 404 Not Found
- 409 Conflict
- 500 Internal Server Error