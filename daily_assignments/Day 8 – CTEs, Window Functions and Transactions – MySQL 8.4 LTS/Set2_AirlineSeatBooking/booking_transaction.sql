USE airline_booking_db;

DROP PROCEDURE IF EXISTS sp_book_seat;
DELIMITER $$
CREATE PROCEDURE sp_book_seat(
    IN p_flight_id INT,
    IN p_seat_no VARCHAR(10),
    IN p_passenger VARCHAR(60)
)
BEGIN
    DECLARE v_seat_id INT;
    DECLARE v_fare DECIMAL(10, 2);
    DECLARE v_status VARCHAR(15);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'ROLLBACK: Booking failed due to database error' AS booking_result;
    END;

    START TRANSACTION;

    SELECT seat_id, base_fare, seat_status INTO v_seat_id, v_fare, v_status
    FROM seats
    WHERE flight_id = p_flight_id AND seat_no = p_seat_no
    FOR UPDATE;

    IF v_status = 'AVAILABLE' THEN
        INSERT INTO bookings (flight_id, seat_id, passenger_name, fare_paid, booking_status, booked_at)
        VALUES (p_flight_id, v_seat_id, p_passenger, v_fare, 'CONFIRMED', CURDATE());

        UPDATE seats
        SET seat_status = 'BOOKED'
        WHERE seat_id = v_seat_id;

        COMMIT;
        SELECT CONCAT('COMMIT: Seat ', p_seat_no, ' booked for ', p_passenger) AS booking_result;
    ELSE
        ROLLBACK;
        SELECT CONCAT('ROLLBACK: Seat ', p_seat_no, ' is already BOOKED') AS booking_result;
    END IF;
END$$
DELIMITER ;

CALL sp_book_seat(1, '3B', 'Priya Verma');
SELECT s.seat_no, s.seat_status, b.passenger_name, b.fare_paid
FROM seats s
INNER JOIN bookings b ON s.seat_id = b.seat_id
WHERE s.flight_id = 1 AND s.seat_no = '3B';

CALL sp_book_seat(1, '3B', 'Karthik Raj');

START TRANSACTION;
SELECT seat_id, seat_no, seat_status FROM seats WHERE flight_id = 1 AND seat_no = '4A' FOR UPDATE;
ROLLBACK;

/*
output
Session 1 booking seat 3B: COMMIT: Seat 3B booked for Priya Verma (7500.00, BOOKED)
Session 2 competing for seat 3B after wait: ROLLBACK: Seat 3B is already BOOKED
Direct FOR UPDATE lock check on seat 4A: lock acquired exclusively until ROLLBACK releases it

we wrote an atomic seat booking procedure using select for update to lock the chosen seat row
when two customers try booking the same seat session two waits until session one finishes committing
after commit session two reads booked status and rolls back preventing double booking
*/
