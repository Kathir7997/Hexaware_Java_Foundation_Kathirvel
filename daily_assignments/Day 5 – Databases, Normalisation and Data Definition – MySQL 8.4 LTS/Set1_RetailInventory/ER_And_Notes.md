# Set 1 - Retail Inventory Management (3NF, ER Model, and Workbench Output)

## 1. Normalisation (Flat Sheet to 3NF)

Original spreadsheet:
`(sku, product_name, category, supplier_name, supplier_phone, warehouse, quantity, reorder_level)`

Anomalies in the flat spreadsheet:
- **Insert anomaly:** Cannot add a new supplier or a new warehouse without adding a product row first.
- **Update anomaly:** Changing a supplier's phone number requires editing every row for that supplier; missing one row gives wrong phone numbers.
- **Delete anomaly:** Deleting the last discontinued item (`SKU-110`) also deletes `Metro Paper Works` and its phone number.

3NF decomposition:
1. `categories(category_id PK, category_name UQ)`
2. `suppliers(supplier_id PK, supplier_name, supplier_phone UQ)`
3. `warehouses(warehouse_id PK, warehouse_code UQ, city)`
4. `products(product_id PK, sku UQ, product_name, category_id FK, supplier_id FK, is_discontinued)`
5. `inventory_stock(stock_id PK, product_id FK, warehouse_id FK, quantity, reorder_level)` with `UNIQUE(product_id, warehouse_id)`

## 2. ER Model (MySQL Workbench 8.4)

![Retail Inventory ER Model](./er_model.jpg)

## 3. Four Deliberately Failing Inserts (MySQL Workbench Error Codes)

| Test | Reason it Fails | MySQL Workbench Output |
| :--- | :--- | :--- |
| Duplicate `'SKU-101'` | Duplicate `UNIQUE` key | `Error Code: 1062. Duplicate entry 'SKU-101' for key 'products.uq_product_sku'` |
| `category_id = 99` | Missing parent in `categories` | `Error Code: 1452. Cannot add or update a child row: a foreign key constraint fails` |
| `quantity = -15` | Fails `CHECK (quantity >= 0)` | `Error Code: 3819. Check constraint 'chk_qty_nonneg' is violated.` |
| `sku = NULL` | Fails `NOT NULL` | `Error Code: 1048. Column 'sku' cannot be null` |

## 4. System Databases Checked
- `information_schema`: Holds metadata (`TABLES`, `COLUMNS`, `TABLE_CONSTRAINTS`, engine, `TABLE_ROWS`).
- `mysql`: Holds user accounts, privileges, and server configuration.
- `performance_schema`: Tracks query execution timing, locks, and memory stats.
- `sys`: Easy-to-read helper views built over `performance_schema`.

```text
normalized the flat stock sheet into five third normal form tables and drew the er model
wrote mysql workbench compatible scripts with safe updates handled and four error tests
verified system databases and table engines using information schema tables query
```
