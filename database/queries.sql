-- Read-only analytics demonstrations. Run after schema.sql and demo_data.sql.
USE university;
-- 1. Filtering and sorting
SELECT rollno,name,branch FROM student WHERE course='B.Tech' ORDER BY name;
-- 2. Inner join across two related tables, including both exam keys
SELECT s.rollno,s.semester,s.subj1,m.mrk1 FROM subject s
JOIN marks m ON s.rollno=m.rollno AND s.semester=m.semester;
-- 3. Grouping, aggregation and HAVING
SELECT branch,COUNT(*) AS students FROM student GROUP BY branch HAVING COUNT(*) >= 1;
-- 4. Subquery
SELECT rollno,name FROM student WHERE rollno IN (SELECT rollno FROM studentleave);
-- 5. Views and ranking by average
SELECT *, DENSE_RANK() OVER (PARTITION BY semester ORDER BY average_mark DESC) AS semester_rank
FROM student_semester_results;
-- 6. Left join via a view, includes students without payments
SELECT * FROM student_fee_summary ORDER BY total_paid DESC;
-- 7. Transactional CRUD demonstration; rollback preserves sample data
START TRANSACTION;
INSERT INTO student (name,rollno,course,branch) VALUES ('Temporary Demo','TEMP001','BCA','IT');
SELECT * FROM student WHERE rollno='TEMP001';
UPDATE student SET branch='Computer Science' WHERE rollno='TEMP001';
DELETE FROM student WHERE rollno='TEMP001';
ROLLBACK;
