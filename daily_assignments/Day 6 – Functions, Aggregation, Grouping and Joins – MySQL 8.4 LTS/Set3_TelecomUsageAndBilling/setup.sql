DROP DATABASE IF EXISTS telecom_billing_db;
CREATE DATABASE telecom_billing_db;
USE telecom_billing_db;

CREATE TABLE plans (
    plan_id INT NOT NULL AUTO_INCREMENT,
    plan_name VARCHAR(60) NOT NULL,
    monthly_fee DECIMAL(10, 2) NOT NULL,
    data_limit_gb DECIMAL(8, 2) NOT NULL,
    PRIMARY KEY (plan_id),
    UNIQUE INDEX uq_plan_name (plan_name)
) ENGINE=InnoDB;

CREATE TABLE subscribers (
    subscriber_id INT NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone_no VARCHAR(20) NOT NULL,
    circle VARCHAR(40) NOT NULL,
    plan_id INT NOT NULL,
    joined_date DATE NOT NULL,
    PRIMARY KEY (subscriber_id),
    UNIQUE INDEX uq_phone_no (phone_no),
    CONSTRAINT fk_sub_plan FOREIGN KEY (plan_id) REFERENCES plans (plan_id)
) ENGINE=InnoDB;

CREATE TABLE call_records (
    record_id INT NOT NULL AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    call_minutes INT NOT NULL,
    data_used_gb DECIMAL(8, 2) NOT NULL,
    usage_month VARCHAR(7) NOT NULL,
    PRIMARY KEY (record_id),
    CONSTRAINT fk_rec_sub FOREIGN KEY (subscriber_id) REFERENCES subscribers (subscriber_id)
) ENGINE=InnoDB;

CREATE TABLE invoices (
    invoice_id INT NOT NULL AUTO_INCREMENT,
    invoice_no VARCHAR(20) NOT NULL,
    subscriber_id INT NOT NULL,
    bill_month VARCHAR(7) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    due_date DATE NOT NULL,
    paid_date DATE NULL,
    PRIMARY KEY (invoice_id),
    UNIQUE INDEX uq_invoice_no (invoice_no),
    CONSTRAINT fk_inv_sub FOREIGN KEY (subscriber_id) REFERENCES subscribers (subscriber_id)
) ENGINE=InnoDB;

INSERT INTO plans (plan_name, monthly_fee, data_limit_gb) VALUES
('Starter 299', 299.00, 15.00),
('Value 499', 499.00, 40.00),
('Unlimited 799', 799.00, 100.00);

INSERT INTO subscribers (full_name, phone_no, circle, plan_id, joined_date) VALUES
('Arjun Kumar', '9840101001', 'Chennai', 1, '2026-05-10'),
('Bhavana Nair', '9840101002', 'Chennai', 2, '2026-06-15'),
('Charan Reddy', '9840101003', 'Karnataka', 2, '2026-07-01'),
('Deepika Rao', '9840101004', 'Karnataka', 3, '2026-07-20'),
('Eshwar Iyer', '9840101005', 'Maharashtra', 1, '2026-08-05'),
('Farah Khan', '9840101006', 'Maharashtra', 3, '2026-08-18'),
('Gautam Menon', '9840101007', 'Chennai', 3, '2026-09-02'),
('Harini S', '9840101008', 'Karnataka', 2, '2026-09-19'),
('Ishaan Joshi', '9840101009', 'Maharashtra', 2, '2026-10-01'),
('Jaya Verma', '9840101010', 'Chennai', 1, '2026-10-15'),
('Kiran Patel', '9840101011', 'Maharashtra', 2, '2026-11-01'),
('Lavanya M', '9840101012', 'Karnataka', 1, '2026-11-20');

INSERT INTO call_records (subscriber_id, call_minutes, data_used_gb, usage_month) VALUES
(1, 220, 18.50, '2026-12'),
(2, 410, 44.00, '2026-12'),
(3, 350, 32.00, '2026-12'),
(4, 620, 112.40, '2026-12'),
(5, 190, 12.20, '2026-12'),
(6, 540, 88.50, '2026-12'),
(7, 480, 95.00, '2026-12'),
(8, 300, 38.00, '2026-12'),
(9, 275, 42.10, '2026-12'),
(10, 150, 16.80, '2026-12');

INSERT INTO invoices (invoice_no, subscriber_id, bill_month, amount, due_date, paid_date) VALUES
('tel1001', 1, '2026-10', 349.00, DATE_SUB(CURDATE(), INTERVAL 40 DAY), DATE_SUB(CURDATE(), INTERVAL 35 DAY)),
('tel1002', 2, '2026-10', 549.00, DATE_SUB(CURDATE(), INTERVAL 38 DAY), NULL),
('tel1003', 3, '2026-11', 499.00, DATE_SUB(CURDATE(), INTERVAL 22 DAY), NULL),
('tel1004', 4, '2026-11', 899.00, DATE_SUB(CURDATE(), INTERVAL 20 DAY), DATE_SUB(CURDATE(), INTERVAL 18 DAY)),
('tel1005', 5, '2026-11', 299.00, DATE_SUB(CURDATE(), INTERVAL 19 DAY), NULL),
('tel1006', 6, '2026-12', 799.00, DATE_ADD(CURDATE(), INTERVAL 10 DAY), NULL),
('tel1007', 7, '2026-12', 799.00, DATE_SUB(CURDATE(), INTERVAL 5 DAY), DATE_SUB(CURDATE(), INTERVAL 2 DAY)),
('tel1008', 8, '2026-12', 499.00, DATE_ADD(CURDATE(), INTERVAL 7 DAY), NULL),
('tel1009', 9, '2026-12', 549.00, DATE_SUB(CURDATE(), INTERVAL 18 DAY), NULL),
('tel1010', 10, '2026-12', 329.00, DATE_ADD(CURDATE(), INTERVAL 12 DAY), NULL);

/*
output
telecom_billing_db created with plans, subscribers, call_records, invoices
Inserted 3 plans, 12 subscribers, 10 call_records, 10 invoices

we created telecom billing tables for plans subscribers call records and invoices
ten of twelve subscribers have usage rows leaving two with missing usage for null testing
invoices include paid pending and overdue dates using curdate offsets
*/
