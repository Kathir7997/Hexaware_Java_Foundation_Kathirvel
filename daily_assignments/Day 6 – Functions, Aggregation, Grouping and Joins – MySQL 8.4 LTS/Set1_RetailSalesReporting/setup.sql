DROP DATABASE IF EXISTS retail_sales_db;
CREATE DATABASE retail_sales_db;
USE retail_sales_db;

CREATE TABLE customers (
    customer_id INT NOT NULL AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL,
    city VARCHAR(60) NOT NULL,
    joined_date DATE NOT NULL,
    PRIMARY KEY (customer_id),
    UNIQUE INDEX uq_cust_email (email)
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id INT NOT NULL AUTO_INCREMENT,
    product_name VARCHAR(120) NOT NULL,
    category VARCHAR(60) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (product_id)
) ENGINE=InnoDB;

CREATE TABLE orders (
    order_id INT NOT NULL AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    discount DECIMAL(10, 2) NULL,
    PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE order_items (
    item_id INT NOT NULL AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    qty INT NOT NULL,
    line_price DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (item_id),
    CONSTRAINT fk_item_order FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_item_product FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE payments (
    payment_id INT NOT NULL AUTO_INCREMENT,
    order_id INT NOT NULL,
    paid_amount DECIMAL(10, 2) NOT NULL,
    paid_date DATE NOT NULL,
    payment_mode VARCHAR(30) NOT NULL,
    PRIMARY KEY (payment_id),
    UNIQUE INDEX uq_payment_order (order_id),
    CONSTRAINT fk_pay_order FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO customers (customer_name, email, city, joined_date) VALUES
('Aarav Mehta', 'aarav@mail.com', 'Chennai', '2026-06-10'),
('Divya Nair', 'divya@mail.com', 'Bengaluru', '2026-07-15'),
('Karthik Raja', 'karthik@mail.com', 'Chennai', '2026-08-01'),
('Sneha Iyer', 'sneha@mail.com', 'Hyderabad', '2026-09-05'),
('Vikram Das', 'vikram@mail.com', 'Mumbai', '2026-10-12'),
('Pooja Verma', 'pooja@mail.com', 'Bengaluru', '2026-11-20');

INSERT INTO products (product_name, category, unit_price) VALUES
('Wireless Mouse', 'Electronics', 750.00),
('USB-C Hub', 'Electronics', 1400.00),
('Cotton Kurta', 'Apparel', 1200.00),
('Running Shoes', 'Apparel', 2600.00),
('Steel Water Bottle', 'Home', 550.00),
('Desk Lamp', 'Home', 1100.00),
('Arabica Coffee 500g', 'Grocery', 600.00);

INSERT INTO orders (customer_id, order_date, discount) VALUES
(1, '2026-10-05', 100.00),
(1, '2026-10-22', NULL),
(1, '2026-11-11', 150.00),
(1, '2026-12-03', NULL),
(2, '2026-10-18', 200.00),
(2, '2026-11-08', 0.00),
(2, '2026-11-25', NULL),
(2, '2026-12-14', 300.00),
(3, '2026-11-19', NULL),
(4, '2026-12-03', 50.00),
(5, '2026-12-16', NULL);

INSERT INTO order_items (order_id, product_id, qty, line_price) VALUES
(1, 1, 2, 750.00),
(2, 2, 1, 1400.00),
(3, 4, 1, 2600.00),
(4, 5, 2, 550.00),
(5, 4, 2, 2600.00),
(6, 3, 2, 1200.00),
(7, 2, 2, 1400.00),
(8, 6, 3, 1100.00),
(9, 7, 3, 600.00),
(10, 4, 2, 2600.00),
(10, 1, 2, 750.00),
(11, 3, 1, 1200.00);

INSERT INTO payments (order_id, paid_amount, paid_date, payment_mode) VALUES
(1, 1400.00, '2026-10-05', 'UPI'),
(2, 1400.00, '2026-10-22', 'CARD'),
(3, 2450.00, '2026-11-11', 'UPI'),
(4, 1100.00, '2026-12-03', 'NETBANKING'),
(5, 5000.00, '2026-10-18', 'CARD'),
(6, 2400.00, '2026-11-08', 'UPI'),
(7, 2800.00, '2026-11-25', 'UPI'),
(8, 3000.00, '2026-12-14', 'CARD'),
(9, 1800.00, '2026-11-19', 'UPI');

/*
output
retail_sales_db created with customers, products, orders, order_items, payments
Inserted 6 customers, 7 products, 11 orders, 12 order_items, 9 payments

we created the retail sales database with five related innodb tables
we inserted customers products orders order items and payments with some unpaid and null values
this seed data supports aggregation join null behavior and date reporting queries
*/
