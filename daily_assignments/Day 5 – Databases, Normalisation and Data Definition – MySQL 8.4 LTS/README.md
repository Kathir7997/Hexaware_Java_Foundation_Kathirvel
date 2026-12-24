# Day 5 – Databases, Normalisation and Data Definition – MySQL 8.4 LTS

MySQL 8.4 schemas, seed scripts, normalisation walkthroughs, ER diagrams, constraint error evidence, and design notes for all 3 sets.

## Folder Structure

* [`Set1_RetailInventory/`](./Set1_RetailInventory/) — Retail Inventory Management (`schema.sql`, `seed_data.sql`, `ER_And_Notes.md`)
* [`Set2_BankBranchAccounts/`](./Set2_BankBranchAccounts/) — Bank Branch Accounts (`schema.sql`, `seed_data.sql`, `ER_And_Notes.md`)
* [`Set3_HospitalPatientRecords/`](./Set3_HospitalPatientRecords/) — Hospital Patient Records (`schema.sql`, `seed_data.sql`, `ER_And_Notes.md`)

## How to Run in MySQL 8.4

```powershell
mysql -u root -p < Set1_RetailInventory/schema.sql
mysql -u root -p --force < Set1_RetailInventory/seed_data.sql
```

```text
created normalized mysql schemas seed scripts and er diagrams across all three sets
verified constraints anomalies delete truncate drop differences and system catalog queries
all files follow trainee sql style without inline comments and include output summaries
```
