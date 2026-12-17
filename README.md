# NOVA WEAR — My Online Shop

**My shop sells:** Everyday clothing and accessories.

A responsive online clothing shop built for the Grade 10 ENG project. The project uses HTML, CSS and JavaScript for the frontend, Python (Flask) for the backend, and SQLite for data storage.

See the [project checklist](docs/testing-checklist.md). Photos are served locally from `images/`. If upgrading, back up your old shop.db. The app initializes a fresh catalog in backend/shop.db. Existing users and orders stay in the original file.

![Desktop storefront](images/desktop.jpg)

[Mobile preview](images/mobile.jpg) · [Architecture](images/architecture.png) · [Database relationships](images/schema.png) · [Excalidraw](images/diagram.png) · [dbdiagram.io](images/database.png)

The two local diagrams were rendered with Graphviz from the DOT files in `diagrams/`. The assignment screenshots exported from Excalidraw and dbdiagram.io are saved as `images/diagram.png` and `images/database.png`.

## 1. My files

| File | Part | What it does |
|---|---|---|
| `frontend/index.html` | Frontend | Displays the clothing collection and shopping interface. |
| `frontend/css/style.css` | Frontend | Styles the shop and makes it responsive on phones and computers. |
| `frontend/js/shop-api.js` | Frontend | Loads products and sends registration and order requests to the API. |
| `frontend/register.html` | Frontend | Provides the customer registration form. |
| `backend/server.py` | Backend | Runs the Flask API, validates requests and communicates with SQLite. |
| `backend/database.sql` | Database | Creates the three tables and inserts 62 products. |
| `backend/shop.db` | Database | Local SQLite database created when the server starts; it is not committed. |
| `images/diagram.png` | Diagram | Excalidraw screenshot of the Frontend–Backend–Database flow. |
| `images/database.png` | Diagram | dbdiagram.io screenshot of the three related database tables. |
| [SQLite schema](diagrams/nova-wear.sql) | Database | Creates the tables and indexes without sample data. |

## 2. Diagram

The architecture diagram must contain exactly three main boxes and four labelled arrows:

- **Frontend** — `frontend/index.html`, `frontend/register.html`, `frontend/css/style.css`, `frontend/js/shop-api.js`
- **Backend** — `backend/server.py`
- **Database** — `backend/shop.db`, created using `backend/database.sql`

Arrow labels and directions:

1. Frontend → Backend: **request**
2. Backend → Database: **SQL query**
3. Database → Backend: **rows**
4. Backend → Frontend: **response**

**Screenshot:** `images/diagram.png` (add the actual Excalidraw export here).

**My diagram in words:** The customer uses `frontend/index.html` or `frontend/register.html` in the Frontend. JavaScript in `frontend/js/shop-api.js` sends a request to `backend/server.py`. The backend runs an SQL query in `backend/shop.db`, receives rows from the database and sends a response back to the frontend.

## 3. Database

The database has exactly three main tables:

- **products** stores clothing items: name, category, description, price, sizes, stock and image. I added `available_sizes` as my own clothing-specific column so customers can see which sizes are available.
- **users** stores registered customers and their password hashes.
- **orders** stores which customer bought which product and the quantity.

The `orders` table connects to `users` and `products` through foreign keys. Every table has a primary key. The database also has indexes for the two order links.

### SQLite relationship diagram

![One user can have many orders. Each order references one user and one product. A product can appear in many orders.](images/schema.png)

**PK** means primary key, **FK** means foreign key, and **UQ** marks the unique email address. Each row in `orders` records one product and its quantity. A bag with three different products creates three rows.

[SQLite schema](diagrams/nova-wear.sql) · [Diagram source](diagrams/schema.dot) · [Schema with 62 products](backend/database.sql)

To create an empty database from the repository root, run the following command with the SQLite CLI installed.

```sh
sqlite3 nova-demo.db < diagrams/nova-wear.sql
```

<details>
<summary>View the SQLite code</summary>

```sql
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    category TEXT NOT NULL,
    description TEXT NOT NULL,
    price INTEGER NOT NULL CHECK (price >= 0),
    available_sizes TEXT NOT NULL,
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    image_url TEXT NOT NULL,
    badge TEXT
);

CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE COLLATE NOCASE,
    password_hash TEXT NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS orders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE INDEX IF NOT EXISTS idx_orders_user_id ON orders(user_id);
CREATE INDEX IF NOT EXISTS idx_orders_product_id ON orders(product_id);
```

</details>

### Database questions

1. **What does each table store?**  
   `products` stores clothing items and their details. `users` stores customer accounts. `orders` stores purchases, including the customer, product and quantity.

2. **What is a primary key? Give an example from your tables.**  
   A primary key is a unique value that identifies each row in a table. For example, `products.id` identifies one clothing item, and `users.id` identifies one customer.

3. **How does the table orders connect users and products?**  
   Each order row contains `user_id` and `product_id`. These are foreign keys that refer to `users.id` and `products.id`, so we can find who bought which product and how many.

## 4. SQL queries

The following queries can be run in SQLite after the database has been initialized.

**1. Show all products**
```sql
SELECT * FROM products;
```

**2. Show products cheaper than 3,000 KGS**
```sql
SELECT id, name, price
FROM products
WHERE price < 3000
ORDER BY price ASC;
```

**3. Show products from cheapest to most expensive**
```sql
SELECT name, price
FROM products
ORDER BY price ASC;
```

**4. Show which products a customer ordered**
```sql
SELECT orders.id, users.full_name, products.name, orders.quantity
FROM orders
JOIN users ON orders.user_id = users.id
JOIN products ON orders.product_id = products.id
ORDER BY orders.id;
```

**Extra query — add a demonstration user** (for SQL practice only; the website uses secure password hashing):
```sql
INSERT INTO users (full_name, email, password_hash)
VALUES ('Aida Example', 'aida@example.com', 'demo_hash');
```

## 5. In my words

1. **What does the frontend of my shop do?**  
   The frontend is the part customers see. It displays NOVA WEAR products, prices and categories. Customers can browse the collection, add items to the bag and open the registration page.

2. **What does the backend of my shop do?**  
   The backend is the part that works behind the website. The Python server receives requests, checks the data, reads or changes information in the database and returns a response.

3. **Why does my shop need a database?**  
   The database keeps product information, customer accounts and orders in an organised way. The shop can load products from it instead of keeping all product data only in the webpage.

4. **What happens when a user clicks Register? Write the steps.**  
   The browser checks the form fields. JavaScript sends the name, email and password to the registration API. The backend validates the information, hashes the password and saves the new user in the `users` table. The server then sends a success or error message to the page.

5. **What was the most difficult part? How did I solve it?**  
   The most difficult part for me was connecting the frontend, backend and database because at first it was confusing how they work together. I worked on it step by step and tested the main features, like loading products, registering an account and placing an order. The diagram helped me understand how a request goes to the backend, how the database sends back the information and how the result appears on the website.

## Bonus features

- A Flask server loads product data from SQLite.
- Registration validates details, hashes passwords and checks duplicate email addresses.
- The shopping bag supports adding, removing and changing quantities.
- Checkout saves orders, checks available stock and decreases stock after a successful order.
- A health-check API confirms that the database connection works.

## How to run

1. Install Python 3.
2. Install dependencies: `python -m pip install -r backend/requirements.txt`.
3. Start the server: `python backend/server.py`.
4. Open `http://127.0.0.1:5000` in your browser.

Run automated tests with `python -m unittest discover -s tests`.

> This is a student demonstration project, not a real payment service. Use test customer details and never publish real passwords or personal information.
