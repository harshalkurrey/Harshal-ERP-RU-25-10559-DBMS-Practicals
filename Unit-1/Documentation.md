<div align="center">

<p>
  <a href="../README.md">Repository Home</a> &nbsp;/&nbsp;
  <strong>Unit 01</strong> &nbsp;&bull;&nbsp;
  <a href="../Unit-2/Documentation.md">Unit 02</a> &nbsp;&bull;&nbsp;
  <a href="../Unit-3/Documentation.md">Unit 03</a> &nbsp;&bull;&nbsp;
  <a href="../Unit-4/Documentation.md">Unit 04</a> &nbsp;&bull;&nbsp;
  <a href="../Unit-5/Documentation.md">Unit 05</a>
</p>

<img src="../assets/unit-1.svg" alt="Unit 01 - Introduction to DBMS" width="100%" />

<p>
  <a href="./Unit-1.sql"><code>SQL</code> Unit-1.sql</a> &nbsp;&bull;&nbsp;
  <a href="./ER_Diagram.png"><code>IMG</code> ER_Diagram.png</a> &nbsp;&bull;&nbsp;
  <strong>Student:</strong> Harshal (<code>RU-25-10559</code>)
</p>

</div>

---

## 01 · Objective

Design and implement a relational database for a **College Management System** (`college_db`) starting from conceptual ER modeling, converting the ER diagram into normalized relational tables with primary and foreign key constraints, and mapping the design onto the **Three-Schema Architecture**.

---

## 02 · Identification of Entities and Suitable Attributes

The college management domain is modeled using five core entities:

| # | Entity | Type | Attributes | Primary Key |
|---|---|---|---|---|
| 1 | **DEPARTMENT** | Strong Entity | `Dept_ID`, `Dept_Name`, `Building`, `Office_Phone` | `Dept_ID` |
| 2 | **FACULTY** | Strong Entity | `Faculty_ID`, `Faculty_Name`, `Email`, `Designation`, `Salary`, `Dept_ID` (FK) | `Faculty_ID` |
| 3 | **COURSE** | Strong Entity | `Course_ID`, `Course_Code`, `Course_Title`, `Credits`, `Dept_ID` (FK), `Faculty_ID` (FK) | `Course_ID` |
| 4 | **STUDENT** | Strong Entity | `Student_ID`, `Roll_No`, `Student_Name`, `DOB`, `Gender`, `Email`, `Phone`, `Admission_Year`, `Dept_ID` (FK) | `Student_ID` |
| 5 | **ENROLLMENT** | Associative Entity | `Enrollment_ID`, `Student_ID` (FK), `Course_ID` (FK), `Semester`, `Enrollment_Date`, `Grade` | `Enrollment_ID` |

---

## 03 · Primary Keys, Relationships, and Cardinality

### Relationships Summary

1. **DEPARTMENT `EMPLOYS` FACULTY (`1 : N`)**
   - One department employs many faculty members; each faculty member belongs to exactly one department.
2. **DEPARTMENT `OFFERS` COURSE (`1 : N`)**
   - One department offers multiple courses; each course is administered by one department.
3. **DEPARTMENT `ADMITS` STUDENT (`1 : N`)**
   - One department has many enrolled students; each student belongs to one primary department.
4. **FACULTY `TEACHES` COURSE (`1 : N`)**
   - One faculty member can teach multiple courses; each course section is assigned to a single instructor.
5. **STUDENT `MAKES` ENROLLMENT (`1 : N`) & COURSE `RECEIVES` ENROLLMENT (`1 : N`)**
   - A student can enroll in many courses and a course can have many students (**M : N** conceptual relationship between `STUDENT` and `COURSE`). Modeling **ENROLLMENT** as an associative entity converts the M:N relationship into two **1 : N** relationships and captures descriptive attributes (`Semester`, `Enrollment_Date`, `Grade`).

---

## 04 · ER Diagram

![College Database ER Diagram](./ER_Diagram.png)

> [!NOTE]
> **Diagram Notation:** Rectangles represent strong entities, double rectangles represent associative entities (`ENROLLMENT`), diamonds represent relationships with cardinality ratios (`1 : N`), and ovals represent attributes (solid underline = Primary Key, dashed underline = Foreign Key reference).

---

## 05 · ER-to-Relational Table Conversion

Following standard ER-to-Relational mapping rules:

1. **Strong Entities (`DEPARTMENT`, `FACULTY`, `COURSE`, `STUDENT`)** become separate tables with their simple attributes and identified primary keys.
2. **1 : N Relationships (`EMPLOYS`, `OFFERS`, `ADMITS`, `TEACHES`)** are mapped by placing the Primary Key of the `1`-side entity as a **Foreign Key** in the `N`-side table (`Dept_ID` in `FACULTY`, `COURSE`, and `STUDENT`; `Faculty_ID` in `COURSE`).
3. **Associative Entity / M : N Relationship (`ENROLLMENT`)** becomes a dedicated junction table containing `Enrollment_ID` (PK), `Student_ID` (FK), `Course_ID` (FK), and relationship attributes (`Semester`, `Enrollment_Date`, `Grade`), plus a composite `UNIQUE (Student_ID, Course_ID, Semester)` constraint to prevent duplicate enrollment in the same semester.

### Relational Schema

- `DEPARTMENT (`<u>`Dept_ID`</u>`, Dept_Name, Building, Office_Phone)`
- `FACULTY (`<u>`Faculty_ID`</u>`, Faculty_Name, Email, Designation, Salary, ` *`Dept_ID`*`)`
- `COURSE (`<u>`Course_ID`</u>`, Course_Code, Course_Title, Credits, ` *`Dept_ID`*`, ` *`Faculty_ID`*`)`
- `STUDENT (`<u>`Student_ID`</u>`, Roll_No, Student_Name, DOB, Gender, Email, Phone, Admission_Year, ` *`Dept_ID`*`)`
- `ENROLLMENT (`<u>`Enrollment_ID`</u>`, ` *`Student_ID`*`, ` *`Course_ID`*`, Semester, Enrollment_Date, Grade)`

*(Underlined = Primary Key; Italicized = Foreign Key)*

---

## 06 · Primary Key and Foreign Key Constraints Implemented

| Table | Primary Key | Foreign Key(s) & Referential Actions | Additional Constraints |
|---|---|---|---|
| `DEPARTMENT` | `Dept_ID` | — | `Dept_Name` (`UNIQUE`, `NOT NULL`) |
| `FACULTY` | `Faculty_ID` | `Dept_ID` → `DEPARTMENT(Dept_ID)` (`ON UPDATE CASCADE ON DELETE RESTRICT`) | `Email` (`UNIQUE`), `Salary > 0` (`CHECK`) |
| `COURSE` | `Course_ID` | `Dept_ID` → `DEPARTMENT(Dept_ID)`, `Faculty_ID` → `FACULTY(Faculty_ID)` (`ON UPDATE CASCADE ON DELETE RESTRICT`) | `Course_Code` (`UNIQUE`), `Credits BETWEEN 1 AND 6` (`CHECK`) |
| `STUDENT` | `Student_ID` | `Dept_ID` → `DEPARTMENT(Dept_ID)` (`ON UPDATE CASCADE ON DELETE RESTRICT`) | `Roll_No` (`UNIQUE`), `Email` (`UNIQUE`) |
| `ENROLLMENT` | `Enrollment_ID` | `Student_ID` → `STUDENT(Student_ID)` (`ON DELETE CASCADE`), `Course_ID` → `COURSE(Course_ID)` (`ON DELETE RESTRICT`) | `UNIQUE(Student_ID, Course_ID, Semester)`, `Semester BETWEEN 1 AND 8` |

The full executable SQL script is available in [`Unit-1.sql`](./Unit-1.sql).

---

## 07 · Three-Schema Architecture (Using the College Database Example)

The **ANSI-SPARC Three-Schema Architecture** separates user applications from the physical database through three levels of abstraction:

```
+-------------------------------------------------------------------+
|  EXTERNAL LEVEL (User Views)                                      |
|  - Student Portal View: (Roll_No, Course_Code, Course_Title, Grade)|
|  - Payroll / HR View:   (Faculty_ID, Faculty_Name, Salary)        |
+-------------------------------------------------------------------+
                 ^  External / Conceptual Mapping
                 v  (Logical Data Independence)
+-------------------------------------------------------------------+
|  CONCEPTUAL LEVEL (Logical Community Schema)                      |
|  - Tables: DEPARTMENT, FACULTY, COURSE, STUDENT, ENROLLMENT       |
|  - Relationships, PKs, FKs, CHECK & UNIQUE integrity rules        |
+-------------------------------------------------------------------+
                 ^  Conceptual / Internal Mapping
                 v  (Physical Data Independence)
+-------------------------------------------------------------------+
|  INTERNAL LEVEL (Physical Storage)                                |
|  - InnoDB tablespace files (.ibd), B+ Tree primary & FK indexes   |
|  - Data pages, row compression, disk blocks on storage            |
+-------------------------------------------------------------------+
```

1. **External Level (View Level):**
   - Describes only the portion of `college_db` relevant to a particular user group while hiding sensitive or unrelated columns.
   - *College Example:* A **Student Grade Portal** view shows `Roll_No`, `Student_Name`, `Course_Title`, `Semester`, and `Grade` without exposing `FACULTY.Salary` or `STUDENT.Phone`. Meanwhile, an **HR/Accounts View** exposes `FACULTY.Salary` without displaying student grades.
2. **Conceptual Level (Logical Level):**
   - Describes the overall logical structure of the entire `college_db` for all users—entities (`DEPARTMENT`, `FACULTY`, `COURSE`, `STUDENT`, `ENROLLMENT`), data types (`INT`, `VARCHAR`, `DECIMAL`), relationships, and integrity constraints (`PRIMARY KEY`, `FOREIGN KEY`, `CHECK`).
3. **Internal Level (Physical Level):**
   - Describes how data is physically stored on disk in MySQL's **InnoDB** storage engine—tablespace files (`college_db/*.ibd`), clustered B+ Tree index organization on `Student_ID` / `Dept_ID`, secondary index storage for `UNIQUE` columns (`Roll_No`, `Email`), buffer pool caching, and row formats.

### Data Independence in `college_db`
- **Logical Data Independence:** Adding a new column such as `Scholarship_Status` to `STUDENT` at the conceptual level does not break existing External Views that project only `Roll_No`, `Student_Name`, and `Grade`.
- **Physical Data Independence:** Creating a new secondary index on `ENROLLMENT(Course_ID)` or relocating MySQL's data directory to an SSD at the internal level speeds up queries without altering any SQL table definition or application view.

---

## 08 · Execution Output Screenshot

<p><img src="../assets/status-pending.svg" alt="Pending" /></p>

> [!IMPORTANT]
> **Pending MySQL 8.0 Execution:** Genuine `Output_Screenshot.png` will be captured and added to this folder once MySQL client authentication is configured.

---

<div align="center">
  <a href="../README.md">Repository Home</a> &nbsp;&bull;&nbsp; <a href="../Unit-2/Documentation.md">Next: Unit 02 &rarr;</a>
</div>
