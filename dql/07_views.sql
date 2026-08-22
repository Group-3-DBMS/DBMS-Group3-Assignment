-- Views — for managers/stakeholders who need reusable reporting
-- without writing raw joins every time

-- View 1: per-guest lifetime value
CREATE OR REPLACE VIEW guest_lifetime_value AS
SELECT
    g.guest_id,
    g.first_name,
    g.last_name,
    COUNT(r.reservation_id) AS total_reservations,
    COALESCE(SUM(r.total_amount), 0) AS lifetime_spend
FROM guests g
LEFT JOIN reservations r ON g.guest_id = r.guest_id
GROUP BY g.guest_id, g.first_name, g.last_name;

-- Example: top 5 guests by lifetime spend
SELECT *
FROM guest_lifetime_value
ORDER BY lifetime_spend DESC
LIMIT 5;

-- View 2: room revenue summary
CREATE OR REPLACE VIEW room_revenue_summary AS
SELECT
    rm.room_id,
    rm.room_number,
    rm.room_type,
    COUNT(rr.reservation_id) AS times_booked,
    COALESCE(SUM(rr.rate_at_booking), 0) AS total_room_revenue
FROM rooms rm
LEFT JOIN reservation_rooms rr ON rm.room_id = rr.room_id
GROUP BY rm.room_id, rm.room_number, rm.room_type;

-- Example: rooms that have never been booked
SELECT *
FROM room_revenue_summary
WHERE times_booked = 0;
