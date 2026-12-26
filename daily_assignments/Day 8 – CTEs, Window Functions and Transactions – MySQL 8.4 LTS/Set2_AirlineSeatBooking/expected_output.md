# Set 2 - Airline Seat Booking (Output Document)

## Part 1: Atomic Seat Booking & Two-Session Locking (`booking_transaction.sql`)

### 1. First Booking Attempt (`sp_book_seat(1, '3B', 'Priya Verma')`)

| booking_result |
| :--- |
| COMMIT: Seat 3B booked for Priya Verma |

| seat_no | seat_status | passenger_name | fare_paid |
| :---: | :---: | :--- | :---: |
| 3B | BOOKED | Priya Verma | 7500.00 |

### 2. Second Simultaneous Booking (`sp_book_seat(1, '3B', 'Karthik Raj')`)

| booking_result |
| :--- |
| ROLLBACK: Seat 3B is already BOOKED |

### Observed Locking Behaviour (Two Sessions on InnoDB)

| Step | Session 1 (`Priya Verma`) | Session 2 (`Karthik Raj`) | Observed InnoDB Lock Behaviour |
| :---: | :--- | :--- | :--- |
| 1 | `START TRANSACTION; SELECT ... WHERE seat_no = '3B' FOR UPDATE;` | Waiting to run same query | Session 1 acquires an **exclusive row lock (`X` lock)** on the `3B` row only (other seats stay unlocked). |
| 2 | Holds lock while inserting booking | Runs `SELECT ... FOR UPDATE` for `3B` | Session 2 **blocks and waits** instead of reading stale `AVAILABLE` status. |
| 3 | Updates `3B` to `BOOKED` and runs `COMMIT;` | Wakes up immediately after `COMMIT` | Session 2 reads the committed `BOOKED` status, skips insert, and executes `ROLLBACK` cleanly. |

## Part 2: `RANK()` vs `DENSE_RANK()` (`ranking_report.sql`, on seeded bookings)

| flight_no | passenger_name | seat_no | fare_paid | fare_rank | dense_fare_rank |
| :---: | :--- | :---: | :---: | :---: | :---: |
| AI101 | Kiran Rao | 1A | 9500.00 | 1 | 1 |
| AI101 | Meera Nair | 1B | 8000.00 | 2 | 2 |
| AI101 | Arjun Das | 2A | 8000.00 | 2 | 2 |
| AI101 | Sneha Iyer | 2B | 6200.00 | 4 | 3 |
| AI101 | Vikram Joshi | 3A | 4800.00 | 5 | 4 |
| 6E204 | Rohan Mehta | 1A | 7200.00 | 1 | 1 |
| 6E204 | Divya Kapoor | 1B | 6500.00 | 2 | 2 |
| 6E204 | Nikhil Sen | 2A | 6500.00 | 2 | 2 |
| 6E204 | Pooja Kulkarni | 2B | 4600.00 | 4 | 3 |

- **Difference on tied fares**: On `AI101`, `Meera Nair` and `Arjun Das` tie at `8000.00` (both rank `2`). **`RANK()` skips rank `3`** so `Sneha Iyer` gets `4`, whereas **`DENSE_RANK()` leaves no gap** so `Sneha Iyer` gets `3`.

## Part 3: CTE Rewrite with Running Revenue Total

| flight_no | passenger_name | fare_paid | fare_rank | dense_fare_rank | running_flight_revenue |
| :---: | :--- | :---: | :---: | :---: | :---: |
| AI101 | Kiran Rao | 9500.00 | 1 | 1 | 9500.00 |
| AI101 | Meera Nair | 8000.00 | 2 | 2 | 17500.00 |
| AI101 | Arjun Das | 8000.00 | 2 | 2 | 25500.00 |
| AI101 | Sneha Iyer | 6200.00 | 4 | 3 | 31700.00 |
| AI101 | Vikram Joshi | 4800.00 | 5 | 4 | 36500.00 |
| 6E204 | Rohan Mehta | 7200.00 | 1 | 1 | 7200.00 |
| 6E204 | Divya Kapoor | 6500.00 | 2 | 2 | 13700.00 |
| 6E204 | Nikhil Sen | 6500.00 | 2 | 2 | 20200.00 |
| 6E204 | Pooja Kulkarni | 4600.00 | 4 | 3 | 24800.00 |

## Part 4: Passengers Above Flight Average Fare (Correlated Subquery)

| flight_no | passenger_name | fare_paid | flight_avg_fare |
| :---: | :--- | :---: | :---: |
| AI101 | Kiran Rao | 9500.00 | 7300.00 |
| AI101 | Meera Nair | 8000.00 | 7300.00 |
| AI101 | Arjun Das | 8000.00 | 7300.00 |
| 6E204 | Rohan Mehta | 7200.00 | 6200.00 |
| 6E204 | Divya Kapoor | 6500.00 | 6200.00 |
| 6E204 | Nikhil Sen | 6500.00 | 6200.00 |

```text
recorded atomic seat booking transaction results and innodb row locking behavior
verified rank dense rank tie behavior and running total revenue per flight using cte
listed above average passengers per flight using a correlated subquery accurately
```
