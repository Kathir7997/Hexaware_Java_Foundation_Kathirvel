# Set 3 - Hospital Patient Records (3NF, ER Model, and SQL vs NoSQL)

## 1. Normalisation to 3NF
Original wide sheet:
`(patient, address, doctor, department, visit_date, diagnosis, prescription, bill_amount)`

Decomposition steps:
1. **1NF:** Keep one value per cell and add `visit_id` as primary key per visit.
2. **2NF & Separate Entities:**
   - `patients(patient_id PK, patient_name, address, phone UQ)` — prevents repeating patient address across visits.
   - `departments(department_id PK, department_name UQ, floor_no)` — removes duplicate department rows.
   - `doctors(doctor_id PK, doctor_name, department_id FK, license_no UQ)` — removes transitive dependency `visit -> doctor -> department`.
   - `visits(visit_id PK, patient_id FK, doctor_id FK, visit_date, diagnosis, prescription)` — records each consultation.
   - `billing(bill_id PK, visit_id FK UQ, bill_amount, status)` — isolates payment status (`OPEN`, `PAID`, `CANCELLED`).

## 2. ER Model (MySQL Workbench EER Layout)

*(In MySQL Workbench 8.4: execute `schema.sql`, then run `Database -> Reverse Engineer` on `hospital_records_db` to view the live EER model.)*

```text
+--------------------+          +-------------------------+          +--------------------+
|    departments     |          |         doctors         |          |      patients      |
+--------------------+          +-------------------------+          +--------------------+
| PK department_id   |1        N| PK doctor_id            |          | PK patient_id      |
| UQ department_name |----------|    doctor_name          |          |    patient_name    |
|    floor_no        |          | FK department_id        |          |    address         |
+--------------------+          | UQ license_no           |          | UQ phone           |
                                +-------------------------+          +--------------------+
                                             | 1                                | 1
                                             |                                  |
                                             | N                                | N
                                +---------------------------------------------------+
                                |                      visits                       |
                                +---------------------------------------------------+
                                | PK visit_id                                       |
                                | FK patient_id                                     |
                                | FK doctor_id                                      |
                                |    visit_date   (CHECK >= '2020-01-01')           |
                                |    diagnosis                                      |
                                |    prescription                                   |
                                +---------------------------------------------------+
                                                         | 1
                                                         |
                                                         | 1
                                +---------------------------------------------------+
                                |                      billing                      |
                                +---------------------------------------------------+
                                | PK bill_id                                        |
                                | FK visit_id     (UQ)                              |
                                |    bill_amount  (DECIMAL(10,2), CHECK >= 0)       |
                                |    status       (DEFAULT 'OPEN')                  |
                                +---------------------------------------------------+
```

## 3. Database Files on Disk (`CREATE`, `RENAME`, `DROP` & Recreate)
- `CREATE DATABASE hospital_temp_db;` creates a `hospital_temp_db/` folder inside MySQL's `datadir` and registers the schema in the data dictionary.
- `CREATE TABLE temp_wards (...) ENGINE=InnoDB;` creates `temp_wards.ibd` inside `datadir/hospital_temp_db/`.
- `RENAME TABLE temp_wards TO hospital_wards;` renames the physical file to `hospital_wards.ibd` and updates dictionary metadata.
- `DROP DATABASE hospital_temp_db;` deletes every `.ibd` file and removes the `hospital_temp_db/` folder permanently.
- `CREATE DATABASE hospital_temp_db;` creates a brand-new empty folder with no tables.

## 4. SQL vs NoSQL for Hospital Records

| Feature | SQL (MySQL 8.4) | NoSQL (Document Store) |
| :--- | :--- | :--- |
| **Structure** | Fixed relational tables with foreign keys (`patients`, `visits`, `billing`). | Flexible JSON documents where each visit can store extra nested fields. |
| **Consistency** | Strict ACID transactions and `CHECK`/`FOREIGN KEY` constraints protect billing and visits. | Eventual consistency by default (ACID across multiple documents is heavier). |
| **Scalability** | Vertical scaling (more CPU/RAM) plus read replicas. | Horizontal sharding across many commodity servers. |
| **Typical Use** | Core patient master records, doctor schedules, and auditable billing. | Unstructured clinical notes, scanned reports, and sensor/IoT vitals streams. |

```text
decomposed the hospital visit sheet into five third normal form tables with workbench er model
explained create rename and drop database steps along with physical ibd tablespace changes
compared sql and nosql on structure consistency scalability and hospital workloads
```
