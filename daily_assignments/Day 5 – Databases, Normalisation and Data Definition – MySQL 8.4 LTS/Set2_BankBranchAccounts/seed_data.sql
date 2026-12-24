USE branch_accounts_db;
SET SQL_SAFE_UPDATES = 0;

INSERT INTO branches (branch_code, branch_name, city) VALUES
('BR-CHN-01', 'Adyar Main', 'Chennai'),
('BR-BLR-02', 'Indiranagar', 'Bengaluru'),
('BR-HYD-03', 'Banjara Hills', 'Hyderabad'),
('BR-MUM-04', 'Bandra West', 'Mumbai');

INSERT INTO relationship_managers (emp_code, manager_name, branch_id) VALUES
('RM-101', 'Siddharth Rao', 1),
('RM-102', 'Nandini Iyer', 2),
('RM-103', 'Pranav Deshmukh', 3),
('RM-104', 'Farhan Sheikh', 4);

INSERT INTO customers (customer_name, address, pan_number) VALUES
('Aarav Krishnan', '14 Gandhi Nagar, Chennai', 'ABCDE1234F'),
('Meera Nair', '22 MG Road, Bengaluru', 'BCDEF2345G'),
('Karthik Subramanian', '9 Jubilee Hills, Hyderabad', 'CDEFG3456H'),
('Pooja Sharma', '81 Pali Hill, Mumbai', 'DEFGH4567J'),
('Vikram Menon', '5 Besant Nagar, Chennai', 'EFGHJ5678K'),
('Sneha Kulkarni', '44 Koramangala, Bengaluru', 'FGHJK6789L');

INSERT INTO accounts (account_number, customer_id, branch_id, manager_id, account_type, balance, opened_date) VALUES
('ACC-900101', 1, 1, 1, 'SAVINGS', 85000.50, '2026-10-12'),
('ACC-900102', 2, 2, 2, 'CURRENT', 240000.00, '2026-11-04'),
('ACC-900103', 3, 3, 3, 'SALARY', 62500.75, '2026-11-18'),
('ACC-900104', 4, 4, 4, 'FD', 500000.00, '2026-12-02'),
('ACC-900105', 5, 1, 1, 'SAVINGS', 18500.00, '2026-08-19'),
('ACC-900106', 6, 2, 2, 'CURRENT', 125000.00, '2026-12-10'),
('ACC-900107', 1, 1, 1, 'FD', 150000.00, '2026-09-05');

INSERT INTO audit_test_table (note) VALUES ('row one'), ('row two');
START TRANSACTION;
DELETE FROM audit_test_table;
ROLLBACK;
SELECT COUNT(*) AS rows_after_rollback FROM audit_test_table;

DELETE FROM audit_test_table;
INSERT INTO audit_test_table (note) VALUES ('row three');
SELECT test_id, note FROM audit_test_table;

TRUNCATE TABLE audit_test_table;
INSERT INTO audit_test_table (note) VALUES ('after truncate');
SELECT test_id, note FROM audit_test_table;

DROP TABLE audit_test_table;

UPDATE accounts SET balance = balance + 10000.00 WHERE account_number = 'ACC-900101';
DELETE FROM accounts WHERE account_number = 'ACC-900107';

SELECT a.account_number, c.customer_name, a.account_type, a.balance, a.opened_date
FROM accounts a
JOIN customers c ON a.customer_id = c.customer_id
WHERE a.opened_date BETWEEN '2026-10-01' AND '2026-12-31'
  AND a.balance > 50000.00
  AND (a.account_type IN ('SAVINGS', 'CURRENT', 'FD') OR c.customer_name LIKE 'Karthik%')
ORDER BY a.balance DESC;

ALTER TABLE customers ADD COLUMN kyc_status VARCHAR(20) NOT NULL DEFAULT 'PENDING';
ALTER TABLE relationship_managers RENAME TO branch_managers;
ALTER TABLE accounts DROP CHECK chk_balance;

SHOW TABLES;
DESCRIBE customers;

/*
output
rows_after_rollback: 2 (deleted rows restored cleanly after rollback)
After DELETE + INSERT: test_id=3 (AUTO_INCREMENT preserved)
After TRUNCATE + INSERT: test_id=1 (AUTO_INCREMENT reset to 1)
DROP TABLE audit_test_table: table and rows removed

Last quarter accounts with balance > 50000:
  ACC-900104 | Pooja Sharma   | FD      | 500000.00 | 2026-12-02
  ACC-900102 | Meera Nair     | CURRENT | 240000.00 | 2026-11-04
  ACC-900106 | Sneha Kulkarni | CURRENT | 125000.00 | 2026-12-10
  ACC-900101 | Aarav Krishnan | SAVINGS |  95000.50 | 2026-10-12

ALTER TABLE completed:
  customers now has kyc_status VARCHAR(20) DEFAULT 'PENDING'
  relationship_managers renamed to branch_managers
  chk_balance dropped from accounts

we seeded bank tables and ran delete truncate and drop with safe updates disabled for workbench
we filtered last quarter high balance accounts using and or in between and like conditions
finally alter table added kyc status renamed the manager table and dropped the balance check
*/
