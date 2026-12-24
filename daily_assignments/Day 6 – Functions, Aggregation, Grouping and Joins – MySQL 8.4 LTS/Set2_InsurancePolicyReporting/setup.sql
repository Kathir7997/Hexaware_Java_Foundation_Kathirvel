DROP DATABASE IF EXISTS insurance_reporting_db;
CREATE DATABASE insurance_reporting_db;
USE insurance_reporting_db;

CREATE TABLE agents (
    agent_id INT NOT NULL AUTO_INCREMENT,
    agent_name VARCHAR(100) NOT NULL,
    branch_city VARCHAR(60) NOT NULL,
    PRIMARY KEY (agent_id)
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id INT NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    city VARCHAR(60) NOT NULL,
    PRIMARY KEY (customer_id)
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id INT NOT NULL AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(60) NOT NULL,
    PRIMARY KEY (product_id)
) ENGINE=InnoDB;

CREATE TABLE policies (
    policy_id INT NOT NULL AUTO_INCREMENT,
    policy_number VARCHAR(25) NOT NULL,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    agent_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    PRIMARY KEY (policy_id),
    UNIQUE INDEX uq_pol_number (policy_number),
    CONSTRAINT fk_pol_cust FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT fk_pol_prod FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT fk_pol_agent FOREIGN KEY (agent_id) REFERENCES agents (agent_id)
) ENGINE=InnoDB;

CREATE TABLE premiums (
    premium_id INT NOT NULL AUTO_INCREMENT,
    policy_id INT NOT NULL,
    amount DECIMAL(12, 2) NOT NULL,
    paid_date DATE NOT NULL,
    PRIMARY KEY (premium_id),
    CONSTRAINT fk_prem_pol FOREIGN KEY (policy_id) REFERENCES policies (policy_id)
) ENGINE=InnoDB;

CREATE TABLE claims (
    claim_id INT NOT NULL AUTO_INCREMENT,
    policy_id INT NOT NULL,
    claim_amount DECIMAL(12, 2) NOT NULL,
    claim_date DATE NOT NULL,
    claim_status VARCHAR(20) NOT NULL,
    PRIMARY KEY (claim_id),
    CONSTRAINT fk_clm_pol FOREIGN KEY (policy_id) REFERENCES policies (policy_id)
) ENGINE=InnoDB;

INSERT INTO agents (agent_name, branch_city) VALUES
('Ramesh Babu', 'Chennai'),
('Sonia Kapoor', 'Mumbai'),
('Deepak Verma', 'Bengaluru'),
('Anjali Menon', 'Kochi'),
('Tarun Gill', 'Delhi'),
('Kavita Rao', 'Hyderabad');

INSERT INTO customers (full_name, dob, city) VALUES
('Nikhil Menon', '2001-05-14', 'Chennai'),
('Priya Sharma', '1990-08-22', 'Mumbai'),
('Suresh Patel', '1975-03-10', 'Bengaluru'),
('Lakshmi Devi', '1960-11-30', 'Kochi'),
('Arjun Nair', '1986-01-19', 'Delhi'),
('Meenakshi Sundaram', '1995-09-04', 'Hyderabad');

INSERT INTO products (product_name, category) VALUES
('Health Shield Plus', 'Health'),
('Motor Secure Comprehensive', 'Motor'),
('Term Life Protect', 'Life'),
('Home Safe Plan', 'Property');

INSERT INTO policies (policy_number, customer_id, product_id, agent_id, start_date, end_date, status) VALUES
('POL-2026-101', 1, 1, 1, DATE_SUB(CURDATE(), INTERVAL 350 DAY), DATE_ADD(CURDATE(), INTERVAL 15 DAY), 'ACTIVE'),
('POL-2026-102', 1, 2, 2, DATE_SUB(CURDATE(), INTERVAL 340 DAY), DATE_ADD(CURDATE(), INTERVAL 25 DAY), 'ACTIVE'),
('POL-2026-103', 2, 1, 3, '2026-10-05', DATE_ADD(CURDATE(), INTERVAL 180 DAY), 'ACTIVE'),
('POL-2026-104', 2, 3, 1, '2026-10-18', DATE_ADD(CURDATE(), INTERVAL 300 DAY), 'ACTIVE'),
('POL-2026-105', 3, 2, 4, '2026-11-04', DATE_ADD(CURDATE(), INTERVAL 200 DAY), 'ACTIVE'),
('POL-2026-106', 4, 1, 5, '2026-11-15', DATE_ADD(CURDATE(), INTERVAL 10 DAY), 'ACTIVE'),
('POL-2026-107', 5, 4, 6, '2026-12-01', DATE_ADD(CURDATE(), INTERVAL 320 DAY), 'ACTIVE'),
('POL-2026-108', 6, 3, 2, '2026-12-10', DATE_ADD(CURDATE(), INTERVAL 290 DAY), 'ACTIVE');

INSERT INTO premiums (policy_id, amount, paid_date) VALUES
(1, 18000.00, '2026-01-10'),
(2, 12000.00, '2026-01-20'),
(3, 22000.00, '2026-10-05'),
(4, 15000.00, '2026-10-18'),
(5, 14000.00, '2026-11-04'),
(6, 28000.00, '2026-11-15'),
(7, 16000.00, '2026-12-01'),
(8, 20000.00, '2026-12-10');

INSERT INTO claims (policy_id, claim_amount, claim_date, claim_status) VALUES
(1, 15000.00, '2026-06-12', 'SETTLED'),
(3, 19500.00, '2026-11-20', 'SETTLED'),
(6, 16000.00, '2026-12-05', 'APPROVED'),
(2, 9500.00, '2026-09-14', 'SETTLED'),
(5, 7500.00, '2026-12-08', 'SETTLED'),
(7, 4000.00, '2026-12-15', 'OPEN');

/*
output
insurance_reporting_db created with agents, customers, products, policies, premiums, claims
Inserted 6 agents, 6 customers, 4 products, 8 policies, 8 premiums, 6 claims

we created the insurance reporting database with six normalized innodb tables
we seeded agents customers products policies premiums and claims across four age bands
date offsets ensure expiring policy queries always return active upcoming renewals
*/
