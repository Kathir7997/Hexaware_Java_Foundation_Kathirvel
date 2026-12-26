# Set 3 - Retail Inventory Reservation (Output Document)

## Part 1: Inventory Reservation & Rollback (`reservation.sql`)

### 1. Valid Reservation (`sp_reserve_order('Aarav Mehta', 1, 3)`)

| reservation_status |
| :--- |
| COMMIT: Reserved order 1 for Aarav Mehta |

| product_id | product_name | stock_qty |
| :---: | :--- | :---: |
| 1 | Wireless Mouse | 12 |
| 4 | Keyboard Pro | 4 |

### 2. Insufficient Stock Rollback (`sp_reserve_order('Divya Nair', 4, 10)`)

| reservation_status |
| :--- |
| ROLLBACK: Insufficient stock (available 4, requested 10) |

| total_orders |
| :---: |
| 1 |

Product `4` stays at `4` units and no second order row or `order_items` row is saved.

### 3. Non-Transactional `MyISAM` Failure Case

| product_id | myisam_stock_after_rollback |
| :---: | :---: |
| 4 | 2 |

Even though `ROLLBACK` ran right after `UPDATE non_tx_stock SET stock_qty = stock_qty - 2`, `MyISAM` does not support transactions, so `ROLLBACK` is ignored and stock wrongly stays reduced at `2`.

## Part 2: Products Below Category Average Stock (`rank_report.sql`, on seeded products)

| product_id | product_name | category | stock_qty | category_avg_stock |
| :---: | :--- | :--- | :---: | :---: |
| 4 | Keyboard Pro | Electronics | 4 | 13.00 |
| 2 | USB-C Hub | Electronics | 8 | 13.00 |
| 6 | Coffee Kettle | Home | 6 | 13.00 |
| 8 | Wall Clock | Home | 8 | 13.00 |

## Part 3: Top 3 Products per Category (`CTE` + `ROW_NUMBER() OVER PARTITION BY`)

| category | category_rank | product_name | total_sales |
| :--- | :---: | :--- | :---: |
| Electronics | 1 | USB-C Hub | 42000.00 |
| Electronics | 2 | Wireless Mouse | 34000.00 |
| Electronics | 3 | Webcam HD | 28500.00 |
| Home | 1 | Desk Lamp | 27000.00 |
| Home | 2 | Coffee Kettle | 24300.00 |
| Home | 3 | Steam Iron | 19200.00 |

## Part 4: Month-on-Month Sales Change (`LAG` and `LEAD`)

| product_name | sales_month | current_revenue | prev_month_revenue | mom_change | next_month_revenue |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Wireless Mouse | 2026-10 | 8000.00 | NULL | NULL | 11000.00 |
| Wireless Mouse | 2026-11 | 11000.00 | 8000.00 | 3000.00 | 15000.00 |
| Wireless Mouse | 2026-12 | 15000.00 | 11000.00 | 4000.00 | NULL |
| USB-C Hub | 2026-10 | 10000.00 | NULL | NULL | 14000.00 |
| USB-C Hub | 2026-11 | 14000.00 | 10000.00 | 4000.00 | 18000.00 |
| USB-C Hub | 2026-12 | 18000.00 | 14000.00 | 4000.00 | NULL |
| Webcam HD | 2026-10 | 9000.00 | NULL | NULL | 7500.00 |
| Webcam HD | 2026-11 | 7500.00 | 9000.00 | -1500.00 | 12000.00 |
| Webcam HD | 2026-12 | 12000.00 | 7500.00 | 4500.00 | NULL |
| Keyboard Pro | 2026-10 | 5000.00 | NULL | NULL | 6000.00 |
| Keyboard Pro | 2026-11 | 6000.00 | 5000.00 | 1000.00 | 7000.00 |
| Keyboard Pro | 2026-12 | 7000.00 | 6000.00 | 1000.00 | NULL |
| Desk Lamp | 2026-10 | 6000.00 | NULL | NULL | 9000.00 |
| Desk Lamp | 2026-11 | 9000.00 | 6000.00 | 3000.00 | 12000.00 |
| Desk Lamp | 2026-12 | 12000.00 | 9000.00 | 3000.00 | NULL |
| Coffee Kettle | 2026-10 | 7000.00 | NULL | NULL | 8500.00 |
| Coffee Kettle | 2026-11 | 8500.00 | 7000.00 | 1500.00 | 8800.00 |
| Coffee Kettle | 2026-12 | 8800.00 | 8500.00 | 300.00 | NULL |
| Steam Iron | 2026-10 | 5500.00 | NULL | NULL | 6500.00 |
| Steam Iron | 2026-11 | 6500.00 | 5500.00 | 1000.00 | 7200.00 |
| Steam Iron | 2026-12 | 7200.00 | 6500.00 | 700.00 | NULL |
| Wall Clock | 2026-10 | 3000.00 | NULL | NULL | 3500.00 |
| Wall Clock | 2026-11 | 3500.00 | 3000.00 | 500.00 | 4000.00 |
| Wall Clock | 2026-12 | 4000.00 | 3500.00 | 500.00 | NULL |

## Part 5: ACID Explained with Concrete Examples

| Property | Concrete Example in `retail_inventory_db` |
| :--- | :--- |
| **Atomicity** | Decrementing `products.stock_qty`, inserting into `orders`, and inserting `order_items` happen together or roll back completely if payment/stock fails. |
| **Consistency** | `CHECK (stock_qty >= 0)` and foreign keys ensure stock can never drop below zero and `order_items` always point to a valid order and product. |
| **Isolation** | Using `SELECT ... FOR UPDATE` inside `InnoDB` prevents two shoppers from both reading `stock_qty = 4` and overselling `Keyboard Pro`. |
| **Durability** | Once `COMMIT` returns `'Reserved order 1'`, the `orders` row and stock change (`15 -> 12`) survive even a server restart via InnoDB redo logs. |
| **Non-Transactional Breakage** | With `ENGINE=MyISAM` (`non_tx_stock`), decrementing `4 -> 2` before a payment failure cannot be rolled back (`ROLLBACK` is ignored), leaving phantom lost inventory. |

```text
recorded stock reservation commit rollback and non transactional myisam failure outputs
verified low stock correlated subquery top three category cte and lag lead sales trends
explained each acid property with concrete examples from the retail inventory database
```
