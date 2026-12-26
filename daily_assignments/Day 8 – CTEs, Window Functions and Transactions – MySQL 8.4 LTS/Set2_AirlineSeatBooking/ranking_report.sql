USE airline_booking_db;

SELECT f.flight_no,
       b.passenger_name,
       s.seat_no,
       b.fare_paid,
       RANK() OVER (PARTITION BY f.flight_id ORDER BY b.fare_paid DESC) AS fare_rank,
       DENSE_RANK() OVER (PARTITION BY f.flight_id ORDER BY b.fare_paid DESC) AS dense_fare_rank
FROM bookings b
INNER JOIN flights f ON b.flight_id = f.flight_id
INNER JOIN seats s ON b.seat_id = s.seat_id
ORDER BY f.flight_no DESC, b.fare_paid DESC, b.booking_id;

WITH flight_fare_cte AS (
    SELECT f.flight_id,
           f.flight_no,
           b.booking_id,
           b.passenger_name,
           b.booked_at,
           b.fare_paid,
           RANK() OVER (PARTITION BY f.flight_id ORDER BY b.fare_paid DESC) AS fare_rank,
           DENSE_RANK() OVER (PARTITION BY f.flight_id ORDER BY b.fare_paid DESC) AS dense_fare_rank
    FROM bookings b
    INNER JOIN flights f ON b.flight_id = f.flight_id
)
SELECT flight_no,
       passenger_name,
       fare_paid,
       fare_rank,
       dense_fare_rank,
       ROUND(SUM(fare_paid) OVER (PARTITION BY flight_id ORDER BY booked_at, booking_id), 2) AS running_flight_revenue
FROM flight_fare_cte
ORDER BY flight_no DESC, booked_at, booking_id;

SELECT f.flight_no,
       b.passenger_name,
       b.fare_paid,
       ROUND((
           SELECT AVG(b2.fare_paid)
           FROM bookings b2
           WHERE b2.flight_id = b.flight_id
       ), 2) AS flight_avg_fare
FROM bookings b
INNER JOIN flights f ON b.flight_id = f.flight_id
WHERE b.fare_paid > (
    SELECT AVG(b3.fare_paid)
    FROM bookings b3
    WHERE b3.flight_id = b.flight_id
)
ORDER BY f.flight_no DESC, b.fare_paid DESC;

/*
output
RANK vs DENSE_RANK (AI101): Kiran 9500 (1,1), Meera 8000 (2,2), Arjun 8000 (2,2), Sneha 6200 (4,3), Vikram 4800 (5,4)
RANK vs DENSE_RANK (6E204): Rohan 7200 (1,1), Divya 6500 (2,2), Nikhil 6500 (2,2), Pooja 4600 (4,3)
Running flight revenue (AI101): 9500.00 -> 17500.00 -> 25500.00 -> 31700.00 -> 36500.00
Running flight revenue (6E204): 7200.00 -> 13700.00 -> 20200.00 -> 24800.00
Above flight average fare: AI101 (avg 7300.00) Kiran 9500, Meera 8000, Arjun 8000; 6E204 (avg 6200.00) Rohan 7200, Divya 6500, Nikhil 6500

we ranked passengers by fare per flight showing how rank skips numbers after ties while dense rank does not
we wrapped the report inside a cte and calculated cumulative flight revenue with sum over partition by order by
we also used a correlated subquery to list passengers paying strictly more than their own flight average
*/
