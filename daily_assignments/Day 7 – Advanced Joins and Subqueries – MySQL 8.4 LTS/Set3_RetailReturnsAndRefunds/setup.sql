DROP DATABASE IF EXISTS retail_returns_db;
CREATE DATABASE retail_returns_db;
USE retail_returns_db;

CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(60) NOT NULL,
    region VARCHAR(20) NOT NULL
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(60) NOT NULL,
    role VARCHAR(40) NOT NULL,
    store_id INT NOT NULL,
    manager_id INT NULL,
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    city VARCHAR(40) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category VARCHAR(30) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    units_sold INT NOT NULL
);

CREATE TABLE returns (
    return_id INT PRIMARY KEY,
    product_id INT NOT NULL,
    customer_id INT NOT NULL,
    store_id INT NOT NULL,
    qty_returned INT NOT NULL,
    return_date DATE NOT NULL,
    reason VARCHAR(40) NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);

CREATE TABLE refunds (
    refund_id INT PRIMARY KEY,
    return_id INT NULL,
    refund_amount DECIMAL(10, 2) NOT NULL,
    refund_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (return_id) REFERENCES returns(return_id)
);

INSERT INTO stores VALUES
(1, 'Chennai T-Nagar', 'South'),
(2, 'Bengaluru Koramangala', 'South'),
(3, 'Mumbai Bandra', 'West'),
(4, 'Pune FC Road', 'West');

INSERT INTO employees VALUES
(1, 'Deepak Sharma', 'Regional Manager', 1, NULL),
(2, 'Lakshmi Narayanan', 'Store Manager', 1, 1),
(3, 'Nikhil Rao', 'Store Manager', 2, 1),
(4, 'Pooja Kulkarni', 'Store Manager', 3, 1),
(5, 'Arun Kumar', 'Returns Desk', 1, 2),
(6, 'Ritu Deshmukh', 'Returns Desk', 3, 4);

INSERT INTO customers VALUES
(1, 'Kiran Patel', 'Mumbai'),
(2, 'Divya Krishnan', 'Chennai'),
(3, 'Rohan Kulkarni', 'Pune'),
(4, 'Sneha Nair', 'Bengaluru'),
(5, 'Manoj Verma', 'Chennai'),
(6, 'Nandini Iyer', 'Bengaluru');

INSERT INTO products VALUES
(1, 'Bluetooth Earbuds', 'Electronics', 2000.00, 40),
(2, 'Denim Jacket', 'Apparel', 2500.00, 30),
(3, 'Running Shoes', 'Footwear', 3000.00, 50),
(4, 'Cotton Shirt', 'Apparel', 1200.00, 25),
(5, 'Coffee Maker', 'Appliances', 4000.00, 20),
(6, 'Travel Backpack', 'Accessories', 1500.00, 35);

INSERT INTO returns VALUES
(1, 1, 2, 1, 3, '2026-12-01', 'Defective'),
(2, 1, 1, 3, 3, '2026-12-02', 'Wrong Item'),
(3, 2, 4, 2, 2, '2026-12-04', 'Size Mismatch'),
(4, 2, 2, 1, 2, '2026-12-06', 'Damaged'),
(5, 3, 3, 4, 2, '2026-12-08', 'Size Mismatch'),
(6, 4, 5, 1, 3, '2026-12-10', 'Color Fade'),
(7, 5, 1, 3, 1, '2026-12-12', 'Defective'),
(8, 4, 3, 4, 1, '2026-12-15', 'Changed Mind'),
(9, 5, 4, 2, 1, '2026-12-17', 'Missing Part');

INSERT INTO refunds VALUES
(1, 1, 6000.00, '2026-12-02', 'COMPLETED'),
(2, 2, 6000.00, '2026-12-03', 'COMPLETED'),
(3, 3, 5000.00, '2026-12-05', 'COMPLETED'),
(4, 4, 5000.00, '2026-12-07', 'COMPLETED'),
(5, 5, 5500.00, '2026-12-10', 'COMPLETED'),
(6, 6, 3600.00, '2026-12-12', 'COMPLETED'),
(7, 7, 4000.00, '2026-12-14', 'COMPLETED'),
(8, NULL, 250.00, '2026-12-18', 'GOODWILL');

/*
output
Database retail_returns_db created
Inserted 4 stores, 6 employees, 6 customers, 6 products, 9 returns, 8 refunds

we created the retail returns database with stores employees customers products returns and refunds
one goodwill refund row has a null return id to demonstrate the not in null pitfall cleanly
two returns have no matching refund yet and one product has zero returns for outer join checks
*/
