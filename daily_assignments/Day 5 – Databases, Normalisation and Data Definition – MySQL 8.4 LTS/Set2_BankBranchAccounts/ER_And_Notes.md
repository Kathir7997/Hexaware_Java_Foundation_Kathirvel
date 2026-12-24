# Set 2 - Bank Branch Accounts (3NF/BCNF, ER Model, and Workbench Notes)

## 1. Normalisation to 3NF / BCNF
Original flat sheet:
`(customer, address, account_number, account_type, branch, relationship_manager, balance)`

- **Candidate Keys:**
  - `branches`: `branch_id` (PK), `branch_code` (candidate key / `UNIQUE`)
  - `relationship_managers`: `manager_id` (PK), `emp_code` (candidate key / `UNIQUE`)
  - `customers`: `customer_id` (PK), `pan_number` (candidate key / `UNIQUE`)
  - `accounts`: `account_id` (PK), `account_number` (candidate key / `UNIQUE`)
- **Composite Key Note:** For joint accounts (`account_holders`), `(account_id, customer_id)` forms a composite primary key linking multiple customers to one account.
- **BCNF Check:** Every determinant (`branch_code`, `emp_code`, `pan_number`, `account_number`) is a candidate key (superkey), so all four tables satisfy both 3NF and BCNF.

## 2. ER Model (MySQL Workbench 8.4)

![Bank Branch Accounts ER Model](./er_model.jpg)

## 3. Data Types Chosen (`DECIMAL` for Money)
- **`DECIMAL(15, 2)` for `balance`:** Stores exact decimal digits so currency arithmetic never suffers binary rounding drift like `FLOAT` or `DOUBLE`.
- **`INT AUTO_INCREMENT` for primary keys:** Compact integer foreign keys keep joins fast.
- **`DATE` for `opened_date`:** Allows accurate quarter filtering with `BETWEEN`.

## 4. `DELETE` vs `TRUNCATE` vs `DROP`

| Command | Rollback Possible? | `AUTO_INCREMENT` After Running | Structure |
| :--- | :--- | :--- | :--- |
| `DELETE FROM audit_test_table` | **Yes** (DML inside transaction) | Preserved (next row gets `3`) | Kept |
| `TRUNCATE TABLE audit_test_table` | **No** (DDL, auto-commits) | Reset back to **`1`** | Kept |
| `DROP TABLE audit_test_table` | **No** (DDL, auto-commits) | Removed with table | Deleted completely |

## 5. `ALTER TABLE` Effects
1. `ALTER TABLE customers ADD COLUMN kyc_status VARCHAR(20) NOT NULL DEFAULT 'PENDING';` — Adds `kyc_status` and fills existing customer rows with `'PENDING'`.
2. `ALTER TABLE relationship_managers RENAME TO branch_managers;` — Renames table metadata while InnoDB keeps foreign keys from `accounts` intact.
3. `ALTER TABLE accounts DROP CHECK chk_balance;` — Removes the `balance >= 0.00` check rule from `accounts`.

```text
normalized bank branch accounts to bcnf and drew the workbench style er model diagram
explained decimal fifteen two for money and delete truncate drop effects on rollback and counter
documented alter table column addition table rename and check constraint removal clearly
```
