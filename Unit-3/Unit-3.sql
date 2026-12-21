-- ============================================================================
-- Unit 3: SQL Programming
-- Practical 3: Student Result Management System Using SQL
-- Student Name: Harshal | Roll Number: RU-25-10559
-- Target DBMS : MySQL 8.0+
-- ============================================================================

-- ============================================================================
-- TASK 1 & TASK 3: Create Database & Tables (DDL) with PK, FK, UNIQUE, NOT NULL
-- ============================================================================
DROP DATABASE IF EXISTS result_management_db;
CREATE DATABASE result_management_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE result_management_db;

-- Table 1: STUDENT (Student_ID, Student_Name, Department, Semester)
CREATE TABLE STUDENT (
    Student_ID   INT          PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Department   VARCHAR(60)  NOT NULL,
    Semester     INT          NOT NULL,
    CONSTRAINT chk_student_semester CHECK (Semester BETWEEN 1 AND 8)
) ENGINE=InnoDB;

-- Table 2: SUBJECT (Subject_ID, Subject_Name, Credits)
CREATE TABLE SUBJECT (
    Subject_ID   INT          PRIMARY KEY,
    Subject_Name VARCHAR(100) NOT NULL UNIQUE,
    Credits      INT          NOT NULL,
    CONSTRAINT chk_subject_credits CHECK (Credits BETWEEN 1 AND 6)
) ENGINE=InnoDB;

-- Table 3: RESULT (Result_ID, Student_ID, Subject_ID, Marks, Grade)
CREATE TABLE RESULT (
    Result_ID  INT        PRIMARY KEY,
    Student_ID INT        NOT NULL,
    Subject_ID INT        NOT NULL,
    Marks      INT        NOT NULL,
    Grade      VARCHAR(2) NOT NULL,
    CONSTRAINT chk_result_marks CHECK (Marks BETWEEN 0 AND 100),
    -- UNIQUE constraint ensures a student has at most one result per subject
    CONSTRAINT uq_result_student_subject UNIQUE (Student_ID, Subject_ID),
    CONSTRAINT fk_result_student
        FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_result_subject
        FOREIGN KEY (Subject_ID) REFERENCES SUBJECT(Subject_ID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ============================================================================
-- TASK 2: Insert At Least 10 Student Records, Subjects, and Results (DML)
-- ============================================================================

-- Insert 11 students (1 temporary record 111 will be deleted in Task 5, leaving 10 valid students)
INSERT INTO STUDENT (Student_ID, Student_Name, Department, Semester) VALUES
(101, 'Harshal',         'Computer Science',       3),
(102, 'Ananya Verma',    'Computer Science',       3),
(103, 'Rohan Kulkarni',  'Computer Science',       3),
(104, 'Sneha Patel',     'Information Technology', 3),
(105, 'Aditya Mishra',   'Information Technology', 3),
(106, 'Priya Nair',      'Electronics',            3),
(107, 'Karan Mehta',     'Electronics',            3),
(108, 'Divya Deshmukh',  'Computer Science',       3),
(109, 'Vikram Joshi',    'Mechanical',             3),
(110, 'Meera Iyer',      'Information Technology', 3),
(111, 'Temp Withdraw',   'Mechanical',             3);

INSERT INTO SUBJECT (Subject_ID, Subject_Name, Credits) VALUES
(201, 'Database Management Systems', 4),
(202, 'Data Structures & Algorithms', 4),
(203, 'Operating Systems',           4),
(204, 'Computer Networks',           3),
(205, 'Discrete Mathematics',        3);

INSERT INTO RESULT (Result_ID, Student_ID, Subject_ID, Marks, Grade) VALUES
(1,  101, 201, 94, 'A+'),
(2,  101, 202, 89, 'A'),
(3,  101, 203, 91, 'A+'),
(4,  102, 201, 88, 'A'),
(5,  102, 202, 85, 'A'),
(6,  102, 203, 82, 'A'),
(7,  103, 201, 74, 'B+'),
(8,  103, 202, 68, 'B'),
(9,  103, 204, 71, 'B+'),
(10, 104, 201, 92, 'A+'),
(11, 104, 204, 86, 'A'),
(12, 105, 201, 63, 'B'),
(13, 105, 204, 58, 'C+'),
(14, 106, 203, 79, 'B+'),
(15, 106, 205, 84, 'A'),
(16, 107, 203, 52, 'C'),
(17, 107, 205, 61, 'B'),
(18, 108, 201, 96, 'A+'),
(19, 108, 202, 93, 'A+'),
(20, 109, 205, 48, 'D'),
(21, 110, 201, 77, 'B+'),
(22, 110, 204, 81, 'A'),
(23, 111, 205, 35, 'F');

-- ============================================================================
-- TASK 4: Retrieve Student Records Using SELECT Queries
-- ============================================================================

-- 4a. Display all students
SELECT * FROM STUDENT ORDER BY Student_ID;

-- 4b. Filter students by Department and Semester
SELECT Student_ID, Student_Name, Department
FROM STUDENT
WHERE Department IN ('Computer Science', 'Information Technology')
  AND Semester = 3;

-- 4c. Pattern matching with LIKE and DISTINCT departments
SELECT DISTINCT Department FROM STUDENT;
SELECT Student_ID, Student_Name FROM STUDENT WHERE Student_Name LIKE 'A%' OR Student_Name LIKE 'H%';

-- ============================================================================
-- TASK 5: Demonstrate UPDATE and DELETE Operations
-- ============================================================================

-- 5a. UPDATE: Student 103 (Rohan Kulkarni) marks improved after revaluation in Subject 202
UPDATE RESULT
SET Marks = 76, Grade = 'B+'
WHERE Student_ID = 103 AND Subject_ID = 202;

SELECT Result_ID, Student_ID, Subject_ID, Marks, Grade
FROM RESULT
WHERE Student_ID = 103;

-- 5b. DELETE: Remove withdrawn temporary student 111 (cascades to RESULT)
DELETE FROM STUDENT
WHERE Student_ID = 111;

-- Confirm 10 valid students remain
SELECT COUNT(*) AS Remaining_Students FROM STUDENT;

-- ============================================================================
-- TASK 6: Aggregate Functions - SUM(), AVG(), MAX(), MIN(), COUNT()
-- ============================================================================

SELECT
    COUNT(*)                AS Total_Result_Entries,
    SUM(Marks)              AS Total_Marks_Across_All,
    ROUND(AVG(Marks), 2)    AS Overall_Average_Marks,
    MAX(Marks)              AS Highest_Marks,
    MIN(Marks)              AS Lowest_Marks
FROM RESULT;

-- ============================================================================
-- TASK 7: Demonstrate GROUP BY, HAVING, and ORDER BY
-- ============================================================================

-- 7a. Student-wise total & average marks for students scoring avg >= 75, sorted highest first
SELECT
    s.Student_ID,
    s.Student_Name,
    s.Department,
    COUNT(r.Result_ID)    AS Subjects_Attempted,
    SUM(r.Marks)          AS Total_Marks,
    ROUND(AVG(r.Marks),2) AS Average_Marks
FROM STUDENT s
INNER JOIN RESULT r ON s.Student_ID = r.Student_ID
GROUP BY s.Student_ID, s.Student_Name, s.Department
HAVING AVG(r.Marks) >= 75
ORDER BY Average_Marks DESC;

-- 7b. Subject-wise summary ordered by average score
SELECT
    sub.Subject_ID,
    sub.Subject_Name,
    COUNT(r.Result_ID)      AS Students_Appeared,
    ROUND(AVG(r.Marks), 2)  AS Subject_Avg,
    MAX(r.Marks)            AS Top_Score,
    MIN(r.Marks)            AS Lowest_Score
FROM SUBJECT sub
INNER JOIN RESULT r ON sub.Subject_ID = r.Subject_ID
GROUP BY sub.Subject_ID, sub.Subject_Name
HAVING COUNT(r.Result_ID) >= 2
ORDER BY Subject_Avg DESC;

-- ============================================================================
-- TASK 8: Create and Query a VIEW for Student Result Details
-- ============================================================================

CREATE OR REPLACE VIEW vw_Student_Result_Details AS
SELECT
    r.Result_ID,
    s.Student_ID,
    s.Student_Name,
    s.Department,
    s.Semester,
    sub.Subject_ID,
    sub.Subject_Name,
    sub.Credits,
    r.Marks,
    r.Grade
FROM RESULT r
INNER JOIN STUDENT s   ON r.Student_ID = s.Student_ID
INNER JOIN SUBJECT sub ON r.Subject_ID = sub.Subject_ID;

SELECT * FROM vw_Student_Result_Details
ORDER BY Student_ID, Subject_ID;

-- ============================================================================
-- TASK 9: Create an INDEX on Student_ID
-- ============================================================================

CREATE INDEX idx_result_student_id ON RESULT (Student_ID);
SHOW INDEX FROM RESULT;

-- ============================================================================
-- TASK 10: Demonstrate JOIN and Nested Queries (Subqueries)
-- ============================================================================

-- 10a. LEFT JOIN: Show all students and their DBMS marks (including students who did not take DBMS)
SELECT
    s.Student_ID,
    s.Student_Name,
    s.Department,
    sub.Subject_Name,
    r.Marks,
    r.Grade
FROM STUDENT s
LEFT JOIN RESULT r    ON s.Student_ID = r.Student_ID AND r.Subject_ID = 201
LEFT JOIN SUBJECT sub ON r.Subject_ID = sub.Subject_ID
ORDER BY s.Student_ID;

-- 10b. Nested Query (Scalar Subquery): Results scoring strictly above the overall average marks
SELECT
    s.Student_Name,
    sub.Subject_Name,
    r.Marks
FROM RESULT r
INNER JOIN STUDENT s   ON r.Student_ID = s.Student_ID
INNER JOIN SUBJECT sub ON r.Subject_ID = sub.Subject_ID
WHERE r.Marks > (SELECT AVG(Marks) FROM RESULT)
ORDER BY r.Marks DESC;

-- 10c. Nested Query with IN: Students who scored 90 or above in at least one subject
SELECT Student_ID, Student_Name, Department
FROM STUDENT
WHERE Student_ID IN (
    SELECT DISTINCT Student_ID
    FROM RESULT
    WHERE Marks >= 90
)
ORDER BY Student_ID;

-- 10d. Correlated Subquery: Subject-wise top scorer(s)
SELECT
    sub.Subject_Name,
    s.Student_Name,
    r.Marks AS Top_Marks
FROM RESULT r
INNER JOIN STUDENT s   ON r.Student_ID = s.Student_ID
INNER JOIN SUBJECT sub ON r.Subject_ID = sub.Subject_ID
WHERE r.Marks = (
    SELECT MAX(r2.Marks)
    FROM RESULT r2
    WHERE r2.Subject_ID = r.Subject_ID
)
ORDER BY sub.Subject_ID;

-- ============================================================================
-- TASK 11A: Demonstrate DCL Commands (GRANT and REVOKE)
-- ============================================================================
-- Note: Executed before TCL so implicit commits from DCL do not affect TCL demos.

DROP USER IF EXISTS 'result_viewer'@'localhost';
CREATE USER 'result_viewer'@'localhost' IDENTIFIED BY 'Result@123';

GRANT SELECT ON result_management_db.vw_Student_Result_Details TO 'result_viewer'@'localhost';
GRANT SELECT, UPDATE ON result_management_db.RESULT TO 'result_viewer'@'localhost';
SHOW GRANTS FOR 'result_viewer'@'localhost';

-- Revoke UPDATE privilege while retaining read-only SELECT access
REVOKE UPDATE ON result_management_db.RESULT FROM 'result_viewer'@'localhost';
SHOW GRANTS FOR 'result_viewer'@'localhost';

-- ============================================================================
-- TASK 11B: Demonstrate TCL Commands (START TRANSACTION, SAVEPOINT, ROLLBACK, COMMIT)
-- ============================================================================

-- Check marks before transaction
SELECT Result_ID, Student_ID, Subject_ID, Marks, Grade
FROM RESULT
WHERE Result_ID IN (16, 20);

START TRANSACTION;

    -- Change 1: Grace marks for Result_ID = 16
    UPDATE RESULT SET Marks = 57, Grade = 'C+' WHERE Result_ID = 16;
    SAVEPOINT sp_grace_applied;

    -- Change 2: Erroneous marks update for Result_ID = 20
    UPDATE RESULT SET Marks = 99, Grade = 'A+' WHERE Result_ID = 20;

    -- Undo only Change 2 back to savepoint
    ROLLBACK TO SAVEPOINT sp_grace_applied;

-- Commit Change 1 permanently
COMMIT;

-- Verify final persisted state (Result_ID 16 updated to 57, Result_ID 20 unchanged at 48)
SELECT Result_ID, Student_ID, Subject_ID, Marks, Grade
FROM RESULT
WHERE Result_ID IN (16, 20);
