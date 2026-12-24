# Set 2 - Insurance Policy Reporting (Output Document)

## Query 1: Policies Expiring in Next 30 Days (Masked Policy Numbers)

| policy_id | masked_policy_no | full_name | end_date | days_to_expiry |
| :---: | :--- | :--- | :---: | :---: |
| 6 | POL-****106 | Lakshmi Devi | 2027-01-03 | 10 |
| 1 | POL-****101 | Nikhil Menon | 2027-01-08 | 15 |
| 2 | POL-****102 | Nikhil Menon | 2027-01-18 | 25 |

*(Dates shown are relative to run date `2026-12-24`; `DATE_ADD(CURDATE(), INTERVAL ... DAY)` keeps `days_to_expiry` at `10`, `15`, and `25` on any day executed.)*

## Query 2: Total Premium per Product (`INNER JOIN`)

| product_id | product_name | category | total_premium |
| :---: | :--- | :--- | :---: |
| 1 | Health Shield Plus | Health | 68000.00 |
| 3 | Term Life Protect | Life | 35000.00 |
| 2 | Motor Secure Comprehensive | Motor | 26000.00 |
| 4 | Home Safe Plan | Property | 16000.00 |

## Query 3: Customers with More Than 1 Active Policy

| customer_id | full_name | active_policies |
| :---: | :--- | :---: |
| 1 | Nikhil Menon | 2 |
| 2 | Priya Sharma | 2 |

## Query 4: Claim Ratio Above 60% (`GROUP BY` + `HAVING`)

| product_name | total_premium | total_claims | claim_ratio_pct |
| :--- | :---: | :---: | :---: |
| Health Shield Plus | 68000.00 | 50500.00 | 74.26 |
| Motor Secure Comprehensive | 26000.00 | 17000.00 | 65.38 |

## Query 5: Policies Without Claims (`LEFT JOIN`)

| policy_id | masked_policy_no | full_name | product_name |
| :---: | :--- | :--- | :--- |
| 4 | POL-****104 | Priya Sharma | Term Life Protect |
| 8 | POL-****108 | Meenakshi Sundaram | Term Life Protect |

## Query 6: Average Premium by Age Band (`CASE`)

| age_band | policy_count | avg_premium |
| :--- | :---: | :---: |
| Above 60 | 1 | 28000.00 |
| 30 to 45 | 4 | 18250.00 |
| Under 30 | 2 | 15000.00 |
| 46 to 60 | 1 | 14000.00 |

## Query 7: Monthly New Policies

| policy_month | new_policies |
| :---: | :---: |
| 2026-01 | 2 |
| 2026-10 | 2 |
| 2026-11 | 2 |
| 2026-12 | 2 |

## Query 8: Top 5 Agents by Premium

| agent_id | agent_name | branch_city | total_premium |
| :---: | :--- | :--- | :---: |
| 1 | Ramesh Babu | Chennai | 33000.00 |
| 2 | Sonia Kapoor | Mumbai | 32000.00 |
| 5 | Tarun Gill | Delhi | 28000.00 |
| 3 | Deepak Verma | Bengaluru | 22000.00 |
| 6 | Kavita Rao | Hyderabad | 16000.00 |

## Query 9: Agent x Product Target Matrix (`CROSS JOIN` — 24 Rows Sample)

| agent_name | product_name |
| :--- | :--- |
| Anjali Menon | Health Shield Plus |
| Anjali Menon | Home Safe Plan |
| Anjali Menon | Motor Secure Comprehensive |
| Anjali Menon | Term Life Protect |
| ... | *(24 total combinations across 6 agents x 4 products)* |

## Join Choices Explained
- **`INNER JOIN`:** Used in Queries 1, 2, 3, 6, and 8 where only matching customer, policy, product, and premium rows are needed.
- **`LEFT JOIN`:** Used in Query 4 (so products/policies without claims still count premiums safely) and Query 5 (to isolate policies where `claims.claim_id IS NULL`).
- **`CROSS JOIN`:** Used in Query 9 to generate every `(agent, product)` pairing for branch target sheets.

```text
formatted output tables for all nine insurance reporting queries matching mysql workbench grids
masked policy numbers age bands claim ratio above sixty percent and join types are covered
ready for review and push to github alongside setup and reports scripts
```
