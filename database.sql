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

INSERT OR IGNORE INTO products
(id, name, category, description, price, available_sizes, stock, image_url, badge)
VALUES
(1, 'The Everyday Tee', 'Tops', 'A soft cotton tee with a relaxed, easy fit.', 1450, 'XS, S, M, L, XL', 24, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=800&q=85', 'BESTSELLER'),
(2, 'Soft Knit Polo', 'Tops', 'A lightweight knit polo for a clean everyday look.', 2850, 'S, M, L, XL', 14, 'https://images.unsplash.com/photo-1625910513413-5fc45e8d5f2f?auto=format&fit=crop&w=800&q=85', 'NEW'),
(3, 'Relaxed Linen Shirt', 'Tops', 'An airy button-up shirt made for easy layering.', 3250, 'XS, S, M, L', 12, 'https://images.unsplash.com/photo-1598033129183-c4f50c736f10?auto=format&fit=crop&w=800&q=85', 'LIGHT LAYER'),
(4, 'Studio Wide-Leg Pants', 'Bottoms', 'A relaxed tailored shape with a comfortable waist.', 3900, 'XS, S, M, L, XL', 10, 'https://images.unsplash.com/photo-1506629905607-d9d7f6f4a8a4?auto=format&fit=crop&w=800&q=85', 'EASY FIT'),
(5, 'Daily Denim', 'Bottoms', 'Straight-leg denim designed for repeat wear.', 4200, 'XS, S, M, L', 9, 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?auto=format&fit=crop&w=800&q=85', 'EVERYDAY'),
(6, 'The Weekender Jacket', 'Outerwear', 'A versatile light jacket for in-between weather.', 5900, 'S, M, L, XL', 7, 'https://images.unsplash.com/photo-1551028719-00167b16eac5?auto=format&fit=crop&w=800&q=85', 'NEW SEASON'),
(7, 'Soft Structure Blazer', 'Outerwear', 'An easy layer that brings a little structure.', 6800, 'XS, S, M, L', 6, 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?auto=format&fit=crop&w=800&q=85', 'LIMITED'),
(8, 'Everyday Canvas Tote', 'Accessories', 'A roomy canvas tote for everything you carry.', 950, 'ONE SIZE', 30, 'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?auto=format&fit=crop&w=800&q=85', 'UNDER 1K');
