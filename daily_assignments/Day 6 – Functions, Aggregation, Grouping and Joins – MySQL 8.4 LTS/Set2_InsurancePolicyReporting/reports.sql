USE insurance_reporting_db;

SELECT p.policy_id,
       CONCAT(SUBSTRING(p.policy_number, 1, 4), '****', SUBSTRING(p.policy_number, -3)) AS masked_policy_no,
       c.full_name,
       p.end_date,
       DATEDIFF(p.end_date, CURDATE()) AS days_to_expiry
FROM policies p
INNER JOIN customers c ON p.customer_id = c.customer_id
WHERE p.status = 'ACTIVE'
  AND p.end_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
ORDER BY days_to_expiry;

SELECT pr.product_id,
       pr.product_name,
       pr.category,
       ROUND(SUM(pm.amount), 2) AS total_premium
FROM products pr
INNER JOIN policies p ON pr.product_id = p.product_id
INNER JOIN premiums pm ON p.policy_id = pm.policy_id
GROUP BY pr.product_id, pr.product_name, pr.category
ORDER BY total_premium DESC;

SELECT c.customer_id,
       c.full_name,
       COUNT(p.policy_id) AS active_policies
FROM customers c
INNER JOIN policies p ON c.customer_id = p.customer_id
WHERE p.status = 'ACTIVE'
GROUP BY c.customer_id, c.full_name
HAVING COUNT(p.policy_id) > 1;

SELECT pr.product_name,
       ROUND(SUM(pol_prem.total_prem), 2) AS total_premium,
       ROUND(SUM(COALESCE(pol_clm.total_claim, 0)), 2) AS total_claims,
       ROUND(SUM(COALESCE(pol_clm.total_claim, 0)) * 100.0 / SUM(pol_prem.total_prem), 2) AS claim_ratio_pct
FROM products pr
INNER JOIN policies p ON pr.product_id = p.product_id
INNER JOIN (
    SELECT policy_id, SUM(amount) AS total_prem
    FROM premiums
    GROUP BY policy_id
) pol_prem ON p.policy_id = pol_prem.policy_id
LEFT JOIN (
    SELECT policy_id, SUM(claim_amount) AS total_claim
    FROM claims
    GROUP BY policy_id
) pol_clm ON p.policy_id = pol_clm.policy_id
GROUP BY pr.product_id, pr.product_name
HAVING claim_ratio_pct > 60.00
ORDER BY claim_ratio_pct DESC;

SELECT p.policy_id,
       CONCAT(SUBSTRING(p.policy_number, 1, 4), '****', SUBSTRING(p.policy_number, -3)) AS masked_policy_no,
       c.full_name,
       pr.product_name
FROM policies p
INNER JOIN customers c ON p.customer_id = c.customer_id
INNER JOIN products pr ON p.product_id = pr.product_id
LEFT JOIN claims cl ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;

SELECT age_band,
       COUNT(*) AS policy_count,
       ROUND(AVG(prem_amount), 2) AS avg_premium
FROM (
    SELECT p.policy_id,
           pm.amount AS prem_amount,
           CASE
               WHEN TIMESTAMPDIFF(YEAR, c.dob, CURDATE()) < 30 THEN 'Under 30'
               WHEN TIMESTAMPDIFF(YEAR, c.dob, CURDATE()) BETWEEN 30 AND 45 THEN '30 to 45'
               WHEN TIMESTAMPDIFF(YEAR, c.dob, CURDATE()) BETWEEN 46 AND 60 THEN '46 to 60'
               ELSE 'Above 60'
           END AS age_band
    FROM policies p
    INNER JOIN customers c ON p.customer_id = c.customer_id
    INNER JOIN premiums pm ON p.policy_id = pm.policy_id
) age_data
GROUP BY age_band
ORDER BY avg_premium DESC;

SELECT DATE_FORMAT(start_date, '%Y-%m') AS policy_month,
       COUNT(*) AS new_policies
FROM policies
GROUP BY policy_month
ORDER BY policy_month;

SELECT a.agent_id,
       a.agent_name,
       a.branch_city,
       ROUND(SUM(pm.amount), 2) AS total_premium
FROM agents a
INNER JOIN policies p ON a.agent_id = p.agent_id
INNER JOIN premiums pm ON p.policy_id = pm.policy_id
GROUP BY a.agent_id, a.agent_name, a.branch_city
ORDER BY total_premium DESC
LIMIT 5;

SELECT a.agent_name,
       pr.product_name
FROM agents a
CROSS JOIN products pr
ORDER BY a.agent_name, pr.product_name;

/*
output
Q1 Expiring in 30 days: POL-****106 (10d), POL-****101 (15d), POL-****102 (25d)
Q2 Premium per product: Health Shield Plus 68000.00, Term Life Protect 35000.00, Motor Secure 26000.00, Home Safe 16000.00
Q3 >1 active policy: Nikhil Menon (2), Priya Sharma (2)
Q4 Claim ratio >60%: Health Shield Plus 74.26%, Motor Secure Comprehensive 65.38%
Q5 No claims: POL-****104 (Priya Sharma), POL-****108 (Meenakshi Sundaram)
Q6 Avg premium by age band: Above 60 (28000.00), 30 to 45 (18250.00), Under 30 (15000.00), 46 to 60 (14000.00)
Q7 Monthly policies: 2026-01 (2), 2026-10 (2), 2026-11 (2), 2026-12 (2)
Q8 Top 5 agents: Ramesh Babu 33000.00, Sonia Kapoor 32000.00, Tarun Gill 28000.00, Deepak Verma 22000.00, Kavita Rao 16000.00
Q9 Cross join matrix: 24 agent-product pairs

we ran nine insurance reports using date add datediff case concat and substring functions
having filtered products whose claim ratio exceeds sixty percent without double counting
inner left and cross joins were chosen based on matching unclaimed and matrix needs
*/
