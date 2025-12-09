
-- Online Ticket Booking SQL Script

CREATE DATABASE IF NOT EXISTS ticket_booking;
USE ticket_booking;

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE
);

CREATE TABLE trips (
    trip_id INT PRIMARY KEY AUTO_INCREMENT,
    source VARCHAR(100),
    destination VARCHAR(100),
    travel_date DATE,
    price DECIMAL(10,2),
    seats_available INT
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    trip_id INT,
    seats INT,
    booking_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (trip_id) REFERENCES trips(trip_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    amount DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

-- SAMPLE TRIPS
INSERT INTO trips(source, destination, travel_date, price, seats_available) VALUES
('Hyderabad', 'Bangalore', '2024-05-01', 1200, 40),
('Chennai', 'Hyderabad', '2024-05-04', 1500, 50);

-- PROCEDURE: Book Ticket
DELIMITER //
CREATE PROCEDURE BookTicket(IN uid INT, IN tid INT, IN seat_count INT)
BEGIN
    DECLARE seat_left INT;
    SELECT seats_available INTO seat_left FROM trips WHERE trip_id = tid;

    IF seat_left >= seat_count THEN
        START TRANSACTION;
        INSERT INTO bookings(user_id, trip_id, seats, booking_date)
        VALUES (uid, tid, seat_count, CURDATE());

        UPDATE trips SET seats_available = seats_available - seat_count WHERE trip_id = tid;

        INSERT INTO payments(booking_id, amount, status)
        VALUES (LAST_INSERT_ID(), seat_count * (SELECT price FROM trips WHERE trip_id = tid), 'PAID');

        COMMIT;
    ELSE
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Not enough seats available';
    END IF;
END //
DELIMITER ;

