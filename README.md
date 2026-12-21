<div align="center">

<img src="./assets/banner.svg" alt="DBMS Practical Assignment Banner" width="100%" />

<br />

[![Student](https://img.shields.io/badge/Student-Harshal-0EA5E9?style=for-the-badge&logo=bookstack&logoColor=white)](#-student-profile)
[![Roll Number](https://img.shields.io/badge/Roll_No-RU--25--10559-6366F1?style=for-the-badge)](#-student-profile)
[![Semester](https://img.shields.io/badge/Semester-3rd_Semester-10B981?style=for-the-badge)](#-project-overview)
[![MySQL](https://img.shields.io/badge/MySQL-8.0_InnoDB-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](#-tech-stack)
[![MongoDB](https://img.shields.io/badge/MongoDB-mongosh-47A248?style=for-the-badge&logo=mongodb&logoColor=white)](#-tech-stack)

<p>
  <a href="#-project-overview">Overview</a> •
  <a href="#-curriculum-roadmap">Roadmap</a> •
  <a href="#-practicals-showcase">Practicals</a> •
  <a href="#-repository-structure">Structure</a> •
  <a href="#-quick-start">Quick Start</a> •
  <a href="#-submission-status">Status</a>
</p>

</div>

---

## 📋 Project Overview

A structured, end-to-end **Database Management System (DBMS)** practical repository for the **3rd Semester** curriculum. Every unit pairs **conceptual database theory** (ER diagrams, Relational Algebra, Functional Dependencies, 1NF–BCNF normalization, ACID guarantees) with **production-clean SQL (`MySQL 8.0`) and NoSQL (`MongoDB`) implementations**.

> [!NOTE]
> **Academic Submission Details**  
> This repository implements all **5 practical assignments** in full—including Chen-notation ER diagrams, step-by-step normalization proofs, stored procedures, triggers, DCL/TCL security demonstrations, and MongoDB aggregation pipelines.

---

## 👤 Student Profile

| Attribute | Details |
| :--- | :--- |
| **Student Name** | **Harshal** |
| **Roll / ERP Number** | `RU-25-10559` |
| **Course & Semester** | Database Management System (DBMS) — **3rd Semester** |
| **GitHub Repository** | [`Harshal-ERP-RU-25-10559-DBMS-Practicals`](https://github.com/harshalkurrey/Harshal-ERP-RU-25-10559-DBMS-Practicals) *(Public)* |

---

## 🛠️ Tech Stack

| Layer | Technology | Role in Repository |
| :--- | :--- | :--- |
| **Relational DBMS** | **MySQL 8.0 (`InnoDB`)** | DDL, DML, Constraints, Views, Indexes, Joins, Transactions, Stored Procedures, Triggers, DCL |
| **NoSQL DBMS** | **MongoDB (`mongosh`)** | Document collections, CRUD operations, `$lookup` & `$group` aggregation pipelines |
| **Conceptual Modeling** | **Chen ER Notation** | Entities, attributes, primary/foreign keys, associative entities, and cardinality ratios |
| **Formal Foundations** | **Relational Algebra & Normalization** | $\sigma$, $\pi$, $\bowtie$ expressions and formal UNF → 1NF → 2NF → 3NF → BCNF decomposition |
| **Documentation** | **GitHub Flavored Markdown** | Unit-wise guides, schema tables, sample queries, and execution instructions |

---

## 🗺️ Curriculum Roadmap

```mermaid
flowchart LR
    U1["Unit 1<br/>College DB<br/>(ER Model & 3-Schema)"] --> U2["Unit 2<br/>Library DB<br/>(Keys & Rel. Algebra)"]
    U2 --> U3["Unit 3<br/>Result System<br/>(SQL, Views, DCL/TCL)"]
    U3 --> U4["Unit 4<br/>Online Shopping<br/>(BCNF & ACID Txns)"]
    U4 --> U5["Unit 5<br/>Hospital System<br/>(Triggers & MongoDB)"]
```

---

## 📚 Practicals Showcase

<table>
  <thead>
    <tr>
      <th width="110">Unit</th>
      <th width="230">Domain &amp; Database</th>
      <th>Key Concepts Implemented</th>
      <th width="230">Quick Links</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong><a href="./Unit-1/">Unit 1</a></strong></td>
      <td><strong>College Management</strong><br/><code>college_db</code></td>
      <td>
        • 5 entities: <code>DEPARTMENT</code>, <code>FACULTY</code>, <code>COURSE</code>, <code>STUDENT</code>, <code>ENROLLMENT</code><br/>
        • Chen ER diagram &amp; ER-to-Relational mapping<br/>
        • Primary/Foreign Key constraints &amp; Three-Schema Architecture
      </td>
      <td>
        📄 <a href="./Unit-1/Unit-1.sql">Unit-1.sql</a><br/>
        🖼️ <a href="./Unit-1/ER_Diagram.png">ER_Diagram.png</a><br/>
        📘 <a href="./Unit-1/Documentation.md">Documentation.md</a>
      </td>
    </tr>
    <tr>
      <td><strong><a href="./Unit-2/">Unit 2</a></strong></td>
      <td><strong>Library Management</strong><br/><code>library_db</code></td>
      <td>
        • <code>STUDENT</code>, <code>BOOK</code>, and <code>ISSUE</code> relations<br/>
        • Primary, Candidate &amp; Foreign Key analysis<br/>
        • Selection (σ), Projection (π), Join (⋈) expressions &amp; SQL equivalents
      </td>
      <td>
        📄 <a href="./Unit-2/Unit-2.sql">Unit-2.sql</a><br/>
        🖼️ <a href="./Unit-2/ER_Diagram.png">ER_Diagram.png</a><br/>
        ∑ <a href="./Unit-2/Relational_Algebra.md">Relational_Algebra.md</a><br/>
        📘 <a href="./Unit-2/Documentation.md">Documentation.md</a>
      </td>
    </tr>
    <tr>
      <td><strong><a href="./Unit-3/">Unit 3</a></strong></td>
      <td><strong>Student Results</strong><br/><code>result_management_db</code></td>
      <td>
        • 10+ student records across <code>STUDENT</code>, <code>SUBJECT</code>, <code>RESULT</code><br/>
        • <code>PK</code>, <code>FK</code>, <code>UNIQUE</code>, <code>NOT NULL</code>, Aggregates, <code>GROUP BY</code>/<code>HAVING</code><br/>
        • <code>VIEW</code>, <code>INDEX</code>, <code>JOIN</code>, Subqueries, DCL (<code>GRANT</code>/<code>REVOKE</code>) &amp; TCL
      </td>
      <td>
        📄 <a href="./Unit-3/Unit-3.sql">Unit-3.sql</a><br/>
        📘 <a href="./Unit-3/Documentation.md">Documentation.md</a>
      </td>
    </tr>
    <tr>
      <td><strong><a href="./Unit-4/">Unit 4</a></strong></td>
      <td><strong>Online Shopping</strong><br/><code>online_shopping_db</code></td>
      <td>
        • Full decomposition: UNF → 1NF → 2NF → 3NF → BCNF check<br/>
        • <code>START TRANSACTION</code>, <code>COMMIT</code>, <code>ROLLBACK</code>, <code>SAVEPOINT</code><br/>
        • Purchase &amp; stock update workflow mapped to ACID properties
      </td>
      <td>
        📄 <a href="./Unit-4/Unit-4.sql">Unit-4.sql</a><br/>
        📐 <a href="./Unit-4/Normalization.md">Normalization.md</a><br/>
        📘 <a href="./Unit-4/Documentation.md">Documentation.md</a>
      </td>
    </tr>
    <tr>
      <td><strong><a href="./Unit-5/">Unit 5</a></strong></td>
      <td><strong>Hospital Management</strong><br/><code>hospital_db</code> &amp; <code>HospitalDB</code></td>
      <td>
        • <strong>MySQL:</strong> Stored procedures, <code>AFTER INSERT</code> audit trigger, users, <code>GRANT</code>/<code>REVOKE</code>, <code>mysqldump</code> backup<br/>
        • <strong>MongoDB:</strong> <code>patients</code>, <code>doctors</code>, <code>appointments</code> CRUD &amp; aggregation
      </td>
      <td>
        🐬 <a href="./Unit-5/Unit-5_MySQL.sql">Unit-5_MySQL.sql</a><br/>
        🍃 <a href="./Unit-5/Unit-5_MongoDB.js">Unit-5_MongoDB.js</a><br/>
        📘 <a href="./Unit-5/Documentation.md">Documentation.md</a>
      </td>
    </tr>
  </tbody>
</table>

### 🖼️ Interactive Diagram & Proof Previews

<details>
<summary><strong>Preview Unit 1 ER Diagram — College Management System</strong> (click to expand)</summary>
<br/>
<p align="center">
  <img src="./Unit-1/ER_Diagram.png" alt="Unit 1 College Management ER Diagram" width="92%" />
</p>
</details>

<details>
<summary><strong>Preview Unit 2 ER Diagram — Library Management System</strong> (click to expand)</summary>
<br/>
<p align="center">
  <img src="./Unit-2/ER_Diagram.png" alt="Unit 2 Library Management ER Diagram" width="92%" />
</p>
</details>

<details>
<summary><strong>Quick Summary — Unit 4 Normalization Pipeline (UNF → BCNF)</strong> (click to expand)</summary>

1. **UNF:** `Order_ID, Customer_ID, Customer_Name, Customer_Address, Product_ID, Product_Name, Quantity, Price`
2. **1NF:** `ORDER_1NF (Order_ID [PK], Product_ID [PK], Customer_ID, Customer_Name, Customer_Address, Product_Name, Quantity, Price)`
3. **2NF:** Removes partial dependencies into `ORDERS_2NF`, `PRODUCTS_2NF`, and `ORDER_ITEMS_2NF`
4. **3NF & BCNF:** Removes transitive dependency `Order_ID → Customer_ID → Customer_Name, Customer_Address` into `CUSTOMERS`, `PRODUCTS`, `ORDERS`, and `ORDER_ITEMS` (every determinant is a superkey → already in **BCNF**).

</details>

---

## 📁 Repository Structure

```text
Harshal-ERP-RU-25-10559-DBMS-Practicals/
│
├── README.md
├── .gitignore
├── assets/
│   └── banner.svg
│
├── Unit-1/
│   ├── Unit-1.sql                  # College DB schema, sample data & verification queries
│   ├── ER_Diagram.png              # Chen ER diagram + converted relational schema
│   ├── Documentation.md            # Entities, keys, mapping & Three-Schema Architecture
│   └── Output_Screenshot.png       # (Pending local execution)
│
├── Unit-2/
│   ├── Unit-2.sql                  # Library DB schema, integrity constraints & RA queries
│   ├── ER_Diagram.png              # Library Chen ER diagram & N:1 FK mapping
│   ├── Relational_Algebra.md       # Formal sigma, pi & natural join expressions
│   ├── Relational_Algebra.txt      # Plain-text companion file
│   ├── Documentation.md            # Key analysis (PK, CK, FK) & RA operations guide
│   └── Output_Screenshot.png       # (Pending local execution)
│
├── Unit-3/
│   ├── Unit-3.sql                  # Student Results SQL, VIEW, INDEX, DCL & TCL
│   ├── Documentation.md            # Task-by-task summary & DCL/TCL notes
│   └── Output_Screenshot.png       # (Pending local execution)
│
├── Unit-4/
│   ├── Unit-4.sql                  # BCNF schema, SAVEPOINT/ROLLBACK & purchase txn
│   ├── Normalization.md            # Step-by-step UNF -> 1NF -> 2NF -> 3NF -> BCNF
│   ├── Normalization.txt           # Plain-text companion file
│   ├── Documentation.md            # Normalization summary & ACID analysis
│   └── Output_Screenshot.png       # (Pending local execution)
│
└── Unit-5/
    ├── Unit-5_MySQL.sql            # Stored procedures, audit trigger, GRANT/REVOKE
    ├── Unit-5_MongoDB.js           # HospitalDB collections, CRUD & $lookup aggregation
    ├── Documentation.md            # Backup/recovery & NoSQL vs. RDBMS comparison
    └── Output_Screenshot.png       # (Pending local execution)
```

---

## ⚡ Quick Start

### 1. Execute MySQL Scripts (Units 1 – 5)

Run each script sequentially in **MySQL 8.0+** from the repository root (`--table` prints formatted ASCII output tables):

```bash
mysql -u root -p --table < Unit-1/Unit-1.sql
mysql -u root -p --table < Unit-2/Unit-2.sql
mysql -u root -p --table < Unit-3/Unit-3.sql
mysql -u root -p --table < Unit-4/Unit-4.sql
mysql -u root -p --table < Unit-5/Unit-5_MySQL.sql
```

<details>
<summary><strong>Unit 5 Backup &amp; Recovery Commands (<code>mysqldump</code>)</strong></summary>

```bash
# Take full logical backup including stored procedures and triggers
mysqldump -u root -p --routines --triggers hospital_db > Unit-5/hospital_db_backup.sql

# Restore into hospital_db
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS hospital_db;"
mysql -u root -p hospital_db < Unit-5/hospital_db_backup.sql
```

</details>

### 2. Execute MongoDB Script (Unit 5)

Ensure `mongod` is running locally (default `mongodb://127.0.0.1:27017`) and execute via **`mongosh`**:

```bash
mongosh --file Unit-5/Unit-5_MongoDB.js
```

---

## 📊 Submission Status

> [!IMPORTANT]
> **Current Verification Checklist**  
> All SQL scripts, MongoDB script, ER diagrams, normalization proofs, relational algebra expressions, and documentation files are **complete and pushed**. Live database execution screenshots (`Output_Screenshot.png`) are queued for the next commit once MySQL authentication and MongoDB are configured.

| Deliverable | Unit 1 | Unit 2 | Unit 3 | Unit 4 | Unit 5 |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **SQL / MongoDB Scripts** | ✅ | ✅ | ✅ | ✅ | ✅ |
| **ER Diagram / Theory Docs** | ✅ | ✅ | ✅ | ✅ | ✅ |
| **Unit Documentation (`Documentation.md`)** | ✅ | ✅ | ✅ | ✅ | ✅ |
| **Execution Screenshot (`Output_Screenshot.png`)** | ⏳ | ⏳ | ⏳ | ⏳ | ⏳ |

---

<div align="center">

<sub>Prepared by <strong>Harshal</strong> (<code>RU-25-10559</code>) • 3rd Semester DBMS Practical Assignment • <a href="#-project-overview">Back to top ↑</a></sub>

</div>
