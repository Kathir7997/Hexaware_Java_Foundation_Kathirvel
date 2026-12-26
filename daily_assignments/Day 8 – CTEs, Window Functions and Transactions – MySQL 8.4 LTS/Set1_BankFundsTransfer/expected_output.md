# Set 1 - Bank Funds Transfer (Output Document)

## Part 1: Funds Transfer Results (`transfer.sql`)

### 1. Valid Transfer (`ACC1001 -> ACC1002` for `3000.00`)

| transfer_status |
| :--- |
| COMMIT: Funds transferred successfully |

| account_no | holder_name | status | balance |
| :---: | :--- | :---: | :---: |
| ACC1001 | Aarav Mehta | ACTIVE | 22000.00 |
| ACC1002 | Divya Nair | ACTIVE | 21000.00 |
| ACC1003 | Rohan Verma | FROZEN | 12000.00 |
| ACC1004 | Sneha Iyer | ACTIVE | 5000.00 |

### 2. Frozen Account Validation (`ACC1003 -> ACC1002` for `1000.00`)

| transfer_status |
| :--- |
| ROLLBACK: Invalid account status or insufficient balance |

### 3. Deliberate Post-Debit Failure + Rollback (`2000.00`)

| account_no | holder_name | balance_after_rollback |
| :---: | :--- | :---: |
| ACC1001 | Aarav Mehta | 22000.00 |
| ACC1002 | Divya Nair | 21000.00 |

The `2000.00` debit from `ACC1001` is undone completely when `ROLLBACK` runs, leaving both balances unchanged.

### 4. `SAVEPOINT` & Partial Rollback (`ACC1001 -> ACC1004` `1000.00` minus `50.00` fee undone)

| account_no | holder_name | balance_after_savepoint_commit |
| :---: | :--- | :---: |
| ACC1001 | Aarav Mehta | 21000.00 |
| ACC1004 | Sneha Iyer | 6000.00 |

`ROLLBACK TO SAVEPOINT after_transfer` cancels only the `50.00` fee deduction while retaining the `1000.00` transfer before `COMMIT`.

## Part 2: Monthly Statement CTE (`statement_cte.sql`, on seeded December rows)

| account_no | holder_name | txn_seq | txn_date | txn_type | amount | previous_balance | current_balance | narration |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| ACC1001 | Aarav Mehta | 1 | 2026-12-01 | CREDIT | 15000.00 | 0.00 | 30000.00 | Salary Credit |
| ACC1001 | Aarav Mehta | 2 | 2026-12-04 | DEBIT | 4000.00 | 30000.00 | 26000.00 | Rent Payment |
| ACC1001 | Aarav Mehta | 3 | 2026-12-08 | DEBIT | 1500.00 | 26000.00 | 24500.00 | Grocery Card |
| ACC1001 | Aarav Mehta | 4 | 2026-12-12 | CREDIT | 3500.00 | 24500.00 | 28000.00 | Client Refund |
| ACC1001 | Aarav Mehta | 5 | 2026-12-18 | DEBIT | 3000.00 | 28000.00 | 25000.00 | Utility Bills |
| ACC1002 | Divya Nair | 1 | 2026-12-02 | CREDIT | 10000.00 | 0.00 | 22000.00 | Bonus Payout |
| ACC1002 | Divya Nair | 2 | 2026-12-09 | DEBIT | 2500.00 | 22000.00 | 19500.00 | Online Shopping |
| ACC1002 | Divya Nair | 3 | 2026-12-15 | DEBIT | 1500.00 | 19500.00 | 18000.00 | Fuel Expense |

## Part 3: Autocommit & Two-Session Isolation Level Experiment (`InnoDB`)

- **Effect of `autocommit`**: With default `autocommit = 1`, every single `UPDATE` commits immediately, so a failure between debit and credit leaves money missing. Setting `autocommit = 0` or using `START TRANSACTION` groups both steps into one atomic unit until `COMMIT` or `ROLLBACK`.
- **Two-Session Experiment (`READ COMMITTED` vs `REPEATABLE READ`)**:

| Step | Session 1 (Reader) | Session 2 (Writer) | Observed Difference |
| :---: | :--- | :--- | :--- |
| 1 | `START TRANSACTION; SELECT balance FROM accounts WHERE account_id = 1;` -> reads `21000.00` | `START TRANSACTION; UPDATE accounts SET balance = balance + 500.00 WHERE account_id = 1;` | Session 1 still sees `21000.00` under both levels (no dirty read). |
| 2 | Wait | `COMMIT;` | Session 2 writes `21500.00` permanently. |
| 3 (`READ COMMITTED`) | Re-run `SELECT balance ...` | Idle | Sees **`21500.00`** (non-repeatable read — fresh snapshot per query). |
| 3 (`REPEATABLE READ`) | Re-run `SELECT balance ...` | Idle | Still sees **`21000.00`** (consistent MVCC snapshot fixed at Session 1's first read). |

```text
recorded transfer validation rollback savepoint and monthly cte statement outputs clearly
verified row number sequencing and lag previous balance columns per customer account
explained autocommit behavior and read committed versus repeatable read two session reads
```
