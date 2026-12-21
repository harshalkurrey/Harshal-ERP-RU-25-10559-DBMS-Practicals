# Unit 2 – ER Model and Relational Model

## Practical 2: Database Design Using ER-to-Relational Mapping and Relational Algebra (Library Management System)

**Student Name:** Harshal  
**Roll Number:** RU-25-10559  
**Subject:** Database Management System (DBMS) – 3rd Semester  
**Tool Used:** MySQL 8.0  

---

## 1. Objective

Model a **Library Management System** (`library_db`) using an Entity-Relationship diagram, identify Primary, Candidate, and Foreign Keys, convert the ER model into relational tables with integrity constraints in MySQL, and write/explain **Relational Algebra** queries using Selection ($\sigma$), Projection ($\pi$), and Join ($\bowtie$).

---

## 2. Identification of Keys (Primary, Candidate, and Foreign Keys)

Given relations:
- `STUDENT (Student_ID, Student_Name, Department)`
- `BOOK (Book_ID, Book_Name, Author, Price)`
- `ISSUE (Issue_ID, Student_ID, Book_ID, Issue_Date)`

| Relation | Superkeys (Examples) | Candidate Key(s) | Primary Key (PK) | Foreign Key(s) (FK) |
|---|---|---|---|---|
| **STUDENT** | `{Student_ID}`, `{Student_ID, Student_Name}`, `{Student_ID, Student_Name, Department}` | `{Student_ID}` | `Student_ID` | None |
| **BOOK** | `{Book_ID}`, `{Book_ID, Book_Name}`, `{Book_ID, Author, Price}` | `{Book_ID}` | `Book_ID` | None |
| **ISSUE** | `{Issue_ID}`, `{Student_ID, Book_ID, Issue_Date}`, `{Issue_ID, Student_ID, Book_ID, Issue_Date}` | `{Issue_ID}`, `{Student_ID, Book_ID, Issue_Date}`* | `Issue_ID` | `Student_ID` → `STUDENT(Student_ID)`, `Book_ID` → `BOOK(Book_ID)` |

*\*Note:* Assuming a student cannot issue the exact same book twice on the same date, `{Student_ID, Book_ID, Issue_Date}` acts as an **Alternate Candidate Key** (enforced via `UNIQUE (Student_ID, Book_ID, Issue_Date)` in [`Unit-2.sql`](./Unit-2.sql)), while `{Issue_ID}` is chosen as the surrogate **Primary Key**. Meanwhile, `Student_Name` and `Book_Name` are not candidate keys because multiple students can share a name and a library can hold multiple copies/editions with the same title.

---

## 3. ER Diagram

![Library Management System ER Diagram](./ER_Diagram.png)

- **Entities:** `STUDENT` and `BOOK` (strong entities).
- **Relationship:** `ISSUES` is a **Many-to-Many (`M : N`)** relationship between `STUDENT` and `BOOK` with descriptive attributes `Issue_ID` and `Issue_Date` (a student can issue many books over time, and a book can be issued to many students on different dates).

---

## 4. ER-to-Relational Mapping

1. **Map Strong Entities:**
   - `STUDENT` → Table `STUDENT (Student_ID [PK], Student_Name, Department)`
   - `BOOK` → Table `BOOK (Book_ID [PK], Book_Name, Author, Price)`
2. **Map M : N Relationship (`ISSUES`):**
   - An M:N relationship cannot be represented by placing a single foreign key inside `STUDENT` or `BOOK` without redundancy or multi-valued attributes.
   - Therefore, create a separate relation **`ISSUE`** containing the Primary Keys of both participating entities (`Student_ID` and `Book_ID`) as **Foreign Keys**, plus the relationship attributes `Issue_ID` (assigned as PK) and `Issue_Date`.

---

## 5. SQL Implementation & Integrity Constraints

Implemented in [`Unit-2.sql`](./Unit-2.sql):
- **Entity Integrity:** `PRIMARY KEY` on `Student_ID`, `Book_ID`, and `Issue_ID` (`NOT NULL` + unique).
- **Domain Integrity:** `NOT NULL` on required text/numeric/date fields and `CHECK (Price > 0)` on `BOOK.Price`.
- **Referential Integrity:** `FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID)` and `FOREIGN KEY (Book_ID) REFERENCES BOOK(Book_ID)` with `ON UPDATE CASCADE ON DELETE RESTRICT` (prevents deleting a student or book that has issue history).
- **Key Uniqueness:** `UNIQUE (Student_ID, Book_ID, Issue_Date)` on `ISSUE`.

---

## 6. Relational Algebra Expressions & Explanations

Full formal expressions and detailed explanations of Selection ($\sigma$), Projection ($\pi$), and Join ($\bowtie$) are documented in [`Relational_Algebra.md`](./Relational_Algebra.md) (and plain-text [`Relational_Algebra.txt`](./Relational_Algebra.txt)).

| Requirement | Relational Algebra Expression | Equivalent SQL Query |
|---|---|---|
| Display all students | $\pi_{\text{Student\_ID, Student\_Name, Department}}(\text{STUDENT})$ | `SELECT Student_ID, Student_Name, Department FROM STUDENT;` |
| Students who issued books | $\pi_{\text{Student\_ID, Student\_Name, Department}}(\text{STUDENT} \bowtie \text{ISSUE})$ | `SELECT DISTINCT s.* FROM STUDENT s INNER JOIN ISSUE i ON s.Student_ID = i.Student_ID;` |
| Books costing > ₹500 | $\sigma_{\text{Price} > 500}(\text{BOOK})$ | `SELECT * FROM BOOK WHERE Price > 500;` |
| Students who issued a particular book | $\pi_{\text{Student\_ID, Student\_Name, Department}}(\text{STUDENT} \bowtie \text{ISSUE} \bowtie \sigma_{\text{Book\_Name}='Database System Concepts'}(\text{BOOK}))$ | `SELECT DISTINCT s.* FROM STUDENT s JOIN ISSUE i ON s.Student_ID=i.Student_ID JOIN BOOK b ON i.Book_ID=b.Book_ID WHERE b.Book_Name='Database System Concepts';` |

---

## 7. Execution Output Screenshot

> *Pending MySQL 8.0 execution:* Genuine `Output_Screenshot.png` will be captured and added to this folder once MySQL client authentication is configured.
