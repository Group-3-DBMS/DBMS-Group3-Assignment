-- Hotel Booking System — Schema (DDL)
-- Domain: Hotel booking (rooms, reservations, guests, staff, services)
-- Run this file against a fresh database. It creates all tables
-- in dependency order and can be run top to bottom in one pass.

-- guests: people who book stays at the hotel
-- Dependencies: none
CREATE TABLE guests (
    guest_id    INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50)  NOT NULL,
    last_name   VARCHAR(50)  NOT NULL,
    email       VARCHAR(100) UNIQUE,
    phone       VARCHAR(20)  NOT NULL
);

-- rooms: physical inventory available to book
-- Dependencies: none
CREATE TABLE rooms (
    room_id         INT AUTO_INCREMENT PRIMARY KEY,
    room_number     VARCHAR(10) NOT NULL UNIQUE,
    room_type       ENUM('single', 'double', 'deluxe', 'suite', 'family') NOT NULL,
    price_per_night DECIMAL(8,2) NOT NULL,
    capacity        INT NOT NULL,
    status          ENUM('available', 'occupied', 'maintenance', 'cleaning') NOT NULL DEFAULT 'available',
    CONSTRAINT chk_room_price CHECK (price_per_night > 0),
    CONSTRAINT chk_room_capacity CHECK (capacity > 0)
);

-- staff: employees who run the hotel and book reservations
-- Dependencies: none
CREATE TABLE staff (
    staff_id    INT AUTO_INCREMENT PRIMARY KEY,
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    position    ENUM('manager', 'receptionist', 'housekeeping', 'chef', 'waiter', 'security', 'maintenance') NOT NULL,
    phone       VARCHAR(20),
    hire_date   DATE NOT NULL,
    salary      DECIMAL(8,2) NOT NULL,
    CONSTRAINT chk_staff_salary CHECK (salary > 0)
);

-- services: optional add-ons guests can purchase (spa, tours, etc.)
-- Dependencies: none
CREATE TABLE services (
    service_id   INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL UNIQUE,
    description  VARCHAR(255),
    price        DECIMAL(8,2) NOT NULL,
    CONSTRAINT chk_service_price CHECK (price >= 0)
);

-- reservations: a guest's booked stay, taken by a staff member
-- Dependencies: guests, staff
CREATE TABLE reservations (
    reservation_id     INT AUTO_INCREMENT PRIMARY KEY,
    guest_id           INT NOT NULL,
    booked_by_staff_id INT NOT NULL,
    check_in_date      DATE NOT NULL,
    check_out_date     DATE NOT NULL,
    status             ENUM('confirmed', 'checked_out', 'cancelled') NOT NULL DEFAULT 'confirmed',
    total_amount       DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    FOREIGN KEY (guest_id) REFERENCES guests(guest_id) ON DELETE CASCADE,
    FOREIGN KEY (booked_by_staff_id) REFERENCES staff(staff_id) ON DELETE RESTRICT,
    CONSTRAINT chk_dates CHECK (check_in_date < check_out_date),
    CONSTRAINT chk_total_amount CHECK (total_amount >= 0)
);

-- reservation_rooms: junction table — a reservation can span
-- multiple rooms, a room can appear on many reservations (over time).
-- Dependencies: reservations, rooms
-- Composite primary key.
CREATE TABLE reservation_rooms (
    reservation_id   INT NOT NULL,
    room_id          INT NOT NULL,
    rate_at_booking  DECIMAL(8,2) NOT NULL,
    PRIMARY KEY (reservation_id, room_id),
    FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES rooms(room_id) ON DELETE RESTRICT,
    CONSTRAINT chk_rate_at_booking CHECK (rate_at_booking > 0)
);

-- reservation_services: junction table — a reservation can
-- include many services, a service can be used on many reservations.
-- Dependencies: reservations, services
-- Composite primary key.
CREATE TABLE reservation_services (
    reservation_id  INT NOT NULL,
    service_id      INT NOT NULL,
    quantity        INT NOT NULL DEFAULT 1,
    service_date    DATE NOT NULL,
    PRIMARY KEY (reservation_id, service_id),
    FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id) ON DELETE CASCADE,
    FOREIGN KEY (service_id) REFERENCES services(service_id) ON DELETE RESTRICT,
    CONSTRAINT chk_service_quantity CHECK (quantity > 0)
);

-- payments: money collected against a reservation
-- Dependencies: reservations
CREATE TABLE payments (
    payment_id      INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id  INT NOT NULL,
    amount          DECIMAL(10,2) NOT NULL,
    payment_method  ENUM('cash', 'mpesa', 'credit_card', 'debit_card', 'bank_transfer') NOT NULL,
    payment_date    DATE NOT NULL,
    payment_status  ENUM('pending', 'completed', 'refunded') NOT NULL DEFAULT 'pending',
    FOREIGN KEY (reservation_id) REFERENCES reservations(reservation_id) ON DELETE CASCADE,
    CONSTRAINT chk_payment_amount CHECK (amount > 0)
);
