# Set 3 - Hospital Patient Records (3NF Decomposition, ER Diagram, and SQL vs NoSQL)

## 1. Normalisation to 3NF
Original wide sheet:
`HospitalSheet(patient, address, doctor, department, visit_date, diagnosis, prescription, bill_amount)`

### Decomposition Steps
1. **1NF:** Ensure every cell holds one atomic value and assign a surrogate primary key (`visit_id`) per consultation.
2. **2NF & Entity Separation (`Patient`, `Doctor`, `Department`, `Visit`, `Billing`):**
   - `patients(patient_id, patient_name, address, phone)`: Separates patient demographics so updating an address updates only one row instead of every past visit.
   - `departments(department_id, department_name, floor_no)`: Removes repeated department names and floor numbers.
   - `doctors(doctor_id, doctor_name, department_id, license_no)`: Removes the transitive dependency `visit -> doctor -> department`.
   - `visits(visit_id, patient_id, doctor_id, visit_date, diagnosis, prescription)`: Captures each medical consultation cleanly.
   - `billing(bill_id, visit_id, bill_amount, status)`: Isolates financial billing state (`OPEN` / `PAID` / `CANCELLED`) in a 1-to-1 relationship with `visits`.

## 2. ER Diagram

```mermaid
erDiagram
    DEPARTMENTS ||--o{ DOCTORS : has
    DOCTORS ||--o{ VISITS : attends
    PATIENTS ||--o{ VISITS : books
    VISITS ||--|| BILLING : generates

    DEPARTMENTS {
        int department_id PK
        varchar department_name UK
        int floor_no
    }
    DOCTORS {
        int doctor_id PK
        varchar doctor_name
        int department_id FK
        varchar license_no UK
    }
    PATIENTS {
        int patient_id PK
        varchar patient_name
        varchar address
        varchar phone UK
    }
    VISITS {
        int visit_id PK
        int patient_id FK
        int doctor_id FK
        date visit_date
        varchar diagnosis
        varchar prescription
    }
    BILLING {
        int bill_id PK
        int visit_id FK
        decimal bill_amount
        varchar status
    }
```

## 3. Database Lifecycle Operations (`CREATE`, `RENAME`, `DROP` & Recreate)
1. `CREATE DATABASE hospital_temp_db;` — Creates a new schema entry in MySQL 8's data dictionary and creates a `hospital_temp_db/` subdirectory under `datadir`.
2. `CREATE TABLE temp_wards (...) ENGINE=InnoDB;` — Creates `temp_wards.ibd` inside `datadir/hospital_temp_db/`.
3. `RENAME TABLE temp_wards TO hospital_wards;` — Atomically updates data dictionary metadata and renames the physical file to `hospital_wards.ibd`.
4. `DROP DATABASE hospital_temp_db;` — Deletes all `.ibd` table files inside `hospital_temp_db/`, removes the directory, and clears schema metadata (cannot be rolled back).
5. `CREATE DATABASE hospital_temp_db;` — Creates a brand-new empty schema directory with no tables.

## 4. SQL vs NoSQL Comparison for Hospital Records

| Dimension | SQL (MySQL 8.4) | NoSQL (e.g., MongoDB Document Store) |
| :--- | :--- | :--- |
| **Structure** | Fixed relational schema (`patients`, `doctors`, `visits`, `billing`) linked by foreign keys. | Flexible JSON-like documents; visit notes, prescriptions, and lab attachments can vary per record. |
| **Consistency** | Strict **ACID** transactions and `CHECK`/`FOREIGN KEY` constraints prevent orphan bills or invalid dates. | Typically eventual consistency (though modern document DBs support single/multi-doc ACID with extra cost). |
| **Scalability** | Primarily vertical scaling (`CPU`/`RAM`) plus read replicas; sharding across nodes requires effort. | Designed for horizontal sharding across distributed clusters out of the box. |
| **Typical Use** | Core hospital billing, appointment slots, patient master records, and compliance audits. | Unstructured clinical notes, wearable telemetry streams, and varied lab report payloads. |

```text
we decomposed the wide hospital sheet into five third normal form tables with checks
we demonstrated creating renaming and dropping user databases and explained ibd file changes
finally we compared sql and nosql on structure consistency scalability and hospital use cases
```
