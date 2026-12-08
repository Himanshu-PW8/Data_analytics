-- ================================================================================================================================
-- Task1:
-- Create a database `tiffin_service_db` with tables `customers` (customer_id primary key, customer_name, area, plan_type) and 
-- `orders` (order_id primary key, customer_id foreign key to customers, order_date, meal_type, amount_inr) in `tiffin_joins.sql`. 
-- Insert 8 fictional customers and 20 orders placed by only 6 of them, with amounts from 60 to 180. Hint: Create `customers` first 
-- and use `FOREIGN KEY (customer_id) REFERENCES customers(customer_id)`.
-- ================================================================================================================================
Create Database If not Exists tiffin_service_db;
Use tiffin_service_db;

Drop Table if exists customers;
Drop Table if exists orders;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    area VARCHAR(100) NOT NULL,
    plan_type VARCHAR(30) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    meal_type VARCHAR(20) NOT NULL,
    amount_inr DECIMAL(8,2) NOT NULL,
    
    Foreign Key (Customer_id)
    References customers(Customer_id)
);

INSERT INTO customers
(customer_id, customer_name, area, plan_type)
VALUES
(101, 'Aanya Shah', 'Satellite', 'Standard'),
(102, 'Rohan Mehta', 'Navrangpura', 'Premium'),
(103, 'Diya Patel', 'Maninagar', 'Standard'),
(104, 'Kabir Desai', 'Vastrapur', 'Weekly'),
(105, 'Meera Joshi', 'Bopal', 'Premium'),
(106, 'Arjun Trivedi', 'Paldi', 'Standard'),
(107, 'Sana Khan', 'Chandkheda', 'Weekly'),
(108, 'Vivaan Shah', 'Naranpura', 'Standard');

INSERT INTO orders
(order_id, customer_id, order_date, meal_type, amount_inr)
VALUES
(1001, 101, '2026-12-01', 'Lunch', 90),
(1002, 102, '2026-12-01', 'Dinner', 120),
(1003, 103, '2026-12-01', 'Lunch', 150),
(1004, 104, '2026-12-02', 'Dinner', 110),
(1005, 105, '2026-12-02', 'Lunch', 180),
(1006, 106, '2026-12-02', 'Dinner', 80),
(1007, 101, '2026-12-03', 'Dinner', 100),
(1008, 102, '2026-12-03', 'Lunch', 90),
(1009, 103, '2026-12-03', 'Dinner', 160),
(1010, 104, '2026-12-04', 'Lunch', 130),
(1011, 105, '2026-12-04', 'Dinner', 140),
(1012, 106, '2026-12-04', 'Lunch', 60),
(1013, 101, '2026-12-05', 'Lunch', 120),
(1014, 102, '2026-12-05', 'Dinner', 150),
(1015, 103, '2026-12-05', 'Lunch', 100),
(1016, 104, '2026-12-06', 'Dinner', 170),
(1017, 105, '2026-12-06', 'Lunch', 90),
(1018, 106, '2026-12-06', 'Dinner', 180),
(1019, 101, '2026-12-07', 'Dinner', 75),
(1020, 103, '2026-12-07', 'Dinner', 125);

-- ================================================================================================================================
-- Task2:
-- Write an INNER JOIN in `tiffin_joins.sql` that returns customer_name, area, order_date, meal_type and amount_inr for every 
-- order, joined on customer_id with table aliases `c` and `o`. The result must have exactly 20 rows and no customer who has no 
-- orders.
-- ================================================================================================================================
Select c.customer_name, c.area, o.order_date, o.meal_type, o.amount_inr 
From Customers As c Inner Join Orders As o On c.customer_id = o.customer_id;

-- ================================================================================================================================
-- Task3:
-- Write a LEFT JOIN from `customers` to `orders` that returns the customers who have never placed an order, with their 
-- customer_name and area. The result must have exactly 2 rows. Add it to `tiffin_joins.sql`. Hint: Unmatched rows have NULL 
-- on the right side, so filter with `WHERE o.order_id IS NULL`.
-- ================================================================================================================================
Select c.customer_name, c.area
From Customers as c Left Join Orders as o On c.customer_id = o.customer_id
Where o.order_id is Null;

-- ================================================================================================================================
-- Task4:
-- Finish `tiffin_joins.sql` by writing the same never-ordered customers query using RIGHT JOIN, with `orders` on the left and 
-- `customers` on the right. Run the whole file and check both queries return the same 2 customers.
-- ================================================================================================================================
SELECT c.customer_name, c.area
FROM orders AS o RIGHT JOIN customers AS c ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;
