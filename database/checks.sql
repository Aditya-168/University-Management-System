-- Expected results after loading the sample data into a fresh database.
USE university;
SELECT 'student count' AS test, COUNT(*)=3 AS passed FROM student
UNION ALL SELECT 'exam records',COUNT(*)=3 FROM marks
UNION ALL SELECT 'correct semester join',COUNT(*)=3 FROM subject s JOIN marks m ON s.rollno=m.rollno AND s.semester=m.semester
UNION ALL SELECT 'total fee',COALESCE(SUM(amount),0)=50000 FROM feecollege
UNION ALL SELECT 'left join includes unpaid students',COUNT(*)=3 FROM student_fee_summary
UNION ALL SELECT 'unpaid students',COUNT(*)=2 FROM student_fee_summary WHERE total_paid=0
UNION ALL SELECT 'first semester average',COUNT(*)=1 FROM student_semester_results WHERE rollno='DEMO001' AND semester='1st Semester' AND average_mark=87;
