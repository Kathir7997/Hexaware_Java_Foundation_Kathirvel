# Set 2 - Bank Loan Portfolio (Output Document)

## Query 1: Loans Overdue by More Than 3 Instalments (`INNER JOIN`)

| loan_id | customer_name | branch_name | loan_type | overdue_instalments | principal_amount |
| :---: | :--- | :--- | :---: | :---: | :---: |
| 5 | Arjun Nair | Mumbai Fort | Business | 5 | 800000.00 |
| 2 | Suresh Iyer | Chennai Anna Nagar | Auto | 4 | 450000.00 |
| 8 | Kavitha Rao | Hyderabad Banjara Hills | Personal | 4 | 250000.00 |

## Query 2: Customers with Loans in More Than One Branch (`INNER JOIN` + `HAVING`)

| customer_id | customer_name | branch_count | total_exposure |
| :---: | :--- | :---: | :---: |
| 1 | Rajesh Kumar | 2 | 1500000.00 |
| 2 | Priya Menon | 2 | 1300000.00 |

## Query 3: Guarantors Who Are Also Borrowers (`SELF JOIN`)

| guarantor_id | guarantor_name | guaranteed_loan_id | own_borrower_loan_id | own_loan_amount |
| :---: | :--- | :---: | :---: | :---: |
| 1 | Rajesh Kumar | 5 | 1 | 1200000.00 |
| 1 | Rajesh Kumar | 5 | 4 | 300000.00 |
| 2 | Priya Menon | 1 | 3 | 900000.00 |
| 2 | Priya Menon | 1 | 7 | 400000.00 |
| 2 | Priya Menon | 6 | 3 | 900000.00 |
| 2 | Priya Menon | 6 | 7 | 400000.00 |
| 3 | Arjun Nair | 3 | 5 | 800000.00 |
| 5 | Suresh Iyer | 8 | 2 | 450000.00 |

## Query 4: Branches with No Loans (`LEFT JOIN`)

| branch_id | branch_name | city |
| :---: | :--- | :--- |
| 5 | Madurai Main | Madurai |

## Query 5: Total Loan Exposure per Branch (`LEFT JOIN`)

| branch_id | branch_name | loan_count | total_principal |
| :---: | :--- | :---: | :---: |
| 2 | Bengaluru Indiranagar | 3 | 2700000.00 |
| 1 | Chennai Anna Nagar | 3 | 2000000.00 |
| 3 | Mumbai Fort | 2 | 1200000.00 |
| 4 | Hyderabad Banjara Hills | 2 | 800000.00 |
| 5 | Madurai Main | 0 | 0.00 |

## Query 6: All Customers Including Non-Borrowers (`RIGHT JOIN`)

| customer_id | customer_name | city | total_loans | total_exposure |
| :---: | :--- | :--- | :---: | :---: |
| 1 | Rajesh Kumar | Chennai | 2 | 1500000.00 |
| 2 | Priya Menon | Bengaluru | 2 | 1300000.00 |
| 4 | Kavitha Rao | Hyderabad | 2 | 800000.00 |
| 3 | Arjun Nair | Mumbai | 1 | 800000.00 |
| 5 | Suresh Iyer | Chennai | 1 | 450000.00 |
| 6 | Meena Joshi | Bengaluru | 1 | 1500000.00 |
| 7 | Vikram Singh | Mumbai | 1 | 350000.00 |
| 8 | Anitha Das | Madurai | 0 | 0.00 |

## Query 7: Loans Without a Guarantor Assigned (`LEFT JOIN`)

| loan_id | customer_name | branch_name | loan_type | principal_amount |
| :---: | :--- | :--- | :---: | :---: |
| 2 | Suresh Iyer | Chennai Anna Nagar | Auto | 450000.00 |
| 4 | Rajesh Kumar | Bengaluru Indiranagar | Personal | 300000.00 |
| 7 | Priya Menon | Mumbai Fort | Auto | 400000.00 |
| 9 | Vikram Singh | Chennai Anna Nagar | Personal | 350000.00 |
| 10 | Kavitha Rao | Hyderabad Banjara Hills | Auto | 550000.00 |

## Query 8: Remaining Balance on Active and Overdue Loans (`INNER JOIN` + `LEFT JOIN`)

| loan_id | customer_name | principal_amount | total_repaid | balance_remaining |
| :---: | :--- | :---: | :---: | :---: |
| 6 | Meena Joshi | 1500000.00 | 220000.00 | 1280000.00 |
| 1 | Rajesh Kumar | 1200000.00 | 180000.00 | 1020000.00 |
| 3 | Priya Menon | 900000.00 | 150000.00 | 750000.00 |
| 5 | Arjun Nair | 800000.00 | 60000.00 | 740000.00 |
| 10 | Kavitha Rao | 550000.00 | 55000.00 | 495000.00 |
| 2 | Suresh Iyer | 450000.00 | 45000.00 | 405000.00 |
| 9 | Vikram Singh | 350000.00 | 0.00 | 350000.00 |
| 4 | Rajesh Kumar | 300000.00 | 0.00 | 300000.00 |
| 8 | Kavitha Rao | 250000.00 | 25000.00 | 225000.00 |

## Query 9: Same-City Customer Pairs (`SELF JOIN`)

| city | customer_one | customer_two |
| :--- | :--- | :--- |
| Bengaluru | Priya Menon | Meena Joshi |
| Chennai | Rajesh Kumar | Suresh Iyer |
| Mumbai | Arjun Nair | Vikram Singh |

## Query 10: Loan Type Exposure and Overdue Breakdown

| loan_type | total_loans | total_principal | overdue_loans |
| :---: | :---: | :---: | :---: |
| Home | 2 | 2700000.00 | 0 |
| Business | 2 | 1700000.00 | 1 |
| Auto | 3 | 1400000.00 | 1 |
| Personal | 3 | 900000.00 | 1 |

## Query 11: Customers Exceeding Overall Average Loan Principal (Uncorrelated Subquery)

| customer_id | customer_name | total_exposure |
| :---: | :--- | :---: |
| 1 | Rajesh Kumar | 1500000.00 |
| 6 | Meena Joshi | 1500000.00 |
| 2 | Priya Menon | 1300000.00 |
| 3 | Arjun Nair | 800000.00 |
| 4 | Kavitha Rao | 800000.00 |

## Query 12: Customers Exceeding Their Own Branch Average (Correlated Subquery)

| branch_id | branch_name | customer_id | customer_name | customer_branch_exposure |
| :---: | :--- | :---: | :--- | :---: |
| 1 | Chennai Anna Nagar | 1 | Rajesh Kumar | 1200000.00 |
| 2 | Bengaluru Indiranagar | 6 | Meena Joshi | 1500000.00 |
| 3 | Mumbai Fort | 3 | Arjun Nair | 800000.00 |

## Query 13: Borrowers with No Repayment in the Last 60 Days (`EXISTS` + `NOT EXISTS`)

| customer_id | customer_name | city |
| :---: | :--- | :--- |
| 3 | Arjun Nair | Mumbai |
| 5 | Suresh Iyer | Chennai |
| 7 | Vikram Singh | Mumbai |

## Query 14: Branches Whose Highest Loan Exceeds Average of All Branch Maximums (Nested Subquery)

| branch_id | branch_name | highest_loan |
| :---: | :--- | :---: |
| 2 | Bengaluru Indiranagar | 1500000.00 |
| 1 | Chennai Anna Nagar | 1200000.00 |

## Justification Note: Join and Subquery Choices

| Query | Construct Chosen | Justification |
| :---: | :--- | :--- |
| Q1, Q2, Q10 | `INNER JOIN` | Only active/recorded loan relationships with matching branch and customer rows belong in these audits. |
| Q4, Q5, Q7 | `LEFT JOIN` | Preserves all branches or loans so missing matches (`Madurai Main`, zero repayments, NULL guarantors) are visible. |
| Q6 | `RIGHT JOIN` | Keeps every customer on the right side even with `0` loans (`Anitha Das`). |
| Q3, Q9 | `SELF JOIN` | Matches a table against itself: borrower IDs with guarantor IDs on `loans`, and city pairs inside `customers`. |
| Q11 | Uncorrelated Subquery | `(SELECT AVG(principal_amount) FROM loans)` computes a single bank-wide constant (`670000.00`) once. |
| Q12 | Correlated Subquery | Recomputes each branch's own customer average dynamically using `WHERE l2.branch_id = b.branch_id`. |
| Q13 | `EXISTS` + `NOT EXISTS` | Short-circuits on the first matching loan or recent repayment and stays completely safe around NULLs. |
| Q14 | Nested Subquery | Inner query computes `MAX` per branch and middle query takes `AVG` of those maximums (`1012500.00`). |

```text
recorded all ten bank loan join outputs plus correlated and uncorrelated exposure queries
verified exists and not exists repayment checks and nested branch maximum comparisons
included a justification table explaining each join and subquery type chosen
```
