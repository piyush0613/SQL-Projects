CREATE DATABASE airline_analysis;

USE airline_analysis;

CREATE TABLE airlines (
    airline_id INT PRIMARY KEY AUTO_INCREMENT,
    airline_name VARCHAR(100) NOT NULL,
    airline_code VARCHAR(10) UNIQUE NOT NULL,
    country VARCHAR(50)
);
CREATE TABLE airports (
    airport_id INT PRIMARY KEY AUTO_INCREMENT,
    airport_name VARCHAR(100) NOT NULL,
    airport_code VARCHAR(10) UNIQUE NOT NULL,
    city VARCHAR(50),
    country VARCHAR(50)
);
CREATE TABLE flights (
    flight_id INT PRIMARY KEY AUTO_INCREMENT,
    airline_id INT NOT NULL,
    flight_number VARCHAR(20) UNIQUE NOT NULL,
    source_airport_id INT NOT NULL,
    destination_airport_id INT NOT NULL,
    departure_datetime DATETIME NOT NULL,
    arrival_datetime DATETIME NOT NULL,
    flight_status ENUM(
        'Scheduled',
        'Completed',
        'Delayed',
        'Cancelled'
    ),

    FOREIGN KEY (airline_id)
        REFERENCES airlines(airline_id),

    FOREIGN KEY (source_airport_id)
        REFERENCES airports(airport_id),

    FOREIGN KEY (destination_airport_id)
        REFERENCES airports(airport_id),

    CHECK (source_airport_id <> destination_airport_id),
    CHECK (arrival_datetime > departure_datetime)
);
CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_name VARCHAR(100) NOT NULL,
    age INT,
    gender ENUM('Male', 'Female', 'Other'),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50)
);
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_id INT NOT NULL,
    flight_id INT NOT NULL,
    booking_date DATE NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL,
    booking_status ENUM(
        'Confirmed',
        'Cancelled',
        'Completed'
    ),

    FOREIGN KEY (passenger_id)
        REFERENCES passengers(passenger_id),

    FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id),

    CHECK (ticket_price > 0)
);
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL UNIQUE,
    payment_method ENUM(
        'UPI',
        'Credit Card',
        'Debit Card',
        'Net Banking'
    ),
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE,
    payment_status ENUM(
        'Paid',
        'Pending',
        'Failed',
        'Refunded'
    ),

    FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id),

    CHECK (amount >= 0)
);