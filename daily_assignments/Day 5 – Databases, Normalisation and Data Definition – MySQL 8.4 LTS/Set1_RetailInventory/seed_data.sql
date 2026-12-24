USE retail_inventory_db;
SET SQL_SAFE_UPDATES = 0;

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

SELECT supplier_id, supplier_name, supplier_phone FROM suppliers WHERE supplier_id = 2;
UPDATE suppliers SET supplier_phone = '9840099992' WHERE supplier_id = 2;
SELECT supplier_id, supplier_name, supplier_phone FROM suppliers WHERE supplier_id = 2;

SELECT p.sku, p.product_name, i.quantity
FROM products p
JOIN inventory_stock i ON p.product_id = i.product_id
WHERE p.is_discontinued = 1;

DELETE FROM inventory_stock
WHERE product_id IN (SELECT product_id FROM products WHERE is_discontinued = 1);
DELETE FROM products WHERE is_discontinued = 1;

SELECT sku, product_name FROM products WHERE is_discontinued = 1;

SHOW DATABASES;
SELECT TABLE_NAME, ENGINE, TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory_db'
ORDER BY TABLE_NAME;

INSERT INTO products (sku, product_name, category_id, supplier_id) VALUES ('SKU-101', 'Duplicate Coffee', 1, 1);
INSERT INTO products (sku, product_name, category_id, supplier_id) VALUES ('SKU-999', 'Ghost Item', 99, 1);
INSERT INTO inventory_stock (product_id, warehouse_id, quantity, reorder_level) VALUES (1, 2, -15, 10);
INSERT INTO products (sku, product_name, category_id, supplier_id) VALUES (NULL, 'Missing SKU Item', 1, 1);

/*
output
10 rows inserted into each of categories, suppliers, warehouses, products, inventory_stock
Before UPDATE: supplier_id=2 | Deccan Agro Ltd | 9840011002
After UPDATE : supplier_id=2 | Deccan Agro Ltd | 9840099992
Before DELETE: SKU-110 | Old Ballpoint Set | 5
After DELETE : 0 rows returned

SHOW DATABASES lists: information_schema, mysql, performance_schema, retail_inventory_db, sys
information_schema.TABLES for retail_inventory_db:
  categories      | InnoDB | 10
  inventory_stock | InnoDB | 9
  products        | InnoDB | 9
  suppliers       | InnoDB | 10
  warehouses      | InnoDB | 10

Failing inserts at bottom (run one by one in MySQL Workbench):
  1. Error Code: 1062. Duplicate entry 'SKU-101' for key 'products.uq_product_sku'
  2. Error Code: 1452. Cannot add or update a child row: a foreign key constraint fails
  3. Error Code: 3819. Check constraint 'chk_qty_nonneg' is violated
  4. Error Code: 1048. Column 'sku' cannot be null

we turned off safe updates so workbench lets us update and delete by non key columns
valid inserts updates deletes and system catalog queries run first from top to bottom
four failing inserts sit at the end to verify duplicate key missing parent negative stock and null errors
*/
