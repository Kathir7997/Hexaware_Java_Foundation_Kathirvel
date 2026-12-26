USE retail_inventory_db;

SELECT p.product_id,
       p.product_name,
       p.category,
       p.stock_qty,
       ROUND((
           SELECT AVG(p2.stock_qty)
           FROM products p2
           WHERE p2.category = p.category
       ), 2) AS category_avg_stock
FROM products p
WHERE p.stock_qty < (
    SELECT AVG(p3.stock_qty)
    FROM products p3
    WHERE p3.category = p.category
)
ORDER BY p.category, p.stock_qty;

WITH product_totals AS (
    SELECT p.product_id,
           p.product_name,
           p.category,
           SUM(ms.revenue) AS total_sales
    FROM products p
    INNER JOIN monthly_sales ms ON p.product_id = ms.product_id
    GROUP BY p.product_id, p.product_name, p.category
),
ranked_products AS (
    SELECT product_id,
           product_name,
           category,
           total_sales,
           ROW_NUMBER() OVER (PARTITION BY category ORDER BY total_sales DESC) AS category_rank
    FROM product_totals
)
SELECT category,
       category_rank,
       product_name,
       total_sales
FROM ranked_products
WHERE category_rank <= 3
ORDER BY category, category_rank;

SELECT p.product_name,
       ms.sales_month,
       ms.revenue AS current_revenue,
       LAG(ms.revenue) OVER (PARTITION BY ms.product_id ORDER BY ms.sales_month) AS prev_month_revenue,
       ms.revenue - LAG(ms.revenue) OVER (PARTITION BY ms.product_id ORDER BY ms.sales_month) AS mom_change,
       LEAD(ms.revenue) OVER (PARTITION BY ms.product_id ORDER BY ms.sales_month) AS next_month_revenue
FROM monthly_sales ms
INNER JOIN products p ON ms.product_id = p.product_id
ORDER BY ms.product_id, ms.sales_month;

/*
output
Below category avg stock (avg 13.00): Keyboard Pro (4), USB-C Hub (8), Coffee Kettle (6), Wall Clock (8)
Top 3 per category (Electronics): 1 USB-C Hub (42000), 2 Wireless Mouse (34000), 3 Webcam HD (28500)
Top 3 per category (Home): 1 Desk Lamp (27000), 2 Coffee Kettle (24300), 3 Steam Iron (19200)
Month-on-month LAG/LEAD sample (Webcam HD): Oct 9000 -> Nov 7500 (-1500) -> Dec 12000 (+4500)

we used a correlated subquery to flag products whose stock sits below their own category average
we ranked products inside each category using a cte with row number and partition by to extract top three sellers
we also used lag and lead to show month on month revenue changes and the next month value side by side
*/
