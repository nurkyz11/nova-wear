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
(1, 'The Everyday Tee', 'Tops', 'A soft cotton tee with a relaxed, easy fit.', 1450, 'XS, S, M, L, XL', 24, '/images/tee.jpg', 'BESTSELLER'),
(2, 'Studio Graphic Tee', 'Tops', 'A black graphic tee for a clean everyday look.', 2850, 'S, M, L, XL', 14, '/images/graphic.jpg', 'NEW'),
(3, 'Classic White Shirt', 'Tops', 'An airy button-up shirt made for easy layering.', 3250, 'XS, S, M, L', 12, '/images/shirt.jpg', 'LIGHT LAYER'),
(4, 'Studio Pants', 'Bottoms', 'A relaxed tailored shape with a comfortable waist.', 3900, 'XS, S, M, L, XL', 10, '/images/pants.jpg', 'EASY FIT'),
(5, 'Daily Denim', 'Bottoms', 'Straight-leg denim designed for repeat wear.', 4200, 'XS, S, M, L', 9, '/images/denim.jpg', 'EVERYDAY'),
(6, 'The Weekender Jacket', 'Outerwear', 'A versatile light jacket for in-between weather.', 5900, 'S, M, L, XL', 7, '/images/jacket.jpg', 'NEW SEASON'),
(7, 'Soft Structure Blazer', 'Outerwear', 'An easy layer that brings a little structure.', 6800, 'XS, S, M, L', 6, '/images/blazer.jpg', 'LIMITED'),
(8, 'Everyday Handbag', 'Accessories', 'A structured handbag for everything you carry.', 950, 'ONE SIZE', 30, '/images/bag.jpg', 'UNDER 1K');
