-- ================================================================================================================================
-- Task-1 --
-- 1. Write a single query in `coaching_aggregates.sql` on `class_marks` that returns total_papers (COUNT), total_marks (SUM), 
-- avg_marks (AVG rounded to 2 decimals with ROUND), lowest_mark (MIN) and highest_mark (MAX). The result must be one row with 5 
-- columns and total_papers must equal 30. 
-- ================================================================================================================================
Select 
	Count(*) As Total_papers,
    Sum(marks_out_of_100) As total_marks,
    Round(Avg(marks_out_of_100),2) As avg_marks,
    Min(marks_out_of_100) As lowest_marks,
    Max(marks_out_of_100) As highest_mark
FROM class_marks;

-- ================================================================================================================================
-- Task-2 --
-- 2. Write a query for the Evening batch only that returns the lowest, highest and average attendance_pct (average rounded to 1 decimal), 
-- and a second query that counts how many papers in the whole table scored below 35. Use WHERE with aggregate functions and add both to 
-- `coaching_aggregates.sql`. Hint: `COUNT(*)` counts rows after WHERE has filtered them.
-- ================================================================================================================================
Select 
	Min(attendance_pct) As lowest_attendance,
    Max(attendance_pct) As Highest_attendance,
    Round(Avg(attendance_pct),2) As Average_attendance_pct
From class_marks
Where batch = 'Evening';

Select
	Count(*) As Papers_below_35
From class_marks
Where marks_out_of_100 < 35;

-- ================================================================================================================================
-- Task-3 --
-- 3. Finish `coaching_aggregates.sql` with a query returning `distinction_pct`, the percentage of papers with marks of 75 or more, 
-- rounded to 2 decimals. Then copy the table into Excel and cross-check all your results with SUM, AVERAGE and COUNTIF. 
-- Hint: `ROUND(AVG(marks_out_of_100 >= 75) * 100, 2)` works because a true condition counts as 1.
-- ================================================================================================================================
SELECT
    ROUND(AVG(marks_out_of_100 >= 75) * 100, 2) AS distinction_pct
FROM class_marks;