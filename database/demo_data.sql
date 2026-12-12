-- Fictional records only. Run once against a fresh database.
USE university;
INSERT INTO student VALUES
('Sample Student A','Sample Parent A','DEMO001','2004-01-01','Demo address','0000000000','student1@example.invalid','90','92',NULL,'B.Tech','Computer Science'),
('Sample Student B','Sample Parent B','DEMO002','2004-02-01','Demo address','0000000000','student2@example.invalid','85','88',NULL,'B.Tech','IT'),
('Sample Student C','Sample Parent C','DEMO003','2004-03-01','Demo address','0000000000','student3@example.invalid','80','82',NULL,'BCA','Computer Science');
INSERT INTO teacher VALUES ('Sample Faculty','Sample Parent','FAC001','1990-01-01','Demo address','0000000000','faculty@example.invalid','90','90',NULL,'MSC','Computer Science');
INSERT INTO studentleave VALUES ('DEMO001','2025-01-10','Full Day');
INSERT INTO teacherleave VALUES ('FAC001','2025-01-10','Half Day');
INSERT INTO fee VALUES
('B.Tech',50000,50000,50000,50000,50000,50000,50000,50000),
('BBA',25000,25000,25000,25000,25000,25000,25000,25000),
('BCA',25000,25000,25000,25000,25000,25000,25000,25000),
('BSC',25000,25000,25000,25000,25000,25000,25000,25000),
('MSC',25000,25000,25000,25000,25000,25000,25000,25000),
('MBA',25000,25000,25000,25000,25000,25000,25000,25000),
('MCA',25000,25000,25000,25000,25000,25000,25000,25000),
('MCom',25000,25000,25000,25000,25000,25000,25000,25000),
('MA',25000,25000,25000,25000,25000,25000,25000,25000),
('BA',25000,25000,25000,25000,25000,25000,25000,25000);
START TRANSACTION;
INSERT INTO subject VALUES ('DEMO001','1st Semester','Databases','Java','Math','Networks','English'),('DEMO001','2st Semester','Algorithms','OS','Statistics','Web','English'),('DEMO002','1st Semester','Databases','Java','Math','Networks','English');
INSERT INTO marks VALUES ('DEMO001','1st Semester',90,85,80,88,92),('DEMO001','2st Semester',95,87,89,90,93),('DEMO002','1st Semester',75,81,83,85,79);
COMMIT;
INSERT INTO feecollege VALUES ('DEMO001','B.Tech','Computer Science','semester1',50000);
