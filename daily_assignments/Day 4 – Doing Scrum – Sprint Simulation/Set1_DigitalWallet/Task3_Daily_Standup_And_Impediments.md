# Set 1 - Task 3: Day 4 Daily Stand-Up and Impediment Log

## Daily Stand-Up Updates (Day 4)

1. **Arjun (Backend Developer)**
   - **Yesterday:** Finished `DW-101-T1` (wallet ledger schema and credit transaction logic) and pushed PR.
   - **Today:** Working on `DW-101-T2` (UPI callback handler with idempotency key).
   - **Impediment:** Bank UPI sandbox is returning HTTP 503 intermittently since 9:30 AM, blocking callback verification.

2. **Sneha (Frontend Developer)**
   - **Yesterday:** Completed basic wallet dashboard layout and reviewed API contract for `DW-104`.
   - **Today:** Starting `DW-104-T2` (4-digit PIN entry modal) so it is ready when Rohan's PR merges.
   - **Impediment:** None.

3. **Kavya (QA Engineer)**
   - **Yesterday:** Prepared test cases for `DW-101`, `DW-102`, and `DW-104` (happy path and negative cases).
   - **Today:** Testing `DW-104-T1` (hashed PIN API and 3-attempt lockout) in staging once deployed.
   - **Impediment:** Staging test database needs 20 seeded wallet accounts with known balances.

## Impediment Log

| ID | Impediment | Raised By | Impact | Owner | Action / Resolution | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **IMP-1** | Bank UPI sandbox returning 503 errors | Arjun | Blocks live testing of `DW-101-T2` | Scrum Master (Meera) | Contact bank sandbox support; meanwhile pair Arjun & Kavya on a local mock callback stub | Open |
| **IMP-2** | Missing seeded test wallet accounts in staging | Kavya | Delays QA verification of `DW-104-T1` | Rohan (Backend) | Run seed SQL script in staging DB before 12:30 PM | Resolved |
