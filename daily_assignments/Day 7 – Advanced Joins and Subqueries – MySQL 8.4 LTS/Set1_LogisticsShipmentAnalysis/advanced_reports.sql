USE logistics_db;

SELECT s.shipment_id,
       s.tracking_no,
       cr.carrier_name,
       c.customer_name,
       DATEDIFF(s.delivered_date, s.expected_date) AS delay_days
FROM shipments s
INNER JOIN carriers cr ON s.carrier_id = cr.carrier_id
INNER JOIN customers c ON s.customer_id = c.customer_id
WHERE DATEDIFF(s.delivered_date, s.expected_date) > 2
ORDER BY delay_days DESC, s.shipment_id;

SELECT h.hub_id,
       h.hub_name,
       h.city
FROM hubs h
LEFT JOIN shipments s ON h.hub_id = s.origin_hub_id
WHERE s.shipment_id IS NULL
ORDER BY h.hub_id;

SELECT e.emp_id,
       e.emp_name,
       e.role,
       COALESCE(sup.emp_name, 'Top Manager') AS supervisor_name
FROM employees e
LEFT JOIN employees sup ON e.supervisor_id = sup.emp_id
ORDER BY e.emp_id;

SELECT cr.carrier_id,
       cr.carrier_name,
       cr.mode,
       COUNT(s.shipment_id) AS total_shipments
FROM shipments s
RIGHT JOIN carriers cr ON s.carrier_id = cr.carrier_id
GROUP BY cr.carrier_id, cr.carrier_name, cr.mode
ORDER BY total_shipments DESC, cr.carrier_id;

SELECT c.customer_id,
       c.customer_name,
       COUNT(DISTINCT s.shipment_id) AS shipments_sent,
       COUNT(de.event_id) AS event_logs,
       ROUND(SUM(s.shipping_cost), 2) AS total_spend
FROM customers c
INNER JOIN shipments s ON c.customer_id = s.customer_id
INNER JOIN delivery_events de ON s.shipment_id = de.shipment_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spend DESC;

SELECT s.shipment_id,
       s.tracking_no,
       c.customer_name,
       s.shipped_date
FROM shipments s
INNER JOIN customers c ON s.customer_id = c.customer_id
LEFT JOIN delivery_events de ON s.shipment_id = de.shipment_id
WHERE de.event_id IS NULL
ORDER BY s.shipment_id;

SELECT oh.hub_name AS origin_hub,
       dh.hub_name AS destination_hub,
       cr.carrier_name,
       COUNT(s.shipment_id) AS route_shipments
FROM shipments s
INNER JOIN hubs oh ON s.origin_hub_id = oh.hub_id
INNER JOIN hubs dh ON s.dest_hub_id = dh.hub_id
INNER JOIN carriers cr ON s.carrier_id = cr.carrier_id
GROUP BY oh.hub_name, dh.hub_name, cr.carrier_name
ORDER BY oh.hub_name, dh.hub_name;

SELECT c.customer_id,
       c.customer_name,
       c.city,
       COUNT(s.shipment_id) AS total_shipments,
       COALESCE(ROUND(SUM(s.shipping_cost), 2), 0.00) AS total_spend
FROM shipments s
RIGHT JOIN customers c ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_shipments DESC, c.customer_id;

SELECT c.customer_name,
       s1.shipped_date,
       s1.tracking_no AS first_tracking,
       s2.tracking_no AS second_tracking
FROM shipments s1
INNER JOIN shipments s2 ON s1.customer_id = s2.customer_id
    AND s1.shipped_date = s2.shipped_date
    AND s1.shipment_id < s2.shipment_id
INNER JOIN customers c ON s1.customer_id = c.customer_id
ORDER BY s1.shipment_id;

SELECT h.hub_id,
       h.hub_name,
       COUNT(s.shipment_id) AS inbound_shipments,
       SUM(CASE WHEN DATEDIFF(s.delivered_date, s.expected_date) > 2 THEN 1 ELSE 0 END) AS delayed_over_2_days
FROM hubs h
LEFT JOIN shipments s ON h.hub_id = s.dest_hub_id
GROUP BY h.hub_id, h.hub_name
ORDER BY inbound_shipments DESC, h.hub_id;

SELECT c.customer_id,
       c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM hubs h
    WHERE NOT EXISTS (
        SELECT 1
        FROM shipments s
        WHERE s.customer_id = c.customer_id
          AND s.dest_hub_id = h.hub_id
    )
);

SELECT cr.carrier_id,
       cr.carrier_name,
       ROUND(AVG(DATEDIFF(s.delivered_date, s.expected_date)), 2) AS avg_delay_days
FROM carriers cr
INNER JOIN shipments s ON cr.carrier_id = s.carrier_id
GROUP BY cr.carrier_id, cr.carrier_name
HAVING AVG(DATEDIFF(s.delivered_date, s.expected_date)) > ALL (
    SELECT AVG(DATEDIFF(delivered_date, expected_date))
    FROM shipments
)
ORDER BY avg_delay_days DESC;

SELECT s.shipment_id,
       s.tracking_no,
       s.origin_hub_id,
       s.shipping_cost
FROM shipments s
WHERE s.origin_hub_id IN (
    SELECT h.hub_id
    FROM hubs h
    WHERE h.city IN ('Chennai', 'Mumbai')
)
  AND s.shipping_cost > ANY (
    SELECT s2.shipping_cost
    FROM shipments s2
    INNER JOIN carriers cr ON s2.carrier_id = cr.carrier_id
    WHERE cr.carrier_name = 'BlueDart Express'
)
ORDER BY s.shipping_cost DESC;

SELECT s.shipment_id,
       s.tracking_no,
       s.shipping_cost
FROM shipments s
WHERE DATEDIFF(s.delivered_date, s.expected_date) > 2
  AND s.customer_id IN (
    SELECT c.customer_id
    FROM customers c
    WHERE c.city = 'Chennai'
)
ORDER BY s.shipment_id;

SELECT s.shipment_id,
       s.tracking_no,
       s.shipping_cost
FROM shipments s
INNER JOIN customers c ON s.customer_id = c.customer_id
WHERE DATEDIFF(s.delivered_date, s.expected_date) > 2
  AND c.city = 'Chennai'
ORDER BY s.shipment_id;

SELECT h.hub_id,
       h.hub_name
FROM hubs h
WHERE NOT EXISTS (
    SELECT 1
    FROM shipments s
    WHERE s.origin_hub_id = h.hub_id
)
ORDER BY h.hub_id;

SELECT h.hub_id,
       h.hub_name
FROM hubs h
LEFT JOIN shipments s ON h.hub_id = s.origin_hub_id
WHERE s.shipment_id IS NULL
ORDER BY h.hub_id;

SELECT h.hub_id,
       h.hub_name,
       s1.tracking_no,
       s1.shipping_cost AS second_highest_cost
FROM shipments s1
INNER JOIN hubs h ON s1.origin_hub_id = h.hub_id
WHERE s1.shipping_cost = (
    SELECT MAX(s2.shipping_cost)
    FROM shipments s2
    WHERE s2.origin_hub_id = s1.origin_hub_id
      AND s2.shipping_cost < (
          SELECT MAX(s3.shipping_cost)
          FROM shipments s3
          WHERE s3.origin_hub_id = s2.origin_hub_id
      )
)
ORDER BY h.hub_id;

/*
output
Q1 Delayed >2 days: TRK1003 Delhivery (4), TRK1005 Delhivery (4), TRK1008 Delhivery (4), TRK1004 SafeXpress (3), TRK1007 SafeXpress (3)
Q2 Hubs with no outbound shipments: 4 Kochi Port (Kochi)
Q3 Employees and supervisors: Karthik Rao -> Top Manager, Meera/Suresh/Ananya -> Karthik Rao, Pranav -> Meera, Neha -> Suresh
Q4 Carrier shipment counts (RIGHT JOIN): BlueDart 4, Delhivery 4, SafeXpress 3, QuickFreight Air 0
Q5 Customer event spend summary: Aarav Mehta 3340.00 (4 shipments, 5 events), Divya Nair 2890.00 (3), Rohan Verma 1620.00 (2)
Q6 Shipments without events: TRK1010 Sneha Iyer, TRK1011 Sneha Iyer
Q7 Route summary: 11 distinct origin-destination-carrier pairs
Q8 Customer summary (RIGHT JOIN): Aarav 4, Divya 3, Rohan 2, Sneha 2, Vikram Das 0
Q9 Same-day customer shipments: Aarav Mehta 2026-12-02 TRK1002 & TRK1003
Q10 Inbound summary per hub: Chennai 3 (1), Kochi Port 3 (2), Mumbai 2 (2), Bengaluru 3 (0)
Q11 Shipped to every hub (EXISTS): 1 Aarav Mehta
Q12 Carriers above overall avg delay 1.91 (ALL): Delhivery Surface 3.00, SafeXpress Cargo 2.33
Q13 Chennai/Mumbai origin costing more than ANY BlueDart (IN + ANY): 7 rows (1250.00 down to 620.00)
Q14-15 Rewrite Chennai delayed subquery as INNER JOIN: TRK1003 (980.00), TRK1004 (840.00)
Q16-17 Rewrite missing outbound hub NOT EXISTS as LEFT JOIN: 4 Kochi Port
Q18 Second-highest shipping cost per hub (nested subquery): Chennai TRK1003 980.00, Bengaluru TRK1011 880.00, Mumbai TRK1004 840.00

we solved ten join questions covering inner left right and self joins plus subqueries with in exists any and all
we also rewrote two subqueries as joins and used a nested subquery for second highest shipping cost per hub
every result matched our seeded logistics database tables cleanly
*/
