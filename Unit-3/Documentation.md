# Unit 3 – SQL Programming

## Practical 3: Student Result Management System Using SQL

**Student Name:** Harshal  
**Roll Number:** RU-25-10559  
**Subject:** Database Management System (DBMS) – 3rd Semester  
**Tool Used:** MySQL 8.0  

---

## 1. Objective

Implement a complete **Student Result Management System** (`result_management_db`) using MySQL 8.0 covering DDL, DML, integrity constraints (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `CHECK`), `SELECT` filtering, `UPDATE`/`DELETE`, aggregate functions, `GROUP BY`/`HAVING`/`ORDER BY`, `VIEW`, `INDEX`, `JOIN` and nested queries, as well as **DCL** (`GRANT`/`REVOKE`) and **TCL** (`START TRANSACTION`, `SAVEPOINT`, `ROLLBACK`, `COMMIT`).

---

## 2. Database Schema

1. **STUDENT** (`Student_ID` [PK], `Student_Name`, `Department`, `Semester`)
2. **SUBJECT** (`Subject_ID` [PK], `Subject_Name` [UNIQUE], `Credits`)
3. **RESULT** (`Result_ID` [PK], `Student_ID` [FK], `Subject_ID` [FK], `Marks`, `Grade`) — with `UNIQUE (Student_ID, Subject_ID)`

---

## 3. Summary of Implemented Tasks

| Task | SQL Feature | Implementation Details in [`Unit-3.sql`](./Unit-3.sql) |
|---|---|---|
| **1. DDL** | `CREATE DATABASE`, `CREATE TABLE` | Created `result_management_db` with `STUDENT`, `SUBJECT`, `RESULT` using `InnoDB`. |
| **2. DML Insert** | `INSERT INTO` | Inserted 11 students (10 valid + 1 temporary record deleted in Task 5), 5 subjects, and 23 result entries. |
| **3. Constraints** | `PK`, `FK`, `UNIQUE`, `NOT NULL`, `CHECK` | `PRIMARY KEY` on IDs; `FOREIGN KEY` from `RESULT` to `STUDENT`/`SUBJECT`; `UNIQUE(Subject_Name)` and `UNIQUE(Student_ID, Subject_ID)`; `NOT NULL` on all core fields. |
| **4. SELECT** | `WHERE`, `IN`, `LIKE`, `DISTINCT` | Retrieved full student list, filtered CSE/IT Semester 3 students, and matched names starting with `A` or `H`. |
| **5. UPDATE & DELETE** | `UPDATE`, `DELETE` | Updated `Student_ID = 103` revaluation marks (`68 → 76`, grade `B → B+`); deleted temporary student `111` (cascades to `RESULT`, leaving 10 students). |
| **6. Aggregates** | `SUM`, `AVG`, `MAX`, `MIN`, `COUNT` | Computed total entries, sum of marks, overall average, highest mark, and lowest mark across `RESULT`. |
| **7. Grouping** | `GROUP BY`, `HAVING`, `ORDER BY` | Summarized student-wise averages (`HAVING AVG(Marks) >= 75`) and subject-wise performance sorted descending. |
| **8. VIEW** | `CREATE OR REPLACE VIEW` | Created `vw_Student_Result_Details` joining `STUDENT`, `SUBJECT`, and `RESULT` for clean reporting. |
| **9. INDEX** | `CREATE INDEX` | Created `idx_result_student_id` on `RESULT(Student_ID)` and inspected with `SHOW INDEX FROM RESULT`. |
| **10. JOIN & Subqueries** | `INNER JOIN`, `LEFT JOIN`, Nested Queries | Demonstrated `LEFT JOIN`, scalar subquery (`Marks > AVG(Marks)`), `IN` subquery (`Marks >= 90`), and correlated subquery (top scorer per subject). |
| **11. DCL & TCL** | `GRANT`, `REVOKE`, `SAVEPOINT`, `ROLLBACK`, `COMMIT` | Created `'result_viewer'@'localhost'`, granted/revoked privileges, and demonstrated partial transaction rollback using `SAVEPOINT`. |

---

## 4. Explanation of DCL and TCL Commands

### Data Control Language (DCL)
DCL commands manage database access rights and security:
- **`GRANT`:** Assigns specific privileges (`SELECT`, `INSERT`, `UPDATE`, `DELETE`) on databases, tables, or views to user accounts.
  ```sql
  GRANT SELECT ON result_management_db.vw_Student_Result_Details TO 'result_viewer'@'localhost';
  GRANT SELECT, UPDATE ON result_management_db.RESULT TO 'result_viewer'@'localhost';
  ```
- **`REVOKE`:** Withdraws previously granted privileges from a user without deleting the user account.
  ```sql
  REVOKE UPDATE ON result_management_db.RESULT FROM 'result_viewer'@'localhost';
  ```

### Transaction Control Language (TCL)
TCL commands manage changes made by DML statements (`INSERT`, `UPDATE`, `DELETE`) inside transactions:
- **`START TRANSACTION`:** Begins an explicit transaction unit where changes remain provisional until committed.
- **`SAVEPOINT <name>`:** Marks an intermediate checkpoint inside a transaction.
- **`ROLLBACK TO SAVEPOINT <name>`:** Undoes only operations executed after the specified savepoint, preserving earlier changes in the transaction.
- **`COMMIT`:** Permanently persists all active changes in the transaction to disk.
- **`ROLLBACK`:** Aborts the entire active transaction and restores the database to its pre-transaction state.

> **Note:** In MySQL, DDL and DCL statements trigger an implicit commit. Therefore, [`Unit-3.sql`](./Unit-3.sql) executes DCL commands before the TCL transaction block so savepoint rollbacks behave deterministically.

---

## 5. Execution Output Screenshot

> *Pending MySQL 8.0 execution:* Genuine `Output_Screenshot.png` will be captured and added to this folder once MySQL client authentication is configured.
