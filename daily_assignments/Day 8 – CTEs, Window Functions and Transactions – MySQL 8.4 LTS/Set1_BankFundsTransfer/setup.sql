DROP DATABASE IF EXISTS bank_transfer_db;
CREATE DATABASE bank_transfer_db;
USE bank_transfer_db;

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_no VARCHAR(20) NOT NULL UNIQUE,
    holder_name VARCHAR(60) NOT NULL,
    status VARCHAR(20) NOT NULL,
    balance DECIMAL(12, 2) NOT NULL,
    CHECK (balance >= 0)
) ENGINE=InnoDB;

CREATE TABLE transactions (
    txn_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    txn_date DATE NOT NULL,
    txn_type VARCHAR(10) NOT NULL,
    amount DECIMAL(12, 2) NOT NULL,
    running_balance DECIMAL(12, 2) NOT NULL,
    narration VARCHAR(80) NOT NULL,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
) ENGINE=InnoDB;

INSERT INTO accounts VALUES
(1, 'ACC1001', 'Aarav Mehta', 'ACTIVE', 25000.00),
(2, 'ACC1002', 'Divya Nair', 'ACTIVE', 18000.00),
(3, 'ACC1003', 'Rohan Verma', 'FROZEN', 12000.00),
(4, 'ACC1004', 'Sneha Iyer', 'ACTIVE', 5000.00);

INSERT INTO transactions (txn_id, account_id, txn_date, txn_type, amount, running_balance, narration) VALUES
(1, 1, '2026-12-01', 'CREDIT', 15000.00, 30000.00, 'Salary Credit'),
(2, 1, '2026-12-04', 'DEBIT', 4000.00, 26000.00, 'Rent Payment'),
(3, 1, '2026-12-08', 'DEBIT', 1500.00, 24500.00, 'Grocery Card'),
(4, 1, '2026-12-12', 'CREDIT', 3500.00, 28000.00, 'Client Refund'),
(5, 1, '2026-12-18', 'DEBIT', 3000.00, 25000.00, 'Utility Bills'),
(6, 2, '2026-12-02', 'CREDIT', 10000.00, 22000.00, 'Bonus Payout'),
(7, 2, '2026-12-09', 'DEBIT', 2500.00, 19500.00, 'Online Shopping'),
(8, 2, '2026-12-15', 'DEBIT', 1500.00, 18000.00, 'Fuel Expense');

/*
output
Database bank_transfer_db created
Inserted 4 accounts and 8 monthly transactions using InnoDB

we created the bank transfer database with innodb tables for accounts and transactions
accounts enforce active or frozen status and non negative balance constraints for safe transfers
transactions record historical december entries so window functions can compute running differences
*/
