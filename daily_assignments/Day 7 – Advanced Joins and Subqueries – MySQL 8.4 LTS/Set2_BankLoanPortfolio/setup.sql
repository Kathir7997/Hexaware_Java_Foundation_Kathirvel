DROP DATABASE IF EXISTS bank_loan_db;
CREATE DATABASE bank_loan_db;
USE bank_loan_db;

CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(60) NOT NULL,
    city VARCHAR(40) NOT NULL
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    city VARCHAR(40) NOT NULL,
    phone VARCHAR(15) NOT NULL
);

CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    guarantor_customer_id INT NULL,
    loan_type VARCHAR(30) NOT NULL,
    principal_amount DECIMAL(12, 2) NOT NULL,
    overdue_instalments INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    disbursed_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id),
    FOREIGN KEY (guarantor_customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE repayments (
    repayment_id INT PRIMARY KEY,
    loan_id INT NOT NULL,
    repaid_date DATE NOT NULL,
    paid_amount DECIMAL(12, 2) NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

INSERT INTO branches VALUES
(1, 'Chennai Anna Nagar', 'Chennai'),
(2, 'Bengaluru Indiranagar', 'Bengaluru'),
(3, 'Mumbai Fort', 'Mumbai'),
(4, 'Hyderabad Banjara Hills', 'Hyderabad'),
(5, 'Madurai Main', 'Madurai');

INSERT INTO customers VALUES
(1, 'Rajesh Kumar', 'Chennai', '9840111222'),
(2, 'Priya Menon', 'Bengaluru', '9845222333'),
(3, 'Arjun Nair', 'Mumbai', '9820333444'),
(4, 'Kavitha Rao', 'Hyderabad', '9849444555'),
(5, 'Suresh Iyer', 'Chennai', '9840555666'),
(6, 'Meena Joshi', 'Bengaluru', '9845666777'),
(7, 'Vikram Singh', 'Mumbai', '9820777888'),
(8, 'Anitha Das', 'Madurai', '9842888999');

INSERT INTO loans VALUES
(1, 1, 1, 2, 'Home', 1200000.00, 0, 'ACTIVE', '2026-01-15'),
(2, 5, 1, NULL, 'Auto', 450000.00, 4, 'OVERDUE', '2026-03-10'),
(3, 2, 2, 3, 'Business', 900000.00, 0, 'ACTIVE', '2026-02-05'),
(4, 1, 2, NULL, 'Personal', 300000.00, 2, 'ACTIVE', '2026-04-12'),
(5, 3, 3, 1, 'Business', 800000.00, 5, 'OVERDUE', '2026-03-22'),
(6, 6, 2, 2, 'Home', 1500000.00, 0, 'ACTIVE', '2026-05-01'),
(7, 2, 3, NULL, 'Auto', 400000.00, 0, 'CLOSED', '2026-01-25'),
(8, 4, 4, 5, 'Personal', 250000.00, 4, 'OVERDUE', '2026-04-18'),
(9, 7, 1, NULL, 'Personal', 350000.00, 1, 'ACTIVE', '2026-06-20'),
(10, 4, 4, NULL, 'Auto', 550000.00, 0, 'ACTIVE', '2026-07-08');

INSERT INTO repayments VALUES
(1, 1, DATE_SUB(CURDATE(), INTERVAL 15 DAY), 180000.00),
(2, 2, DATE_SUB(CURDATE(), INTERVAL 90 DAY), 45000.00),
(3, 3, DATE_SUB(CURDATE(), INTERVAL 25 DAY), 150000.00),
(4, 5, DATE_SUB(CURDATE(), INTERVAL 75 DAY), 60000.00),
(5, 6, DATE_SUB(CURDATE(), INTERVAL 10 DAY), 220000.00),
(6, 7, DATE_SUB(CURDATE(), INTERVAL 120 DAY), 400000.00),
(7, 8, DATE_SUB(CURDATE(), INTERVAL 85 DAY), 25000.00),
(8, 10, DATE_SUB(CURDATE(), INTERVAL 20 DAY), 55000.00);

/*
output
Database bank_loan_db created
Inserted 5 branches, 8 customers, 10 loans, 8 repayments

we created the bank loan portfolio database with branches customers loans and repayments
one branch has zero loans one customer has no loans and some loans share borrowers and guarantors
relative repayment dates ensure the sixty day recent repayment filter always works consistently
*/
