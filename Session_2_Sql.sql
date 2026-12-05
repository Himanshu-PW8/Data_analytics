-- ================================================================================================================================
-- Task-1 --
-- Write a query in `kirana_select.sql` (starting with `USE kirana_store_db;`) that returns product_name, category and 
-- unit_price_inr from `products`, renaming them with AS to `Item`, `Section` and `Price (Rs)`. The result must show 12 rows and 
-- 3 renamed columns. Hint: An alias that contains spaces or brackets must be wrapped in backticks.
-- ================================================================================================================================
USE kirana_store_db;

Select 
	Product_name As `Item`,
    Category As `Section`,
    Unit_price_inr As `Price (Rs)`
From Products;

-- ================================================================================================================================
-- Task-2 --
-- Add a query to `kirana_select.sql` that returns product_name plus two calculated columns from `products`: `stock_value_inr` 
-- (unit_price_inr multiplied by stock_qty) and `price_after_5pct_hike` (unit_price_inr multiplied by 1.05). Use AS for both and 
-- check three rows against a calculator. Constraint: Do not use WHERE, because filtering is taught in the next session.
-- ================================================================================================================================
Select
	Product_name,
    unit_price_inr * stock_qty As Stock_value_inr,
    unit_price_inr * 1.05 As price_after_5pct_hike
From Products;

-- ================================================================================================================================
-- Task-3 --
-- Finish `kirana_select.sql` by adding `SELECT * FROM sales;`, a `/* ... */` header block with your shop name, the file purpose 
-- and today's date, and a `--` comment above every query stating the business question it answers. Add one old test query that you 
-- switch off with a `#` comment, then run the whole file and confirm it returns 12, 12 and 15 rows.
-- ================================================================================================================================
SELECT * FROM sales;

-- Old test query (disabled):
# SELECT * FROM products WHERE category = 'Pulses';