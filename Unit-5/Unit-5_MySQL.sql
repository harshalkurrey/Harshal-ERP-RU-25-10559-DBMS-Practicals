-- ============================================================================
-- Unit 5: Database Programming, Security and Modern Database Applications
-- Practical 5 (Part A): Hospital Management System Using MySQL
--   - Stored Procedures, Triggers, Audit Logging, DCL (GRANT/REVOKE), Backup
-- Student Name: Harshal | Roll Number: RU-25-10559
-- Target DBMS : MySQL 8.0+
-- ============================================================================

-- 1. Create and select Hospital Database
DROP DATABASE IF EXISTS hospital_db;
CREATE DATABASE hospital_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE hospital_db;

-- 2. Create Core Tables
-- PATIENT (Patient_ID, Patient_Name, Age, Gender)
CREATE TABLE PATIENT (
    Patient_ID   INT                              AUTO_INCREMENT PRIMARY KEY,
    Patient_Name VARCHAR(100)                     NOT NULL,
    Age          INT                              NOT NULL,
    Gender       ENUM('Male', 'Female', 'Other')  NOT NULL,
    CONSTRAINT chk_patient_age CHECK (Age BETWEEN 0 AND 120)
) ENGINE=InnoDB;

-- DOCTOR (Doctor_ID, Doctor_Name, Specialization)
CREATE TABLE DOCTOR (
    Doctor_ID      INT          AUTO_INCREMENT PRIMARY KEY,
    Doctor_Name    VARCHAR(100) NOT NULL,
    Specialization VARCHAR(80)  NOT NULL
) ENGINE=InnoDB;

-- APPOINTMENT (Appointment_ID, Patient_ID, Doctor_ID, Appointment_Date)
CREATE TABLE APPOINTMENT (
    Appointment_ID   INT  AUTO_INCREMENT PRIMARY KEY,
    Patient_ID       INT  NOT NULL,
    Doctor_ID        INT  NOT NULL,
    Appointment_Date DATE NOT NULL,
    CONSTRAINT fk_appt_patient
        FOREIGN KEY (Patient_ID) REFERENCES PATIENT(Patient_ID)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_appt_doctor
        FOREIGN KEY (Doctor_ID) REFERENCES DOCTOR(Doctor_ID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Audit Log Table populated automatically by Trigger (Task 3)
CREATE TABLE APPOINTMENT_AUDIT_LOG (
    Audit_ID         INT          AUTO_INCREMENT PRIMARY KEY,
    Appointment_ID   INT          NOT NULL,
    Patient_ID       INT          NOT NULL,
    Doctor_ID        INT          NOT NULL,
    Appointment_Date DATE         NOT NULL,
    Action_Type      VARCHAR(20)  NOT NULL,
    Logged_At        TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Logged_By        VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- ============================================================================
-- TASK 1: Stored Procedure to Insert Patient Details
-- ============================================================================
DELIMITER //

CREATE PROCEDURE sp_InsertPatient (
    IN p_Patient_Name VARCHAR(100),
    IN p_Age          INT,
    IN p_Gender       VARCHAR(10)
)
BEGIN
    INSERT INTO PATIENT (Patient_Name, Age, Gender)
    VALUES (p_Patient_Name, p_Age, p_Gender);

    SELECT LAST_INSERT_ID() AS New_Patient_ID,
           p_Patient_Name   AS Patient_Name,
           p_Age            AS Age,
           p_Gender         AS Gender,
           'Patient inserted successfully' AS Status;
END //

-- ============================================================================
-- TASK 2: Stored Procedure to Display Appointment Details
-- ============================================================================
CREATE PROCEDURE sp_DisplayAppointments ()
BEGIN
    SELECT
        a.Appointment_ID,
        a.Appointment_Date,
        p.Patient_ID,
        p.Patient_Name,
        p.Age,
        p.Gender,
        d.Doctor_ID,
        d.Doctor_Name,
        d.Specialization
    FROM APPOINTMENT a
    INNER JOIN PATIENT p ON a.Patient_ID = p.Patient_ID
    INNER JOIN DOCTOR d  ON a.Doctor_ID  = d.Doctor_ID
    ORDER BY a.Appointment_Date, a.Appointment_ID;
END //

-- ============================================================================
-- TASK 3: Trigger to Maintain Appointment Audit Log on INSERT
-- ============================================================================
CREATE TRIGGER trg_After_Appointment_Insert
AFTER INSERT ON APPOINTMENT
FOR EACH ROW
BEGIN
    INSERT INTO APPOINTMENT_AUDIT_LOG (
        Appointment_ID,
        Patient_ID,
        Doctor_ID,
        Appointment_Date,
        Action_Type,
        Logged_By
    )
    VALUES (
        NEW.Appointment_ID,
        NEW.Patient_ID,
        NEW.Doctor_ID,
        NEW.Appointment_Date,
        'INSERT',
        CURRENT_USER()
    );
END //

DELIMITER ;

-- ============================================================================
-- Populate Sample Data & Execute Stored Procedures / Trigger
-- ============================================================================

INSERT INTO DOCTOR (Doctor_Name, Specialization) VALUES
('Dr. Arvind Mehta',   'Cardiology'),
('Dr. Priya Deshmukh', 'Neurology'),
('Dr. Rajesh Nair',    'Orthopedics'),
('Dr. Sneha Kulkarni', 'Pediatrics'),
('Dr. Vikram Rao',     'General Medicine');

-- Insert initial patients directly, then add patients via stored procedure
INSERT INTO PATIENT (Patient_Name, Age, Gender) VALUES
('Harshal',       20, 'Male'),
('Ananya Sharma', 34, 'Female'),
('Rohan Verma',   45, 'Male'),
('Meera Joshi',   62, 'Female');

-- Task 1 Execution: Call Stored Procedure sp_InsertPatient
CALL sp_InsertPatient('Aditya Patel', 28, 'Male');
CALL sp_InsertPatient('Kavita Iyer',  51, 'Female');

-- Insert Appointments (Automatically fires trg_After_Appointment_Insert!)
INSERT INTO APPOINTMENT (Patient_ID, Doctor_ID, Appointment_Date) VALUES
(1, 1, '2026-10-05'),
(2, 2, '2026-10-06'),
(3, 3, '2026-10-06'),
(4, 1, '2026-10-07'),
(5, 5, '2026-10-08'),
(6, 4, '2026-10-09');

-- Task 2 Execution: Call Stored Procedure sp_DisplayAppointments
CALL sp_DisplayAppointments();

-- Task 3 Verification: Inspect Appointment Audit Log populated by Trigger
SELECT
    Audit_ID,
    Appointment_ID,
    Patient_ID,
    Doctor_ID,
    Appointment_Date,
    Action_Type,
    Logged_At,
    Logged_By
FROM APPOINTMENT_AUDIT_LOG
ORDER BY Audit_ID;

-- ============================================================================
-- TASK 4: User Creation and Privilege Management (GRANT and REVOKE)
-- ============================================================================

DROP USER IF EXISTS 'hospital_staff'@'localhost';
DROP USER IF EXISTS 'hospital_readonly'@'localhost';

CREATE USER 'hospital_staff'@'localhost' IDENTIFIED BY 'Staff@123';
CREATE USER 'hospital_readonly'@'localhost' IDENTIFIED BY 'ReadOnly@123';

-- Grant privileges
GRANT SELECT, INSERT, UPDATE ON hospital_db.PATIENT TO 'hospital_staff'@'localhost';
GRANT SELECT, INSERT ON hospital_db.APPOINTMENT TO 'hospital_staff'@'localhost';
GRANT EXECUTE ON PROCEDURE hospital_db.sp_InsertPatient TO 'hospital_staff'@'localhost';
GRANT EXECUTE ON PROCEDURE hospital_db.sp_DisplayAppointments TO 'hospital_staff'@'localhost';

GRANT SELECT ON hospital_db.* TO 'hospital_readonly'@'localhost';

-- Inspect granted privileges
SHOW GRANTS FOR 'hospital_staff'@'localhost';
SHOW GRANTS FOR 'hospital_readonly'@'localhost';

-- Revoke UPDATE privilege on PATIENT from hospital_staff
REVOKE UPDATE ON hospital_db.PATIENT FROM 'hospital_staff'@'localhost';

-- Verify updated privileges after REVOKE
SHOW GRANTS FOR 'hospital_staff'@'localhost';

-- ============================================================================
-- TASK 5: Database Backup & Recovery Commands (Run in OS Shell / Terminal)
-- ============================================================================
-- Logical Backup (including stored procedures and triggers):
--   mysqldump -u root -p --routines --triggers hospital_db > hospital_db_backup.sql
--
-- Recovery / Restore:
--   mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS hospital_db;"
--   mysql -u root -p hospital_db < hospital_db_backup.sql
-- ============================================================================
