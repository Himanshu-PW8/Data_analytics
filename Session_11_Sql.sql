-- ================================================================================================================================
-- Task1:
-- Create a database `two_wheeler_db` and a table `listings` (listing_id primary key, brand, model, year, kms_driven, price_inr, 
-- city) in `two_wheeler_subqueries.sql`. Insert 20 used two-wheeler listings with 4 fictional brand names you invent, years 2016 
-- to 2024, prices from 20,000 to 150,000 and 5 cities. Make the cheapest listing share its brand and year with at least one other 
-- listing.
-- ================================================================================================================================
CREATE DATABASE IF NOT EXISTS two_wheeler_db;
USE two_wheeler_db;

DROP TABLE IF EXISTS listings;

CREATE TABLE listings (
    listing_id INT PRIMARY KEY,
    brand VARCHAR(50) NOT NULL,
    model VARCHAR(60) NOT NULL,
    year YEAR NOT NULL,
    kms_driven INT NOT NULL,
    price_inr DECIMAL(10,2) NOT NULL,
    city VARCHAR(50) NOT NULL
);

INSERT INTO listings
(listing_id, brand, model, year, kms_driven, price_inr, city)
VALUES
(1, 'Voltira', 'VXR 200', 2022, 8500, 110000, 'Ahmedabad'),
(2, 'Voltira', 'VXR 250', 2023, 6200, 125000, 'Mumbai'),
(3, 'Voltira', 'Tour S', 2021, 12000, 135000, 'Pune'),
(4, 'Voltira', 'Street Pro', 2024, 3500, 120000, 'Jaipur'),
(5, 'Voltira', 'VXR 200', 2020, 18000, 140000, 'Indore'),

(6, 'Nimora', 'City 125', 2020, 15000, 70000, 'Ahmedabad'),
(7, 'Nimora', 'Comet 150', 2021, 11000, 80000, 'Mumbai'),
(8, 'Nimora', 'City 125+', 2022, 9000, 90000, 'Pune'),
(9, 'Nimora', 'Cruise 160', 2023, 7500, 95000, 'Jaipur'),
(10, 'Nimora', 'Comet 150', 2019, 22000, 100000, 'Indore'),

(11, 'Rydex', 'Swift 110', 2018, 26000, 40000, 'Ahmedabad'),
(12, 'Rydex', 'Swift 125', 2019, 21000, 50000, 'Mumbai'),
(13, 'Rydex', 'Urban 150', 2020, 17000, 60000, 'Pune'),
(14, 'Rydex', 'Swift 110', 2017, 32000, 65000, 'Jaipur'),
(15, 'Rydex', 'Urban 150', 2022, 14000, 75000, 'Indore'),

(16, 'Zuvio', 'Mini 90', 2018, 30000, 20000, 'Ahmedabad'),
(17, 'Zuvio', 'Mini 100', 2018, 24000, 27000, 'Mumbai'),
(18, 'Zuvio', 'Eco 110', 2019, 20000, 30000, 'Pune'),
(19, 'Zuvio', 'Mini 90+', 2017, 36000, 35000, 'Jaipur'),
(20, 'Zuvio', 'Eco 110', 2021, 16000, 45000, 'Indore');

-- ================================================================================================================================
-- Task2:
-- Write a query in `two_wheeler_subqueries.sql` that returns listings priced above the overall average price, adding a column 
-- `gap_from_avg_inr` (price minus the average) with a scalar subquery in SELECT and the average used again in WHERE. Hint: Put the 
-- subquery in parentheses, for example `(SELECT AVG(price_inr) FROM listings)`.
-- ================================================================================================================================
SELECT listing_id, brand, model, year, price_inr,
ROUND(
	price_inr - (SELECT AVG(price_inr) FROM listings),
	2
) AS gap_from_avg_inr
FROM listings
WHERE price_inr > (SELECT AVG(price_inr) FROM listings)
ORDER BY price_inr DESC;

-- ================================================================================================================================
-- Task3:
-- Write a query that finds all listings with the same brand and year as the cheapest listing, using a row subquery such as 
-- `WHERE (brand, year) = (SELECT ...)`. Add it to `two_wheeler_subqueries.sql`. The result must have at least 2 rows. 
-- Hint: The inner query needs `ORDER BY price_inr LIMIT 1`.
-- ================================================================================================================================
SELECT listing_id, brand, model, year, price_inr, city
FROM listings
WHERE (brand, year) = (
    SELECT brand, year
    FROM listings
    ORDER BY price_inr ASC
    LIMIT 1
)
ORDER BY price_inr ASC;

-- ================================================================================================================================
-- Task4:
-- Finish `two_wheeler_subqueries.sql` with a query that uses a derived table in FROM to compute the average price per brand 
-- (rounded) and returns only brands whose average is above the overall average price. Give the derived table an alias. Run the 
-- whole file and confirm at least 1 brand is returned.
-- ================================================================================================================================
SELECT
    brand_avg.brand,
    brand_avg.avg_price_inr
FROM (
    SELECT
        brand,
        ROUND(AVG(price_inr), 2) AS avg_price_inr
    FROM listings
    GROUP BY brand
) AS brand_avg
WHERE brand_avg.avg_price_inr > (
    SELECT AVG(price_inr)
    FROM listings
)
ORDER BY brand_avg.avg_price_inr DESC;