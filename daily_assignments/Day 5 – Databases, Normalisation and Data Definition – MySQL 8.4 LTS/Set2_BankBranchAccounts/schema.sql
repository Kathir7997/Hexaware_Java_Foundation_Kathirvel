DROP DATABASE IF EXISTS branch_accounts_db;
CREATE DATABASE branch_accounts_db;
USE branch_accounts_db;

CREATE TABLE branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_code VARCHAR(15) NOT NULL UNIQUE,
    branch_name VARCHAR(80) NOT NULL,
    city VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE relationship_managers (
    manager_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_code VARCHAR(20) NOT NULL UNIQUE,
    manager_name VARCHAR(80) NOT NULL,
    branch_id INT NOT NULL,
    CONSTRAINT fk_rm_branch FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    pan_number VARCHAR(15) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    manager_id INT NOT NULL,
    account_type VARCHAR(20) NOT NULL,
    balance DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    opened_date DATE NOT NULL,
    CONSTRAINT chk_acct_type CHECK (account_type IN ('SAVINGS', 'CURRENT', 'SALARY', 'FD')),
    CONSTRAINT chk_balance CHECK (balance >= 0.00),
    CONSTRAINT fk_acct_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_acct_branch FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_acct_manager FOREIGN KEY (manager_id) REFERENCES relationship_managers(manager_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE audit_test_table (
    test_id INT AUTO_INCREMENT PRIMARY KEY,
    note VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

/*
output
Query OK, 0 rows affected
Query OK, 1 row affected
Database changed
Query OK, 0 rows affected
Query OK, 0 rows affected
Query OK, 0 rows affected
Query OK, 0 rows affected
Query OK, 0 rows affected

we created branch accounts schema using innodb tables and auto increment primary keys
unique constraints protect branch codes pan numbers and account numbers from duplicates
decimal fifteen two stores exact currency while check constraints guard balance and account type
*/
