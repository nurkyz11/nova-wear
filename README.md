# NOVA WEAR — My Online Shop

**Student code:** To be added  
**My shop sells:** Everyday clothing and accessories.

A responsive online clothing shop built for the Grade 10 ENG project. The project uses HTML, CSS and JavaScript for the frontend, Python (Flask) for the backend, and SQLite for data storage.

## 1. My files

| File | Part | What it does |
|---|---|---|
| `index.html` | Frontend | Displays the clothing collection and shopping interface. |
| `css/style.css` | Frontend | Styles the shop and makes it responsive. |
| `js/shop-api.js` | Frontend | Loads products and sends registration/order requests to the API. |
| `register.html` | Frontend | Provides the customer registration form. |
| `server.py` | Backend | Runs the Flask API, validates requests and communicates with SQLite. |
| `database.sql` | Database | Creates the three tables and inserts the shop's own products. |
| `shop.db` | Database | SQLite database created when the server starts. |
| `images/diagram.png` | Diagram | Screenshot of the Frontend–Backend–Database flow made in Excalidraw. |
| `images/database.png` | Database diagram | Screenshot of the three-table schema made in dbdiagram.io. |

## 2. Diagram

The diagram will show three boxes: Frontend, Backend and Database, connected by four labelled arrows: request, SQL query, rows and response. The file names shown in the diagram will match this repository.

**Screenshot:** `images/diagram.png` (to be added after creating the diagram in Excalidraw).

**My diagram in words:** The customer uses `index.html` or `register.html` in the Frontend. JavaScript in `js/shop-api.js` sends a request to `server.py`. The backend runs an SQL query in `shop.db), receives rows from the database and sends a response back to the frontend.

## 3. Database

The database has three tables:

- **products** stores the clothing items, including name, category, size, price, stock and image.
- **users** stores registered customers and their password hashes.
- **orders** stores which customer bought which product and the quantity.

The `orders` table links to `users` and `products` using foreign keys. Each table has a primary key.

**Screenshot:** `images/database.png` (to be added after creating the schema in dbdiagram.io).

### Database questions

1. **What does each table store?**  
   `products` stores clothing items and their details. `users` stores customer accounts. `orders` stores purchases, including the customer, product and quantity.

2. **What is a primary key? Give an example from your tables.**  
   A primary key is a unique value that identifies each row in a table. For example, `products.id` identifies one clothing item, and `users.id` identifies one customer.

3. **How does the table orders connect users and products?**  
   Each order row contains `user_id` and `product_id`. These are foreign keys that refer to `users.id` and `products.id`, so we can find who bought which product and how many.

## 4. SQL queries

| Task | SQL query |
|---|---|
| Show all products | `SELECT * FROM products;` |
| Show products cheaper than 3000 KGS | `SELECT * FROM products WHERE price < 3000 ORDER BY price;` |
| Show products from cheap to expensive | `SELECT * FROM products ORDER BY price ASC;` |
| Add a new user | `INSERT INTO users (full_name, email, password_hash) VALUES ('Aida Example', 'aida@example.com', 'demo_hash');` |
| Show all orders of user 1 | `SELECT orders.id, products.name, orders.quantity, orders.created_at FROM orders JOIN products ON orders.product_id = products.id WHERE orders.user_id = 1;` |

## 5. In my words

1. **What does the frontend of my shop do?**  
   The frontend is the part customers see. It displays NOVA WEAR products, prices and categories. Customers can browse the collection, add items to the cart and open the registration page.

2. **What does the backend of my shop do?**  
   The backend is the part that works behind the website. The Python server receives requests, checks the data, reads or changes information in the database and returns a response.

3. **Why does my shop need a database?**  
   The database keeps product information, customer accounts and orders in an organised way. The shop can load products from it instead of keeping all product data only in the webpage.

4. **What happens when a user clicks "Register"? Write the steps.**  
   The browser checks the form fields. JavaScript sends the name, email and password to the registration API. The backend validates the information, hashes the password and saves the new user in the `users` table. The server then sends a success or error message to the page.

5. **What was the most difficult part? How did I solve it?**  
   The most difficult part was understanding how the frontend, backend and database communicate. I solved it by separating the project into three parts and following the request, SQL query, rows and response steps. I will update this answer with the real challenge I meet while testing the project.

## Bonus features

- A working Flask server that loads products from SQLite.
- Customer registration with password hashing and duplicate-email checking.
- A shopping cart with quantity controls and a checkout action that saves orders in the database.

## How to run

1. Install Python 3.
2. Install Flask: `python -m pip install flask`.
3. Run `python server.py`.
4. Open `http://127.0.0.1:5000` in your browser.

> This project is a learning project. Use only test customer details. Never publish real passwords or personal information.
