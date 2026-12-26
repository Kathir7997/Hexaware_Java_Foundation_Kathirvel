DROP DATABASE IF EXISTS retail_inventory_db;
CREATE DATABASE retail_inventory_db;
USE retail_inventory_db;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(60) NOT NULL,
    category VARCHAR(30) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_qty INT NOT NULL,
    CHECK (stock_qty >= 0)
) ENGINE=InnoDB;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(12, 2) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE order_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    qty INT NOT NULL,
    line_total DECIMAL(12, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

CREATE TABLE monthly_sales (
    sale_id INT PRIMARY KEY,
    product_id INT NOT NULL,
    sales_month VARCHAR(7) NOT NULL,
    revenue DECIMAL(12, 2) NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

INSERT INTO products VALUES
(1, 'Wireless Mouse', 'Electronics', 1000.00, 15),
(2, 'USB-C Hub', 'Electronics', 2000.00, 8),
(3, 'Webcam HD', 'Electronics', 3000.00, 25),
(4, 'Keyboard Pro', 'Electronics', 3500.00, 4),
(5, 'Desk Lamp', 'Home', 1500.00, 20),
(6, 'Coffee Kettle', 'Home', 2200.00, 6),
(7, 'Steam Iron', 'Home', 1800.00, 18),
(8, 'Wall Clock', 'Home', 900.00, 8);

INSERT INTO monthly_sales VALUES
(1, 1, '2026-10', 8000.00),
(2, 1, '2026-11', 11000.00),
(3, 1, '2026-12', 15000.00),
(4, 2, '2026-10', 10000.00),
(5, 2, '2026-11', 14000.00),
(6, 2, '2026-12', 18000.00),
(7, 3, '2026-10', 9000.00),
(8, 3, '2026-11', 7500.00),
(9, 3, '2026-12', 12000.00),
(10, 4, '2026-10', 5000.00),
(11, 4, '2026-11', 6000.00),
(12, 4, '2026-12', 7000.00),
(13, 5, '2026-10', 6000.00),
(14, 5, '2026-11', 9000.00),
(15, 5, '2026-12', 12000.00),
(16, 6, '2026-10', 7000.00),
(17, 6, '2026-11', 8500.00),
(18, 6, '2026-12', 8800.00),
(19, 7, '2026-10', 5500.00),
(20, 7, '2026-11', 6500.00),
(21, 7, '2026-12', 7200.00),
(22, 8, '2026-10', 3000.00),
(23, 8, '2026-11', 3500.00),
(24, 8, '2026-12', 4000.00);

/*
output
Database retail_inventory_db created
Inserted 8 products and 24 monthly sales rows using InnoDB

we created the retail inventory database with innodb tables for products orders order items and monthly sales
products enforce non negative stock quantities so invalid reservations cannot corrupt inventory counts
monthly sales tracks three consecutive months across electronics and home categories for ranking and trend analysis
*/
