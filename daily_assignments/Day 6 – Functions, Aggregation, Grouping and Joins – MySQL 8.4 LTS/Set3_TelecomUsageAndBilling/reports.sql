USE telecom_billing_db;

SELECT pl.plan_name,
       COALESCE(SUM(cr.call_minutes), 0) AS total_call_minutes
FROM plans pl
INNER JOIN subscribers s ON pl.plan_id = s.plan_id
LEFT JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY pl.plan_id, pl.plan_name
ORDER BY total_call_minutes DESC;

SELECT s.subscriber_id,
       s.full_name,
       pl.plan_name,
       pl.data_limit_gb,
       SUM(cr.data_used_gb) AS total_data_gb
FROM subscribers s
INNER JOIN plans pl ON s.plan_id = pl.plan_id
INNER JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.full_name, pl.plan_name, pl.data_limit_gb
HAVING total_data_gb > pl.data_limit_gb
ORDER BY total_data_gb DESC;

SELECT bill_month,
       COUNT(*) AS invoice_count,
       ROUND(SUM(amount), 2) AS monthly_revenue
FROM invoices
GROUP BY bill_month
ORDER BY bill_month;

SELECT CONCAT('INV-', UPPER(i.invoice_no)) AS formatted_invoice_no,
       s.full_name,
       i.amount,
       DATE_FORMAT(i.due_date, '%d-%b-%Y') AS due_date,
       DATEDIFF(CURDATE(), i.due_date) AS overdue_days,
       CASE
           WHEN i.paid_date IS NOT NULL THEN 'PAID'
           WHEN DATEDIFF(CURDATE(), i.due_date) > 15 THEN 'OVERDUE > 15 DAYS'
           ELSE 'PENDING'
       END AS due_status
FROM invoices i
INNER JOIN subscribers s ON i.subscriber_id = s.subscriber_id
WHERE i.paid_date IS NULL
  AND DATEDIFF(CURDATE(), i.due_date) > 15
ORDER BY overdue_days DESC;

SELECT s.subscriber_id,
       s.full_name,
       s.circle
FROM subscribers s
LEFT JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
WHERE cr.record_id IS NULL;

SELECT s.circle,
       COUNT(DISTINCT s.subscriber_id) AS total_subscribers,
       ROUND(COALESCE(SUM(i.amount), 0) / COUNT(DISTINCT s.subscriber_id), 2) AS arpu
FROM subscribers s
LEFT JOIN invoices i ON s.subscriber_id = i.subscriber_id
GROUP BY s.circle
ORDER BY arpu DESC;

SELECT pl.plan_name,
       COUNT(s.subscriber_id) AS subscriber_count
FROM plans pl
LEFT JOIN subscribers s ON pl.plan_id = s.plan_id
GROUP BY pl.plan_id, pl.plan_name
ORDER BY subscriber_count DESC;

SELECT s.subscriber_id,
       s.full_name,
       s.circle,
       SUM(cr.data_used_gb) AS total_data_gb
FROM subscribers s
INNER JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.full_name, s.circle
ORDER BY total_data_gb DESC
LIMIT 10;

SELECT COUNT(*) AS total_subscribers,
       COUNT(u.total_minutes) AS subscribers_with_usage,
       SUM(u.total_minutes) AS sum_call_minutes,
       ROUND(AVG(u.total_minutes), 2) AS avg_ignoring_nulls,
       ROUND(AVG(COALESCE(u.total_minutes, 0)), 2) AS avg_fixed_with_coalesce
FROM subscribers s
LEFT JOIN (
    SELECT subscriber_id, SUM(call_minutes) AS total_minutes
    FROM call_records
    GROUP BY subscriber_id
) u ON s.subscriber_id = u.subscriber_id;

SELECT s.circle,
       pl.plan_name,
       COUNT(i.invoice_id) AS invoice_count,
       ROUND(SUM(i.amount), 2) AS total_revenue
FROM invoices i
INNER JOIN subscribers s ON i.subscriber_id = s.subscriber_id
INNER JOIN plans pl ON s.plan_id = pl.plan_id
GROUP BY s.circle, pl.plan_name
ORDER BY s.circle, total_revenue DESC;

/*
output
Q1 Call mins per plan: Unlimited 799 (1640), Value 499 (1335), Starter 299 (560)
Q2 Exceeded data limit: Deepika Rao (112.40), Bhavana Nair (44.00), Ishaan Joshi (42.10), Arjun Kumar (18.50), Jaya Verma (16.80)
Q3 Monthly revenue: 2026-10 (898.00), 2026-11 (1697.00), 2026-12 (2975.00)
Q4 Overdue >15 days: INV-TEL1002 (38d), INV-TEL1003 (22d), INV-TEL1005 (19d), INV-TEL1009 (18d)
Q5 No usage: Kiran Patel (Maharashtra), Lavanya M (Karnataka)
Q6 ARPU by circle: Chennai 506.50, Karnataka 474.25, Maharashtra 411.75
Q7 Plan popularity: Value 499 (5), Starter 299 (4), Unlimited 799 (3)
Q8 Top 10 data consumers: Deepika Rao 112.40 down to Eshwar Iyer 12.20
Q9 NULL effect fix: AVG ignoring NULLs 353.50 vs AVG with COALESCE 294.58
Q10 Revenue per plan & circle: 8 circle-plan groups

we ran ten telecom queries covering call minutes data overages overdue invoices and arpu
string and date functions formatted invoice numbers and computed overdue days accurately
coalesce fixed the missing usage null distortion across all twelve subscribers
*/
