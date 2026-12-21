-- ============================================================================
-- Unit 1: Introduction to DBMS
-- Practical 1: Design and Implementation of a College Database Using ER Model
-- Student Name: Harshal | Roll Number: RU-25-10559
-- Target DBMS : MySQL 8.0+
-- ============================================================================

-- 1. Create and select the College Database
DROP DATABASE IF EXISTS college_db;
CREATE DATABASE college_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE college_db;

-- 2. Create DEPARTMENT table (Parent Entity)
CREATE TABLE DEPARTMENT (
    Dept_ID      INT          PRIMARY KEY,
    Dept_Name    VARCHAR(100) NOT NULL UNIQUE,
    Building     VARCHAR(50)  NOT NULL,
    Office_Phone VARCHAR(20)  NOT NULL
) ENGINE=InnoDB;

-- 3. Create FACULTY table (References DEPARTMENT)
CREATE TABLE FACULTY (
    Faculty_ID   INT            PRIMARY KEY,
    Faculty_Name VARCHAR(100)   NOT NULL,
    Email        VARCHAR(100)   NOT NULL UNIQUE,
    Designation  VARCHAR(50)    NOT NULL,
    Salary       DECIMAL(10, 2) NOT NULL,
    Dept_ID      INT            NOT NULL,
    CONSTRAINT chk_faculty_salary CHECK (Salary > 0),
    CONSTRAINT fk_faculty_dept
        FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 4. Create COURSE table (References DEPARTMENT and FACULTY)
CREATE TABLE COURSE (
    Course_ID    INT          PRIMARY KEY,
    Course_Code  VARCHAR(15)  NOT NULL UNIQUE,
    Course_Title VARCHAR(100) NOT NULL,
    Credits      INT          NOT NULL,
    Dept_ID      INT          NOT NULL,
    Faculty_ID   INT          NOT NULL,
    CONSTRAINT chk_course_credits CHECK (Credits BETWEEN 1 AND 6),
    CONSTRAINT fk_course_dept
        FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_course_faculty
        FOREIGN KEY (Faculty_ID) REFERENCES FACULTY(Faculty_ID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 5. Create STUDENT table (References DEPARTMENT)
CREATE TABLE STUDENT (
    Student_ID     INT                          PRIMARY KEY,
    Roll_No        VARCHAR(20)                  NOT NULL UNIQUE,
    Student_Name   VARCHAR(100)                 NOT NULL,
    DOB            DATE                         NOT NULL,
    Gender         ENUM('Male', 'Female', 'Other') NOT NULL,
    Email          VARCHAR(100)                 NOT NULL UNIQUE,
    Phone          VARCHAR(15),
    Admission_Year YEAR                         NOT NULL,
    Dept_ID        INT                          NOT NULL,
    CONSTRAINT fk_student_dept
        FOREIGN KEY (Dept_ID) REFERENCES DEPARTMENT(Dept_ID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 6. Create ENROLLMENT table (Associative Entity linking STUDENT and COURSE)
CREATE TABLE ENROLLMENT (
    Enrollment_ID   INT        PRIMARY KEY,
    Student_ID      INT        NOT NULL,
    Course_ID       INT        NOT NULL,
    Semester        INT        NOT NULL,
    Enrollment_Date DATE       NOT NULL,
    Grade           VARCHAR(2),
    CONSTRAINT chk_enroll_semester CHECK (Semester BETWEEN 1 AND 8),
    CONSTRAINT uq_student_course_sem UNIQUE (Student_ID, Course_ID, Semester),
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_enroll_course
        FOREIGN KEY (Course_ID) REFERENCES COURSE(Course_ID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ============================================================================
-- 7. Insert Sample Records
-- ============================================================================

INSERT INTO DEPARTMENT (Dept_ID, Dept_Name, Building, Office_Phone) VALUES
(101, 'Computer Science & Engineering', 'Block A - Turing Bhavan', '0771-2201101'),
(102, 'Information Technology',         'Block B - Raman Bhavan',  '0771-2201102'),
(103, 'Electronics & Communication',    'Block C - Bose Bhavan',   '0771-2201103'),
(104, 'Mechanical Engineering',         'Block D - Kalam Bhavan',  '0771-2201104');

INSERT INTO FACULTY (Faculty_ID, Faculty_Name, Email, Designation, Salary, Dept_ID) VALUES
(201, 'Dr. Arvind Sharma',   'arvind.sharma@college.edu',  'Professor',           125000.00, 101),
(202, 'Prof. Neha Deshmukh', 'neha.deshmukh@college.edu',  'Associate Professor',  95000.00, 101),
(203, 'Dr. Rajesh Iyer',     'rajesh.iyer@college.edu',    'Professor',           118000.00, 102),
(204, 'Prof. Kavita Nair',   'kavita.nair@college.edu',    'Assistant Professor',  78000.00, 103),
(205, 'Dr. Vikram Chauhan',  'vikram.chauhan@college.edu', 'Associate Professor',  92000.00, 104);

INSERT INTO COURSE (Course_ID, Course_Code, Course_Title, Credits, Dept_ID, Faculty_ID) VALUES
(301, 'CS301', 'Database Management Systems', 4, 101, 201),
(302, 'CS302', 'Operating Systems',           4, 101, 202),
(303, 'CS303', 'Data Structures & Algorithms',4, 101, 201),
(304, 'IT301', 'Computer Networks',           3, 102, 203),
(305, 'EC301', 'Digital Logic Design',        4, 103, 204),
(306, 'ME301', 'Engineering Thermodynamics',  3, 104, 205);

INSERT INTO STUDENT (Student_ID, Roll_No, Student_Name, DOB, Gender, Email, Phone, Admission_Year, Dept_ID) VALUES
(1, 'RU-25-10559', 'Harshal',       '2005-08-14', 'Male',   'harshal.10559@college.edu', '9876543210', 2025, 101),
(2, 'RU-25-10560', 'Ananya Verma',  '2005-11-22', 'Female', 'ananya.10560@college.edu',  '9876543211', 2025, 101),
(3, 'RU-25-10561', 'Rohan Kulkarni','2005-04-09', 'Male',   'rohan.10561@college.edu',   '9876543212', 2025, 102),
(4, 'RU-25-10562', 'Sneha Patel',   '2005-06-18', 'Female', 'sneha.10562@college.edu',   '9876543213', 2025, 102),
(5, 'RU-25-10563', 'Aditya Mishra', '2004-12-03', 'Male',   'aditya.10563@college.edu',  '9876543214', 2025, 103),
(6, 'RU-25-10564', 'Priya Nair',    '2005-09-27', 'Female', 'priya.10564@college.edu',   '9876543215', 2025, 104);

INSERT INTO ENROLLMENT (Enrollment_ID, Student_ID, Course_ID, Semester, Enrollment_Date, Grade) VALUES
(1001, 1, 301, 3, '2026-07-15', 'A+'),
(1002, 1, 302, 3, '2026-07-15', 'A'),
(1003, 1, 303, 3, '2026-07-16', 'A+'),
(1004, 2, 301, 3, '2026-07-15', 'A'),
(1005, 2, 302, 3, '2026-07-16', 'B+'),
(1006, 3, 304, 3, '2026-07-17', 'A'),
(1007, 3, 301, 3, '2026-07-17', 'B+'),
(1008, 4, 304, 3, '2026-07-18', 'A+'),
(1009, 5, 305, 3, '2026-07-18', 'A'),
(1010, 6, 306, 3, '2026-07-19', 'B+');

-- ============================================================================
-- 8. Verification Queries
-- ============================================================================

-- Show all created tables
SHOW TABLES;

-- Inspect structure of each table
DESCRIBE DEPARTMENT;
DESCRIBE FACULTY;
DESCRIBE COURSE;
DESCRIBE STUDENT;
DESCRIBE ENROLLMENT;

-- Display complete Student Enrollment details across all 5 tables
SELECT
    e.Enrollment_ID,
    s.Roll_No,
    s.Student_Name,
    d.Dept_Name       AS Student_Department,
    c.Course_Code,
    c.Course_Title,
    f.Faculty_Name    AS Instructor,
    e.Semester,
    e.Enrollment_Date,
    e.Grade
FROM ENROLLMENT e
INNER JOIN STUDENT s    ON e.Student_ID = s.Student_ID
INNER JOIN DEPARTMENT d ON s.Dept_ID    = d.Dept_ID
INNER JOIN COURSE c     ON e.Course_ID  = c.Course_ID
INNER JOIN FACULTY f    ON c.Faculty_ID = f.Faculty_ID
ORDER BY e.Enrollment_ID;

-- Verify Primary Key and Foreign Key constraints from INFORMATION_SCHEMA
SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'college_db'
ORDER BY TABLE_NAME, CONSTRAINT_NAME;
