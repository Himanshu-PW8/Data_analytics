-- ================================================================================================================================
-- Task-1 --
-- 1. Write a restock alert in `kirana_where.sql` that returns product_name, category and stock_qty from `products` for items with 
-- stock_qty below 20, and a second query returning products priced at or above 150 using `>=`. Both queries must return at least 3 
-- rows. Hint: Run `USE kirana_store_db;` at the top of the file.
-- ================================================================================================================================
Select 
	product_name,
    Category,
    stock_qty
From Products
Where stock_qty < 20;

Select product_name, 
	   category, 
	   unit_price_inr
From products
Where unit_price_inr >= 150; 

-- ================================================================================================================================
-- Task-2 --
-- 2. Write a Diwali-offer query on `products` that returns items in the Snacks category or the Oils category, but only when 
-- unit_price_inr is at most 200. Use parentheses so the category check is evaluated as one group, then run it without the parentheses
-- and keep both versions in `kirana_where.sql` with the row count of each as a comment. Hint: AND is evaluated before OR.
-- ================================================================================================================================
Select * From Products
Where (Category = 'Snacks' or Category = 'Oils') And unit_price_inr <= 200;

SELECT *
FROM products
WHERE category = 'Snacks'
OR category = 'Oils'
AND unit_price_inr <= 200;
	
-- ================================================================================================================================
-- Task-3 --
-- 3. Finish `kirana_where.sql` with a query on `sales` that returns rows where sale_date is not 2026-10-02 and quantity is not 1, 
-- written once with NOT and once with `<>`. Both versions must return the same rows, which you confirm by comparing counts. Run the 
-- the full file top to bottom and submit it.
-- ================================================================================================================================

-- Version 1: Using NOT
SELECT *
FROM sales
WHERE NOT (sale_date = '2026-10-02')
AND NOT (quantity = 1);

-- Version 2: Using <>
SELECT *
FROM sales
WHERE sale_date <> '2026-10-02'
AND quantity <> 1;
 
-- COUNT COMPARISON --
SELECT COUNT(*) AS NOT_Count
FROM sales
WHERE NOT (sale_date = '2026-10-02')
AND NOT (quantity = 1);

-- Count for <> version
SELECT COUNT(*) AS NotEqual_Count
FROM sales
WHERE sale_date <> '2026-10-02'
AND quantity <> 1;

