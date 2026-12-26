USE retail_returns_db;

SELECT p.product_id,
       p.product_name,
       p.units_sold,
       SUM(r.qty_returned) AS units_returned,
       ROUND(SUM(r.qty_returned) * 100.0 / p.units_sold, 2) AS return_rate_pct
FROM products p
INNER JOIN returns r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name, p.units_sold
HAVING ROUND(SUM(r.qty_returned) * 100.0 / p.units_sold, 2) > 10.00
ORDER BY return_rate_pct DESC;

SELECT r.return_id,
       c.customer_name,
       p.product_name,
       r.return_date,
       r.reason
FROM returns r
INNER JOIN customers c ON r.customer_id = c.customer_id
INNER JOIN products p ON r.product_id = p.product_id
LEFT JOIN refunds rf ON r.return_id = rf.return_id
WHERE rf.refund_id IS NULL
ORDER BY r.return_id;

SELECT s.store_id,
       s.store_name,
       s.region,
       COUNT(rf.refund_id) AS refund_count,
       COALESCE(ROUND(SUM(rf.refund_amount), 2), 0.00) AS total_refund_value
FROM stores s
LEFT JOIN returns r ON s.store_id = r.store_id
LEFT JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY s.store_id, s.store_name, s.region
ORDER BY total_refund_value DESC, s.store_id;

SELECT e.emp_id,
       e.emp_name,
       e.role,
       COALESCE(mgr.emp_name, 'Regional Head') AS manager_name
FROM employees e
LEFT JOIN employees mgr ON e.manager_id = mgr.emp_id
ORDER BY e.emp_id;

SELECT p.product_id,
       p.product_name,
       p.category,
       p.units_sold
FROM products p
LEFT JOIN returns r ON p.product_id = r.product_id
WHERE r.return_id IS NULL
ORDER BY p.product_id;

SELECT c.customer_id,
       c.customer_name,
       c.city,
       COUNT(r.return_id) AS return_count,
       COALESCE(ROUND(SUM(rf.refund_amount), 2), 0.00) AS total_refunded
FROM refunds rf
INNER JOIN returns r ON rf.return_id = r.return_id
RIGHT JOIN customers c ON r.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_refunded DESC, c.customer_id;

SELECT r.reason,
       COUNT(r.return_id) AS return_count,
       SUM(r.qty_returned) AS returned_units,
       COALESCE(ROUND(SUM(rf.refund_amount), 2), 0.00) AS total_refund_payout
FROM returns r
LEFT JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY r.reason
ORDER BY return_count DESC, total_refund_payout DESC;

SELECT rf.refund_id,
       r.return_id,
       c.customer_name,
       DATEDIFF(rf.refund_date, r.return_date) AS processing_days,
       rf.refund_amount
FROM refunds rf
INNER JOIN returns r ON rf.return_id = r.return_id
INNER JOIN customers c ON r.customer_id = c.customer_id
ORDER BY processing_days DESC, rf.refund_id;

SELECT s.region,
       COUNT(DISTINCT s.store_id) AS store_count,
       COUNT(r.return_id) AS return_count,
       COALESCE(ROUND(SUM(rf.refund_amount), 2), 0.00) AS region_refund_total
FROM stores s
LEFT JOIN returns r ON s.store_id = r.store_id
LEFT JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY s.region
ORDER BY region_refund_total DESC;

SELECT c.customer_name,
       r1.return_id AS first_return_id,
       r2.return_id AS second_return_id,
       r1.return_date AS first_date,
       r2.return_date AS second_date
FROM returns r1
INNER JOIN returns r2 ON r1.customer_id = r2.customer_id
    AND r1.return_id < r2.return_id
INNER JOIN customers c ON r1.customer_id = c.customer_id
ORDER BY r1.return_id;

SELECT r.return_id,
       c.customer_name
FROM returns r
INNER JOIN customers c ON r.customer_id = c.customer_id
WHERE r.return_id NOT IN (
    SELECT rf.return_id
    FROM refunds rf
);

SELECT r.return_id,
       c.customer_name
FROM returns r
INNER JOIN customers c ON r.customer_id = c.customer_id
WHERE NOT EXISTS (
    SELECT 1
    FROM refunds rf
    WHERE rf.return_id = r.return_id
)
ORDER BY r.return_id;

SELECT s1.store_id,
       s1.store_name,
       s1.region,
       COALESCE(ROUND(SUM(rf1.refund_amount), 2), 0.00) AS total_refund
FROM stores s1
LEFT JOIN returns r1 ON s1.store_id = r1.store_id
LEFT JOIN refunds rf1 ON r1.return_id = rf1.return_id
GROUP BY s1.store_id, s1.store_name, s1.region
HAVING COALESCE(SUM(rf1.refund_amount), 0) >= ALL (
    SELECT COALESCE(SUM(rf2.refund_amount), 0)
    FROM stores s2
    LEFT JOIN returns r2 ON s2.store_id = r2.store_id
    LEFT JOIN refunds rf2 ON r2.return_id = rf2.return_id
    WHERE s2.region = s1.region
    GROUP BY s2.store_id
)
ORDER BY s1.region;

SELECT s1.store_id,
       s1.store_name,
       s1.region,
       COALESCE(ROUND(SUM(rf1.refund_amount), 2), 0.00) AS total_refund
FROM stores s1
LEFT JOIN returns r1 ON s1.store_id = r1.store_id
LEFT JOIN refunds rf1 ON r1.return_id = rf1.return_id
GROUP BY s1.store_id, s1.store_name, s1.region
HAVING COALESCE(SUM(rf1.refund_amount), 0) > ANY (
    SELECT COALESCE(SUM(rf2.refund_amount), 0)
    FROM stores s2
    LEFT JOIN returns r2 ON s2.store_id = r2.store_id
    LEFT JOIN refunds rf2 ON r2.return_id = rf2.return_id
    WHERE s2.region = s1.region
      AND s2.store_id <> s1.store_id
    GROUP BY s2.store_id
)
ORDER BY s1.region;

SELECT st.store_id,
       st.store_name,
       ROUND(SUM(rf.refund_amount), 2) AS second_highest_store_refund
FROM stores st
INNER JOIN returns r ON st.store_id = r.store_id
INNER JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY st.store_id, st.store_name
HAVING SUM(rf.refund_amount) = (
    SELECT MAX(s_sub.store_total)
    FROM (
        SELECT r2.store_id, SUM(rf2.refund_amount) AS store_total
        FROM returns r2
        INNER JOIN refunds rf2 ON r2.return_id = rf2.return_id
        GROUP BY r2.store_id
    ) AS s_sub
    WHERE s_sub.store_total < (
        SELECT MAX(s_top.store_total)
        FROM (
            SELECT r3.store_id, SUM(rf3.refund_amount) AS store_total
            FROM returns r3
            INNER JOIN refunds rf3 ON r3.return_id = rf3.return_id
            GROUP BY r3.store_id
        ) AS s_top
    )
);

SELECT p.product_id,
       p.product_name,
       ROUND(SUM(rf.refund_amount), 2) AS product_refund_total
FROM products p
INNER JOIN returns r ON p.product_id = r.product_id
INNER JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY p.product_id, p.product_name
HAVING SUM(rf.refund_amount) > (
    SELECT AVG(prod_sub.prod_total)
    FROM (
        SELECT r2.product_id, SUM(rf2.refund_amount) AS prod_total
        FROM returns r2
        INNER JOIN refunds rf2 ON r2.return_id = rf2.return_id
        GROUP BY r2.product_id
    ) AS prod_sub
)
ORDER BY product_refund_total DESC;

/*
output
Q1 Return rate > 10%: Cotton Shirt 16.00%, Bluetooth Earbuds 15.00%, Denim Jacket 13.33%
Q2 Returns without refund: 8 Rohan Kulkarni (Cotton Shirt), 9 Sneha Nair (Coffee Maker)
Q3 Store refund totals: Chennai T-Nagar 14600.00, Mumbai Bandra 10000.00, Pune FC Road 5500.00, Bengaluru Koramangala 5000.00
Q4 Employees and managers: Deepak -> Regional Head, Lakshmi/Nikhil/Pooja -> Deepak, Arun -> Lakshmi, Ritu -> Pooja
Q5 Products with zero returns: 6 Travel Backpack
Q6 All customer refunds (RIGHT JOIN): Divya 11000.00, Kiran 10000.00, Rohan 5500.00, Sneha 5000.00, Manoj 3600.00, Nandini 0.00
Q7 Return reasons: Size Mismatch 2 (10500.00), Defective 2 (10000.00), Wrong Item 1 (6000.00), Damaged 1 (5000.00), Color Fade 1 (3600.00), Changed Mind 1 (0.00), Missing Part 1 (0.00)
Q8 Refund processing days: Refund 5/6/7 (2 days), Refunds 1/2/3/4 (1 day)
Q9 Region totals: South 19600.00, West 15500.00
Q10 Repeat returners (SELF JOIN): Kiran Patel (2 & 7), Divya Krishnan (1 & 4), Rohan Kulkarni (5 & 8), Sneha Nair (3 & 9)
Q11 NOT IN with NULL row: Empty set (0 rows) because goodwill refund has NULL return_id
Q12 NOT EXISTS fix: 8 Rohan Kulkarni, 9 Sneha Nair
Q13 Region top stores (>= ALL): Chennai T-Nagar 14600.00 (South), Mumbai Bandra 10000.00 (West)
Q14 Above ANY regional peer (> ANY): Chennai T-Nagar 14600.00 (South), Mumbai Bandra 10000.00 (West)
Q15 Second-highest store refund (nested): 3 Mumbai Bandra 10000.00
Q16 Product refund > avg product refund 7020.00 (nested): Bluetooth Earbuds 12000.00, Denim Jacket 10000.00

we solved ten retail returns questions using inner left right and self joins plus null safe filtering
we proved why not in fails when a null appears in the subquery and fixed it using not exists
we also compared regional stores with any and all and added two nested subquery reports
*/
