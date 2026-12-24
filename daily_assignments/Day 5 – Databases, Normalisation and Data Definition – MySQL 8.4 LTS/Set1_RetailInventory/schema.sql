DROP DATABASE IF EXISTS retail_inventory_db;
CREATE DATABASE retail_inventory_db;
USE retail_inventory_db;

CREATE TABLE categories (
    category_id INT NOT NULL AUTO_INCREMENT,
    category_name VARCHAR(60) NOT NULL,
    PRIMARY KEY (category_id),
    UNIQUE INDEX uq_category_name (category_name)
) ENGINE=InnoDB;

CREATE TABLE suppliers (
    supplier_id INT NOT NULL AUTO_INCREMENT,
    supplier_name VARCHAR(100) NOT NULL,
    supplier_phone VARCHAR(20) NOT NULL,
    PRIMARY KEY (supplier_id),
    UNIQUE INDEX uq_supplier_phone (supplier_phone)
) ENGINE=InnoDB;

CREATE TABLE warehouses (
    warehouse_id INT NOT NULL AUTO_INCREMENT,
    warehouse_code VARCHAR(20) NOT NULL,
    city VARCHAR(60) NOT NULL,
    PRIMARY KEY (warehouse_id),
    UNIQUE INDEX uq_warehouse_code (warehouse_code)
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id INT NOT NULL AUTO_INCREMENT,
    sku VARCHAR(30) NOT NULL,
    product_name VARCHAR(120) NOT NULL,
    category_id INT NOT NULL,
    supplier_id INT NOT NULL,
    is_discontinued TINYINT NOT NULL DEFAULT 0,
    PRIMARY KEY (product_id),
    UNIQUE INDEX uq_product_sku (sku),
    CONSTRAINT fk_prod_category FOREIGN KEY (category_id)
        REFERENCES categories (category_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_prod_supplier FOREIGN KEY (supplier_id)
        REFERENCES suppliers (supplier_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE inventory_stock (
    stock_id INT NOT NULL AUTO_INCREMENT,
    product_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    PRIMARY KEY (stock_id),
    UNIQUE INDEX uq_prod_wh (product_id, warehouse_id),
    CONSTRAINT chk_qty_nonneg CHECK (quantity >= 0),
    CONSTRAINT chk_reorder_nonneg CHECK (reorder_level >= 0),
    CONSTRAINT fk_stock_product FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_stock_warehouse FOREIGN KEY (warehouse_id)
        REFERENCES warehouses (warehouse_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

/*
output
Query OK, 0 rows affected
Query OK, 1 row affected
Database changed
5 InnoDB tables created (categories, suppliers, warehouses, products, inventory_stock)

we created the retail inventory database in mysql workbench style with innodb tables
primary keys unique indexes check constraints and defaults are defined on the tables
foreign keys use on delete restrict and on update cascade to keep parent rows safe
*/
