# Set 1 - Retail Inventory Management (Normalisation, ER Diagram, and Notes)

## 1. Normalisation to 3NF

### Original Spreadsheet (Unnormalised)
`StockSheet(sku, product_name, category, supplier_name, supplier_phone, warehouse, quantity, reorder_level)`
Composite key if multi-warehouse: `(sku, warehouse)`.

### Anomalies in the Original Flat Sheet
1. **Insertion Anomaly:** You cannot add a new supplier (`Malabar Spice House`) or a new warehouse (`WH-DEL-01`) unless you also enter a product/SKU row.
2. **Update Anomaly:** If `Deccan Agro Ltd` changes its phone number, every product row supplied by them must be updated; missing one row leaves conflicting phone numbers.
3. **Delete Anomaly:** Deleting the last discontinued SKU (`SKU-110`) stored from `Metro Paper Works` also erases the supplier's contact details completely.

### Normalisation Steps (1NF -> 2NF -> 3NF)
- **1NF:** Ensure atomic column values (one SKU, one warehouse, one phone per cell) with primary key `(sku, warehouse)`.
- **2NF:** Remove partial dependencies on `(sku, warehouse)` — `product_name`, `category`, `supplier_name`, and `supplier_phone` depend only on `sku`, not on `warehouse`. Split into `products` and `inventory_stock`.
- **3NF:** Remove transitive dependencies (`sku -> supplier_id -> supplier_name, supplier_phone` and `sku -> category_id -> category_name`). Separate `categories`, `suppliers`, `warehouses`, `products`, and `inventory_stock`.

## 2. ER Diagram

```mermaid
erDiagram
    CATEGORIES ||--o{ PRODUCTS : classifies
    SUPPLIERS ||--o{ PRODUCTS : supplies
    PRODUCTS ||--o{ INVENTORY_STOCK : tracked_in
    WAREHOUSES ||--o{ INVENTORY_STOCK : stores

    CATEGORIES {
        int category_id PK
        varchar category_name UK
    }
    SUPPLIERS {
        int supplier_id PK
        varchar supplier_name
        varchar supplier_phone UK
    }
    WAREHOUSES {
        int warehouse_id PK
        varchar warehouse_code UK
        varchar city
    }
    PRODUCTS {
        int product_id PK
        varchar sku UK
        varchar product_name
        int category_id FK
        int supplier_id FK
        tinyint is_discontinued
    }
    INVENTORY_STOCK {
        int stock_id PK
        int product_id FK
        int warehouse_id FK
        int quantity
        int reorder_level
    }
```

## 3. Four Deliberately Failing Inserts (Evidence)

| Test Case | Constraint Violated | MySQL 8.4 Error |
| :--- | :--- | :--- |
| Duplicate `'SKU-101'` | `UNIQUE` (`products.sku`) | `ERROR 1062 (23000): Duplicate entry 'SKU-101' for key 'products.sku'` |
| `category_id = 99` | `FOREIGN KEY` (`fk_prod_category`) | `ERROR 1452 (23000): Cannot add or update a child row: a foreign key constraint fails` |
| `quantity = -15` | `CHECK (quantity >= 0)` | `ERROR 3819 (HY000): Check constraint 'chk_qty_nonneg' is violated.` |
| `sku = NULL` | `NOT NULL` (`products.sku`) | `ERROR 1048 (23000): Column 'sku' cannot be null` |

## 4. System Databases in MySQL 8.4
- **`information_schema`:** Read-only metadata catalog holding `TABLES`, `COLUMNS`, `TABLE_CONSTRAINTS`, engines, and approximate row counts (`TABLE_ROWS`).
- **`mysql`:** Core grant/privilege tables (`user`, `db`), time zones, and server settings.
- **`performance_schema`:** Low-overhead runtime instrumentation for query latency, locks, and memory usage.
- **`sys`:** Friendly views built on `performance_schema` and `information_schema` for quick DBA tuning.

```text
we normalized the flat inventory sheet to third normal form and removed all three anomalies
four failing inserts proved unique foreign key check and not null constraints protect data
system databases were explored using information schema tables to check engine and row counts
```
