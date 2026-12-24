# Day 5 – Databases, Normalisation and Data Definition – MySQL 8.4 LTS

MySQL Workbench 8.4 SQL scripts (`schema.sql`, `seed_data.sql`) and normalisation/ER model notes (`ER_And_Notes.md`) for all 3 sets.

## Folder Structure

* [`Set1_RetailInventory/`](./Set1_RetailInventory/) — Retail Inventory Management (`schema.sql`, `seed_data.sql`, `ER_And_Notes.md`)
* [`Set2_BankBranchAccounts/`](./Set2_BankBranchAccounts/) — Bank Branch Accounts (`schema.sql`, `seed_data.sql`, `ER_And_Notes.md`)
* [`Set3_HospitalPatientRecords/`](./Set3_HospitalPatientRecords/) — Hospital Patient Records (`schema.sql`, `seed_data.sql`, `ER_And_Notes.md`)

## How to Run in MySQL Workbench 8.4

1. Open **MySQL Workbench** and connect to your local MySQL server.
2. Open `schema.sql` (`File -> Open SQL Script`) and click the lightning bolt (**Execute**) to create the tables.
3. Open `seed_data.sql` and execute it (in Set 1, run the 4 failing `INSERT` lines at the bottom one by one to observe each constraint error).
4. To view the visual **EER Diagram**, click `Database -> Reverse Engineer...`, select the schema (`retail_inventory_db`, `branch_accounts_db`, or `hospital_records_db`), and click Next to generate the ER model.

```text
wrote mysql workbench compatible sql scripts with safe updates handled and clean eer layouts
all scripts include constraints sample seeds dml queries and schema metadata checks
reverse engineer steps are included so the visual er model can be generated in workbench
```
