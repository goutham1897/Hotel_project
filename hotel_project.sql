CREATE DATABASE hotel_project;
USE hotel_project;

CREATE TABLE rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_number INT NOT NULL UNIQUE,
    room_type VARCHAR(30) NOT NULL,
    price_per_day DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL,

    CHECK (room_type IN ('Single', 'Double', 'Deluxe', 'Suite')),
    CHECK (price_per_day > 0),
    CHECK (status IN ('Available', 'Booked', 'Maintenance'))
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,

    CHECK (CHAR_LENGTH(customer_name) >= 2),
    CHECK (email LIKE '%@%.%'),
    CHECK (CHAR_LENGTH(phone) BETWEEN 10 AND 15)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    room_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (room_id)
        REFERENCES rooms(room_id),

    CHECK (check_out > check_in),
    CHECK (total_amount >= 0),
    CHECK (status IN ('Booked', 'Checked-In', 'Checked-Out', 'Cancelled'))
);
INSERT INTO rooms
(room_number, room_type, price_per_day, status)
VALUES
(101, 'Single', 1500.00, 'Available'),
(102, 'Double', 2500.00, 'Available'),
(103, 'Deluxe', 3500.00, 'Available'),
(104, 'Suite', 5000.00, 'Available'),
(105, 'Double', 2500.00, 'Maintenance');
INSERT INTO customers
(customer_name, email, phone)
VALUES
('Goutham', 'goutham@gmail.com', '9876543210'),
('Arun', 'arun@gmail.com', '9876543211'),
('Kumar', 'kumar@gmail.com', '9876543212'),
('Priya', 'priya@gmail.com', '9876543213');
SELECT * FROM rooms;

SELECT * FROM customers;

SELECT * FROM customersbookings;
