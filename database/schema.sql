-- MySQL 8.0+; create a fresh local demo database.
-- No real student records or credentials are included.
CREATE DATABASE IF NOT EXISTS university CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE university;

CREATE TABLE IF NOT EXISTS login (
  username VARCHAR(80) PRIMARY KEY,
  password CHAR(64) NOT NULL
);
CREATE TABLE IF NOT EXISTS student (name VARCHAR(100) NOT NULL, fname VARCHAR(100), rollno VARCHAR(20) PRIMARY KEY, dob VARCHAR(40), address VARCHAR(255), phone VARCHAR(30), email VARCHAR(150), class_x VARCHAR(20), class_xii VARCHAR(20), aadhar VARCHAR(30), course VARCHAR(60), branch VARCHAR(80));
CREATE TABLE IF NOT EXISTS teacher (name VARCHAR(100) NOT NULL, fname VARCHAR(100), empId VARCHAR(20) PRIMARY KEY, dob VARCHAR(40), address VARCHAR(255), phone VARCHAR(30), email VARCHAR(150), class_x VARCHAR(20), class_xii VARCHAR(20), aadhar VARCHAR(30), education VARCHAR(60), department VARCHAR(80));
CREATE TABLE IF NOT EXISTS studentleave (
  rollno VARCHAR(20) NOT NULL, leave_date VARCHAR(40) NOT NULL, duration VARCHAR(20) NOT NULL,
  PRIMARY KEY (rollno, leave_date), FOREIGN KEY (rollno) REFERENCES student(rollno)
);
CREATE TABLE IF NOT EXISTS teacherleave (
  empId VARCHAR(20) NOT NULL, leave_date VARCHAR(40) NOT NULL, duration VARCHAR(20) NOT NULL,
  PRIMARY KEY (empId, leave_date), FOREIGN KEY (empId) REFERENCES teacher(empId)
);
CREATE TABLE IF NOT EXISTS subject (
  rollno VARCHAR(20) NOT NULL, semester VARCHAR(30) NOT NULL,
  subj1 VARCHAR(100) NOT NULL, subj2 VARCHAR(100) NOT NULL, subj3 VARCHAR(100) NOT NULL,
  subj4 VARCHAR(100) NOT NULL, subj5 VARCHAR(100) NOT NULL,
  PRIMARY KEY (rollno, semester), FOREIGN KEY (rollno) REFERENCES student(rollno)
);
CREATE TABLE IF NOT EXISTS marks (
  rollno VARCHAR(20) NOT NULL, semester VARCHAR(30) NOT NULL,
  mrk1 DECIMAL(5,2) NOT NULL CHECK (mrk1 BETWEEN 0 AND 100),
  mrk2 DECIMAL(5,2) NOT NULL CHECK (mrk2 BETWEEN 0 AND 100),
  mrk3 DECIMAL(5,2) NOT NULL CHECK (mrk3 BETWEEN 0 AND 100),
  mrk4 DECIMAL(5,2) NOT NULL CHECK (mrk4 BETWEEN 0 AND 100),
  mrk5 DECIMAL(5,2) NOT NULL CHECK (mrk5 BETWEEN 0 AND 100),
  PRIMARY KEY (rollno, semester),
  FOREIGN KEY (rollno, semester) REFERENCES subject(rollno, semester)
);
CREATE TABLE IF NOT EXISTS fee (
  course VARCHAR(60) PRIMARY KEY,
  semester1 DECIMAL(12,2) NOT NULL CHECK (semester1 >= 0),
  semester2 DECIMAL(12,2) NOT NULL CHECK (semester2 >= 0),
  semester3 DECIMAL(12,2) NOT NULL CHECK (semester3 >= 0),
  semester4 DECIMAL(12,2) NOT NULL CHECK (semester4 >= 0),
  semester5 DECIMAL(12,2) NOT NULL CHECK (semester5 >= 0),
  semester6 DECIMAL(12,2) NOT NULL CHECK (semester6 >= 0),
  semester7 DECIMAL(12,2) NOT NULL CHECK (semester7 >= 0),
  semester8 DECIMAL(12,2) NOT NULL CHECK (semester8 >= 0)
);
CREATE TABLE IF NOT EXISTS feecollege (
  rollno VARCHAR(20) NOT NULL, course VARCHAR(60) NOT NULL, branch VARCHAR(80) NOT NULL,
  semester VARCHAR(30) NOT NULL, amount DECIMAL(12,2) NOT NULL CHECK (amount >= 0),
  PRIMARY KEY (rollno, semester), FOREIGN KEY (rollno) REFERENCES student(rollno),
  FOREIGN KEY (course) REFERENCES fee(course)
);

CREATE OR REPLACE VIEW student_semester_results AS
SELECT s.rollno, s.name, s.course, s.branch, m.semester,
       (m.mrk1+m.mrk2+m.mrk3+m.mrk4+m.mrk5)/5 AS average_mark
FROM student s JOIN marks m ON s.rollno=m.rollno;
CREATE OR REPLACE VIEW student_fee_summary AS
SELECT s.rollno, s.name, COUNT(f.semester) AS payments, COALESCE(SUM(f.amount),0) AS total_paid
FROM student s LEFT JOIN feecollege f ON s.rollno=f.rollno
GROUP BY s.rollno,s.name;

-- Create a local demo login yourself; replace the placeholder before running:
-- INSERT INTO login VALUES ('demo', SHA2('YOUR_LOCAL_DEMO_PASSWORD',256));
