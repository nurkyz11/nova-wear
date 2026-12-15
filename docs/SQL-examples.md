# NOVA WEAR — SQL examples

Run these statements in SQLite after `backend/server.py` has initialized `backend/shop.db`.

## 1. Show all products

```sql
SELECT * FROM products;
```

## 2. Show products cheaper than 3,000 KGS

```sql
SELECT id, name, price
FROM products
WHERE price < 3000
ORDER BY price ASC;
```

## 3. Show products from cheap to expensive

```sql
SELECT name, price
FROM products
ORDER BY price ASC;
```

## 4. Add a new user (example data only)

```sql
INSERT INTO users (full_name, email, password_hash)
VALUES ('Aida Example', 'aida@example.com', 'demo_hash');
```

For a real registration, use the website: `backend/server.py` hashes the password before storing it.

## 5. Show all orders of user 1

```sql
SELECT orders.id, products.name, orders.quantity, orders.created_at
FROM orders
JOIN products ON orders.product_id = products.id
WHERE orders.user_id = 1;
```
