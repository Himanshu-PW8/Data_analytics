-- ================================================================================================================================
-- Task-1 --
-- 1.Create a database `coaching_class_db` and a table `class_marks` (mark_id INT primary key, student_name, batch, subject, 
-- marks_out_of_100 INT, attendance_pct INT, exam_date DATE) in `coaching_setup.sql`. Insert 30 rows for 10 fictional students, 
-- each with Maths, Science and English papers, 3 or 4 students per batch (Morning, Evening, Weekend), marks from 28 to 98, 
-- attendance from 55 to 98, exam_date between 2026-08-01 and 2026-10-31, at least 3 names starting with A and at least 3 students  
-- averaging above 70. Hint: Use one multi-row INSERT.
-- ================================================================================================================================
Create Database coaching_class_db;
Use coaching_class_db;

CREATE TABLE class_marks (
    mark_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    batch VARCHAR(20),
    subject VARCHAR(30),
    marks_out_of_100 INT,
    attendance_pct INT,
    exam_date DATE
);

INSERT INTO class_marks
(mark_id, student_name, batch, subject,
 marks_out_of_100, attendance_pct, exam_date)
VALUES
(1, 'Aarav', 'Morning', 'Maths', 85, 95, '2026-08-10'),
(2, 'Aarav', 'Morning', 'Science', 78, 90, '2026-09-05'),
(3, 'Aarav', 'Morning', 'English', 88, 92, '2026-09-20'),
(4, 'Aditi', 'Morning', 'Maths', 92, 98, '2026-09-10'),
(5, 'Aditi', 'Morning', 'Science', 81, 95, '2026-09-15'),
(6, 'Aditi', 'Morning', 'English', 75, 88, '2026-10-01'),
(7, 'Anaya', 'Morning', 'Maths', 68, 85, '2026-09-12'),
(8, 'Anaya', 'Morning', 'Science', 72, 80, '2026-09-22'),
(9, 'Anaya', 'Morning', 'English', 80, 90, '2026-08-25'),
(10, 'Rishabh', 'Morning', 'Maths', 55, 65, '2026-09-08'),
(11, 'Rishabh', 'Morning', 'Science', 63, 70, '2026-09-18'),
(12, 'Rishabh', 'Morning', 'English', 70, 75, '2026-10-10'),
(13, 'Ishaan', 'Evening', 'Maths', 98, 98, '2026-08-02'),
(14, 'Ishaan', 'Evening', 'Science', 90, 95, '2026-09-03'),
(15, 'Ishaan', 'Evening', 'English', 86, 92, '2026-09-28'),
(16, 'Kavya', 'Evening', 'Maths', 74, 80, '2026-09-06'),
(17, 'Kavya', 'Evening', 'Science', 59, 60, '2026-09-11'),
(18, 'Kavya', 'Evening', 'English', 82, 85, '2026-10-20'),
(19, 'Arjun', 'Evening', 'Maths', 66, 75, '2026-09-09'),
(20, 'Arjun', 'Evening', 'Science', 77, 82, '2026-09-25'),
(21, 'Arjun', 'Evening', 'English', 73, 78, '2026-10-05'),
(22, 'Suresh', 'Weekend', 'Maths', 28, 55, '2026-08-15'),
(23, 'Suresh', 'Weekend', 'Science', 61, 65, '2026-09-14'),
(24, 'Suresh', 'Weekend', 'English', 65, 68, '2026-09-29'),
(25, 'Meera', 'Weekend', 'Maths', 79, 88, '2026-09-01'),
(26, 'Meera', 'Weekend', 'Science', 84, 92, '2026-10-15'),
(27, 'Meera', 'Weekend', 'English', 71, 85, '2026-09-30'),
(28, 'Dev', 'Weekend', 'Maths', 58, 60, '2026-09-17'),
(29, 'Dev', 'Weekend', 'Science', 62, 70, '2026-10-12'),
(30, 'Dev', 'Weekend', 'English', 68, 75, '2026-08-30');

SELECT * FROM class_marks;

-- ================================================================================================================================
-- Task-2 --
-- 2.Write a name-search query in `coaching_patterns.sql` that returns student_name, subject and marks_out_of_100 for students 
-- whose name starts with 'A' or contains 'sh' anywhere, using LIKE with `%`. Then add a second query using `_` to match names with 
-- exactly five letters. Each query must return at least one row.
-- ================================================================================================================================
Select student_name,
	   Subject,
       marks_out_of_100
From class_marks
Where student_name Like 'A%' Or student_name Like 'sh%';

SELECT student_name, subject, marks_out_of_100
FROM class_marks
WHERE student_name LIKE '_____';
	
-- ================================================================================================================================
-- Task-3 --
-- 3.Write a query returning mark_id, student_name and marks_out_of_100 for papers with marks between 60 and 80 inclusive and 
-- exam_date between '2026-09-01' and '2026-09-30', using BETWEEN twice. Add it to `coaching_patterns.sql` and add a comment with 
-- the row count.
-- ================================================================================================================================
Select mark_id, student_name, marks_out_of_100 From class_marks
Where marks_out_of_100 Between 60 And 80
And exam_date Between '2026-09-01' And '2026-09-30';
-- Row count: 12

-- ================================================================================================================================
-- Task-4 --
-- 4.Finish `coaching_patterns.sql` with a scholarship shortlist query that returns papers where subject IN ('Maths', 'Science'), 
-- batch IN ('Morning', 'Weekend') and marks_out_of_100 is at least 75. Run the whole file and make sure every query returns rows. 
-- Constraint: Do not use OR to match the multiple values.
-- ================================================================================================================================
SELECT * FROM class_marks
WHERE subject IN ('Maths', 'Science')
AND batch IN ('Morning', 'Weekend')
AND marks_out_of_100 >= 75;