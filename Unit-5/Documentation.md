<div align="center">

<p>
  <a href="../README.md">Repository Home</a> &nbsp;/&nbsp;
  <a href="../Unit-1/Documentation.md">Unit 01</a> &nbsp;&bull;&nbsp;
  <a href="../Unit-2/Documentation.md">Unit 02</a> &nbsp;&bull;&nbsp;
  <a href="../Unit-3/Documentation.md">Unit 03</a> &nbsp;&bull;&nbsp;
  <a href="../Unit-4/Documentation.md">Unit 04</a> &nbsp;&bull;&nbsp;
  <strong>Unit 05</strong>
</p>

<img src="../assets/unit-5.svg" alt="Unit 05 - DB Programming, Security and NoSQL" width="100%" />

<p>
  <a href="./Unit-5_MySQL.sql"><code>SQL</code> Unit-5_MySQL.sql</a> &nbsp;&bull;&nbsp;
  <a href="./Unit-5_MongoDB.js"><code>MQL</code> Unit-5_MongoDB.js</a> &nbsp;&bull;&nbsp;
  <strong>Student:</strong> Harshal (<code>RU-25-10559</code>)
</p>

</div>

---

## 01 · Part A — MySQL Implementation (`Unit-5_MySQL.sql`)

### 1. Schema Design (`hospital_db`)
- **`PATIENT`** (`Patient_ID` [PK, `AUTO_INCREMENT`], `Patient_Name`, `Age`, `Gender`)
- **`DOCTOR`** (`Doctor_ID` [PK, `AUTO_INCREMENT`], `Doctor_Name`, `Specialization`)
- **`APPOINTMENT`** (`Appointment_ID` [PK, `AUTO_INCREMENT`], `Patient_ID` [FK], `Doctor_ID` [FK], `Appointment_Date`)
- **`APPOINTMENT_AUDIT_LOG`** (`Audit_ID` [PK], `Appointment_ID`, `Patient_ID`, `Doctor_ID`, `Appointment_Date`, `Action_Type`, `Logged_At`, `Logged_By`)

### 2. Stored Procedures & Trigger
- **`sp_InsertPatient(p_Patient_Name, p_Age, p_Gender)`:** Inserts a new patient record into `PATIENT` and returns `LAST_INSERT_ID()` along with confirmation details.
- **`sp_DisplayAppointments()`:** Joins `APPOINTMENT`, `PATIENT`, and `DOCTOR` to present full scheduled appointment details sorted by date.
- **`trg_After_Appointment_Insert` (`AFTER INSERT ON APPOINTMENT`):** Automatically inserts an audit record into `APPOINTMENT_AUDIT_LOG` capturing the new appointment details, action type (`INSERT`), timestamp, and `CURRENT_USER()` whenever an appointment is scheduled.

### 3. Security & Privilege Management (`GRANT` and `REVOKE`)
Created two role-based database accounts in [`Unit-5_MySQL.sql`](./Unit-5_MySQL.sql):
- **`'hospital_staff'@'localhost'`:** Granted `SELECT, INSERT, UPDATE` on `PATIENT`, `SELECT, INSERT` on `APPOINTMENT`, and `EXECUTE` on stored procedures; later `REVOKE UPDATE ON hospital_db.PATIENT` demonstrates least-privilege restriction.
- **`'hospital_readonly'@'localhost'`:** Granted read-only `SELECT` access across `hospital_db.*`.

### 4. Database Backup and Recovery Strategy

Database backup protects against hardware failures, accidental `DROP`/`DELETE` errors, and corruption.

#### Types of Backups
1. **Logical Backup (`mysqldump`):** Exports SQL `CREATE` and `INSERT` statements (plus `--routines` and `--triggers`) into a portable `.sql` file.
2. **Physical Backup:** Copies raw InnoDB data files and tablespaces directly (e.g., MySQL Enterprise Backup or cold file copy when server is stopped).
3. **Binary Log / Point-in-Time Recovery (PITR):** Replays incremental `mysqlbinlog` events recorded after the last full backup up to the exact timestamp before a failure.

#### Sample Backup & Recovery Workflow (for `hospital_db`)
1. **Take a Full Logical Backup (including stored procedures and triggers):**
   ```bash
   mysqldump -u root -p --routines --triggers hospital_db > hospital_db_backup.sql
   ```
2. **Simulate Disaster (accidental drop or data loss):**
   ```sql
   DROP DATABASE hospital_db;
   ```
3. **Recover / Restore the Database from Backup:**
   ```bash
   mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS hospital_db;"
   mysql -u root -p hospital_db < hospital_db_backup.sql
   ```
4. **Verify Restoration:** Check `SHOW TABLES;`, `CALL sp_DisplayAppointments();`, and `SELECT * FROM APPOINTMENT_AUDIT_LOG;`.

---

## 02 · Part B — MongoDB Implementation (`Unit-5_MongoDB.js`)

Implemented for **`HospitalDB`** using `mongosh` in [`Unit-5_MongoDB.js`](./Unit-5_MongoDB.js):
1. **Database & Collections:** Switches to `HospitalDB` via `db.getSiblingDB("HospitalDB")` and creates `patients`, `doctors`, and `appointments`.
2. **Sample Data (`insertMany`):** Inserts **6** patient documents, **5** doctor documents, and **6** appointment documents (5 active + 1 cancelled test record deleted in step 5, leaving ≥ 5 documents in every collection).
3. **Querying (`find()`):** Retrieves all patients and filters patients with `age >= 30` using projection and `.sort({ age: 1 })`.
4. **Update & Delete (`updateOne`, `deleteOne`):** Updates `patient_id: 1` (`admitted: true, age: 21`) and deletes cancelled `appointment_id: 1006`.
5. **Aggregation Pipelines (`aggregate()`):**
   - Pipeline A uses `$lookup`, `$unwind`, `$group`, and `$sort` across `appointments` and `doctors` to calculate appointment counts and total consultation revenue per doctor.
   - Pipeline B groups `patients` by `gender` computing count, average age (`$avg` + `$round`), min age, and max age.

### Advantages of NoSQL Databases over Relational Databases

| Aspect | Relational DBMS (e.g., MySQL) | NoSQL DBMS (e.g., MongoDB) |
|---|---|---|
| **Schema Flexibility** | Rigid predefined schema; `ALTER TABLE` migrations required for new attributes. | Dynamic/flexible BSON schema; e.g., a patient document can store optional `allergies` or `insurance` nested fields without altering other records. |
| **Data Modeling & Joins** | Normalized across multiple tables; requires `JOIN` queries to reconstruct records. | Related fields (e.g., vitals history or prescriptions) can be embedded directly inside a single document for fast single-read retrieval. |
| **Horizontal Scalability** | Primarily scales vertically (larger CPU/RAM); sharding requires complex setup. | Built-in horizontal scaling (sharding and replica sets) across commodity servers for high-volume workloads. |
| **Developer Velocity** | Requires ORM/object-relational mapping between code objects and SQL rows. | JSON/BSON documents map directly to application objects in JavaScript, Python, and REST/GraphQL APIs. |
| **Unstructured & Semi-Structured Data** | Awkward fit for variable medical notes, IoT sensor streams, or nested logs. | Naturally handles nested arrays, polymorphic records, and semi-structured clinical event logs. |

---

## 03 · Execution Output Screenshot

<p><img src="../assets/status-pending.svg" alt="Pending" /></p>

> [!IMPORTANT]
> **Pending MySQL 8.0 & MongoDB Execution:** Genuine `Output_Screenshot.png` (and sample `mysqldump` backup) will be captured and added to this folder once MySQL authentication and MongoDB environment setup are completed.

---

<div align="center">
  <a href="../Unit-4/Documentation.md">&larr; Previous: Unit 04</a> &nbsp;&bull;&nbsp; <a href="../README.md">Repository Home</a>
</div>
