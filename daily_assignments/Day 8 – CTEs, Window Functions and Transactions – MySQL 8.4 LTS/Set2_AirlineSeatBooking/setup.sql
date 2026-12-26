DROP DATABASE IF EXISTS airline_booking_db;
CREATE DATABASE airline_booking_db;
USE airline_booking_db;

CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    flight_no VARCHAR(15) NOT NULL UNIQUE,
    origin_city VARCHAR(40) NOT NULL,
    dest_city VARCHAR(40) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE seats (
    seat_id INT PRIMARY KEY,
    flight_id INT NOT NULL,
    seat_no VARCHAR(10) NOT NULL,
    seat_class VARCHAR(20) NOT NULL,
    base_fare DECIMAL(10, 2) NOT NULL,
    seat_status VARCHAR(15) NOT NULL,
    UNIQUE (flight_id, seat_no),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
) ENGINE=InnoDB;

CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_id INT NOT NULL,
    seat_id INT NOT NULL UNIQUE,
    passenger_name VARCHAR(60) NOT NULL,
    fare_paid DECIMAL(10, 2) NOT NULL,
    booking_status VARCHAR(20) NOT NULL,
    booked_at DATE NOT NULL,
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id),
    FOREIGN KEY (seat_id) REFERENCES seats(seat_id)
) ENGINE=InnoDB;

INSERT INTO flights VALUES
(1, 'AI101', 'Chennai', 'Delhi'),
(2, '6E204', 'Bengaluru', 'Mumbai');

INSERT INTO seats VALUES
(1, 1, '1A', 'Business', 9500.00, 'BOOKED'),
(2, 1, '1B', 'Business', 8000.00, 'BOOKED'),
(3, 1, '2A', 'Premium', 8000.00, 'BOOKED'),
(4, 1, '2B', 'Economy', 6200.00, 'BOOKED'),
(5, 1, '3A', 'Economy', 4800.00, 'BOOKED'),
(6, 1, '3B', 'Premium', 7500.00, 'AVAILABLE'),
(7, 1, '4A', 'Economy', 5200.00, 'AVAILABLE'),
(8, 2, '1A', 'Business', 7200.00, 'BOOKED'),
(9, 2, '1B', 'Premium', 6500.00, 'BOOKED'),
(10, 2, '2A', 'Premium', 6500.00, 'BOOKED'),
(11, 2, '2B', 'Economy', 4600.00, 'BOOKED'),
(12, 2, '3A', 'Economy', 5500.00, 'AVAILABLE');

INSERT INTO bookings (booking_id, flight_id, seat_id, passenger_name, fare_paid, booking_status, booked_at) VALUES
(1, 1, 1, 'Kiran Rao', 9500.00, 'CONFIRMED', '2026-12-10'),
(2, 1, 2, 'Meera Nair', 8000.00, 'CONFIRMED', '2026-12-11'),
(3, 1, 3, 'Arjun Das', 8000.00, 'CONFIRMED', '2026-12-12'),
(4, 1, 4, 'Sneha Iyer', 6200.00, 'CONFIRMED', '2026-12-14'),
(5, 1, 5, 'Vikram Joshi', 4800.00, 'CONFIRMED', '2026-12-15'),
(6, 2, 8, 'Rohan Mehta', 7200.00, 'CONFIRMED', '2026-12-11'),
(7, 2, 9, 'Divya Kapoor', 6500.00, 'CONFIRMED', '2026-12-13'),
(8, 2, 10, 'Nikhil Sen', 6500.00, 'CONFIRMED', '2026-12-14'),
(9, 2, 11, 'Pooja Kulkarni', 4600.00, 'CONFIRMED', '2026-12-16');

/*
output
Database airline_booking_db created
Inserted 2 flights, 12 seats, 9 bookings using InnoDB

we created the airline booking database with flights seats and bookings innodb tables
unique constraint on seat id inside bookings prevents double booking the same seat at database level
tied fares across flights help demonstrate rank versus dense rank differences clearly
*/
