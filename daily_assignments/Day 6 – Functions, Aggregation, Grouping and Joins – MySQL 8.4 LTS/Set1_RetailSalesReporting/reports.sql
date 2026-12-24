USE retail_sales_db;

SELECT p.product_id, p.product_name, p.category,
       ROUND(SUM(oi.qty * oi.line_price), 2) AS total_revenue
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC
LIMIT 5;

SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       COUNT(DISTINCT o.order_id) AS total_orders,
       ROUND(SUM(oi.qty * oi.line_price), 2) AS monthly_sales
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY sales_month
ORDER BY sales_month;

SELECT c.customer_id,
       CONCAT(UPPER(c.customer_name), ' (', c.city, ')') AS customer_label,
       COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
HAVING COUNT(o.order_id) > 3
ORDER BY total_orders DESC;

SELECT c.city,
       COUNT(DISTINCT o.order_id) AS total_orders,
       ROUND(SUM(oi.qty * oi.line_price) / COUNT(DISTINCT o.order_id), 2) AS avg_basket_value
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.city
ORDER BY avg_basket_value DESC;

SELECT o.order_id,
       UPPER(c.customer_name) AS customer_name,
       DATE_FORMAT(o.order_date, '%d-%b-%Y') AS order_date,
       DATEDIFF(CURDATE(), o.order_date) AS days_unpaid
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN payments p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL
ORDER BY o.order_id;

SELECT c.customer_id,
       c.customer_name,
       c.city
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT p.category,
       ROUND(SUM(oi.qty * oi.line_price), 2) AS category_revenue,
       ROUND(SUM(oi.qty * oi.line_price) * 100.0 / (SELECT SUM(qty * line_price) FROM order_items), 2) AS revenue_share_pct
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

SELECT o.order_date,
       DATE_FORMAT(o.order_date, '%d %b %Y') AS formatted_day,
       ROUND(SUM(oi.qty * oi.line_price), 2) AS day_sales
FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY day_sales DESC
LIMIT 1;

SELECT COUNT(*) AS total_orders,
       COUNT(discount) AS non_null_discounts,
       SUM(discount) AS total_discount,
       ROUND(AVG(discount), 2) AS avg_ignoring_nulls,
       ROUND(AVG(IFNULL(discount, 0)), 2) AS avg_treating_null_as_zero
FROM orders;

SELECT c.city,
       COUNT(o.order_id) AS q4_orders,
       ROUND(SUM(oi.qty * oi.line_price), 2) AS q4_sales
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_date >= '2026-11-01'
GROUP BY c.city
HAVING q4_sales > 4000.00;

/*
output
Q1 Top 5 products: Running Shoes 13000.00, USB-C Hub 4200.00, Cotton Kurta 3600.00, Desk Lamp 3300.00, Wireless Mouse 3000.00
Q2 Monthly sales: 2026-10 (8100.00), 2026-11 (9600.00), 2026-12 (12300.00)
Q3 >3 orders: AARAV MEHTA (Chennai) 4, DIVYA NAIR (Bengaluru) 4
Q4 Avg basket by city: Hyderabad 6700.00, Bengaluru 3425.00, Chennai 1680.00, Mumbai 1200.00
Q5 Unpaid orders: 10 SNEHA IYER (21 days), 11 VIKRAM DAS (8 days)
Q6 No orders: 6 Pooja Verma (Bengaluru)
Q7 Category share: Apparel 55.33%, Electronics 24.00%, Home 14.67%, Grocery 6.00%
Q8 Highest day: 2026-12-03 (7800.00)
Q9 NULL discount check: COUNT(*) 11, COUNT(discount) 6, SUM 800.00, AVG 133.33, IFNULL AVG 72.73
Q10 WHERE vs HAVING: Bengaluru 8500.00, Hyderabad 6700.00, Chennai 5500.00

we ran ten reporting queries using inner and left joins group by having and sql functions
we demonstrated how null discounts affect count sum and avg versus ifnull zero
we also showed how where filters rows before grouping while having filters totals afterward
*/
