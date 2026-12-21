# Database Management System (DBMS) – 3rd Semester Practical Assignment

A complete, structured collection of all five practical assignments for the **Database Management System (DBMS)** course (3rd Semester), covering conceptual ER modeling, relational algebra, SQL programming, database normalization & ACID transactions, stored procedures, triggers, user security, backup/recovery, and MongoDB NoSQL aggregation.

---

## Student Information

| Field | Details |
|---|---|
| **Student Name** | Harshal |
| **Roll Number** | `RU-25-10559` |
| **Subject** | Database Management System (DBMS) |
| **Semester** | 3rd Semester |
| **Repository** | [`Harshal-ERP-RU-25-10559-DBMS-Practicals`](https://github.com/harshalkurrey/Harshal-ERP-RU-25-10559-DBMS-Practicals) (Public) |

---

## Project Overview

This repository contains end-to-end designs, Entity-Relationship (ER) diagrams, relational schemas, normalization proofs, Relational Algebra expressions, executable **MySQL 8.0** and **MongoDB (`mongosh`)** scripts, academic documentation, and execution outputs for all five curriculum units.

---

## Technologies Used

- **Relational DBMS:** MySQL 8.0 (`InnoDB` storage engine)
- **NoSQL DBMS:** MongoDB (`mongosh` shell)
- **Modeling & Documentation:** Chen ER Notation, Relational Algebra, Normalization (1NF–BCNF), Markdown

---

## Repository Folder Structure

```text
RU-25-10559/
│
├── README.md
├── .gitignore
│
├── Unit-1/
│   ├── Unit-1.sql
│   ├── ER_Diagram.png
│   ├── Documentation.md
│   └── Output_Screenshot.png      *(pending execution)*
│
├── Unit-2/
│   ├── Unit-2.sql
│   ├── ER_Diagram.png
│   ├── Relational_Algebra.md
│   ├── Relational_Algebra.txt
│   ├── Documentation.md
│   └── Output_Screenshot.png      *(pending execution)*
│
├── Unit-3/
│   ├── Unit-3.sql
│   ├── Documentation.md
│   └── Output_Screenshot.png      *(pending execution)*
│
├── Unit-4/
│   ├── Unit-4.sql
│   ├── Normalization.md
│   ├── Normalization.txt
│   ├── Documentation.md
│   └── Output_Screenshot.png      *(pending execution)*
│
└── Unit-5/
    ├── Unit-5_MySQL.sql
    ├── Unit-5_MongoDB.js
    ├── Documentation.md
    └── Output_Screenshot.png      *(pending execution)*
```

---

## Practical Descriptions & Quick Links

### [Unit 1 – Introduction to DBMS](./Unit-1/)
- **Practical:** Design and Implementation of a College Database Using ER Model (`college_db`).
- **Highlights:** Identifies `DEPARTMENT`, `FACULTY`, `COURSE`, `STUDENT`, and associative `ENROLLMENT` entities; defines PK/FK constraints; includes Chen ER diagram and Three-Schema Architecture explanation.
- **Files:** [`Unit-1.sql`](./Unit-1/Unit-1.sql) · [`ER_Diagram.png`](./Unit-1/ER_Diagram.png) · [`Documentation.md`](./Unit-1/Documentation.md)

### [Unit 2 – ER Model and Relational Model](./Unit-2/)
- **Practical:** Library Management System (`library_db`).
- **Highlights:** Implements `STUDENT`, `BOOK`, and `ISSUE` tables; identifies Primary, Candidate, and Foreign Keys; provides ER-to-Relational mapping and Relational Algebra expressions using $\sigma$, $\pi$, and $\bowtie$.
- **Files:** [`Unit-2.sql`](./Unit-2/Unit-2.sql) · [`ER_Diagram.png`](./Unit-2/ER_Diagram.png) · [`Relational_Algebra.md`](./Unit-2/Relational_Algebra.md) · [`Documentation.md`](./Unit-2/Documentation.md)

### [Unit 3 – SQL Programming](./Unit-3/)
- **Practical:** Student Result Management System (`result_management_db`).
- **Highlights:** Implements `STUDENT`, `SUBJECT`, and `RESULT` with 10+ student records; demonstrates DDL, DML (`SELECT`, `UPDATE`, `DELETE`), PK/FK/`UNIQUE`/`NOT NULL` constraints, aggregates (`SUM`, `AVG`, `MAX`, `MIN`, `COUNT`), `GROUP BY`/`HAVING`/`ORDER BY`, `VIEW`, `INDEX`, `JOIN` & nested queries, plus DCL (`GRANT`/`REVOKE`) and TCL (`SAVEPOINT`/`ROLLBACK`/`COMMIT`).
- **Files:** [`Unit-3.sql`](./Unit-3/Unit-3.sql) · [`Documentation.md`](./Unit-3/Documentation.md)

### [Unit 4 – Normalization and Transactions](./Unit-4/)
- **Practical:** Online Shopping System (`online_shopping_db`).
- **Highlights:** Step-by-step normalization from UNF → 1NF → 2NF → 3NF → BCNF verification; implements `CUSTOMERS`, `PRODUCTS`, `ORDERS`, and `ORDER_ITEMS`; demonstrates `START TRANSACTION`, `COMMIT`, `ROLLBACK`, `SAVEPOINT`, product purchase + stock update transactions, and ACID property analysis.
- **Files:** [`Unit-4.sql`](./Unit-4/Unit-4.sql) · [`Normalization.md`](./Unit-4/Normalization.md) · [`Documentation.md`](./Unit-4/Documentation.md)

### [Unit 5 – Database Programming, Security and Modern Database Applications](./Unit-5/)
- **Practical:** Hospital Management System using MySQL (`hospital_db`) and MongoDB (`HospitalDB`).
- **Highlights:**
  - **Part A (MySQL):** `PATIENT`, `DOCTOR`, `APPOINTMENT`, and `APPOINTMENT_AUDIT_LOG`; stored procedures (`sp_InsertPatient`, `sp_DisplayAppointments`); `AFTER INSERT` audit trigger; user management (`GRANT`/`REVOKE`); `mysqldump` backup and recovery.
  - **Part B (MongoDB):** `patients`, `doctors`, and `appointments` collections with `insertMany()`, `find()`, `updateOne()`, `deleteOne()`, `$lookup`/`$group` aggregation pipelines, and NoSQL vs. RDBMS comparison.
- **Files:** [`Unit-5_MySQL.sql`](./Unit-5/Unit-5_MySQL.sql) · [`Unit-5_MongoDB.js`](./Unit-5/Unit-5_MongoDB.js) · [`Documentation.md`](./Unit-5/Documentation.md)

---

## Execution Instructions

### Running MySQL Scripts (Units 1 – 5)

Execute each SQL script sequentially in **MySQL 8.0+** from the repository root:

```bash
mysql -u root -p --table < Unit-1/Unit-1.sql
mysql -u root -p --table < Unit-2/Unit-2.sql
mysql -u root -p --table < Unit-3/Unit-3.sql
mysql -u root -p --table < Unit-4/Unit-4.sql
mysql -u root -p --table < Unit-5/Unit-5_MySQL.sql
```

Sample backup & recovery for Unit 5:

```bash
mysqldump -u root -p --routines --triggers hospital_db > Unit-5/hospital_db_backup.sql
mysql -u root -p hospital_db < Unit-5/hospital_db_backup.sql
```

### Running MongoDB Script (Unit 5)

Ensure `mongod` is running locally (default `mongodb://127.0.0.1:27017`) and execute using `mongosh`:

```bash
mongosh --file Unit-5/Unit-5_MongoDB.js
```
