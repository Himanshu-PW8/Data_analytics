-- ================================================================================================================================
-- Task1:
-- Create a database `fest_registrations_db` with tables `online_registrations` and `counter_registrations`, both with reg_id, 
-- student_name, college, event_name, fee_inr and reg_date, in `fest_union.sql`. Insert 12 rows in each for a fictional college 
-- fest, with fees from 100 to 500, and exactly 4 students who appear in both tables for the same event. Hint: Use made-up college 
-- names such as 'Sunrise Arts College'.
-- ================================================================================================================================
CREATE DATABASE IF NOT EXISTS fest_registrations_db;
USE fest_registrations_db;

DROP TABLE IF EXISTS workshop_registrations;
DROP TABLE IF EXISTS counter_registrations;
DROP TABLE IF EXISTS online_registrations;

CREATE TABLE online_registrations (
    reg_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    college VARCHAR(120),
    event_name VARCHAR(100),
    fee_inr DECIMAL(8,2),
    reg_date DATE
);

INSERT INTO online_registrations VALUES
(1,'Aarav Shah','Sunrise Arts College','Music Night',250,'2026-11-01'),
(2,'Diya Patel','Greenfield Science College','Robotics Challenge',400,'2026-11-02'),
(3,'Kabir Mehta','Horizon Commerce College','Startup Pitch',300,'2026-11-03'),
(4,'Meera Joshi','Sunrise Arts College','Photography Walk',150,'2026-11-04'),
(5,'Rohan Desai','Riverdale Engineering College','Coding Sprint',500,'2026-11-05'),
(6,'Anaya Trivedi','Greenfield Science College','Dance Battle',200,'2026-11-06'),
(7,'Ishaan Rao','Horizon Commerce College','Music Night',250,'2026-11-07'),
(8,'Sara Khan','Lakeside Design College','Poster Making',100,'2026-11-08'),
(9,'Vivaan Shah','Sunrise Arts College','Coding Sprint',450,'2026-11-09'),
(10,'Nisha Parmar','Riverdale Engineering College','Debate',150,'2026-11-10'),
(11,'Aditya Iyer','Lakeside Design College','Photography Walk',350,'2026-11-11'),
(12,'Priya Nair','Horizon Commerce College','Food Carnival',200,'2026-11-12');

CREATE TABLE counter_registrations (
    reg_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    college VARCHAR(120),
    event_name VARCHAR(100),
    fee_inr DECIMAL(8,2),
    reg_date DATE
);

INSERT INTO counter_registrations VALUES
(101,'Aarav Shah','Sunrise Arts College','Music Night',250,'2026-11-13'),
(102,'Diya Patel','Greenfield Science College','Robotics Challenge',400,'2026-11-14'),
(103,'Kabir Mehta','Horizon Commerce College','Startup Pitch',300,'2026-11-15'),
(104,'Meera Joshi','Sunrise Arts College','Photography Walk',150,'2026-11-16'),
(105,'Tara Kapoor','Lakeside Design College','Poster Making',100,'2026-11-17'),
(106,'Neel Shah','Riverdale Engineering College','Coding Sprint',500,'2026-11-18'),
(107,'Riya Desai','Greenfield Science College','Dance Battle',200,'2026-11-19'),
(108,'Dev Malhotra','Horizon Commerce College','Food Carnival',350,'2026-11-20'),
(109,'Pooja Menon','Sunrise Arts College','Debate',180,'2026-11-21'),
(110,'Kunal Verma','Lakeside Design College','Music Night',280,'2026-11-22'),
(111,'Ira Bhatt','Riverdale Engineering College','Photography Walk',320,'2026-11-23'),
(112,'Manav Soni','Greenfield Science College','Startup Pitch',450,'2026-11-24');

-- ================================================================================================================================
-- Task2:
-- Write a UNION ALL query in `fest_union.sql` that combines both tables into one list with a `source` column holding 'Online' 
-- or 'Counter', sorted by reg_date. The result must have 24 rows. Hint: Add a literal like `'Online' AS source` in each SELECT, 
-- and put ORDER BY only after the last SELECT.
-- ================================================================================================================================
SELECT reg_id, student_name, college, event_name, fee_inr, reg_date, 'Online' AS source
FROM online_registrations

UNION ALL

SELECT reg_id, student_name, college, event_name, fee_inr, reg_date, 'Counter' AS source
FROM counter_registrations
ORDER BY reg_date, source, reg_id;

-- ================================================================================================================================
-- Task3:
-- Write a UNION query returning only student_name, college and event_name from both tables, so that the 4 duplicate registrations 
-- appear once. Add it to `fest_union.sql`. The result must have 20 rows. Add a comment with the row count of the matching UNION 
-- ALL query, which is 24.
-- ================================================================================================================================
SELECT student_name, college, event_name
FROM online_registrations

UNION

SELECT student_name, college, event_name
FROM counter_registrations;

-- ================================================================================================================================
-- Task4:
-- Finish `fest_union.sql` by creating `workshop_registrations` with 6 rows and its columns in a different order, then combine 
-- all three tables with UNION ALL by listing columns in the same order every time, with a `source` column. The final result must 
-- have 30 rows. Run the whole file and submit it.
-- ================================================================================================================================
CREATE TABLE workshop_registrations (
    student_name VARCHAR(100),
    reg_id INT PRIMARY KEY,
    reg_date DATE,
    fee_inr DECIMAL(8,2),
    event_name VARCHAR(100),
    college VARCHAR(120)
);

INSERT INTO workshop_registrations
VALUES
('Aditi Rao',201,'2026-11-25',200,'AI Workshop','Sunrise Arts College'),
('Yash Patel',202,'2026-11-25',300,'Photography Masterclass','Greenfield Science College'),
('Ishita Shah',203,'2026-11-26',450,'Web Development Lab','Horizon Commerce College'),
('Om Desai',204,'2026-11-26',150,'Design Thinking','Lakeside Design College'),
('Mahi Joshi',205,'2026-11-27',350,'AI Workshop','Riverdale Engineering College'),
('Reyansh Khan',206,'2026-11-27',500,'Robotics Lab','Greenfield Science College');

SELECT reg_id, student_name, college, event_name, fee_inr, reg_date, 'Online' AS source
FROM online_registrations

UNION ALL

SELECT reg_id, student_name, college, event_name, fee_inr, reg_date, 'Counter' AS source
FROM counter_registrations

UNION ALL

SELECT reg_id, student_name, college, event_name, fee_inr, reg_date, 'Workshop' AS source
FROM workshop_registrations
ORDER BY reg_date, source, reg_id;