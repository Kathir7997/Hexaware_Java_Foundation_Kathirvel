USE retail_inventory_db;

INSERT INTO categories (category_name) VALUES
('Beverages'), ('Snacks'), ('Dairy'), ('Bakery'), ('Grains'),
('Spices'), ('Personal Care'), ('Cleaning'), ('Frozen'), ('Stationery');

INSERT INTO suppliers (supplier_name, supplier_phone) VALUES
('FreshRoast Foods', '9840011001'),
('Deccan Agro Ltd', '9840011002'),
('Nilgiri Dairy Co', '9840011003'),
('Golden Crust Mills', '9840011004'),
('Cauvery Grains', '9840011005'),
('Malabar Spice House', '9840011006'),
('PureCare Essentials', '9840011007'),
('Sparkle Home Needs', '9840011008'),
('Arctic Cold Chain', '9840011009'),
('Metro Paper Works', '9840011010');

INSERT INTO warehouses (warehouse_code, city) VALUES
('WH-CHN-01', 'Chennai'),
('WH-BLR-01', 'Bengaluru'),
('WH-HYD-01', 'Hyderabad'),
('WH-MUM-01', 'Mumbai'),
('WH-DEL-01', 'Delhi'),
('WH-COK-01', 'Kochi'),
('WH-PNQ-01', 'Pune'),
('WH-AMD-01', 'Ahmedabad'),
('WH-CCU-01', 'Kolkata'),
('WH-CBE-01', 'Coimbatore');

INSERT INTO products (sku, product_name, category_id, supplier_id, is_discontinued) VALUES
('SKU-101', 'Filter Coffee 250g', 1, 1, 0),
('SKU-102', 'Salted Cashews 200g', 2, 2, 0),
('SKU-103', 'Toned Milk 1L', 3, 3, 0),
('SKU-104', 'Whole Wheat Loaf', 4, 4, 0),
('SKU-105', 'Basmati Rice 5kg', 5, 5, 0),
('SKU-106', 'Tellicherry Pepper 100g', 6, 6, 0),
('SKU-107', 'Herbal Soap Pack', 7, 7, 0),
('SKU-108', 'Floor Cleaner 1L', 8, 8, 0),
('SKU-109', 'Frozen Green Peas 500g', 9, 9, 0),
('SKU-110', 'Old Ballpoint Set', 10, 10, 1);

INSERT INTO inventory_stock (product_id, warehouse_id, quantity, reorder_level) VALUES
(1, 1, 120, 20),
(2, 2, 85, 15),
(3, 1, 240, 50),
(4, 3, 60, 15),
(5, 4, 150, 25),
(6, 6, 95, 20),
(7, 5, 110, 20),
(8, 7, 75, 15),
(9, 8, 45, 10),
(10, 10, 5, 10);

INSERT INTO products (sku, product_name, category_id, supplier_id) VALUES ('SKU-101', 'Duplicate Coffee', 1, 1);
INSERT INTO products (sku, product_name, category_id, supplier_id) VALUES ('SKU-999', 'Ghost Item', 99, 1);
INSERT INTO inventory_stock (product_id, warehouse_id, quantity, reorder_level) VALUES (1, 2, -15, 10);
INSERT INTO products (sku, product_name, category_id, supplier_id) VALUES (NULL, 'Missing SKU Item', 1, 1);

SELECT supplier_id, supplier_name, supplier_phone FROM suppliers WHERE supplier_id = 2;
UPDATE suppliers SET supplier_phone = '9840099992' WHERE supplier_id = 2;
SELECT supplier_id, supplier_name, supplier_phone FROM suppliers WHERE supplier_id = 2;

SELECT p.sku, p.product_name, i.quantity FROM products p JOIN inventory_stock i ON p.product_id = i.product_id WHERE p.is_discontinued = 1;
DELETE FROM inventory_stock WHERE product_id IN (SELECT product_id FROM products WHERE is_discontinued = 1);
DELETE FROM products WHERE is_discontinued = 1;
SELECT sku, product_name FROM products WHERE is_discontinued = 1;

SHOW DATABASES;
SELECT TABLE_NAME, ENGINE, TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory_db'
ORDER BY TABLE_NAME;

/*
output
Valid inserts: 10 rows inserted into each of categories, suppliers, warehouses, products, inventory_stock
Failing insert 1 (duplicate key): ERROR 1062 (23000): Duplicate entry 'SKU-101' for key 'products.sku'
Failing insert 2 (missing parent): ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails
Failing insert 3 (negative quantity): ERROR 3819 (HY000): Check constraint 'chk_qty_nonneg' is violated
Failing insert 4 (null mandatory column): ERROR 1048 (23000): Column 'sku' cannot be null

Before UPDATE: supplier_id=2, Deccan Agro Ltd, 9840011002
After UPDATE : supplier_id=2, Deccan Agro Ltd, 9840099992
Before DELETE: SKU-110, Old Ballpoint Set, quantity=5
After DELETE : Empty set (0 rows)

information_schema.TABLES for retail_inventory_db:
  categories      | InnoDB | 10
  inventory_stock | InnoDB | 9
  products        | InnoDB | 9
  suppliers       | InnoDB | 10
  warehouses      | InnoDB | 10

we inserted ten rows per table and demonstrated four failing inserts violating key foreign check and not null rules
we updated supplier phone and removed discontinued skus cleanly with before and after select checks
finally we queried information schema tables to confirm innodb engine and row counts
*/
