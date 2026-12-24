DROP DATABASE IF EXISTS branch_accounts_db;
CREATE DATABASE branch_accounts_db;
USE branch_accounts_db;

CREATE TABLE branches (
    branch_id INT NOT NULL AUTO_INCREMENT,
    branch_code VARCHAR(15) NOT NULL,
    branch_name VARCHAR(80) NOT NULL,
    city VARCHAR(60) NOT NULL,
    PRIMARY KEY (branch_id),
    UNIQUE INDEX uq_branch_code (branch_code)
) ENGINE=InnoDB;

CREATE TABLE relationship_managers (
    manager_id INT NOT NULL AUTO_INCREMENT,
    emp_code VARCHAR(20) NOT NULL,
    manager_name VARCHAR(80) NOT NULL,
    branch_id INT NOT NULL,
    PRIMARY KEY (manager_id),
    UNIQUE INDEX uq_emp_code (emp_code),
    CONSTRAINT fk_rm_branch FOREIGN KEY (branch_id)
        REFERENCES branches (branch_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT NOT NULL AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    pan_number VARCHAR(15) NOT NULL,
    PRIMARY KEY (customer_id),
    UNIQUE INDEX uq_pan_number (pan_number)
) ENGINE=InnoDB;

CREATE TABLE accounts (
    account_id INT NOT NULL AUTO_INCREMENT,
    account_number VARCHAR(20) NOT NULL,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    manager_id INT NOT NULL,
    account_type VARCHAR(20) NOT NULL,
    balance DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
    opened_date DATE NOT NULL,
    PRIMARY KEY (account_id),
    UNIQUE INDEX uq_account_number (account_number),
    CONSTRAINT chk_acct_type CHECK (account_type IN ('SAVINGS', 'CURRENT', 'SALARY', 'FD')),
    CONSTRAINT chk_balance CHECK (balance >= 0.00),
    CONSTRAINT fk_acct_customer FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_acct_branch FOREIGN KEY (branch_id)
        REFERENCES branches (branch_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_acct_manager FOREIGN KEY (manager_id)
        REFERENCES relationship_managers (manager_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE audit_test_table (
    test_id INT NOT NULL AUTO_INCREMENT,
    note VARCHAR(60) NOT NULL,
    PRIMARY KEY (test_id)
) ENGINE=InnoDB;

/*
output
Query OK, 0 rows affected
Query OK, 1 row affected
Database changed
5 InnoDB tables created (branches, relationship_managers, customers, accounts, audit_test_table)

we created branch accounts tables in mysql workbench style with auto increment primary keys
unique indexes protect branch codes employee codes pan numbers and account numbers
decimal fifteen two keeps money values exact while check rules guard balance and account type
*/
