# Set 2 - Bank Branch Accounts (3NF/BCNF, ER Diagram, and Notes)

## 1. Normalisation to 3NF / BCNF
Original de-normalised sheet:
`BankSheet(customer, address, account_number, account_type, branch, relationship_manager, balance)`

- **Candidate Keys in decomposed tables:**
  - `branches`: `branch_id` (PK), `branch_code` (candidate key / `UNIQUE`).
  - `relationship_managers`: `manager_id` (PK), `emp_code` (candidate key / `UNIQUE`).
  - `customers`: `customer_id` (PK), `pan_number` (candidate key / `UNIQUE`).
  - `accounts`: `account_id` (PK), `account_number` (candidate key / `UNIQUE`).
- **Composite Key Discussion:** If a customer could hold joint accounts (`account_holders`), `(account_id, customer_id)` acts as a composite primary key linking customers and accounts.
- **BCNF Verification:** Every non-trivial functional dependency (`branch_code -> branch_name, city`, `emp_code -> manager_name, branch_id`, `pan_number -> customer_name, address`, `account_number -> customer_id, branch_id, manager_id, account_type, balance, opened_date`) has a **superkey** on the left-hand side, satisfying both 3NF and BCNF.

## 2. ER Diagram

```mermaid
erDiagram
    BRANCHES ||--o{ RELATIONSHIP_MANAGERS : employs
    BRANCHES ||--o{ ACCOUNTS : hosts
    RELATIONSHIP_MANAGERS ||--o{ ACCOUNTS : manages
    CUSTOMERS ||--o{ ACCOUNTS : owns

    BRANCHES {
        int branch_id PK
        varchar branch_code UK
        varchar branch_name
        varchar city
    }
    RELATIONSHIP_MANAGERS {
        int manager_id PK
        varchar emp_code UK
        varchar manager_name
        int branch_id FK
    }
    CUSTOMERS {
        int customer_id PK
        varchar customer_name
        varchar address
        varchar pan_number UK
    }
    ACCOUNTS {
        int account_id PK
        varchar account_number UK
        int customer_id FK
        int branch_id FK
        int manager_id FK
        varchar account_type
        decimal balance
        date opened_date
    }
```

## 3. Data Type Justification (`DECIMAL` for Money)
- **`DECIMAL(15, 2)` for `balance`:** Stores exact base-10 decimal digits without binary floating-point rounding errors (unlike `FLOAT`/`DOUBLE` where `0.1 + 0.2` can drift in financial ledgers).
- **`INT AUTO_INCREMENT` for surrogate keys:** Fast indexing and compact foreign-key joins compared to long text keys.
- **`DATE` for `opened_date`:** Supports range filtering (`BETWEEN '2026-10-01' AND '2026-12-31'`) and quarter calculations natively.

## 4. `DELETE` vs `TRUNCATE` vs `DROP`

| Command | Category | Rollback inside Transaction? | Effect on `AUTO_INCREMENT` | Effect on Table Structure |
| :--- | :---: | :--- | :--- | :--- |
| `DELETE FROM audit_test_table` | DML | **Yes** (`ROLLBACK` restores rows) | Preserved (continues at `3`) | Table and constraints stay intact |
| `TRUNCATE TABLE audit_test_table` | DDL | **No** (implicit commit) | Resets counter back to **`1`** | Table and constraints stay intact |
| `DROP TABLE audit_test_table` | DDL | **No** (implicit commit) | Removed with table | Removes both data and table definition |

## 5. `ALTER TABLE` Effects
1. `ALTER TABLE customers ADD COLUMN kyc_status VARCHAR(20) NOT NULL DEFAULT 'PENDING';` — Adds `kyc_status` to all existing customer rows automatically populated with `'PENDING'`.
2. `ALTER TABLE relationship_managers RENAME TO branch_managers;` — Renames the table metadata; InnoDB keeps existing foreign-key references from `accounts` valid automatically.
3. `ALTER TABLE accounts DROP CHECK chk_balance;` — Removes the `balance >= 0.00` check rule so overdraft adjustments would no longer be rejected by that constraint.

```text
we normalized branch accounts into bcnf tables and picked decimal fifteen two for exact money
testing delete truncate and drop proved rollback behavior and auto increment reset rules
alter table added kyc status renamed the manager table and dropped the balance check cleanly
```
