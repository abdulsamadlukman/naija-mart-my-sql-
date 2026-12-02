CREATE DATABASE naijamart_db;
SELECT naijamart_db;
USE naijamart_db;
CREATE TABLE products(
id	INT	AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
description	TEXT,
category VARCHAR(100) NOT NULL,
price	DECIMAL(10,2) NOT NULL,
quantity INT DEFAULT 0,
created_at	TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products(name, description, category, price, quantity) VALUES
('Mama Gold Parboiled Rice 50kg', 'Premium long grain stone-free parboiled rice', 'Rice', 78000.00, 25),
('Royal Stallion Rice 25kg', 'Polished long grain rice bag', 'Rice', 40000.00, 15),
('Indomie Chicken Flavor (Carton)', 'Super pack 120g x 40 pieces', 'Indomie noodles', 13500.00, 40),
('Indomie Onion Chicken (Carton)', 'Hungry Man size 180g x 24 pieces', 'Indomie noodles', 14200.00, 30),
('Milo Chocolate Drink 400g', 'Refill pouch energy food drink', 'Beverages', 3200.00, 50),
('Peak Full Cream Milk 400g', 'Instant powdered milk tin', 'Beverages', 4500.00, 35),
('Coca-Cola 50cl (Pack of 12)', 'Carbonated soft drink PET bottles', 'Beverages', 4200.00, 20),
('Binatone Electric Kettle 1.7L', 'Cordless jug kettle with automatic shut-off', 'Electronics', 18500.00, 10),
('Qasa Rechargeable Standing Fan', '16-inch AC/DC standing fan with LED light', 'Electronics', 55000.00, 8),
('Hypo Bleach 1L', 'Multi-purpose stain remover and disinfectant bottle', 'Household items', 1500.00, 60),
('Sunlight Washing Powder 1kg', '2-in-1 detergent with floral scent', 'Household items', 2400.00, 45),
('Devon Kings Vegetable Oil 5L', 'Cholesterol-free pure vegetable cooking oil keg', 'Cooking oil', 15500.00, 22),
('Power Oil 2.6L', 'Heart-healthy cooking oil bottle', 'Cooking oil', 8200.00, 30),
('Minimie Chin Chin 45g (Carton)', 'Crunchy baked snack pack of 48', 'Snacks', 6800.00, 25),
('Pringles Original 165g', 'Salted potato crisps can', 'Snacks', 3800.00, 18);

SHOW TABLES;

-- SELECT

SELECT * FROM products;

SELECT name, price, quantity FROM products;

SELECT * FROM products
WHERE category = "Rice";

SELECT * FROM products
WHERE price > 50000;

SELECT * FROM products
WHERE quantity < 10;

-- ORDER BY AND LIMIT

SELECT * FROM products
ORDER BY name;

SELECT * FROM products
ORDER BY price DESC;

SELECT * FROM products
ORDER BY price
LIMIT 5;

SELECT * FROM products
ORDER BY quantity 
LIMIT 3;

-- UPDATE
SET SQL_SAFE_UPDATES = 0;
-- the sql safe updates allow the updates to work because field should only be updated 
-- using id/primary key but i duplicated my records when creating them
UPDATE products
SET price = 50000
WHERE name = "Royal Stallion Rice 25kg";

UPDATE products
SET quantity = 10
WHERE name = "Indomie Onion Chicken (Carton)";

UPDATE products
SET category = "choco drinks"
WHERE name = "Milo Chocolate Drink 400g";

SET SQL_SAFE_UPDATES = 1;  

-- DELETE

DELETE FROM products
WHERE id = 7;

SELECT DISTINCT * FROM products;
