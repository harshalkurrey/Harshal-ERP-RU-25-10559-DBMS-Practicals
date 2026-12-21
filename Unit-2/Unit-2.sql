-- ============================================================================
-- Unit 2: Entity Relationship Model and Relational Model
-- Practical 2: Database Design Using ER-to-Relational Mapping and Relational
--              Algebra (Library Management System)
-- Student Name: Harshal | Roll Number: RU-25-10559
-- Target DBMS : MySQL 8.0+
-- ============================================================================

-- 1. Create and select Library Database
DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE library_db;

-- 2. Create STUDENT relation: STUDENT (Student_ID, Student_Name, Department)
CREATE TABLE STUDENT (
    Student_ID   INT          PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Department   VARCHAR(60)  NOT NULL
) ENGINE=InnoDB;

-- 3. Create BOOK relation: BOOK (Book_ID, Book_Name, Author, Price)
CREATE TABLE BOOK (
    Book_ID   INT           PRIMARY KEY,
    Book_Name VARCHAR(150)  NOT NULL,
    Author    VARCHAR(100)  NOT NULL,
    Price     DECIMAL(8, 2) NOT NULL,
    CONSTRAINT chk_book_price CHECK (Price > 0)
) ENGINE=InnoDB;

-- 4. Create ISSUE relation: ISSUE (Issue_ID, Student_ID, Book_ID, Issue_Date)
CREATE TABLE ISSUE (
    Issue_ID   INT  PRIMARY KEY,
    Student_ID INT  NOT NULL,
    Book_ID    INT  NOT NULL,
    Issue_Date DATE NOT NULL,
    -- Composite Candidate Key: same student cannot issue the exact same book twice on one date
    CONSTRAINT uq_student_book_date UNIQUE (Student_ID, Book_ID, Issue_Date),
    CONSTRAINT fk_issue_student
        FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_issue_book
        FOREIGN KEY (Book_ID) REFERENCES BOOK(Book_ID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- ============================================================================
-- 5. Insert Sample Records
-- ============================================================================

-- Note: Students 106 and 107 have NOT issued any books yet (useful to verify Query 2)
INSERT INTO STUDENT (Student_ID, Student_Name, Department) VALUES
(101, 'Harshal',        'Computer Science'),
(102, 'Ananya Verma',   'Computer Science'),
(103, 'Rohan Kulkarni', 'Information Technology'),
(104, 'Sneha Patel',    'Electronics'),
(105, 'Aditya Mishra',  'Mechanical'),
(106, 'Priya Nair',     'Computer Science'),
(107, 'Karan Mehta',    'Information Technology');

INSERT INTO BOOK (Book_ID, Book_Name, Author, Price) VALUES
(201, 'Database System Concepts',     'Abraham Silberschatz', 750.00),
(202, 'Operating System Concepts',    'Greg Gagne',           680.00),
(203, 'Let Us C',                     'Yashavant Kanetkar',   350.00),
(204, 'Data Structures Using C',      'Reema Thareja',        420.00),
(205, 'Computer Networks',            'Andrew S. Tanenbaum',  620.00),
(206, 'Fundamentals of Database Systems', 'Ramez Elmasri',    540.00),
(207, 'Discrete Mathematics',         'Kenneth H. Rosen',     480.00);

INSERT INTO ISSUE (Issue_ID, Student_ID, Book_ID, Issue_Date) VALUES
(301, 101, 201, '2026-08-01'),
(302, 101, 205, '2026-08-04'),
(303, 102, 201, '2026-08-05'),
(304, 103, 203, '2026-08-06'),
(305, 104, 201, '2026-08-08'),
(306, 104, 202, '2026-08-10'),
(307, 105, 206, '2026-08-12');

-- ============================================================================
-- 6. Relational Algebra Equivalent SQL Queries
-- ============================================================================

-- Inspect table structures and integrity constraints
SHOW TABLES;
DESCRIBE STUDENT;
DESCRIBE BOOK;
DESCRIBE ISSUE;

-- Query 1: Display all students
-- RA: STUDENT  (or pi_{Student_ID, Student_Name, Department}(STUDENT))
SELECT Student_ID, Student_Name, Department
FROM STUDENT
ORDER BY Student_ID;

-- Query 2: Find students who have issued books
-- RA: pi_{Student_ID, Student_Name, Department}(STUDENT |><| ISSUE)
SELECT DISTINCT
    s.Student_ID,
    s.Student_Name,
    s.Department
FROM STUDENT s
INNER JOIN ISSUE i ON s.Student_ID = i.Student_ID
ORDER BY s.Student_ID;

-- Query 3: Display books costing more than Rs. 500
-- RA: sigma_{Price > 500}(BOOK)
SELECT Book_ID, Book_Name, Author, Price
FROM BOOK
WHERE Price > 500
ORDER BY Price DESC;

-- Query 4: Find students who have issued a particular book
-- Example: Book_Name = 'Database System Concepts' (Book_ID = 201)
-- RA: pi_{Student_ID, Student_Name, Department}(
--         STUDENT |><| ISSUE |><| sigma_{Book_Name = 'Database System Concepts'}(BOOK)
--     )
SELECT DISTINCT
    s.Student_ID,
    s.Student_Name,
    s.Department,
    b.Book_ID,
    b.Book_Name,
    i.Issue_Date
FROM STUDENT s
INNER JOIN ISSUE i ON s.Student_ID = i.Student_ID
INNER JOIN BOOK b  ON i.Book_ID    = b.Book_ID
WHERE b.Book_Name = 'Database System Concepts'
ORDER BY s.Student_ID;
