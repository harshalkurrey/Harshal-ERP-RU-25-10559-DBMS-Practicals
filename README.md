<div align="center">

<img src="./assets/banner.svg" alt="DBMS Practical Assignment Banner" width="100%" />

<br /><br />

[![Student](https://img.shields.io/badge/Student-Harshal-0EA5E9?style=for-the-badge)](#profile)
[![Roll Number](https://img.shields.io/badge/Roll_No-RU--25--10559-6366F1?style=for-the-badge)](#profile)
[![Semester](https://img.shields.io/badge/Semester-3rd_Semester-10B981?style=for-the-badge)](#overview)
[![MySQL](https://img.shields.io/badge/MySQL-8.0_InnoDB-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](#tech-stack)
[![MongoDB](https://img.shields.io/badge/MongoDB-mongosh-47A248?style=for-the-badge&logo=mongodb&logoColor=white)](#tech-stack)

<p>
  <a href="#overview">Overview</a> &nbsp;&bull;&nbsp;
  <a href="#profile">Profile</a> &nbsp;&bull;&nbsp;
  <a href="#tech-stack">Tech Stack</a> &nbsp;&bull;&nbsp;
  <a href="#roadmap">Roadmap</a> &nbsp;&bull;&nbsp;
  <a href="#practicals">Practicals</a> &nbsp;&bull;&nbsp;
  <a href="#structure">Structure</a> &nbsp;&bull;&nbsp;
  <a href="#quick-start">Quick Start</a> &nbsp;&bull;&nbsp;
  <a href="#status">Status</a>
</p>

</div>

---

<a id="overview"></a>
## 01 · Project Overview

A structured, end-to-end **Database Management System (DBMS)** practical repository for the **3rd Semester** curriculum. Every unit pairs **conceptual database theory** (ER diagrams, Relational Algebra, Functional Dependencies, 1NF–BCNF normalization, ACID guarantees) with **production-clean SQL (`MySQL 8.0`) and NoSQL (`MongoDB`) implementations**.

> [!NOTE]
> **Academic Submission Scope**  
> This repository implements all **5 practical assignments** in full—including Chen-notation ER diagrams, step-by-step normalization proofs, stored procedures, triggers, DCL/TCL security demonstrations, and MongoDB aggregation pipelines.

---

<a id="profile"></a>
## 02 · Student Profile

| Attribute | Details |
| :--- | :--- |
| **Student Name** | **Harshal** |
| **Roll / ERP Number** | `RU-25-10559` |
| **Course &amp; Semester** | Database Management System (DBMS) — **3rd Semester** |
| **GitHub Repository** | [`Harshal-ERP-RU-25-10559-DBMS-Practicals`](https://github.com/harshalkurrey/Harshal-ERP-RU-25-10559-DBMS-Practicals) *(Public)* |

---

<a id="tech-stack"></a>
## 03 · Technology Stack

| Layer | Technology | Role in Repository |
| :--- | :--- | :--- |
| **Relational DBMS** | **MySQL 8.0 (`InnoDB`)** | DDL, DML, Constraints, Views, Indexes, Joins, Transactions, Stored Procedures, Triggers, DCL |
| **NoSQL DBMS** | **MongoDB (`mongosh`)** | Document collections, CRUD operations, `$lookup` &amp; `$group` aggregation pipelines |
| **Conceptual Modeling** | **Chen ER Notation** | Entities, attributes, primary/foreign keys, associative entities, and cardinality ratios |
| **Formal Foundations** | **Relational Algebra &amp; Normalization** | Selection ($\sigma$), Projection ($\pi$), Join ($\bowtie$), and formal UNF to BCNF decomposition |
| **Documentation** | **GitHub Flavored Markdown &amp; SVG** | Unified multi-unit documentation with vector diagrams and schema references |

---

<a id="roadmap"></a>
## 04 · Curriculum Roadmap

<p align="center">
  <img src="./assets/roadmap.svg" alt="5-Unit DBMS Curriculum Roadmap" width="100%" />
</p>

---

<a id="practicals"></a>
## 05 · Practicals Showcase

<table>
  <thead>
    <tr>
      <th width="100">Unit</th>
      <th width="220">Domain &amp; Database</th>
      <th>Key Concepts Implemented</th>
      <th width="250">Artifacts</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong><a href="./Unit-1/Documentation.md">Unit 01</a></strong></td>
      <td><strong>College Management</strong><br/><code>college_db</code></td>
      <td>
        &bull; 5 entities: <code>DEPARTMENT</code>, <code>FACULTY</code>, <code>COURSE</code>, <code>STUDENT</code>, <code>ENROLLMENT</code><br/>
        &bull; Chen ER diagram &amp; ER-to-Relational mapping<br/>
        &bull; Primary/Foreign Key constraints &amp; Three-Schema Architecture
      </td>
      <td>
        <a href="./Unit-1/Unit-1.sql"><code>SQL</code> Unit-1.sql</a><br/>
        <a href="./Unit-1/ER_Diagram.png"><code>IMG</code> ER_Diagram.png</a><br/>
        <a href="./Unit-1/ss/unit1.png"><code>OUT</code> ss/unit1.png</a><br/>
        <a href="./Unit-1/Documentation.md"><code>DOC</code> Documentation.md</a>
      </td>
    </tr>
    <tr>
      <td><strong><a href="./Unit-2/Documentation.md">Unit 02</a></strong></td>
      <td><strong>Library Management</strong><br/><code>library_db</code></td>
      <td>
        &bull; <code>STUDENT</code>, <code>BOOK</code>, and <code>ISSUE</code> relations<br/>
        &bull; Primary, Candidate &amp; Foreign Key analysis<br/>
        &bull; Selection (&sigma;), Projection (&pi;), Join (&bowtie;) expressions &amp; SQL equivalents
      </td>
      <td>
        <a href="./Unit-2/Unit-2.sql"><code>SQL</code> Unit-2.sql</a><br/>
        <a href="./Unit-2/ER_Diagram.png"><code>IMG</code> ER_Diagram.png</a><br/>
        <a href="./Unit-2/ss/unit2.png"><code>OUT</code> ss/unit2.png</a><br/>
        <a href="./Unit-2/Relational_Algebra.md"><code>ALG</code> Relational_Algebra.md</a><br/>
        <a href="./Unit-2/Documentation.md"><code>DOC</code> Documentation.md</a>
      </td>
    </tr>
    <tr>
      <td><strong><a href="./Unit-3/Documentation.md">Unit 03</a></strong></td>
      <td><strong>Student Results</strong><br/><code>result_management_db</code></td>
      <td>
        &bull; 10+ student records across <code>STUDENT</code>, <code>SUBJECT</code>, <code>RESULT</code><br/>
        &bull; <code>PK</code>, <code>FK</code>, <code>UNIQUE</code>, <code>NOT NULL</code>, Aggregates, <code>GROUP BY</code>/<code>HAVING</code><br/>
        &bull; <code>VIEW</code>, <code>INDEX</code>, <code>JOIN</code>, Subqueries, DCL (<code>GRANT</code>/<code>REVOKE</code>) &amp; TCL
      </td>
      <td>
        <a href="./Unit-3/Unit-3.sql"><code>SQL</code> Unit-3.sql</a><br/>
        <a href="./Unit-3/ss/unit3_1.png"><code>OUT</code> ss/unit3_1.png</a><br/>
        <a href="./Unit-3/ss/unit3_2.png"><code>OUT</code> ss/unit3_2.png</a><br/>
        <a href="./Unit-3/Documentation.md"><code>DOC</code> Documentation.md</a>
      </td>
    </tr>
    <tr>
      <td><strong><a href="./Unit-4/Documentation.md">Unit 04</a></strong></td>
      <td><strong>Online Shopping</strong><br/><code>online_shopping_db</code></td>
      <td>
        &bull; Full decomposition: UNF &rarr; 1NF &rarr; 2NF &rarr; 3NF &rarr; BCNF check<br/>
        &bull; <code>START TRANSACTION</code>, <code>COMMIT</code>, <code>ROLLBACK</code>, <code>SAVEPOINT</code><br/>
        &bull; Purchase &amp; stock update workflow mapped to ACID properties
      </td>
      <td>
        <a href="./Unit-4/Unit-4.sql"><code>SQL</code> Unit-4.sql</a><br/>
        <a href="./Unit-4/ss/unit4_1.png"><code>OUT</code> ss/unit4_1.png</a><br/>
        <a href="./Unit-4/ss/unit4_2.png"><code>OUT</code> ss/unit4_2.png</a><br/>
        <a href="./Unit-4/Normalization.md"><code>NRM</code> Normalization.md</a><br/>
        <a href="./Unit-4/Documentation.md"><code>DOC</code> Documentation.md</a>
      </td>
    </tr>
    <tr>
      <td><strong><a href="./Unit-5/Documentation.md">Unit 05</a></strong></td>
      <td><strong>Hospital Management</strong><br/><code>hospital_db</code> &amp; <code>HospitalDB</code></td>
      <td>
        &bull; <strong>MySQL:</strong> Stored procedures, <code>AFTER INSERT</code> audit trigger, users, <code>GRANT</code>/<code>REVOKE</code>, <code>mysqldump</code> backup<br/>
        &bull; <strong>MongoDB:</strong> <code>patients</code>, <code>doctors</code>, <code>appointments</code> CRUD &amp; aggregation
      </td>
      <td>
        <a href="./Unit-5/Unit-5_MySQL.sql"><code>SQL</code> Unit-5_MySQL.sql</a><br/>
        <a href="./Unit-5/Unit-5_MongoDB.js"><code>MQL</code> Unit-5_MongoDB.js</a><br/>
        <a href="./Unit-5/ss/unit5_mysql_1.png"><code>OUT</code> ss/unit5_mysql_1.png</a><br/>
        <a href="./Unit-5/ss/unit5_mysql_2.png"><code>OUT</code> ss/unit5_mysql_2.png</a><br/>
        <a href="./Unit-5/ss/unit5_mongodb_1.png"><code>OUT</code> ss/unit5_mongodb_1.png</a><br/>
        <a href="./Unit-5/ss/unit5_mongodb_2.png"><code>OUT</code> ss/unit5_mongodb_2.png</a><br/>
        <a href="./Unit-5/ss/unit5_mongodb_3.png"><code>OUT</code> ss/unit5_mongodb_3.png</a><br/>
        <a href="./Unit-5/Documentation.md"><code>DOC</code> Documentation.md</a>
      </td>
    </tr>
  </tbody>
</table>

### Practical Output Screenshots &amp; Visual Previews

#### Unit 01 — College Management System (`college_db`)

<p align="center">
  <img src="./Unit-1/ss/unit1.png" alt="Unit 1 Output - College Database Enrollment Report" width="96%" />
</p>

<details>
<summary><strong>Preview Unit 01 ER Diagram — College Management System</strong> (expand)</summary>
<br/>
<p align="center">
  <img src="./Unit-1/ER_Diagram.png" alt="Unit 1 College Management ER Diagram" width="92%" />
</p>
</details>

#### Unit 02 — Library Management System (`library_db`)

<p align="center">
  <img src="./Unit-2/ss/unit2.png" alt="Unit 2 Output - Library Management Relational Algebra Query" width="96%" />
</p>

<details>
<summary><strong>Preview Unit 02 ER Diagram — Library Management System</strong> (expand)</summary>
<br/>
<p align="center">
  <img src="./Unit-2/ER_Diagram.png" alt="Unit 2 Library Management ER Diagram" width="92%" />
</p>
</details>

#### Unit 03 — Student Result Management System (`result_management_db`)

<p align="center">
  <img src="./Unit-3/ss/unit3_1.png" alt="Unit 3 Output 1 - Aggregates, GROUP BY, HAVING, VIEW and INDEX" width="96%" />
</p>
<p align="center">
  <img src="./Unit-3/ss/unit3_2.png" alt="Unit 3 Output 2 - DCL GRANT/REVOKE and TCL SAVEPOINT/ROLLBACK/COMMIT" width="96%" />
</p>

#### Unit 04 — Online Shopping System (`online_shopping_db`)

<p align="center">
  <img src="./Unit-4/ss/unit4_1.png" alt="Unit 4 Output 1 - Committed Purchase Transaction and Stock Update" width="96%" />
</p>
<p align="center">
  <img src="./Unit-4/ss/unit4_2.png" alt="Unit 4 Output 2 - Aborted Purchase Rollback and Final Normalized Order Summary" width="96%" />
</p>

<details>
<summary><strong>Summary — Unit 04 Normalization Pipeline (UNF &rarr; BCNF)</strong> (expand)</summary>

1. **UNF:** `Order_ID, Customer_ID, Customer_Name, Customer_Address, Product_ID, Product_Name, Quantity, Price`
2. **1NF:** `ORDER_1NF (Order_ID [PK], Product_ID [PK], Customer_ID, Customer_Name, Customer_Address, Product_Name, Quantity, Price)`
3. **2NF:** Eliminates partial dependencies into `ORDERS_2NF`, `PRODUCTS_2NF`, and `ORDER_ITEMS_2NF`
4. **3NF &amp; BCNF:** Eliminates transitive dependency `Order_ID -> Customer_ID -> Customer_Name, Customer_Address` into `CUSTOMERS`, `PRODUCTS`, `ORDERS`, and `ORDER_ITEMS` (every determinant is a superkey, so the schema is already in **BCNF**).

</details>

#### Unit 05 — Hospital Management System (`hospital_db` &amp; `HospitalDB`)

<p align="center">
  <img src="./Unit-5/ss/unit5_mysql_1.png" alt="Unit 5 MySQL Output 1 - Stored Procedures sp_InsertPatient and sp_DisplayAppointments" width="96%" />
</p>
<p align="center">
  <img src="./Unit-5/ss/unit5_mysql_2.png" alt="Unit 5 MySQL Output 2 - Trigger Audit Log and GRANT/REVOKE" width="96%" />
</p>
<p align="center">
  <img src="./Unit-5/ss/unit5_mongodb_1.png" alt="Unit 5 MongoDB Output 1 - Database Setup, insertMany and find()" width="96%" />
</p>
<p align="center">
  <img src="./Unit-5/ss/unit5_mongodb_2.png" alt="Unit 5 MongoDB Output 2 - updateOne, findOne and deleteOne" width="96%" />
</p>
<p align="center">
  <img src="./Unit-5/ss/unit5_mongodb_3.png" alt="Unit 5 MongoDB Output 3 - Aggregation Pipelines" width="96%" />
</p>

---

<a id="structure"></a>
## 06 · Repository Structure

```text
Harshal-ERP-RU-25-10559-DBMS-Practicals/
│
├── README.md
├── .gitignore
├── assets/
│   ├── banner.svg
│   ├── roadmap.svg
│   ├── status-ready.svg
│   ├── status-pending.svg
│   └── unit-1.svg ... unit-5.svg
│
├── Unit-1/
│   ├── Unit-1.sql                  # College DB schema, sample data & verification queries
│   ├── ER_Diagram.png              # Chen ER diagram + converted relational schema
│   ├── Documentation.md            # Entities, keys, mapping & Three-Schema Architecture
│   └── ss/
│       └── unit1.png               # Script-evaluated SQL Workbench output view
│
├── Unit-2/
│   ├── Unit-2.sql                  # Library DB schema, integrity constraints & RA queries
│   ├── ER_Diagram.png              # Library Chen ER diagram & N:1 FK mapping
│   ├── Relational_Algebra.md       # Formal sigma, pi & natural join expressions
│   ├── Relational_Algebra.txt      # Plain-text companion file
│   ├── Documentation.md            # Key analysis (PK, CK, FK) & RA operations guide
│   └── ss/
│       └── unit2.png               # Script-evaluated SQL Workbench output view
│
├── Unit-3/
│   ├── Unit-3.sql                  # Student Results SQL, VIEW, INDEX, DCL & TCL
│   ├── Documentation.md            # Task-by-task summary & DCL/TCL notes
│   └── ss/
│       ├── unit3_1.png             # Aggregates, GROUP BY/HAVING, VIEW & INDEX output
│       └── unit3_2.png             # Subqueries, DCL & TCL SAVEPOINT output
│
├── Unit-4/
│   ├── Unit-4.sql                  # BCNF schema, SAVEPOINT/ROLLBACK & purchase txn
│   ├── Normalization.md            # Step-by-step UNF -> 1NF -> 2NF -> 3NF -> BCNF
│   ├── Normalization.txt           # Plain-text companion file
│   ├── Documentation.md            # Normalization summary & ACID analysis
│   └── ss/
│       ├── unit4_1.png             # Committed purchase & stock deduction output
│       └── unit4_2.png             # Aborted purchase rollback & order summary output
│
└── Unit-5/
    ├── Unit-5_MySQL.sql            # Stored procedures, audit trigger, GRANT/REVOKE
    ├── Unit-5_MongoDB.js           # HospitalDB collections, CRUD & $lookup aggregation
    ├── Documentation.md            # Backup/recovery & NoSQL vs. RDBMS comparison
    └── ss/
        ├── unit5_mysql_1.png       # Stored procedures output view
        ├── unit5_mysql_2.png       # Trigger audit log & DCL output view
        ├── unit5_mongodb_1.png     # HospitalDB setup, insertMany & find()
        ├── unit5_mongodb_2.png     # updateOne, findOne & deleteOne
        └── unit5_mongodb_3.png     # Aggregation pipelines ($lookup, $group, $sort)
```

---

<a id="quick-start"></a>
## 07 · Quick Start

### Execute MySQL Scripts (Units 01 – 05)

Run each script sequentially in **MySQL 8.0+** from the repository root (`--table` prints formatted ASCII output tables):

```bash
mysql -u root -p --table < Unit-1/Unit-1.sql
mysql -u root -p --table < Unit-2/Unit-2.sql
mysql -u root -p --table < Unit-3/Unit-3.sql
mysql -u root -p --table < Unit-4/Unit-4.sql
mysql -u root -p --table < Unit-5/Unit-5_MySQL.sql
```

<details>
<summary><strong>Unit 05 Backup &amp; Recovery Commands (<code>mysqldump</code>)</strong></summary>

```bash
# Take full logical backup including stored procedures and triggers
mysqldump -u root -p --routines --triggers hospital_db > Unit-5/hospital_db_backup.sql

# Restore into hospital_db
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS hospital_db;"
mysql -u root -p hospital_db < Unit-5/hospital_db_backup.sql
```

</details>

### Execute MongoDB Script (Unit 05)

Ensure `mongod` is running locally (default `mongodb://127.0.0.1:27017`) and execute via **`mongosh`**:

```bash
mongosh --file Unit-5/Unit-5_MongoDB.js
```

---

<a id="status"></a>
## 08 · Submission Status

> [!IMPORTANT]
> **Verification Summary**  
> All SQL scripts, MongoDB script, ER diagrams, normalization proofs, relational algebra expressions, documentation files, and evaluated output screenshots (`Unit-*/ss/`) are **complete and pushed**.

| Deliverable | Unit 01 | Unit 02 | Unit 03 | Unit 04 | Unit 05 |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **SQL / MongoDB Scripts** | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> |
| **ER Diagram / Theory Docs** | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> |
| **Unit Documentation** | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> |
| **Output Screenshots (`ss/`)** | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> | <img src="./assets/status-ready.svg" alt="Ready"/> |

---

<div align="center">

<sub>Prepared by <strong>Harshal</strong> (<code>RU-25-10559</code>) &nbsp;&bull;&nbsp; 3rd Semester DBMS Practical Assignment &nbsp;&bull;&nbsp; <a href="#overview">Back to top &uarr;</a></sub>

</div>
