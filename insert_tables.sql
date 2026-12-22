INSERT INTO airlines
(airline_name, airline_code, country)
VALUES
('Air India', 'AI', 'India'),
('IndiGo', '6E', 'India'),
('Air India Express', 'IX', 'India'),
('SpiceJet', 'SG', 'India'),
('Akasa Air', 'QP', 'India'),
('Emirates', 'EK', 'UAE'),
('Qatar Airways', 'QR', 'Qatar'),
('Singapore Airlines', 'SQ', 'Singapore'),
('British Airways', 'BA', 'UK'),
('Lufthansa', 'LH', 'Germany');
INSERT INTO airports
(airport_name, airport_code, city, country)
VALUES
('Chhatrapati Shivaji Maharaj International', 'BOM', 'Mumbai', 'India'),
('Indira Gandhi International', 'DEL', 'Delhi', 'India'),
('Kempegowda International', 'BLR', 'Bangalore', 'India'),
('Chennai International', 'MAA', 'Chennai', 'India'),
('Rajiv Gandhi International', 'HYD', 'Hyderabad', 'India'),
('Netaji Subhas Chandra Bose International', 'CCU', 'Kolkata', 'India'),
('Cochin International', 'COK', 'Kochi', 'India'),
('Pune International', 'PNQ', 'Pune', 'India'),
('Sardar Vallabhbhai Patel International', 'AMD', 'Ahmedabad', 'India'),
('Jaipur International', 'JAI', 'Jaipur', 'India'),
('Goa International', 'GOI', 'Goa', 'India'),
('Lucknow International', 'LKO', 'Lucknow', 'India'),
('Dubai International', 'DXB', 'Dubai', 'UAE'),
('Doha International', 'DOH', 'Doha', 'Qatar'),
('Singapore Changi Airport', 'SIN', 'Singapore', 'Singapore'),
('Heathrow Airport', 'LHR', 'London', 'UK'),
('John F Kennedy International', 'JFK', 'New York', 'USA'),
('Los Angeles International', 'LAX', 'Los Angeles', 'USA'),
('Frankfurt Airport', 'FRA', 'Frankfurt', 'Germany'),
('Charles de Gaulle Airport', 'CDG', 'Paris', 'France'),
('Tokyo Haneda Airport', 'HND', 'Tokyo', 'Japan'),
('Hong Kong International', 'HKG', 'Hong Kong', 'China'),
('Sydney Airport', 'SYD', 'Sydney', 'Australia'),
('Toronto Pearson Airport', 'YYZ', 'Toronto', 'Canada'),
('Istanbul Airport', 'IST', 'Istanbul', 'Turkey'),
('Bangkok Suvarnabhumi Airport', 'BKK', 'Bangkok', 'Thailand'),
('Kuala Lumpur International', 'KUL', 'Kuala Lumpur', 'Malaysia'),
('Abu Dhabi International', 'AUH', 'Abu Dhabi', 'UAE'),
('Zurich Airport', 'ZRH', 'Zurich', 'Switzerland'),
('Amsterdam Schiphol Airport', 'AMS', 'Amsterdam', 'Netherlands');
SET SESSION cte_max_recursion_depth = 2000;
INSERT INTO flights
(
    airline_id,
    flight_number,
    source_airport_id,
    destination_airport_id,
    departure_datetime,
    arrival_datetime,
    flight_status
)
WITH RECURSIVE seq AS
(
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM seq
    WHERE n < 800
)
SELECT
    a.airline_id,

    CONCAT(a.airline_code, LPAD(seq.n, 4, '0')),

    MOD(seq.n - 1, 30) + 1,

    MOD(seq.n + 5, 30) + 1,

    DATE_ADD(
        '2025-01-01 06:00:00',
        INTERVAL MOD(seq.n * 7919, 560000) MINUTE
    ),

    DATE_ADD(
        DATE_ADD(
            '2025-01-01 06:00:00',
            INTERVAL MOD(seq.n * 7919, 560000) MINUTE
        ),
        INTERVAL (2 + MOD(seq.n, 10)) HOUR
    ),

    CASE
        WHEN MOD(seq.n, 20) = 0 THEN 'Cancelled'
        WHEN MOD(seq.n, 20) IN (1, 2, 3, 4) THEN 'Delayed'
        WHEN MOD(seq.n, 20) IN (5, 6, 7) THEN 'Scheduled'
        ELSE 'Completed'
    END

FROM seq
JOIN airlines a
    ON a.airline_id = MOD(seq.n - 1, 10) + 1;
    INSERT INTO passengers
(
    passenger_name,
    age,
    gender,
    email,
    phone,
    city
)
WITH RECURSIVE seq AS
(
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM seq
    WHERE n < 1200
)
SELECT
    CONCAT(
        CASE MOD(n, 10)
            WHEN 0 THEN 'Rahul'
            WHEN 1 THEN 'Aman'
            WHEN 2 THEN 'Priya'
            WHEN 3 THEN 'Sneha'
            WHEN 4 THEN 'Rohit'
            WHEN 5 THEN 'Neha'
            WHEN 6 THEN 'Arjun'
            WHEN 7 THEN 'Pooja'
            WHEN 8 THEN 'Karan'
            ELSE 'Anjali'
        END,
        ' ',
        CASE MOD(n, 8)
            WHEN 0 THEN 'Sharma'
            WHEN 1 THEN 'Patil'
            WHEN 2 THEN 'Mehta'
            WHEN 3 THEN 'Singh'
            WHEN 4 THEN 'Khan'
            WHEN 5 THEN 'Gupta'
            WHEN 6 THEN 'Desai'
            ELSE 'Joshi'
        END
    ),

    18 + MOD(n * 7, 53),

    CASE MOD(n, 3)
        WHEN 0 THEN 'Male'
        WHEN 1 THEN 'Female'
        ELSE 'Other'
    END,

    CONCAT('passenger', n, '@gmail.com'),

    CONCAT('9', LPAD(100000000 + n, 9, '0')),

    CASE MOD(n, 10)
        WHEN 0 THEN 'Mumbai'
        WHEN 1 THEN 'Delhi'
        WHEN 2 THEN 'Pune'
        WHEN 3 THEN 'Bangalore'
        WHEN 4 THEN 'Hyderabad'
        WHEN 5 THEN 'Chennai'
        WHEN 6 THEN 'Kolkata'
        WHEN 7 THEN 'Ahmedabad'
        WHEN 8 THEN 'Jaipur'
        ELSE 'Kochi'
    END

FROM seq;
INSERT INTO bookings
(
    passenger_id,
    flight_id,
    booking_date,
    ticket_price,
    booking_status
)
WITH RECURSIVE seq AS
(
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM seq
    WHERE n < 1500
)
SELECT
    MOD(seq.n * 7 - 1, 1200) + 1,

    f.flight_id,

    DATE_SUB(
        DATE(f.departure_datetime),
        INTERVAL (MOD(seq.n, 90) + 1) DAY
    ),

    ROUND(2500 + MOD(seq.n * 137, 18000), 2),

    CASE
        WHEN f.flight_status = 'Cancelled' THEN 'Cancelled'
        WHEN MOD(seq.n, 25) = 0 THEN 'Cancelled'
        WHEN f.flight_status = 'Completed' THEN 'Completed'
        ELSE 'Confirmed'
    END

FROM seq
JOIN flights f
    ON f.flight_id = MOD(seq.n * 13 - 1, 800) + 1;
    INSERT INTO payments
(
    booking_id,
    payment_method,
    amount,
    payment_date,
    payment_status
)
SELECT
    b.booking_id,

    CASE MOD(b.booking_id, 4)
        WHEN 0 THEN 'UPI'
        WHEN 1 THEN 'Credit Card'
        WHEN 2 THEN 'Debit Card'
        ELSE 'Net Banking'
    END,

    b.ticket_price,

    DATE_ADD(
        b.booking_date,
        INTERVAL MOD(b.booking_id, 3) DAY
    ),

    CASE
        WHEN b.booking_status = 'Cancelled' THEN 'Refunded'
        WHEN MOD(b.booking_id, 30) = 0 THEN 'Failed'
        WHEN MOD(b.booking_id, 25) = 0 THEN 'Pending'
        ELSE 'Paid'
    END

FROM bookings b;
CREATE INDEX idx_flight_departure
ON flights(departure_datetime);

CREATE INDEX idx_flight_status
ON flights(flight_status);

CREATE INDEX idx_booking_date
ON bookings(booking_date);

CREATE INDEX idx_booking_passenger
ON bookings(passenger_id);

CREATE INDEX idx_booking_flight
ON bookings(flight_id);

CREATE INDEX idx_payment_status
ON payments(payment_status); 