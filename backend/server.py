from contextlib import contextmanager
from pathlib import Path
import re
import sqlite3

from flask import Flask, jsonify, request, send_from_directory
from werkzeug.security import generate_password_hash

BASE_DIR = Path(__file__).resolve().parent
FRONTEND = BASE_DIR.parent / "frontend"
DATABASE_PATH = BASE_DIR / "shop.db"

app = Flask(__name__, static_folder=None)


@contextmanager
def get_db():
    """Open a database connection and always commit/rollback and close it."""
    connection = sqlite3.connect(DATABASE_PATH)
    connection.row_factory = sqlite3.Row
    connection.execute("PRAGMA foreign_keys = ON")
    try:
        yield connection
        connection.commit()
    except Exception:
        connection.rollback()
        raise
    finally:
        connection.close()


def initialize_database():
    """Create the tables and insert NOVA WEAR's sample products once."""
    schema = (BASE_DIR / "database.sql").read_text(encoding="utf-8")
    with get_db() as connection:
        connection.executescript(schema)


@app.get("/")
def home():
    return send_from_directory(FRONTEND, "index.html")


@app.get("/register.html")
def register_page():
    return send_from_directory(FRONTEND, "register.html")


@app.get("/images/<path:filename>")
def images(filename):
    return send_from_directory(BASE_DIR.parent / "images", filename)


@app.get("/css/<path:filename>")
def css_files(filename):
    return send_from_directory(FRONTEND / "css", filename)


@app.get("/js/<path:filename>")
def js_files(filename):
    return send_from_directory(FRONTEND / "js", filename)


@app.get("/api/products")
def products():
    with get_db() as connection:
        rows = connection.execute(
            """SELECT id, name, category, description, price, available_sizes,
                      stock, image_url, badge
               FROM products WHERE stock > 0 ORDER BY id"""
        ).fetchall()
    return jsonify([dict(row) for row in rows])


@app.post("/api/register")
def register():
    data = request.get_json(silent=True)
    if not isinstance(data, dict):
        return jsonify(error="Please send registration details."), 400

    full_name = str(data.get("full_name", "")).strip()
    email = str(data.get("email", "")).strip().lower()
    password = str(data.get("password", ""))

    if len(full_name) < 2:
        return jsonify(error="Please enter your full name."), 400
    if not re.fullmatch(r"[^@\s]+@[^@\s]+\.[^@\s]+", email):
        return jsonify(error="Please enter a valid email address."), 400
    if len(password) < 8:
        return jsonify(error="Password must contain at least 8 characters."), 400

    password_hash = generate_password_hash(password)
    try:
        with get_db() as connection:
            connection.execute(
                "INSERT INTO users (full_name, email, password_hash) VALUES (?, ?, ?)",
                (full_name, email, password_hash),
            )
    except sqlite3.IntegrityError:
        return jsonify(error="An account with this email already exists."), 409

    return jsonify(message="Your NOVA WEAR account has been created."), 201


@app.post("/api/orders")
def create_orders():
    data = request.get_json(silent=True)
    if not isinstance(data, dict):
        return jsonify(error="Please send valid order details."), 400

    email = str(data.get("email", "")).strip().lower()
    items = data.get("items", [])
    if not email or not isinstance(items, list) or not items:
        return jsonify(error="Enter your registered email and add at least one product."), 400

    order_ids = []
    try:
        with get_db() as connection:
            connection.execute("BEGIN IMMEDIATE")
            user = connection.execute(
                "SELECT id FROM users WHERE email = ?", (email,)
            ).fetchone()
            if user is None:
                return jsonify(error="No account found for that email. Please register first."), 404

            for item in items:
                if not isinstance(item, dict):
                    raise ValueError("Each order item must be an object.")
                product_id = int(item.get("product_id", 0))
                quantity = int(item.get("quantity", 0))
                if quantity < 1 or quantity > 20:
                    raise ValueError("Each quantity must be between 1 and 20.")

                product = connection.execute(
                    "SELECT id, stock FROM products WHERE id = ?", (product_id,)
                ).fetchone()
                if product is None:
                    raise ValueError("A selected product could not be found.")
                if product["stock"] < quantity:
                    raise ValueError("Not enough stock for one of the selected products.")

                cursor = connection.execute(
                    "INSERT INTO orders (user_id, product_id, quantity) VALUES (?, ?, ?)",
                    (user["id"], product_id, quantity),
                )
                connection.execute(
                    "UPDATE products SET stock = stock - ? WHERE id = ?",
                    (quantity, product_id),
                )
                order_ids.append(cursor.lastrowid)
    except (ValueError, TypeError, AttributeError):
        return jsonify(error="Please check your order quantities and products."), 400

    return jsonify(message="Order saved successfully.", order_ids=order_ids), 201


@app.get("/api/health")
def health():
    with get_db() as connection:
        connection.execute("SELECT 1").fetchone()
    return jsonify(status="ok", database="connected")


if __name__ == "__main__":
    initialize_database()
    print("NOVA WEAR is running at http://127.0.0.1:5000")
    app.run(debug=False, host="127.0.0.1", port=5000)
