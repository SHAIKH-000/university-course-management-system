DROP DATABASE IF EXISTS UNIVERSITY_DB ;
CREATE DATABASE UNIVERSITY_DB ;
USE UNIVERSITY_DB ;


# ============================================================
# CREATING DEPARTMENTS TABLE FIRST
# Courses and Instructors are linked to this table through foreign keys
# ============================================================

CREATE TABLE DEPARTMENTS (
    DEPARTMENTID INT PRIMARY KEY ,
    DEPARTMENTNAME VARCHAR(50)
) ;

INSERT INTO DEPARTMENTS (DEPARTMENTID, DEPARTMENTNAME) VALUES
(1, 'Engineering'),
(2, 'Product'),
(3, 'Computer Science'),
(4, 'Mathematics'),
(5, 'Finance'),
(6, 'Marketing'),
(7, 'Support'),
(8, 'Legal'),
(9, 'Operations'),
(10, 'Design') ;

SELECT * FROM DEPARTMENTS ;


# ============================================================
# CREATING STUDENTS TABLE
# ============================================================

CREATE TABLE STUDENTS (
    STUDENTID INT PRIMARY KEY ,
    FIRSTNAME VARCHAR(20) ,
    LASTNAME VARCHAR(20) ,
    EMAIL VARCHAR(50) ,
    BIRTHDATE DATE ,
    ENROLLMENTDATE DATE
) ;

INSERT INTO STUDENTS (STUDENTID, FIRSTNAME, LASTNAME, EMAIL, BIRTHDATE, ENROLLMENTDATE) VALUES
(1, 'Aarav', 'Patel', 'aarav.patel@example.edu', '2004-03-14', '2022-08-15'),
(2, 'Diya', 'Shah', 'diya.shah@example.edu', '2004-07-22', '2022-08-15'),
(3, 'Rohan', 'Mehta', 'rohan.mehta@example.edu', '2003-11-05', '2022-08-15'),
(4, 'Ananya', 'Desai', 'ananya.desai@example.edu', '2005-01-19', '2023-08-14'),
(5, 'Vikram', 'Nair', 'vikram.nair@example.edu', '2004-09-30', '2023-08-14'),
(6, 'Meera', 'Iyer', 'meera.iyer@example.edu', '2005-04-12', '2023-08-14'),
(7, 'Kabir', 'Verma', 'kabir.verma@example.edu', '2005-12-03', '2024-08-19'),
(8, 'Sneha', 'Kulkarni', 'sneha.kulkarni@example.edu', '2006-02-27', '2024-08-19'),
(9, 'Arjun', 'Joshi', 'arjun.joshi@example.edu', '2005-06-18', '2024-08-19'),
(10, 'Neha', 'Rao', 'neha.rao@example.edu', '2006-08-09', '2025-08-18'),
(11, 'Dev', 'Thakkar', 'dev@mail.com', '2005-05-06', '2023-08-01'),
(12, 'Riya', 'Kapoor', 'riya@mail.com', '2004-07-19', '2024-01-10') ;

SELECT * FROM STUDENTS ;


# ============================================================
# CREATING COURSES TABLE (with FOREIGN KEY)
# ============================================================

CREATE TABLE COURSES (
    COURSEID INT PRIMARY KEY ,
    COURSENAME VARCHAR(30) ,
    DEPARTMENTID INT ,
    CREDITS INT ,
    CONSTRAINT FK_COURSES_DEPT FOREIGN KEY (DEPARTMENTID) REFERENCES DEPARTMENTS(DEPARTMENTID)
) ;

INSERT INTO COURSES (COURSEID, COURSENAME, DEPARTMENTID, CREDITS) VALUES
(1, 'Introduction to SQL', 3, 4),
(2, 'Data Structures', 3, 4),
(3, 'Python Programming', 3, 3),
(4, 'Operating Systems', 3, 3),
(5, 'Calculus I', 4, 4),
(6, 'Linear Algebra', 4, 3),
(7, 'Statistics', 4, 3),
(8, 'Discrete Mathematics', 4, 4),
(9, 'Probability Theory', 4, 3),
(10, 'Number Theory', 4, 2) ;

SELECT * FROM COURSES ;


# ============================================================
# CREATING INSTRUCTORS TABLE (with FOREIGN KEY)
# Salary column added because Query 8 asks for the maximum instructor salary
# ============================================================

CREATE TABLE INSTRUCTORS (
    INSTRUCTORID INT PRIMARY KEY ,
    FIRSTNAME VARCHAR(50) ,
    LASTNAME VARCHAR(50) ,
    EMAIL VARCHAR(50) ,
    DEPARTMENTID INT ,
    SALARY DECIMAL(10,2) ,
    CONSTRAINT FK_INSTRUCTORS_DEPT FOREIGN KEY (DEPARTMENTID) REFERENCES DEPARTMENTS(DEPARTMENTID)
) ;

INSERT INTO INSTRUCTORS (INSTRUCTORID, FIRSTNAME, LASTNAME, EMAIL, DEPARTMENTID, SALARY) VALUES
(1, 'Aarav', 'Patel', 'aarav.patel@example.edu', 3, 95000.00),
(2, 'Priya', 'Sharma', 'priya.sharma@example.edu', 4, 88000.00),
(3, 'Rohan', 'Mehta', 'rohan.mehta@example.edu', 3, 76000.00),
(4, 'Ananya', 'Desai', 'ananya.desai@example.edu', 4, 71000.00),
(5, 'Vikram', 'Nair', 'vikram.nair@example.edu', 3, 92000.00),
(6, 'Meera', 'Iyer', 'meera.iyer@example.edu', 4, 79000.00),
(7, 'Kabir', 'Verma', 'kabir.verma@example.edu', 3, 68000.00),
(8, 'Sneha', 'Kulkarni', 'sneha.kulkarni@example.edu', 4, 84000.00),
(9, 'Arjun', 'Joshi', 'arjun.joshi@example.edu', 3, 87000.00),
(10, 'Neha', 'Rao', 'neha.rao@example.edu', 4, 81000.00) ;

SELECT * FROM INSTRUCTORS ;


# ============================================================
# CREATING ENROLLMENTS TABLE (with FOREIGN KEYS)
# ============================================================

CREATE TABLE ENROLLMENTS (
    ENROLLMENTID INT PRIMARY KEY ,
    STUDENTID INT ,
    COURSEID INT ,
    ENROLLMENTDATE DATE ,
    CONSTRAINT FK_ENROLL_STUDENT FOREIGN KEY (STUDENTID) REFERENCES STUDENTS(STUDENTID) ,
    CONSTRAINT FK_ENROLL_COURSE FOREIGN KEY (COURSEID) REFERENCES COURSES(COURSEID)
) ;

INSERT INTO ENROLLMENTS (ENROLLMENTID, STUDENTID, COURSEID, ENROLLMENTDATE) VALUES
(1, 1, 1, '2021-07-05'), (2, 2, 1, '2021-07-06'), (3, 3, 1, '2022-07-05'),
(4, 4, 1, '2022-08-12'), (5, 5, 1, '2023-07-04'), (6, 6, 1, '2023-07-18'),
(7, 7, 1, '2024-07-03'), (8, 8, 1, '2024-07-22'), (9, 9, 1, '2025-07-03'),
(10, 10, 1, '2025-07-12'), (11, 11, 1, '2023-08-02'),
(12, 1, 2, '2021-07-07'), (13, 2, 2, '2021-07-08'), (14, 3, 2, '2022-07-06'),
(15, 4, 2, '2022-08-13'), (16, 5, 2, '2023-07-05'), (17, 6, 2, '2023-07-19'),
(18, 7, 2, '2024-07-04'),
(19, 8, 3, '2024-07-23'), (20, 9, 3, '2025-07-04'), (21, 10, 3, '2025-07-13'),
(22, 1, 4, '2021-07-09'), (23, 2, 4, '2021-07-10'),
(24, 3, 5, '2022-07-07'), (25, 4, 5, '2022-08-14'), (26, 5, 5, '2023-07-06'),
(27, 6, 6, '2023-07-20'), (28, 7, 6, '2024-07-05'),
(29, 8, 7, '2024-07-24'),
(30, 9, 8, '2025-07-05'), (31, 10, 8, '2025-07-14'),
(32, 1, 9, '2021-07-11'),
(33, 2, 10, '2021-07-12') ;

SELECT * FROM ENROLLMENTS ;


# ============================================================
# PERFORMING QUERIES
# ============================================================

# 1. PERFORMING CRUD OPERATIONS ON ALL TABLES

# ---- CRUD IN STUDENTS ----
INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES (101, 'Test', 'Student', 'test@mail.com', '2004-01-01', '2024-01-01');
SELECT * FROM Students;
UPDATE Students SET FirstName = 'Updated' WHERE StudentID = 101;
DELETE FROM Students WHERE StudentID = 101;

# ---- CRUD IN COURSES ----
INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits)
VALUES (11, 'Test Course', 3, 3);
SELECT * FROM Courses;
UPDATE Courses SET CourseName = 'Updated Course' WHERE CourseID = 11;
DELETE FROM Courses WHERE CourseID = 11;

# ---- CRUD IN INSTRUCTORS ----
INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary)
VALUES (11, 'Test', 'Instructor', 'testinst@mail.com', 3, 50000.00);
SELECT * FROM Instructors;
UPDATE Instructors SET FirstName = 'Updated' WHERE InstructorID = 11;
DELETE FROM Instructors WHERE InstructorID = 11;

# ---- CRUD IN ENROLLMENTS ----
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES (101, 1, 1, '2024-01-01');
SELECT * FROM Enrollments;
UPDATE Enrollments SET EnrollmentDate = '2024-02-01' WHERE EnrollmentID = 101;
DELETE FROM Enrollments WHERE EnrollmentID = 101;

# ---- CRUD IN DEPARTMENTS ----
INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES (11, 'Test Dept');
SELECT * FROM Departments;
UPDATE Departments SET DepartmentName = 'Updated Dept' WHERE DepartmentID = 11;
DELETE FROM Departments WHERE DepartmentID = 11;


# 2. RETRIEVING STUDENTS WHO ENROLLED AFTER 2022
# Uses Students.EnrollmentDate

SELECT * FROM STUDENTS
WHERE ENROLLMENTDATE > '2022-12-31' ;


# 3. COURSES OFFERED BY MATHEMATICS DEPARTMENT WITH LIMIT 5
# ORDER BY added to make the result deterministic

SELECT * FROM COURSES
WHERE DEPARTMENTID = (SELECT DEPARTMENTID FROM DEPARTMENTS WHERE DEPARTMENTNAME = 'Mathematics')
ORDER BY COURSEID
LIMIT 5 ;


# 4. NUMBER OF STUDENTS ENROLLED IN EACH COURSE, ONLY COURSES WITH MORE THAN 5 STUDENTS

SELECT COURSEID, COUNT(DISTINCT STUDENTID) AS TotalStudents
FROM ENROLLMENTS
GROUP BY COURSEID
HAVING COUNT(DISTINCT STUDENTID) > 5 ;


# 5. STUDENTS ENROLLED IN BOTH 'INTRODUCTION TO SQL' AND 'DATA STRUCTURES'
# Matches by CourseName instead of hardcoding CourseID

SELECT * FROM Students
WHERE StudentID IN (
    SELECT e.StudentID
    FROM Enrollments e
    JOIN Courses c ON e.CourseID = c.CourseID
    WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
    GROUP BY e.StudentID
    HAVING COUNT(DISTINCT c.CourseName) = 2
) ;


# 6. STUDENTS ENROLLED IN EITHER 'INTRODUCTION TO SQL' OR 'DATA STRUCTURES'

SELECT * FROM Students
WHERE StudentID IN (
    SELECT e.StudentID
    FROM Enrollments e
    JOIN Courses c ON e.CourseID = c.CourseID
    WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
) ;


# 7. CALCULATING THE AVERAGE CREDITS OF ALL COURSES

SELECT AVG(CREDITS) AS AverageCredits FROM COURSES ;


# 8. MAXIMUM SALARY OF INSTRUCTORS IN COMPUTER SCIENCE DEPARTMENT
# Matches by DepartmentName instead of hardcoding DepartmentID

SELECT MAX(i.SALARY) AS MaxSalary
FROM INSTRUCTORS i
JOIN DEPARTMENTS d ON i.DEPARTMENTID = d.DEPARTMENTID
WHERE d.DEPARTMENTNAME = 'Computer Science' ;


# 9. COUNTING THE NUMBER OF STUDENTS ENROLLED IN EACH DEPARTMENT
# FIX: changed COUNT(STUDENTID) to COUNT(DISTINCT STUDENTID)
# (a student enrolled in multiple courses of the same department would be counted twice)

SELECT d.DEPARTMENTID, d.DEPARTMENTNAME,
       COUNT(DISTINCT e.STUDENTID) AS TotalStudents
FROM ENROLLMENTS e
JOIN COURSES c     ON e.COURSEID = c.COURSEID
JOIN DEPARTMENTS d ON c.DEPARTMENTID = d.DEPARTMENTID
GROUP BY d.DEPARTMENTID, d.DEPARTMENTNAME ;


# 10. INNER JOIN : STUDENTS AND THEIR CORRESPONDING COURSES

SELECT s.FIRSTNAME, s.LASTNAME, c.COURSENAME
FROM STUDENTS s
INNER JOIN ENROLLMENTS e ON s.STUDENTID = e.STUDENTID
INNER JOIN COURSES c     ON e.COURSEID = c.COURSEID ;


# 11. LEFT JOIN : ALL STUDENTS AND THEIR CORRESPONDING COURSES, IF ANY

SELECT s.FIRSTNAME, s.LASTNAME, c.COURSENAME
FROM STUDENTS s
LEFT JOIN ENROLLMENTS e ON s.STUDENTID = e.STUDENTID
LEFT JOIN COURSES c     ON e.COURSEID = c.COURSEID ;


# 12. SUBQUERY : STUDENTS ENROLLED IN COURSES THAT HAVE MORE THAN 10 STUDENTS

SELECT * FROM Students
WHERE StudentID IN (
    SELECT StudentID FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(DISTINCT StudentID) > 10
    )
) ;


# 13. EXTRACTING THE YEAR FROM THE ENROLLMENTDATE OF STUDENTS

SELECT FirstName, LastName, YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students ;


# 14. CONCATENATING THE INSTRUCTOR'S FIRST AND LAST NAME

SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors ;


# 15. CALCULATING THE RUNNING TOTAL OF STUDENTS ENROLLED IN COURSES
# MySQL 8+ required (window functions)

SELECT CourseID,
       COUNT(StudentID) AS TotalStudents,
       SUM(COUNT(StudentID)) OVER (ORDER BY CourseID) AS RunningTotal
FROM Enrollments
GROUP BY CourseID ;


# 16. LABELLING STUDENTS AS 'SENIOR' OR 'JUNIOR' BASED ON THEIR YEAR OF ENROLLMENT

SELECT FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students ;
