# Set 1 - Logistics Shipment Analysis (Output Document)

## Query 1: Shipments Delayed by More Than 2 Days (`INNER JOIN`)

| shipment_id | tracking_no | carrier_name | customer_name | delay_days |
| :---: | :---: | :--- | :--- | :---: |
| 3 | TRK1003 | Delhivery Surface | Aarav Mehta | 4 |
| 5 | TRK1005 | Delhivery Surface | Divya Nair | 4 |
| 8 | TRK1008 | Delhivery Surface | Rohan Verma | 4 |
| 4 | TRK1004 | SafeXpress Cargo | Aarav Mehta | 3 |
| 7 | TRK1007 | SafeXpress Cargo | Divya Nair | 3 |

## Query 2: Hubs with No Outbound Shipments (`LEFT JOIN`)

| hub_id | hub_name | city |
| :---: | :--- | :--- |
| 4 | Kochi Port | Kochi |

## Query 3: Employees with Their Supervisors (`SELF JOIN`)

| emp_id | emp_name | role | supervisor_name |
| :---: | :--- | :--- | :--- |
| 1 | Karthik Rao | Regional Director | Top Manager |
| 2 | Meera Menon | Hub Manager | Karthik Rao |
| 3 | Suresh Babu | Dispatch Lead | Karthik Rao |
| 4 | Ananya Roy | Hub Manager | Karthik Rao |
| 5 | Pranav Joshi | Route Coordinator | Meera Menon |
| 6 | Neha Kapoor | Hub Executive | Suresh Babu |

## Query 4: All Carriers Including Unused Ones (`RIGHT JOIN`)

| carrier_id | carrier_name | mode | total_shipments |
| :---: | :--- | :---: | :---: |
| 1 | BlueDart Express | Air | 4 |
| 2 | Delhivery Surface | Road | 4 |
| 3 | SafeXpress Cargo | Road | 3 |
| 4 | QuickFreight Air | Air | 0 |

## Query 5: Customer Shipments with Logged Events (`INNER JOIN`)

| customer_id | customer_name | shipments_sent | event_logs | total_spend |
| :---: | :--- | :---: | :---: | :---: |
| 1 | Aarav Mehta | 4 | 5 | 3340.00 |
| 2 | Divya Nair | 3 | 3 | 2890.00 |
| 3 | Rohan Verma | 2 | 2 | 1620.00 |

## Query 6: Shipments Without Delivery Events (`LEFT JOIN`)

| shipment_id | tracking_no | customer_name | shipped_date |
| :---: | :---: | :--- | :---: |
| 10 | TRK1010 | Sneha Iyer | 2026-12-14 |
| 11 | TRK1011 | Sneha Iyer | 2026-12-15 |

## Query 7: Origin Hub, Destination Hub, and Carrier Route Summary (`INNER JOIN` on Multiple Aliases)

| origin_hub | destination_hub | carrier_name | route_shipments |
| :--- | :--- | :--- | :---: |
| Bengaluru Tech Park | Chennai Central | BlueDart Express | 1 |
| Bengaluru Tech Park | Chennai Central | Delhivery Surface | 1 |
| Bengaluru Tech Park | Kochi Port | BlueDart Express | 1 |
| Bengaluru Tech Park | Mumbai West | Delhivery Surface | 1 |
| Chennai Central | Bengaluru Tech Park | BlueDart Express | 1 |
| Chennai Central | Bengaluru Tech Park | SafeXpress Cargo | 1 |
| Chennai Central | Kochi Port | SafeXpress Cargo | 1 |
| Chennai Central | Mumbai West | Delhivery Surface | 1 |
| Mumbai West | Bengaluru Tech Park | BlueDart Express | 1 |
| Mumbai West | Chennai Central | Delhivery Surface | 1 |
| Mumbai West | Kochi Port | SafeXpress Cargo | 1 |

## Query 8: Customer Total Spend Including Inactive Customers (`RIGHT JOIN`)

| customer_id | customer_name | city | total_shipments | total_spend |
| :---: | :--- | :--- | :---: | :---: |
| 1 | Aarav Mehta | Chennai | 4 | 2890.00 |
| 2 | Divya Nair | Bengaluru | 3 | 2890.00 |
| 3 | Rohan Verma | Mumbai | 2 | 1620.00 |
| 4 | Sneha Iyer | Chennai | 2 | 1630.00 |
| 5 | Vikram Das | Pune | 0 | 0.00 |

## Query 9: Consolidated Same-Day Customer Shipments (`SELF JOIN`)

| customer_name | shipped_date | first_tracking | second_tracking |
| :--- | :---: | :---: | :---: |
| Aarav Mehta | 2026-12-02 | TRK1002 | TRK1003 |

## Query 10: Destination Hub Inbound Load and Delays (`LEFT JOIN`)

| hub_id | hub_name | inbound_shipments | delayed_over_2_days |
| :---: | :--- | :---: | :---: |
| 1 | Chennai Central | 3 | 1 |
| 2 | Bengaluru Tech Park | 3 | 0 |
| 4 | Kochi Port | 3 | 2 |
| 3 | Mumbai West | 2 | 2 |

## Join-Choice Summary Table (Questions 1 to 10)

| Question | Join Type Used | Why It Was Chosen |
| :---: | :--- | :--- |
| Q1 | `INNER JOIN` | Only shipments having valid matching carrier and customer rows are needed for delay reporting. |
| Q2 | `LEFT JOIN` | Keeps every hub on the left side and finds unmatched ones (`shipment_id IS NULL`) with zero outbound trips. |
| Q3 | `SELF JOIN` (`LEFT`) | Both employee and supervisor live in the `employees` table; `LEFT JOIN` preserves top managers without a supervisor. |
| Q4 | `RIGHT JOIN` | Keeps all carriers on the right side (`QuickFreight Air` appears with count `0`). |
| Q5 | `INNER JOIN` | Aggregates only shipments that already have matching delivery event records. |
| Q6 | `LEFT JOIN` | Preserves all shipments while exposing those without a matching `delivery_events` record. |
| Q7 | `INNER JOIN` (x3) | Joins `hubs` twice using aliases `oh` and `dh` so both origin and destination names appear per route. |
| Q8 | `RIGHT JOIN` | Preserves every customer row from the right table even when they have `0` shipments (`Vikram Das`). |
| Q9 | `SELF JOIN` (`INNER`) | Pairs two distinct rows (`s1.shipment_id < s2.shipment_id`) inside `shipments` sharing customer and date. |
| Q10 | `LEFT JOIN` | Retains all destination hubs cleanly even if an inbound hub has zero shipments later. |

## Query 11: Customers Who Shipped to Every Hub (`NOT EXISTS` + `EXISTS`)

| customer_id | customer_name |
| :---: | :--- |
| 1 | Aarav Mehta |

## Query 12: Carriers Above Overall Average Delay (`ALL`)

| carrier_id | carrier_name | avg_delay_days |
| :---: | :--- | :---: |
| 2 | Delhivery Surface | 3.00 |
| 3 | SafeXpress Cargo | 2.33 |

## Query 13: Chennai/Mumbai Origin Shipments Exceeding ANY BlueDart Cost (`IN` + `ANY`)

| shipment_id | tracking_no | origin_hub_id | shipping_cost |
| :---: | :---: | :---: | :---: |
| 7 | TRK1007 | 1 | 1250.00 |
| 3 | TRK1003 | 1 | 980.00 |
| 8 | TRK1008 | 3 | 920.00 |
| 4 | TRK1004 | 3 | 840.00 |
| 10 | TRK1010 | 1 | 750.00 |
| 9 | TRK1009 | 3 | 700.00 |
| 2 | TRK1002 | 1 | 620.00 |

## Queries 14–17: Subqueries Rewritten as Joins

### Pair A (`IN` Subquery vs `INNER JOIN` — Delayed Shipments from Chennai Customers)

| shipment_id | tracking_no | shipping_cost |
| :---: | :---: | :---: |
| 3 | TRK1003 | 980.00 |
| 4 | TRK1004 | 840.00 |

### Pair B (`NOT EXISTS` Subquery vs `LEFT JOIN` — Hubs with No Outbound Shipments)

| hub_id | hub_name |
| :---: | :--- |
| 4 | Kochi Port |

- **Readability**: The `IN` and `NOT EXISTS` subqueries read almost like plain English ("where customer is in Chennai", "where no shipment exists for this hub").
- **Speed**: In MySQL 8.4, the `INNER JOIN` and `LEFT JOIN ... IS NULL` rewrites let the optimizer use primary/foreign key indexes in a single join plan, making them faster and easier to tune on large tables.

## Query 18: Second-Highest Shipping Cost per Origin Hub (Nested Subquery)

| hub_id | hub_name | tracking_no | second_highest_cost |
| :---: | :--- | :---: | :---: |
| 1 | Chennai Central | TRK1003 | 980.00 |
| 2 | Bengaluru Tech Park | TRK1011 | 880.00 |
| 3 | Mumbai West | TRK1004 | 840.00 |

```text
recorded all ten join results and the join choice table for logistics shipments
verified subquery filters using in exists any all plus two subquery to join rewrites
verified the nested subquery returning the second highest shipping cost per hub
```
