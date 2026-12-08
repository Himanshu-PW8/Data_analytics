-- ================================================================================================================================
-- Task1:
-- Write a query in `coaching_groupby.sql` that groups `class_marks` by batch and returns batch, papers (COUNT), avg_marks (rounded 
-- to 1 decimal) and best_mark (MAX), sorted by avg_marks from highest to lowest. The result must have exactly 3 rows. Hint: Every 
-- non-aggregated column in SELECT must appear in GROUP BY.
-- ================================================================================================================================
Select 
	batch,
    Count(*) As Papers,
    round(avg(marks_out_of_100),1) As Avg_Marks,
    Max(marks_out_of_100) As best_mark
From class_marks
Group by batch
Order by avg_marks Desc;

-- ================================================================================================================================
-- Task2:
-- Write a query that groups by subject and batch and keeps only the groups with avg_marks of at least 60 and at least 3 papers, 
-- using HAVING. Add it to `coaching_groupby.sql` and add a comment with the number of groups that HAVING removed compared with 
-- the unfiltered version.
-- ================================================================================================================================
Select 
	subject,
    batch,
    Count(*) As papers,
    Round(Avg(marks_out_of_100),2)
From class_marks
Group by Subject, batch
Having Avg(marks_out_of_100) >= 60 and Count(*) >= 3
Order By Subject and Batch;

-- ================================================================================================================================
-- Task3:
-- Write a query on papers taken on or after '2026-09-01' that groups by batch and keeps batches with avg_attendance above 70. 
-- Use WHERE for the date and HAVING for the average in the same query. Add it to `coaching_groupby.sql`. Constraint: Do not put 
-- an aggregate function inside WHERE.
-- ================================================================================================================================
Select * from class_marks;
Select batch,
	   round(Avg(attendance_pct),2) As avg_attendance
From class_marks
Where exam_date >= '2026-09-01'
Group by batch
Having Avg(attendance_pct) > 70
Order By avg_attendance;

-- ================================================================================================================================
-- Task4:
-- Finish `coaching_groupby.sql` with a toppers query that groups by student_name and returns papers, avg_marks and best_mark 
-- for students whose avg_marks is at least 70, sorted by avg_marks descending with LIMIT 5. Run the whole file and confirm at 
-- least 3 students appear.
-- ================================================================================================================================
Select 
	Student_name,
    Count(*) As papers,
    Round(Avg(marks_out_of_100),2) As avg_marks,
    Max(marks_out_of_100) as best_mark
From class_marks
Group by student_name
Having Avg(marks_out_of_100) >= 70
ORDER BY avg_marks DESC, student_name ASC
Limit 5;