DROP DATABASE IF EXISTS hospital_temp_db;
CREATE DATABASE hospital_temp_db;
USE hospital_temp_db;

CREATE TABLE temp_wards (
    ward_id INT NOT NULL AUTO_INCREMENT,
    ward_name VARCHAR(50) NOT NULL,
    PRIMARY KEY (ward_id)
) ENGINE=InnoDB;

RENAME TABLE temp_wards TO hospital_wards;
DROP DATABASE hospital_temp_db;
CREATE DATABASE hospital_temp_db;

DROP DATABASE IF EXISTS hospital_records_db;
CREATE DATABASE hospital_records_db;
USE hospital_records_db;

CREATE TABLE departments (
    department_id INT NOT NULL AUTO_INCREMENT,
    department_name VARCHAR(80) NOT NULL,
    floor_no INT NOT NULL DEFAULT 1,
    PRIMARY KEY (department_id),
    UNIQUE INDEX uq_dept_name (department_name)
) ENGINE=InnoDB;

CREATE TABLE doctors (
    doctor_id INT NOT NULL AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    license_no VARCHAR(30) NOT NULL,
    PRIMARY KEY (doctor_id),
    UNIQUE INDEX uq_license_no (license_no),
    CONSTRAINT fk_doc_dept FOREIGN KEY (department_id)
        REFERENCES departments (department_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE patients (
    patient_id INT NOT NULL AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    PRIMARY KEY (patient_id),
    UNIQUE INDEX uq_patient_phone (phone)
) ENGINE=InnoDB;

CREATE TABLE visits (
    visit_id INT NOT NULL AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(200) NOT NULL,
    prescription VARCHAR(250) NOT NULL,
    PRIMARY KEY (visit_id),
    CONSTRAINT chk_visit_date CHECK (visit_date >= '2020-01-01'),
    CONSTRAINT fk_visit_patient FOREIGN KEY (patient_id)
        REFERENCES patients (patient_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_visit_doctor FOREIGN KEY (doctor_id)
        REFERENCES doctors (doctor_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE billing (
    bill_id INT NOT NULL AUTO_INCREMENT,
    visit_id INT NOT NULL,
    bill_amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    PRIMARY KEY (bill_id),
    UNIQUE INDEX uq_bill_visit (visit_id),
    CONSTRAINT chk_bill_nonneg CHECK (bill_amount >= 0.00),
    CONSTRAINT chk_bill_status CHECK (status IN ('OPEN', 'PAID', 'CANCELLED')),
    CONSTRAINT fk_bill_visit FOREIGN KEY (visit_id)
        REFERENCES visits (visit_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

/*
output
hospital_temp_db created, temp_wards renamed to hospital_wards, dropped and recreated
hospital_records_db created with departments, doctors, patients, visits, billing (InnoDB)
Check constraints (visit_date >= '2020-01-01', bill_amount >= 0.00) and DEFAULT 'OPEN' applied

we ran database create rename drop and recreate steps in mysql workbench style
five innodb tables separate departments doctors patients visits and billing cleanly
constraints verify valid visit dates nonnegative bills and default open billing status
*/
