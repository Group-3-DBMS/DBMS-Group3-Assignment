-- Hotel Booking System — Seed Data (DML)
-- Run this file AFTER the database schema/DDL has been created.
-- Inserts sample data in dependency order.

START TRANSACTION;

-- =========================================================
-- GUESTS
-- =========================================================

INSERT INTO guests (guest_id, first_name, last_name, email, phone) VALUES
(1, 'Brian', 'Kamau', 'brian.kamau@example.com', '0712345678'),
(2, 'Faith', 'Wanjiku', 'faith.wanjiku@example.com', '0723456789'),
(3, 'Kevin', 'Otieno', 'kevin.otieno@example.com', '0734567890'),
(4, 'Grace', 'Achieng', 'grace.achieng@example.com', '0745678901'),
(5, 'Daniel', 'Mwangi', 'daniel.mwangi@example.com', '0756789012'),
(6, 'Mercy', 'Njeri', 'mercy.njeri@example.com', '0767890123'),
(7, 'James', 'Kiptoo', 'james.kiptoo@example.com', '0778901234'),
(8, 'Sharon', 'Mutua', 'sharon.mutua@example.com', '0789012345');


-- =========================================================
-- ROOMS
-- =========================================================

INSERT INTO rooms
(room_id, room_number, room_type, price_per_night, capacity, status)
VALUES
(1, '101', 'single', 4500.00, 1, 'available'),
(2, '102', 'single', 4500.00, 1, 'available'),
(3, '201', 'double', 7000.00, 2, 'available'),
(4, '202', 'double', 7000.00, 2, 'occupied'),
(5, '301', 'deluxe', 9000.00, 2, 'available'),
(6, '302', 'deluxe', 9000.00, 2, 'cleaning'),
(7, '401', 'suite', 15000.00, 3, 'available'),
(8, '402', 'suite', 15000.00, 3, 'maintenance'),
(9, '501', 'family', 12000.00, 5, 'available'),
(10, '502', 'family', 12000.00, 5, 'available');


-- =========================================================
-- STAFF
-- =========================================================

INSERT INTO staff
(staff_id, first_name, last_name, position, phone, hire_date, salary)
VALUES
(1, 'Peter', 'Maina', 'manager', '0711111111', '2021-01-10', 85000.00),
(2, 'Lucy', 'Nyambura', 'receptionist', '0722222222', '2022-03-15', 45000.00),
(3, 'John', 'Musyoka', 'housekeeping', '0733333333', '2023-06-20', 32000.00),
(4, 'Mary', 'Atieno', 'chef', '0744444444', '2022-08-12', 50000.00),
(5, 'Samuel', 'Kiprotich', 'security', '0755555555', '2024-01-05', 35000.00),
(6, 'Ann', 'Wafula', 'receptionist', '0766666666', '2023-11-10', 44000.00),
(7, 'David', 'Mbugua', 'maintenance', '0777777777', '2024-04-18', 38000.00),
(8, 'Rose', 'Wambui', 'waiter', '0788888888', '2025-02-01', 30000.00);


-- =========================================================
-- SERVICES
-- =========================================================

INSERT INTO services
(service_id, service_name, description, price)
VALUES
(1, 'Breakfast', 'Full buffet breakfast per guest', 800.00),
(2, 'Airport Transfer', 'Transport between the hotel and airport', 3000.00),
(3, 'Spa Treatment', 'One-hour spa and massage treatment', 4500.00),
(4, 'Laundry', 'Laundry and ironing service', 1200.00),
(5, 'Dinner', 'Three-course hotel dinner', 2500.00),
(6, 'City Tour', 'Guided city sightseeing tour', 6000.00);


-- =========================================================
-- RESERVATIONS
-- =========================================================

INSERT INTO reservations
(
    reservation_id,
    guest_id,
    booked_by_staff_id,
    check_in_date,
    check_out_date,
    status,
    total_amount
)
VALUES
(1, 1, 2, '2026-06-10', '2026-06-12', 'checked_out', 10600.00),
(2, 2, 2, '2026-07-05', '2026-07-08', 'checked_out', 34500.00),
(3, 3, 6, '2026-07-20', '2026-07-22', 'checked_out', 36200.00),
(4, 4, 6, '2026-08-25', '2026-08-27', 'cancelled', 24000.00),
(5, 5, 2, '2026-08-10', '2026-08-14', 'checked_out', 37200.00),
(6, 6, 6, '2026-09-02', '2026-09-04', 'confirmed', 26000.00);


-- =========================================================
-- RESERVATION ROOMS
-- =========================================================

INSERT INTO reservation_rooms
(reservation_id, room_id, rate_at_booking)
VALUES
(1, 1, 4500.00),
(2, 5, 9000.00),
(3, 7, 15000.00),
(4, 9, 12000.00),
(5, 3, 7000.00),

-- Reservation 6 contains two rooms
(6, 2, 4500.00),
(6, 3, 7000.00);


-- =========================================================
-- RESERVATION SERVICES
-- =========================================================

INSERT INTO reservation_services
(reservation_id, service_id, quantity, service_date)
VALUES
-- Reservation 1
(1, 1, 2, '2026-06-11'),

-- Reservation 2
(2, 2, 1, '2026-07-05'),
(2, 3, 1, '2026-07-06'),

-- Reservation 3
(3, 4, 1, '2026-07-21'),
(3, 5, 2, '2026-07-21'),

-- Reservation 5
(5, 1, 4, '2026-08-11'),
(5, 6, 1, '2026-08-12'),

-- Reservation 6
(6, 2, 1, '2026-09-02');


-- =========================================================
-- PAYMENTS
-- =========================================================

INSERT INTO payments
(
    payment_id,
    reservation_id,
    amount,
    payment_method,
    payment_date,
    payment_status
)
VALUES
(1, 1, 10600.00, 'mpesa', '2026-06-10', 'completed'),
(2, 2, 20000.00, 'credit_card', '2026-07-05', 'completed'),
(3, 2, 14500.00, 'mpesa', '2026-07-07', 'completed'),
(4, 3, 36200.00, 'bank_transfer', '2026-07-20', 'completed'),
(5, 4, 5000.00, 'mpesa', '2026-08-15', 'refunded'),
(6, 5, 37200.00, 'debit_card', '2026-08-10', 'completed'),
(7, 6, 13000.00, 'mpesa', '2026-08-20', 'completed'),
(8, 6, 13000.00, 'cash', '2026-09-02', 'pending');


COMMIT;
