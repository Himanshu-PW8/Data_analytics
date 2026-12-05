-- ================================================================================================================================
-- Task-1 --
-- Create a database named `kirana_store_db` in MySQL and a table `products` with product_id (INT, primary key), product_name, 
-- category, unit_price_inr (DECIMAL(8,2)) and stock_qty (INT). Insert 12 products for a fictional kirana shop you name, in four 
-- categories (Pulses, Grains, Oils, Snacks), with prices from 20 to 650, at least 3 priced above 150, and at least 4 with stock 
-- below 20. Save the statements in `kirana_setup.sql`. Hint: One INSERT can hold many rows: `INSERT INTO products 
-- VALUES (...), (...);`
-- ================================================================================================================================
Drop Database If Exists Kirana_db;
CREATE DATABASE kirana_store_db;
USE kirana_store_db;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price_inr DECIMAL(8, 2),
    stock_qty INT
);

INSERT INTO products
    (product_id, product_name, category, unit_price_inr, stock_qty)
VALUES
    (1,  'Toor Dal',          'Pulses', 180.00, 12),
    (2,  'Moong Dal',         'Pulses', 145.00, 25),
    (3,  'Chana Dal',         'Pulses',  95.00, 40),
    (4,  'Basmati Rice',      'Grains', 650.00,  8),
    (5,  'Wheat Flour',       'Grains',  48.00, 35),
    (6,  'Poha',              'Grains',  75.00, 50),
    (7,  'Sunflower Oil',     'Oils',   165.00, 22),
    (8,  'Mustard Oil',       'Oils',   190.00, 15),
    (9,  'Groundnut Oil',     'Oils',   230.00, 10),
    (10, 'Potato Chips',      'Snacks',  20.00, 18),
    (11, 'Bhujia',            'Snacks',  55.00, 30),
    (12, 'Glucose Biscuits',  'Snacks',  30.00, 60);

-- ================================================================================================================================
-- Task-2 --
-- Add a table `sales` to `kirana_store_db` with sale_id (INT, AUTO_INCREMENT, primary key), product_id (INT), quantity (INT) 
-- and sale_date (DATE), and insert 15 sales rows for 1 to 5 October 2026, with quantity from 1 to 10, at least 3 rows on 
-- 2026-10-02 and every product_id taken from your `products` table. Append the statements to `kirana_setup.sql` and run 
-- `SELECT * FROM sales;` to confirm 15 rows.
-- ================================================================================================================================
CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    quantity INT,
    sale_date DATE
);

INSERT INTO sales (product_id, quantity, sale_date)
VALUES
    (1,  2,  '2026-10-01'),
    (4,  1,  '2026-10-01'),
    (10, 3,  '2026-10-01'),
    (2,  2,  '2026-10-02'),
    (5,  5,  '2026-10-02'),
    (8,  1,  '2026-10-02'),
    (11, 4,  '2026-10-02'),
    (3,  3,  '2026-10-03'),
    (7,  2,  '2026-10-03'),
    (12, 6,  '2026-10-03'),
    (9,  1,  '2026-10-04'),
    (6,  10, '2026-10-04'),
    (1,  4,  '2026-10-05'),
    (4,  2,  '2026-10-05'),
    (10, 5,  '2026-10-05');
    
SELECT COUNT(*) AS product_rows FROM products;
SELECT COUNT(*) AS sales_rows FROM sales;

-- ================================================================================================================================
-- Task-3 --
-- Finish `kirana_setup.sql` so that it runs from a clean start: begin with `DROP DATABASE IF EXISTS kirana_store_db;`, recreate 
-- the database, both tables and all 27 rows, and end with `SHOW TABLES;`, `DESCRIBE products;`, `DESCRIBE sales;` and a 
-- `SELECT *` on each table. Run the whole file twice in a row with no errors and check that you get 12 and 15 rows back each time. 
-- Hint: Add `USE kirana_store_db;` after `CREATE DATABASE`.
-- ================================================================================================================================
SHOW TABLES;
DESCRIBE products;
DESCRIBE sales;
SELECT * FROM products;
SELECT * FROM sales;
