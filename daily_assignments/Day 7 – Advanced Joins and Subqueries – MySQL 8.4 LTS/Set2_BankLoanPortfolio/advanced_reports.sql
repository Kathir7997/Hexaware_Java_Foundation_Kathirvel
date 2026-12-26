USE bank_loan_db;

SELECT l.loan_id,
       c.customer_name,
       b.branch_name,
       l.loan_type,
       l.overdue_instalments,
       l.principal_amount
FROM loans l
INNER JOIN customers c ON l.customer_id = c.customer_id
INNER JOIN branches b ON l.branch_id = b.branch_id
WHERE l.overdue_instalments > 3
ORDER BY l.overdue_instalments DESC, l.loan_id;

SELECT c.customer_id,
       c.customer_name,
       COUNT(DISTINCT l.branch_id) AS branch_count,
       ROUND(SUM(l.principal_amount), 2) AS total_exposure
FROM customers c
INNER JOIN loans l ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1
ORDER BY branch_count DESC, c.customer_id;

SELECT DISTINCT g.customer_id AS guarantor_id,
       g.customer_name AS guarantor_name,
       l1.loan_id AS guaranteed_loan_id,
       l2.loan_id AS own_borrower_loan_id,
       l2.principal_amount AS own_loan_amount
FROM loans l1
INNER JOIN loans l2 ON l1.guarantor_customer_id = l2.customer_id
INNER JOIN customers g ON l1.guarantor_customer_id = g.customer_id
ORDER BY g.customer_id, l1.loan_id, l2.loan_id;

SELECT b.branch_id,
       b.branch_name,
       b.city
FROM branches b
LEFT JOIN loans l ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL
ORDER BY b.branch_id;

SELECT b.branch_id,
       b.branch_name,
       COUNT(DISTINCT l.loan_id) AS loan_count,
       COALESCE(ROUND(SUM(l.principal_amount), 2), 0.00) AS total_principal
FROM branches b
LEFT JOIN loans l ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_principal DESC, b.branch_id;

SELECT c.customer_id,
       c.customer_name,
       c.city,
       COUNT(l.loan_id) AS total_loans,
       COALESCE(ROUND(SUM(l.principal_amount), 2), 0.00) AS total_exposure
FROM loans l
RIGHT JOIN customers c ON l.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_loans DESC, c.customer_id;

SELECT l.loan_id,
       c.customer_name,
       b.branch_name,
       l.loan_type,
       l.principal_amount
FROM loans l
INNER JOIN customers c ON l.customer_id = c.customer_id
INNER JOIN branches b ON l.branch_id = b.branch_id
LEFT JOIN customers g ON l.guarantor_customer_id = g.customer_id
WHERE g.customer_id IS NULL
ORDER BY l.loan_id;

SELECT l.loan_id,
       c.customer_name,
       l.principal_amount,
       COALESCE(ROUND(SUM(r.paid_amount), 2), 0.00) AS total_repaid,
       ROUND(l.principal_amount - COALESCE(SUM(r.paid_amount), 0), 2) AS balance_remaining
FROM loans l
INNER JOIN customers c ON l.customer_id = c.customer_id
LEFT JOIN repayments r ON l.loan_id = r.loan_id
WHERE l.status IN ('ACTIVE', 'OVERDUE')
GROUP BY l.loan_id, c.customer_name, l.principal_amount
ORDER BY balance_remaining DESC;

SELECT c1.city,
       c1.customer_name AS customer_one,
       c2.customer_name AS customer_two
FROM customers c1
INNER JOIN customers c2 ON c1.city = c2.city
    AND c1.customer_id < c2.customer_id
ORDER BY c1.city, c1.customer_id;

SELECT l.loan_type,
       COUNT(l.loan_id) AS total_loans,
       ROUND(SUM(l.principal_amount), 2) AS total_principal,
       SUM(CASE WHEN l.status = 'OVERDUE' THEN 1 ELSE 0 END) AS overdue_loans
FROM loans l
GROUP BY l.loan_type
ORDER BY total_principal DESC;

SELECT c.customer_id,
       c.customer_name,
       ROUND(SUM(l.principal_amount), 2) AS total_exposure
FROM customers c
INNER JOIN loans l ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(l.principal_amount) > (
    SELECT AVG(principal_amount)
    FROM loans
)
ORDER BY total_exposure DESC;

SELECT b.branch_id,
       b.branch_name,
       c.customer_id,
       c.customer_name,
       ROUND(SUM(l.principal_amount), 2) AS customer_branch_exposure
FROM loans l
INNER JOIN branches b ON l.branch_id = b.branch_id
INNER JOIN customers c ON l.customer_id = c.customer_id
GROUP BY b.branch_id, b.branch_name, c.customer_id, c.customer_name
HAVING SUM(l.principal_amount) > (
    SELECT SUM(l2.principal_amount) / COUNT(DISTINCT l2.customer_id)
    FROM loans l2
    WHERE l2.branch_id = b.branch_id
)
ORDER BY b.branch_id, customer_branch_exposure DESC;

SELECT c.customer_id,
       c.customer_name,
       c.city
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.customer_id = c.customer_id
)
  AND NOT EXISTS (
    SELECT 1
    FROM loans l
    INNER JOIN repayments r ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
      AND r.repaid_date >= DATE_SUB(CURDATE(), INTERVAL 60 DAY)
)
ORDER BY c.customer_id;

SELECT b.branch_id,
       b.branch_name,
       MAX(l.principal_amount) AS highest_loan
FROM branches b
INNER JOIN loans l ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
HAVING MAX(l.principal_amount) > (
    SELECT AVG(branch_max.max_loan)
    FROM (
        SELECT MAX(principal_amount) AS max_loan
        FROM loans
        GROUP BY branch_id
    ) AS branch_max
)
ORDER BY highest_loan DESC;

/*
output
Q1 Loans overdue >3 instalments: Loan 5 Arjun Nair (5), Loan 2 Suresh Iyer (4), Loan 8 Kavitha Rao (4)
Q2 Multi-branch borrowers: 1 Rajesh Kumar (2 branches, 1500000.00), 2 Priya Menon (2 branches, 1300000.00)
Q3 Guarantors who are borrowers: 1 Rajesh Kumar (loan 5 -> loan 1/4), 2 Priya Menon (loan 1/6 -> loan 3/7), 3 Arjun Nair (loan 3 -> loan 5), 5 Suresh Iyer (loan 8 -> loan 2)
Q4 Branches with no loans: 5 Madurai Main
Q5 Branch exposure summary: Bengaluru 2700000.00, Chennai 2000000.00, Mumbai 1200000.00, Hyderabad 800000.00, Madurai 0.00
Q6 Customer loan counts (RIGHT JOIN): Rajesh 2, Priya 2, Kavitha 2, Arjun 1, Suresh 1, Meena 1, Vikram 1, Anitha Das 0
Q7 Loans without guarantor: Loans 2, 4, 7, 9, 10
Q8 Active/Overdue balance remaining: Loan 6 (1280000.00) down to Loan 8 (225000.00)
Q9 Same-city customer pairs: Bengaluru Priya/Meena, Chennai Rajesh/Suresh, Mumbai Arjun/Vikram
Q10 Loan type breakdown: Home 2700000.00, Business 1700000.00, Auto 1400000.00, Personal 900000.00
Q11 Exceeds overall avg loan (670000.00): Rajesh 1500000.00, Meena 1500000.00, Priya 1300000.00, Arjun 800000.00, Kavitha 800000.00
Q12 Exceeds own branch avg (correlated): Chennai Rajesh 1200000.00, Bengaluru Meena 1500000.00, Mumbai Arjun 800000.00
Q13 Has loan but no repayment in 60 days: 3 Arjun Nair, 5 Suresh Iyer, 7 Vikram Singh
Q14 Highest loan > avg of branch maximums (1012500.00): Bengaluru 1500000.00, Chennai 1200000.00

we implemented ten portfolio join queries plus correlated and uncorrelated subqueries for exposure analysis
we filtered borrowers without repayments in sixty days using exists and not exists cleanly
we also wrote a nested subquery comparing each branch peak loan against the average of branch maximums
*/
