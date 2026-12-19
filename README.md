# 🎓 University Course Management System

![MySQL](https://img.shields.io/badge/Database-MySQL-4479A1?logo=mysql&logoColor=white)
![Tool](https://img.shields.io/badge/Tool-MySQL%20Workbench-00758F)
![Tables](https://img.shields.io/badge/Tables-5-success)
![Queries](https://img.shields.io/badge/Queries-16-blueviolet)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

> A complete SQL database project that designs a **University Course Management System** from scratch and answers 16 real-world questions on it, using CRUD, joins, subqueries, aggregations, string and date functions, window functions and CASE expressions.

---

## 📌 Project Overview

This project builds a working database for a university. It keeps track of **students, courses, instructors, enrollments and departments**, and then queries that data to answer practical questions such as *"Who is enrolled in both Introduction to SQL and Data Structures?"* or *"What is the running total of students across courses?"*

Everything is written in a single, ready-to-run script: **`FINAL_PROJECT.sql`**.

---

## 🗂️ Database Design

**Database name:** `UNIVERSITY_DB`

| # | Table | Columns | Sample Rows |
|---|-------|---------|:-----------:|
| 1 | **Students** | StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate | 12 |
| 2 | **Courses** | CourseID, CourseName, DepartmentID, Credits | 10 |
| 3 | **Instructors** | InstructorID, FirstName, LastName, Email, DepartmentID, Salary | 10 |
| 4 | **Enrollments** | EnrollmentID, StudentID, CourseID, EnrollmentDate | 33 |
| 5 | **Departments** | DepartmentID, DepartmentName | 10 |

> 💡 A `Salary` column was added to **Instructors** because Query 8 asks for the maximum instructor salary.

### 🔗 How the tables connect

```mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSES : "has"
    DEPARTMENTS ||--o{ INSTRUCTORS : "employs"
    STUDENTS ||--o{ ENROLLMENTS : "makes"
    COURSES ||--o{ ENROLLMENTS : "receives"

    DEPARTMENTS {
        int DepartmentID PK
        varchar DepartmentName
    }
    STUDENTS {
        int StudentID PK
        varchar FirstName
        varchar LastName
        varchar Email
        date BirthDate
        date EnrollmentDate
    }
    COURSES {
        int CourseID PK
        varchar CourseName
        int DepartmentID
        int Credits
    }
    INSTRUCTORS {
        int InstructorID PK
        varchar FirstName
        varchar LastName
        varchar Email
        int DepartmentID
        decimal Salary
    }
    ENROLLMENTS {
        int EnrollmentID PK
        int StudentID
        int CourseID
        date EnrollmentDate
    }
```

`Enrollments` is the **bridge table**: one student can join many courses, and one course can have many students.

---

## 🧠 SQL Concepts Covered

| Concept | Used In |
|---------|---------|
| **CRUD** (INSERT, SELECT, UPDATE, DELETE) | Query 1 |
| **Filtering** (WHERE, comparison operators) | Queries 2, 3, 8 |
| **LIMIT** | Query 3 |
| **Aggregations** (COUNT, AVG, MAX) | Queries 4, 7, 8, 9 |
| **GROUP BY and HAVING** | Queries 4, 9, 12, 15 |
| **Subqueries** (IN, nested) | Queries 5, 6, 12 |
| **AND / OR logic** | Queries 5, 6 |
| **INNER JOIN and LEFT JOIN** | Queries 9, 10, 11 |
| **String function** (CONCAT) | Query 14 |
| **Date functions** (YEAR, CURDATE, DATE_SUB) | Queries 13, 16 |
| **Window function** (SUM ... OVER) | Query 15 |
| **CASE expression** | Query 16 |

---

## 📝 The 16 Queries

| # | Task | Expected Result |
|:-:|------|-----------------|
| 1 | Perform CRUD operations on all tables | Insert, read, update and delete on each of the 5 tables |
| 2 | Students who enrolled after 2022 | 9 rows |
| 3 | Mathematics courses, limited to 5 | 5 rows |
| 4 | Number of students per course, only courses with more than 5 students | 2 rows (Course 1: 11, Course 2: 7) |
| 5 | Students enrolled in **both** Introduction to SQL and Data Structures | 7 rows |
| 6 | Students enrolled in **either** of the two courses | 11 rows |
| 7 | Average credits of all courses | 3.3 |
| 8 | Maximum salary of Computer Science instructors | 95000.00 |
| 9 | Number of enrollments in each department | Dept 3: 23, Dept 4: 10 |
| 10 | INNER JOIN: students and their courses | 33 rows |
| 11 | LEFT JOIN: all students and their courses, if any | 34 rows (one student has no course, shown as NULL) |
| 12 | Students in courses that have more than 10 students | 11 rows |
| 13 | Extract the year from EnrollmentDate | 12 rows |
| 14 | Concatenate instructor first and last name | 10 rows |
| 15 | Running total of students enrolled in courses | 10 rows, ending at 33 |
| 16 | Label students as Senior or Junior (enrolled more than 4 years ago = Senior) | 12 rows |

> ℹ️ Query 16 depends on today's date (`CURDATE()`), so its Senior/Junior split changes over time.

---

## 🚀 How to Run

1. Install **MySQL Server** and **MySQL Workbench** (version 8 or higher, as Query 15 uses a window function).
2. Open MySQL Workbench and connect to your local instance.
3. Open **`FINAL_PROJECT.sql`** (File → Open SQL Script).
4. Run the whole script with the **lightning icon** (do not select anything first).
5. Check the **Output** panel at the bottom: there should be no red errors.

The script starts with `DROP DATABASE IF EXISTS UNIVERSITY_DB;`, so it can be re-run any number of times from a clean start.

---

## 📁 Repository Structure

```
university-course-management-system/
├── FINAL_PROJECT.sql    # Tables, sample data and all 16 queries
└── README.md            # Project documentation
```

---

## 🛠️ Tech Stack

- **Database:** MySQL 8
- **Tool:** MySQL Workbench
- **Language:** SQL

---

## 💡 What I Learned

- Designing related tables and choosing the right data types (INT, VARCHAR, DATE, DECIMAL)
- Linking tables through shared ID columns and a bridge table
- Writing joins and subqueries to answer questions that span multiple tables
- Using GROUP BY with HAVING to filter grouped results
- Working with dates, strings, window functions and CASE logic
- Debugging real errors: wrong column names, missing database selection, and duplicate IDs

---

## 👤 Author

**SHAIKH AYAN**
🔗 [GitHub](https://github.com/SHAIKH-000)

---

⭐ If you found this project helpful, consider giving it a star!
