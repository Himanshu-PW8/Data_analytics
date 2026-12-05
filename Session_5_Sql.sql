-- ================================================================================================================================
-- Task-1 --
-- 1. Open `coaching_class_db` and write a query in `coaching_sorting.sql` that uses DISTINCT to list the unique student_name values 
-- (expect 10 rows), and a second query that lists the unique batch and subject pairs (expect 9 rows). 
-- Hint: `DISTINCT` applies to the whole column list, not only the first column.
-- ================================================================================================================================
Use coaching_class_db;

SELECT DISTINCT student_name
FROM class_marks;

SELECT DISTINCT batch, subject
FROM class_marks;

-- ================================================================================================================================
-- Task-2 --
-- 2. Write a leaderboard query on `class_marks` returning student_name, subject and marks_out_of_100 sorted by marks_out_of_100 
-- in descending order, then by student_name in ascending order for ties. Add it to `coaching_sorting.sql` and check that the first 
-- row holds the highest mark in the table.
-- ================================================================================================================================
Select student_name, subject, marks_out_of_100
From class_marks
Order By marks_out_of_100 Desc, 
student_name Asc;

-- ================================================================================================================================
-- Task-3 --
-- 3. Write a query that shows the top 5 Maths papers by marks_out_of_100 using WHERE, ORDER BY and LIMIT 5, and add it to 
-- `coaching_sorting.sql`. The result must have exactly 5 rows with marks in descending order. Constraint: Do not use any aggregate 
-- function, because it is taught in the next session.
-- ================================================================================================================================
Select student_name, subject, marks_out_of_100
From class_marks
Where subject = 'Maths'
Order by marks_out_of_100 Desc Limit 5;

-- ================================================================================================================================
-- Task-4 --
-- 4. Finish `coaching_sorting.sql` with a query returning page 2 of the full leaderboard (rows 6 to 10) using `LIMIT 5 OFFSET 5`, 
-- plus the 3 lowest attendance_pct papers using ORDER BY and LIMIT 3. Run the complete file and check page 2 against the first 
-- leaderboard query by eye.
-- ================================================================================================================================
SELECT student_name, subject, marks_out_of_100
FROM class_marks
ORDER BY marks_out_of_100 DESC, student_name ASC
LIMIT 5 OFFSET 5;