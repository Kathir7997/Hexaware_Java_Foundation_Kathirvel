# Set 1 - Retail Sales Reporting (Output Document)

## Query 1: Top 5 Products by Revenue

| product_id | product_name | category | total_revenue |
| :---: | :--- | :--- | :---: |
| 4 | Running Shoes | Apparel | 13000.00 |
| 2 | USB-C Hub | Electronics | 4200.00 |
| 3 | Cotton Kurta | Apparel | 3600.00 |
| 6 | Desk Lamp | Home | 3300.00 |
| 1 | Wireless Mouse | Electronics | 3000.00 |

## Query 2: Month-Wise Sales

| sales_month | total_orders | monthly_sales |
| :---: | :---: | :---: |
| 2026-10 | 3 | 8100.00 |
| 2026-11 | 4 | 9600.00 |
| 2026-12 | 4 | 12300.00 |

## Query 3: Customers with More Than 3 Orders (`HAVING`)

| customer_id | customer_label | total_orders |
| :---: | :--- | :---: |
| 1 | AARAV MEHTA (Chennai) | 4 |
| 2 | DIVYA NAIR (Bengaluru) | 4 |

## Query 4: Average Basket Value per City

| city | total_orders | avg_basket_value |
| :--- | :---: | :---: |
| Hyderabad | 1 | 6700.00 |
| Bengaluru | 4 | 3425.00 |
| Chennai | 5 | 1680.00 |
| Mumbai | 1 | 1200.00 |

## Query 5: Orders Without Payment (`LEFT JOIN`)

| order_id | customer_name | order_date | days_unpaid |
| :---: | :--- | :---: | :---: |
| 10 | SNEHA IYER | 03-Dec-2026 | 21 |
| 11 | VIKRAM DAS | 16-Dec-2026 | 8 |

## Query 6: Customers with No Orders (`LEFT JOIN`)

| customer_id | customer_name | city |
| :---: | :--- | :--- |
| 6 | Pooja Verma | Bengaluru |

## Query 7: Product-Category Revenue Share

| category | category_revenue | revenue_share_pct |
| :--- | :---: | :---: |
| Apparel | 16600.00 | 55.33 |
| Electronics | 7200.00 | 24.00 |
| Home | 4400.00 | 14.67 |
| Grocery | 1800.00 | 6.00 |

## Query 8: Day with Highest Sales

| order_date | formatted_day | day_sales |
| :---: | :---: | :---: |
| 2026-12-03 | 03 Dec 2026 | 7800.00 |

## Query 9: NULL Behaviour in `COUNT(*)`, `COUNT(col)`, `SUM`, `AVG`

| total_orders | non_null_discounts | total_discount | avg_ignoring_nulls | avg_treating_null_as_zero |
| :---: | :---: | :---: | :---: | :---: |
| 11 | 6 | 800.00 | 133.33 | 72.73 |

- `COUNT(*)` counts all `11` rows, while `COUNT(discount)` skips `NULL` rows (`6`).
- `SUM(discount)` adds only non-NULL values (`800.00`).
- `AVG(discount)` divides `800.00` by `6` (`133.33`), whereas `AVG(IFNULL(discount, 0))` divides by all `11` orders (`72.73`).

## Query 10: `WHERE` vs `HAVING`

| city | q4_orders | q4_sales |
| :--- | :---: | :---: |
| Bengaluru | 3 | 8500.00 |
| Hyderabad | 2 | 6700.00 |
| Chennai | 3 | 5500.00 |

- **`WHERE o.order_date >= '2026-11-01'`** filters individual order rows **before** grouping by city.
- **`HAVING q4_sales > 4000.00`** filters the aggregated city totals **after** `GROUP BY` and `SUM(...)` run (filtering out Mumbai's `1200.00`).

```text
recorded workbench output tables for all ten retail sales reporting queries cleanly
demonstrated null handling in count sum and avg and explained where versus having
all result rows match the seeded customers products orders items and payments data
```
