# Set 3 - Retail Returns and Refunds (Output Document)

## Query 1: Products with Return Rate Above 10% (`INNER JOIN` + `HAVING`)

| product_id | product_name | units_sold | units_returned | return_rate_pct |
| :---: | :--- | :---: | :---: | :---: |
| 4 | Cotton Shirt | 25 | 4 | 16.00 |
| 1 | Bluetooth Earbuds | 40 | 6 | 15.00 |
| 2 | Denim Jacket | 30 | 4 | 13.33 |

## Query 2: Customers with Returns but No Refund (`LEFT JOIN`)

| return_id | customer_name | product_name | return_date | reason |
| :---: | :--- | :--- | :---: | :--- |
| 8 | Rohan Kulkarni | Cotton Shirt | 2026-12-15 | Changed Mind |
| 9 | Sneha Nair | Coffee Maker | 2026-12-17 | Missing Part |

## Query 3: Stores Ranked by Total Refund Value (`LEFT JOIN`)

| store_id | store_name | region | refund_count | total_refund_value |
| :---: | :--- | :---: | :---: | :---: |
| 1 | Chennai T-Nagar | South | 3 | 14600.00 |
| 3 | Mumbai Bandra | West | 2 | 10000.00 |
| 4 | Pune FC Road | West | 1 | 5500.00 |
| 2 | Bengaluru Koramangala | South | 1 | 5000.00 |

## Query 4: Employees and Their Managers (`SELF JOIN`)

| emp_id | emp_name | role | manager_name |
| :---: | :--- | :--- | :--- |
| 1 | Deepak Sharma | Regional Manager | Regional Head |
| 2 | Lakshmi Narayanan | Store Manager | Deepak Sharma |
| 3 | Nikhil Rao | Store Manager | Deepak Sharma |
| 4 | Pooja Kulkarni | Store Manager | Deepak Sharma |
| 5 | Arun Kumar | Returns Desk | Lakshmi Narayanan |
| 6 | Ritu Deshmukh | Returns Desk | Pooja Kulkarni |

## Query 5: Products with Zero Returns (`LEFT JOIN`)

| product_id | product_name | category | units_sold |
| :---: | :--- | :--- | :---: |
| 6 | Travel Backpack | Accessories | 35 |

## Query 6: All Customers and Their Total Refunds (`RIGHT JOIN`)

| customer_id | customer_name | city | return_count | total_refunded |
| :---: | :--- | :--- | :---: | :---: |
| 2 | Divya Krishnan | Chennai | 2 | 11000.00 |
| 1 | Kiran Patel | Mumbai | 2 | 10000.00 |
| 3 | Rohan Kulkarni | Pune | 1 | 5500.00 |
| 4 | Sneha Nair | Bengaluru | 1 | 5000.00 |
| 5 | Manoj Verma | Chennai | 1 | 3600.00 |
| 6 | Nandini Iyer | Bengaluru | 0 | 0.00 |

## Query 7: Return Reason Summary (`LEFT JOIN`)

| reason | return_count | returned_units | total_refund_payout |
| :--- | :---: | :---: | :---: |
| Size Mismatch | 2 | 4 | 10500.00 |
| Defective | 2 | 4 | 10000.00 |
| Wrong Item | 1 | 3 | 6000.00 |
| Damaged | 1 | 2 | 5000.00 |
| Color Fade | 1 | 3 | 3600.00 |
| Changed Mind | 1 | 1 | 0.00 |
| Missing Part | 1 | 1 | 0.00 |

## Query 8: Refund Processing Days (`INNER JOIN`)

| refund_id | return_id | customer_name | processing_days | refund_amount |
| :---: | :---: | :--- | :---: | :---: |
| 5 | 5 | Rohan Kulkarni | 2 | 5500.00 |
| 6 | 6 | Manoj Verma | 2 | 3600.00 |
| 7 | 7 | Kiran Patel | 2 | 4000.00 |
| 1 | 1 | Divya Krishnan | 1 | 6000.00 |
| 2 | 2 | Kiran Patel | 1 | 6000.00 |
| 3 | 3 | Sneha Nair | 1 | 5000.00 |
| 4 | 4 | Divya Krishnan | 1 | 5000.00 |

## Query 9: Region Refund Totals (`LEFT JOIN`)

| region | store_count | return_count | region_refund_total |
| :---: | :---: | :---: | :---: |
| South | 2 | 5 | 19600.00 |
| West | 2 | 4 | 15500.00 |

## Query 10: Customers with Multiple Returns (`SELF JOIN`)

| customer_name | first_return_id | second_return_id | first_date | second_date |
| :--- | :---: | :---: | :---: | :---: |
| Divya Krishnan | 1 | 4 | 2026-12-01 | 2026-12-06 |
| Kiran Patel | 2 | 7 | 2026-12-02 | 2026-12-12 |
| Sneha Nair | 3 | 9 | 2026-12-04 | 2026-12-17 |
| Rohan Kulkarni | 5 | 8 | 2026-12-08 | 2026-12-15 |

## Queries 11–12: `NOT IN` NULL Pitfall vs `NOT EXISTS` Fix

### Query 11 (`NOT IN` with a `NULL` in `refunds.return_id`)

`Empty set (0 rows)` — Because refund `8` has `return_id = NULL`, every comparison `r.return_id <> NULL` becomes `UNKNOWN`, causing `NOT IN` to reject all rows.

### Query 12 (`NOT EXISTS` Correction)

| return_id | customer_name |
| :---: | :--- |
| 8 | Rohan Kulkarni |
| 9 | Sneha Nair |

## Queries 13–14: Regional Store Comparison (`ALL` and `ANY`)

### Query 13: Highest-Refund Store per Region (`>= ALL`)

| store_id | store_name | region | total_refund |
| :---: | :--- | :---: | :---: |
| 1 | Chennai T-Nagar | South | 14600.00 |
| 3 | Mumbai Bandra | West | 10000.00 |

### Query 14: Stores Beating `ANY` Other Store in Same Region (`> ANY`)

| store_id | store_name | region | total_refund |
| :---: | :--- | :---: | :---: |
| 1 | Chennai T-Nagar | South | 14600.00 |
| 3 | Mumbai Bandra | West | 10000.00 |

## Queries 15–16: Two Nested Subqueries

### Query 15: Second-Highest Store Refund Total

| store_id | store_name | second_highest_store_refund |
| :---: | :--- | :---: |
| 3 | Mumbai Bandra | 10000.00 |

### Query 16: Products Above Average Product Refund (`7020.00`)

| product_id | product_name | product_refund_total |
| :---: | :--- | :---: |
| 1 | Bluetooth Earbuds | 12000.00 |
| 2 | Denim Jacket | 10000.00 |

## 100x Data Volume Scaling Note (Questions 1 to 10)

| Question | At 100x Volume (Bottleneck & Fix) |
| :---: | :--- |
| Q1 (Return rate > 10%) | Full scan of `returns` slows down; add index on `returns(product_id)` or pre-aggregate monthly product returns. |
| Q2 (Unrefunded returns) | `LEFT JOIN refunds` scans grows; index `refunds(return_id)` and filter recent `return_date` windows. |
| Q3 (Store refund total) | Three-table aggregation gets heavy; add composite indexes on `returns(store_id)` and `refunds(return_id)` or use daily store summaries. |
| Q4 (Employee managers) | Stays very fast since `employees` remains small; keep an index on `employees(manager_id)`. |
| Q5 (Zero-return products) | `LEFT JOIN` over huge `returns` degrades; switch to indexed `NOT EXISTS` on `returns(product_id)`. |
| Q6 (All customer refunds) | `RIGHT JOIN` forces customer-wide grouping; partition/archive old `returns` and index `returns(customer_id)`. |
| Q7 (Return reason summary) | Full table group-by on `reason`; add covering index on `returns(reason, qty_returned)` and filter by quarter. |
| Q8 (Processing days) | Joining large `refunds` and `returns` grows linearly; add index on `refunds(refund_date)` and paginate with `LIMIT`. |
| Q9 (Region totals) | Grouping millions of join rows slows down; maintain a scheduled daily region-refund rollup table. |
| Q10 (Repeat returners) | `SELF JOIN` on `returns(customer_id)` blows up for frequent shoppers; index `returns(customer_id, return_date)` and add `LIMIT` or date range. |

```text
recorded all ten retail returns and refunds query outputs plus the null pitfall demo
compared store refunds inside each region using any and all with two nested subqueries
added the one hundred times scaling guide explaining indexes and summary tables needed
```
