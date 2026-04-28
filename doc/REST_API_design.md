## Base URL
/api/v1

---

## Users

GET /users
GET /users/{3}

POST /users
Request:
{
  "name": "Vishakha",
  "email": "vishakha@gmail.com"
}
Response:
201 Created

PATCH /users/{id}
DELETE /users/{id}

---

## Products

GET /products
GET /products/{id}
GET /products?id=1

POST /products
Request:
{
  "name": "Laptop",
  "price": 50000
}
Response:
201 Created

PATCH /products/{id}
Request:
{
  "price": 48000
}
Response:
200 OK / 204 No Content

DELETE /products/{id}

---

## Orders

GET /orders
GET /orders/{id}
GET /orders?user_id=1

POST /orders
Request:
{
  "user_id": 1,
  "product_id": 2,
  "quantity": 2
}
Response:
201 Created

PATCH /orders/{id}
Request:
{
  "quantity": 3
}

DELETE /orders/{id}

---

## Status Codes

- 200 OK
- 201 Created
- 204 No Content
- 400 Bad Request
- 401 Unauthorized
- 404 Not Found
- 409 Conflict
- 500 Internal Server Error