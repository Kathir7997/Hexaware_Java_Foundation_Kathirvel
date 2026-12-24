DROP DATABASE IF EXISTS hospital_temp_db;
CREATE DATABASE hospital_temp_db;
USE hospital_temp_db;

CREATE TABLE temp_wards (
    ward_id INT AUTO_INCREMENT PRIMARY KEY,
    ward_name VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

RENAME TABLE temp_wards TO hospital_wards;
DROP DATABASE hospital_temp_db;
CREATE DATABASE hospital_temp_db;

DROP DATABASE IF EXISTS hospital_records_db;
CREATE DATABASE hospital_records_db;
USE hospital_records_db;

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(80) NOT NULL UNIQUE,
    floor_no INT NOT NULL DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    license_no VARCHAR(30) NOT NULL UNIQUE,
    CONSTRAINT fk_doc_dept FOREIGN KEY (department_id) REFERENCES departments(department_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE visits (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(200) NOT NULL,
    prescription VARCHAR(250) NOT NULL,
    CONSTRAINT chk_visit_date CHECK (visit_date >= '2020-01-01'),
    CONSTRAINT fk_visit_patient FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_visit_doctor FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    CONSTRAINT chk_bill_nonneg CHECK (bill_amount >= 0.00),
    CONSTRAINT chk_bill_status CHECK (status IN ('OPEN', 'PAID', 'CANCELLED')),
    CONSTRAINT fk_bill_visit FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

/*
output
hospital_temp_db created, temp_wards renamed to hospital_wards, dropped and recreated
hospital_records_db created with departments, doctors, patients, visits, billing (InnoDB)
All check constraints (visit_date >= '2020-01-01', bill_amount >= 0.00) and default status 'OPEN' applied

we practiced creating renaming and dropping user databases before building the hospital schema
five normalized tables separate department doctor patient visit and billing cleanly
check rules enforce valid visit dates nonnegative bills and default open billing status
*/
