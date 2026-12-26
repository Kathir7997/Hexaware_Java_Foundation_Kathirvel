USE bank_transfer_db;

WITH monthly_statement AS (
    SELECT a.account_no,
           a.holder_name,
           t.txn_id,
           t.txn_date,
           t.txn_type,
           t.amount,
           t.running_balance,
           t.narration
    FROM transactions t
    INNER JOIN accounts a ON t.account_id = a.account_id
    WHERE DATE_FORMAT(t.txn_date, '%Y-%m') = '2026-12'
)
SELECT account_no,
       holder_name,
       ROW_NUMBER() OVER (PARTITION BY account_no ORDER BY txn_date, txn_id) AS txn_seq,
       txn_date,
       txn_type,
       amount,
       COALESCE(LAG(running_balance) OVER (PARTITION BY account_no ORDER BY txn_date, txn_id), 0.00) AS previous_balance,
       running_balance AS current_balance,
       narration
FROM monthly_statement
ORDER BY account_no, txn_seq;

/*
output
ACC1001 | 1 | 2026-12-01 | CREDIT | 15000.00 | prev 0.00     | curr 30000.00 | Salary Credit
ACC1001 | 2 | 2026-12-04 | DEBIT  | 4000.00  | prev 30000.00 | curr 26000.00 | Rent Payment
ACC1001 | 3 | 2026-12-08 | DEBIT  | 1500.00  | prev 26000.00 | curr 24500.00 | Grocery Card
ACC1001 | 4 | 2026-12-12 | CREDIT | 3500.00  | prev 24500.00 | curr 28000.00 | Client Refund
ACC1001 | 5 | 2026-12-18 | DEBIT  | 3000.00  | prev 28000.00 | curr 25000.00 | Utility Bills
ACC1002 | 1 | 2026-12-02 | CREDIT | 10000.00 | prev 0.00     | curr 22000.00 | Bonus Payout
ACC1002 | 2 | 2026-12-09 | DEBIT  | 2500.00  | prev 22000.00 | curr 19500.00 | Online Shopping
ACC1002 | 3 | 2026-12-15 | DEBIT  | 1500.00  | prev 19500.00 | curr 18000.00 | Fuel Expense

we used a common table expression to filter december bank statement rows per account cleanly
row number sequences each customer transaction in chronological order starting at one
lag fetches the previous transaction balance on the same row for clear reconciliation
*/
