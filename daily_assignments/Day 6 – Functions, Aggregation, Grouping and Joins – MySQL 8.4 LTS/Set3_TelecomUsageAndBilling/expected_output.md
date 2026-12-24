# Set 3 - Telecom Usage and Billing (Output Document)

## Query 1: Total Call Minutes per Plan

| plan_name | total_call_minutes |
| :--- | :---: |
| Unlimited 799 | 1640 |
| Value 499 | 1335 |
| Starter 299 | 560 |

## Query 2: Subscribers Exceeding Their Data Limit

| subscriber_id | full_name | plan_name | data_limit_gb | total_data_gb |
| :---: | :--- | :--- | :---: | :---: |
| 4 | Deepika Rao | Unlimited 799 | 100.00 | 112.40 |
| 2 | Bhavana Nair | Value 499 | 40.00 | 44.00 |
| 9 | Ishaan Joshi | Value 499 | 40.00 | 42.10 |
| 1 | Arjun Kumar | Starter 299 | 15.00 | 18.50 |
| 10 | Jaya Verma | Starter 299 | 15.00 | 16.80 |

## Query 3: Month-Wise Revenue

| bill_month | invoice_count | monthly_revenue |
| :---: | :---: | :---: |
| 2026-10 | 2 | 898.00 |
| 2026-11 | 3 | 1697.00 |
| 2026-12 | 5 | 2975.00 |

## Query 4: Invoices Overdue by More Than 15 Days

| formatted_invoice_no | full_name | amount | due_date | overdue_days | due_status |
| :--- | :--- | :---: | :---: | :---: | :--- |
| INV-TEL1002 | Bhavana Nair | 549.00 | 16-Nov-2026 | 38 | OVERDUE > 15 DAYS |
| INV-TEL1003 | Charan Reddy | 499.00 | 02-Dec-2026 | 22 | OVERDUE > 15 DAYS |
| INV-TEL1005 | Eshwar Iyer | 299.00 | 05-Dec-2026 | 19 | OVERDUE > 15 DAYS |
| INV-TEL1009 | Ishaan Joshi | 549.00 | 06-Dec-2026 | 18 | OVERDUE > 15 DAYS |

## Query 5: Subscribers with No Usage (`LEFT JOIN`)

| subscriber_id | full_name | circle |
| :---: | :--- | :--- |
| 11 | Kiran Patel | Maharashtra |
| 12 | Lavanya M | Karnataka |

## Query 6: ARPU by Circle

| circle | total_subscribers | arpu |
| :--- | :---: | :---: |
| Chennai | 4 | 506.50 |
| Karnataka | 4 | 474.25 |
| Maharashtra | 4 | 411.75 |

## Query 7: Plan Popularity

| plan_name | subscriber_count |
| :--- | :---: |
| Value 499 | 5 |
| Starter 299 | 4 |
| Unlimited 799 | 3 |

## Query 8: Top 10 Data Consumers

| subscriber_id | full_name | circle | total_data_gb |
| :---: | :--- | :--- | :---: |
| 4 | Deepika Rao | Karnataka | 112.40 |
| 7 | Gautam Menon | Chennai | 95.00 |
| 6 | Farah Khan | Maharashtra | 88.50 |
| 2 | Bhavana Nair | Chennai | 44.00 |
| 9 | Ishaan Joshi | Maharashtra | 42.10 |
| 8 | Harini S | Karnataka | 38.00 |
| 3 | Charan Reddy | Karnataka | 32.00 |
| 1 | Arjun Kumar | Chennai | 18.50 |
| 10 | Jaya Verma | Chennai | 16.80 |
| 5 | Eshwar Iyer | Maharashtra | 12.20 |

## Query 9: NULL Effect on `SUM` and `AVG` Fixed with `COALESCE`

| total_subscribers | subscribers_with_usage | sum_call_minutes | avg_ignoring_nulls | avg_fixed_with_coalesce |
| :---: | :---: | :---: | :---: | :---: |
| 12 | 10 | 3535 | 353.50 | 294.58 |

- Two subscribers (`Kiran Patel`, `Lavanya M`) have `NULL` call usage after `LEFT JOIN`.
- `AVG(u.total_minutes)` skips those 2 `NULL` rows (`3535 / 10 = 353.50`), inflating average minutes per subscriber.
- `AVG(COALESCE(u.total_minutes, 0))` (or `IFNULL`) converts missing rows to `0` (`3535 / 12 = 294.58`).

## Query 10: Revenue per Plan and Circle (`JOIN` + `GROUP BY` + Aggregate)

| circle | plan_name | invoice_count | total_revenue |
| :--- | :--- | :---: | :---: |
| Chennai | Unlimited 799 | 1 | 799.00 |
| Chennai | Starter 299 | 2 | 678.00 |
| Chennai | Value 499 | 1 | 549.00 |
| Karnataka | Value 499 | 2 | 998.00 |
| Karnataka | Unlimited 799 | 1 | 899.00 |
| Maharashtra | Unlimited 799 | 1 | 799.00 |
| Maharashtra | Value 499 | 1 | 549.00 |
| Maharashtra | Starter 299 | 1 | 299.00 |

```text
formatted workbench style output tables for all ten telecom usage and billing queries
showed how null call records skew average usage and fixed it using coalesce
documented arpu overdue invoices top ten data consumers and plan circle revenue cleanly
```
