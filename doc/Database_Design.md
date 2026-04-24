# Database Design (PostgreSQL)

## 1. Tables

### Users
- id (Primary Key)
- name (NOT NULL)
- email (UNIQUE, NOT NULL)

### Products
- id (Primary Key)
- name (NOT NULL)
- price (NOT NULL, > 0)

### Orders
- id (Primary Key)
- user_id (Foreign Key → users.id)
- product_id (Foreign Key → products.id)
- quantity (NOT NULL, > 0)
- total_amount (NOT NULL)
- created_at (Timestamp)

---

## 2. Relationships

- One User → Many Orders (1:N)
- One Product → Many Orders (1:N)

---

## 3. Keys

### Primary Keys
- users.id
- products.id
- orders.id

### Foreign Keys
- orders.user_id → users.id
- orders.product_id → products.id

---

## 4. Constraints

- email UNIQUE
- price > 0
- quantity > 0
- NOT NULL fields
- ON DELETE CASCADE (auto delete related orders)

---

## 5. ERD (Text)

Users → Orders → Products