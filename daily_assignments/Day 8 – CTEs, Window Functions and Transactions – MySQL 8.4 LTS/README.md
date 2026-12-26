# Day 8 – CTEs, Window Functions and Transactions – MySQL 8.4 LTS

MySQL Workbench 8.4 SQL setup scripts (`setup.sql`), transaction scripts, CTE/window reporting queries, and output documents (`expected_output.md`) for all 3 sets.

## Folder Structure

* [`Set1_BankFundsTransfer/`](./Set1_BankFundsTransfer/) — Bank Funds Transfer (`setup.sql`, `transfer.sql`, `statement_cte.sql`, `expected_output.md`)
* [`Set2_AirlineSeatBooking/`](./Set2_AirlineSeatBooking/) — Airline Seat Booking (`setup.sql`, `booking_transaction.sql`, `ranking_report.sql`, `expected_output.md`)
* [`Set3_RetailInventoryReservation/`](./Set3_RetailInventoryReservation/) — Retail Inventory Reservation (`setup.sql`, `reservation.sql`, `rank_report.sql`, `expected_output.md`)

## How to Run in MySQL Workbench 8.4

1. Execute `setup.sql` inside a Set folder first to create and populate the database.
2. Execute the reporting script (`statement_cte.sql` / `ranking_report.sql` / `rank_report.sql`) to inspect CTEs and window functions on the seeded rows.
3. Execute the transaction script (`transfer.sql` / `booking_transaction.sql` / `reservation.sql`) to observe commits, rollbacks, savepoints, and row locking.

```text
created setup transaction cte and window function scripts for bank airline and retail sets
covered start transaction rollback savepoint select for update isolation levels and acid
ready to run cleanly in mysql workbench with zero inline comments and full outputs
```
