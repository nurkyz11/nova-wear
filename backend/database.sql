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
(8, 'Everyday Handbag', 'Accessories', 'A structured handbag for everything you carry.', 950, 'ONE SIZE', 30, '/images/bag.jpg', 'UNDER 1K'),
(9, 'Blue & Black Check Shirt', 'Tops', 'The Blue & Black Check Shirt is a stylish and comfortable men''s shirt featuring a classic check pattern. Made from high-quality fabric, it''s suitable for both casual and semi-formal occasions.', 2400, 'XS, S, M, L, XL', 12, '/images/catalog/83.webp', 'NEW'),
(10, 'Gigabyte Aorus Men Tshirt', 'Tops', 'The Gigabyte Aorus Men Tshirt is a cool and casual shirt for gaming enthusiasts. With the Aorus logo and sleek design, it''s perfect for expressing your gaming style.', 2000, 'XS, S, M, L, XL', 12, '/images/catalog/84.webp', 'NEW'),
(11, 'Man Plaid Shirt', 'Tops', 'The Man Plaid Shirt is a timeless and versatile men''s shirt with a classic plaid pattern. Its comfortable fit and casual style make it a wardrobe essential for various occasions.', 2800, 'XS, S, M, L, XL', 12, '/images/catalog/85.webp', 'NEW'),
(12, 'Man Short Sleeve Shirt', 'Tops', 'The Man Short Sleeve Shirt is a breezy and stylish option for warm days. With a comfortable fit and short sleeves, it''s perfect for a laid-back yet polished look.', 1600, 'XS, S, M, L, XL', 12, '/images/catalog/86.webp', 'NEW'),
(13, 'Men Check Shirt', 'Tops', 'The Men Check Shirt is a classic and versatile shirt featuring a stylish check pattern. Suitable for various occasions, it adds a smart and polished touch to your wardrobe.', 2250, 'XS, S, M, L, XL', 12, '/images/catalog/87.webp', 'NEW'),
(14, 'Nike Air Jordan 1 Red And Black', 'Shoes', 'The Nike Air Jordan 1 in Red and Black is an iconic basketball sneaker known for its stylish design and high-performance features, making it a favorite among sneaker enthusiasts and athletes.', 9900, '38, 39, 40, 41, 42', 12, '/images/catalog/88.webp', 'NEW'),
(15, 'Nike Baseball Cleats', 'Shoes', 'Nike Baseball Cleats are designed for maximum traction and performance on the baseball field. They provide stability and support for players during games and practices.', 6400, '38, 39, 40, 41, 42', 12, '/images/catalog/89.webp', 'NEW'),
(16, 'Puma Future Rider Trainers', 'Shoes', 'The Puma Future Rider Trainers offer a blend of retro style and modern comfort. Perfect for casual wear, these trainers provide a fashionable and comfortable option for everyday use.', 7200, '38, 39, 40, 41, 42', 12, '/images/catalog/90.webp', 'NEW'),
(17, 'Sports Sneakers Off White & Red', 'Shoes', 'The Sports Sneakers in Off White and Red combine style and functionality, making them a fashionable choice for sports enthusiasts. The red and off-white color combination adds a bold and energetic touch.', 9600, '38, 39, 40, 41, 42', 12, '/images/catalog/91.webp', 'NEW'),
(18, 'Sports Sneakers Off White Red', 'Shoes', 'Another variant of the Sports Sneakers in Off White Red, featuring a unique design. These sneakers offer style and comfort for casual occasions.', 8800, '38, 39, 40, 41, 42', 12, '/images/catalog/92.webp', 'NEW'),
(19, 'Black Sun Glasses', 'Accessories', 'The Black Sun Glasses are a classic and stylish choice, featuring a sleek black frame and tinted lenses. They provide both UV protection and a fashionable look.', 2400, 'ONE SIZE', 12, '/images/catalog/154.webp', 'NEW'),
(20, 'Classic Sun Glasses', 'Accessories', 'The Classic Sun Glasses offer a timeless design with a neutral frame and UV-protected lenses. These sunglasses are versatile and suitable for various occasions.', 2000, 'ONE SIZE', 12, '/images/catalog/155.webp', 'NEW'),
(21, 'Green and Black Glasses', 'Accessories', 'The Green and Black Glasses feature a bold combination of green and black colors, adding a touch of vibrancy to your eyewear collection. They are both stylish and eye-catching.', 2800, 'ONE SIZE', 12, '/images/catalog/156.webp', 'NEW'),
(22, 'Party Glasses', 'Accessories', 'The Party Glasses are designed to add flair to your party outfit. With unique shapes or colorful frames, they''re perfect for adding a playful touch to your look during celebrations.', 1600, 'ONE SIZE', 12, '/images/catalog/157.webp', 'NEW'),
(23, 'Sunglasses', 'Accessories', 'The Sunglasses offer a classic and simple design with a focus on functionality. These sunglasses provide essential UV protection while maintaining a timeless look.', 1850, 'ONE SIZE', 12, '/images/catalog/158.webp', 'NEW'),
(24, 'Blue Frock', 'Tops', 'The Blue Frock is a charming and stylish dress for various occasions. With a vibrant blue color and a comfortable design, it adds a touch of elegance to your wardrobe.', 2400, 'XS, S, M, L, XL', 12, '/images/catalog/162.webp', 'NEW'),
(25, 'Girl Summer Dress', 'Tops', 'The Girl Summer Dress is a cute and breezy dress designed for warm weather. With playful patterns and lightweight fabric, it''s perfect for keeping cool and stylish during the summer.', 1600, 'XS, S, M, L, XL', 12, '/images/catalog/163.webp', 'NEW'),
(26, 'Gray Dress', 'Tops', 'The Gray Dress is a versatile and chic option for various occasions. With a neutral gray color, it can be dressed up or down, making it a wardrobe staple for any fashion-forward individual.', 2800, 'XS, S, M, L, XL', 12, '/images/catalog/164.webp', 'NEW'),
(27, 'Short Frock', 'Tops', 'The Short Frock is a playful and trendy dress with a shorter length. Ideal for casual outings or special occasions, it combines style and comfort for a fashionable look.', 2000, 'XS, S, M, L, XL', 12, '/images/catalog/165.webp', 'NEW'),
(28, 'Tartan Dress', 'Tops', 'The Tartan Dress features a classic tartan pattern, bringing a timeless and sophisticated touch to your wardrobe. Perfect for fall and winter, it adds a hint of traditional charm.', 3200, 'XS, S, M, L, XL', 12, '/images/catalog/166.webp', 'NEW'),
(29, 'Blue Women''s Handbag', 'Accessories', 'The Blue Women''s Handbag is a stylish and spacious accessory for everyday use. With a vibrant blue color and multiple compartments, it combines fashion and functionality.', 4000, 'ONE SIZE', 12, '/images/catalog/172.webp', 'NEW'),
(30, 'Heshe Women''s Leather Bag', 'Accessories', 'The Heshe Women''s Leather Bag is a luxurious and high-quality leather bag for the sophisticated woman. With a timeless design and durable craftsmanship, it''s a versatile accessory.', 9900, 'ONE SIZE', 12, '/images/catalog/173.webp', 'NEW'),
(31, 'Prada Women Bag', 'Accessories', 'The Prada Women Bag is an iconic designer bag that exudes elegance and luxury. Crafted with precision and featuring the Prada logo, it''s a statement piece for fashion enthusiasts.', 9900, 'ONE SIZE', 12, '/images/catalog/174.webp', 'NEW'),
(32, 'White Faux Leather Backpack', 'Accessories', 'The White Faux Leather Backpack is a trendy and practical backpack for the modern woman. With a sleek white design and ample storage space, it''s perfect for both casual and on-the-go styles.', 3200, 'ONE SIZE', 12, '/images/catalog/175.webp', 'NEW'),
(33, 'Women Handbag Black', 'Accessories', 'The Women Handbag in Black is a classic and versatile accessory that complements various outfits. With a timeless black color and functional design, it''s a must-have in every woman''s wardrobe.', 4800, 'ONE SIZE', 12, '/images/catalog/176.webp', 'NEW'),
(34, 'Black Women''s Gown', 'Dresses', 'The Black Women''s Gown is an elegant and timeless evening gown. With a sleek black design, it''s perfect for formal events and special occasions, exuding sophistication and style.', 9900, 'XS, S, M, L, XL', 12, '/images/catalog/177.webp', 'NEW'),
(35, 'Corset Leather With Skirt', 'Dresses', 'The Corset Leather With Skirt is a bold and edgy ensemble that combines a stylish corset with a matching skirt. Ideal for fashion-forward individuals, it makes a statement at any event.', 7200, 'XS, S, M, L, XL', 12, '/images/catalog/178.webp', 'NEW'),
(36, 'Corset With Black Skirt', 'Dresses', 'The Corset With Black Skirt is a chic and versatile outfit that pairs a fashionable corset with a classic black skirt. It offers a trendy and coordinated look for various occasions.', 6400, 'XS, S, M, L, XL', 12, '/images/catalog/179.webp', 'NEW'),
(37, 'Dress Pea', 'Dresses', 'The Dress Pea is a stylish and comfortable dress with a pea pattern. Perfect for casual outings, it adds a playful and fun element to your wardrobe, making it a great choice for day-to-day wear.', 4000, 'XS, S, M, L, XL', 12, '/images/catalog/180.webp', 'NEW'),
(38, 'Marni Red & Black Suit', 'Dresses', 'The Marni Red & Black Suit is a sophisticated and fashion-forward suit ensemble. With a combination of red and black tones, it showcases a modern design for a bold and confident look.', 9900, 'XS, S, M, L, XL', 12, '/images/catalog/181.webp', 'NEW'),
(39, 'Green Crystal Earring', 'Accessories', 'The Green Crystal Earring is a dazzling accessory that features a vibrant green crystal. With a classic design, it adds a touch of elegance to your ensemble, perfect for formal or special occasions.', 2400, 'ONE SIZE', 12, '/images/catalog/182.webp', 'NEW'),
(40, 'Green Oval Earring', 'Accessories', 'The Green Oval Earring is a stylish and versatile accessory with a unique oval shape. Whether for casual or dressy occasions, its green hue and contemporary design make it a standout piece.', 2000, 'ONE SIZE', 12, '/images/catalog/183.webp', 'NEW'),
(41, 'Tropical Earring', 'Accessories', 'The Tropical Earring is a fun and playful accessory inspired by tropical elements. Featuring vibrant colors and a lively design, it''s perfect for adding a touch of summer to your look.', 1600, 'ONE SIZE', 12, '/images/catalog/184.webp', 'NEW'),
(42, 'Black & Brown Slipper', 'Shoes', 'The Black & Brown Slipper is a comfortable and stylish choice for casual wear. Featuring a blend of black and brown colors, it adds a touch of sophistication to your relaxation.', 1600, '38, 39, 40, 41, 42', 12, '/images/catalog/185.webp', 'NEW'),
(43, 'Calvin Klein Heel Shoes', 'Shoes', 'Calvin Klein Heel Shoes are elegant and sophisticated, designed for formal occasions. With a classic design and high-quality materials, they complement your stylish ensemble.', 6400, '38, 39, 40, 41, 42', 12, '/images/catalog/186.webp', 'NEW'),
(44, 'Golden Shoes Woman', 'Shoes', 'The Golden Shoes for Women are a glamorous choice for special occasions. Featuring a golden hue and stylish design, they add a touch of luxury to your outfit.', 4000, '38, 39, 40, 41, 42', 12, '/images/catalog/187.webp', 'NEW'),
(45, 'Pampi Shoes', 'Shoes', 'Pampi Shoes offer a blend of comfort and style for everyday use. With a versatile design, they are suitable for various casual occasions, providing a trendy and relaxed look.', 2400, '38, 39, 40, 41, 42', 12, '/images/catalog/188.webp', 'NEW'),
(46, 'Red Shoes', 'Shoes', 'The Red Shoes make a bold statement with their vibrant red color. Whether for a party or a casual outing, these shoes add a pop of color and style to your wardrobe.', 2800, '38, 39, 40, 41, 42', 12, '/images/catalog/189.webp', 'NEW'),
(47, 'Brown Leather Belt Watch', 'Accessories', 'The Brown Leather Belt Watch is a stylish timepiece with a classic design. Featuring a genuine leather strap and a sleek dial, it adds a touch of sophistication to your look.', 7200, 'ONE SIZE', 12, '/images/catalog/93.webp', 'NEW'),
(48, 'Longines Master Collection', 'Accessories', 'The Longines Master Collection is an elegant and refined watch known for its precision and craftsmanship. With a timeless design, it''s a symbol of luxury and sophistication.', 9900, 'ONE SIZE', 12, '/images/catalog/94.webp', 'NEW'),
(49, 'IWC Ingenieur Automatic Steel', 'Accessories', 'The IWC Ingenieur Automatic Steel watch is a durable and sophisticated timepiece. With a stainless steel case and automatic movement, it combines precision and style for watch enthusiasts.', 9900, 'ONE SIZE', 12, '/images/catalog/190.webp', 'NEW'),
(50, 'Watch Gold for Women', 'Accessories', 'The Gold Women''s Watch is a stunning accessory that combines luxury and style. Featuring a gold-plated case and a chic design, it adds a touch of glamour to any outfit.', 9900, 'ONE SIZE', 12, '/images/catalog/193.webp', 'NEW');

-- Additional NOVA WEAR arrivals (51–62).
-- INSERT OR IGNORE keeps database initialization safe to repeat.
INSERT OR IGNORE INTO products
(id, name, category, description, price, available_sizes, stock, image_url, badge)
VALUES
(51, 'Blue Check Overshirt', 'Tops', 'A relaxed blue check shirt that works well layered over a simple tee.', 2650, 'S, M, L, XL', 10, '/images/catalog/83.webp', 'NEW ARRIVAL'),
(52, 'Midnight Graphic Tee', 'Tops', 'A dark graphic tee with an easy everyday fit and a clean streetwear feel.', 2150, 'XS, S, M, L, XL', 16, '/images/catalog/84.webp', 'NEW ARRIVAL'),
(53, 'Weekend Plaid Shirt', 'Tops', 'A classic plaid shirt with a comfortable cut for casual days and easy layering.', 2950, 'S, M, L, XL', 12, '/images/catalog/85.webp', 'NEW ARRIVAL'),
(54, 'Summer Short-Sleeve Shirt', 'Tops', 'A lightweight short-sleeve shirt for warm days and relaxed outfits.', 1850, 'XS, S, M, L, XL', 14, '/images/catalog/86.webp', 'LIGHTWEIGHT'),
(55, 'Everyday Check Shirt', 'Tops', 'A versatile checked shirt that pairs easily with denim and tailored trousers.', 2450, 'S, M, L, XL', 11, '/images/catalog/87.webp', 'EVERYDAY'),
(56, 'Retro Runner Sneakers', 'Shoes', 'Retro-inspired trainers designed for comfortable everyday styling.', 6950, '36, 37, 38, 39, 40, 41, 42', 9, '/images/catalog/90.webp', 'NEW ARRIVAL'),
(57, 'Court Sport Sneakers', 'Shoes', 'A sporty sneaker with a clean profile for casual outfits and daily wear.', 7350, '36, 37, 38, 39, 40, 41, 42', 8, '/images/catalog/91.webp', 'BESTSELLER'),
(58, 'Sky Blue Day Dress', 'Dresses', 'A fresh blue dress with a comfortable silhouette for daytime plans.', 2850, 'XS, S, M, L, XL', 10, '/images/catalog/162.webp', 'NEW ARRIVAL'),
(59, 'Soft Grey Dress', 'Dresses', 'A simple grey dress that can be styled casually or dressed up with accessories.', 3100, 'XS, S, M, L, XL', 8, '/images/catalog/164.webp', 'EASY STYLE'),
(60, 'Classic Black Evening Dress', 'Dresses', 'An elegant black dress with a timeless look for special occasions.', 8900, 'XS, S, M, L, XL', 6, '/images/catalog/177.webp', 'OCCASION'),
(61, 'Blue Everyday Shoulder Bag', 'Accessories', 'A practical shoulder bag with room for everyday essentials and a clean shape.', 4250, 'ONE SIZE', 10, '/images/catalog/172.webp', 'NEW ARRIVAL'),
(62, 'Gold-Tone Classic Watch', 'Accessories', 'A gold-tone watch with a polished look that adds a refined finishing touch.', 7900, 'ONE SIZE', 7, '/images/catalog/193.webp', 'NEW ARRIVAL');
