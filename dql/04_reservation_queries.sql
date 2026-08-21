-- Reservation queries

-- How many reservations fall into each status (confirmed, checked_out, cancelled)?
-- [COUNT, GROUP BY]
SELECT
    status,
    COUNT(*) AS reservation_count
FROM reservations
GROUP BY status
ORDER BY reservation_count DESC;

-- What is the total and average booking value per reservation status?
-- [SUM, AVG, GROUP BY]
SELECT
    status,
    SUM(total_amount)          AS total_value,
    ROUND(AVG(total_amount), 2) AS avg_value
FROM reservations
GROUP BY status;

-- List every reservation ordered by status, then by the soonest check-in date.
-- [ORDER BY, multi-column sort]
SELECT
    reservation_id,
    guest_id,
    status,
    check_in_date,
    check_out_date
FROM reservations
ORDER BY status ASC, check_in_date ASC;

-- Which reservations span more than 3 nights, longest stay first?
-- [DATEDIFF, ORDER BY]
SELECT
    reservation_id,
    guest_id,
    check_in_date,
    check_out_date,
    DATEDIFF(check_out_date, check_in_date) AS nights
FROM reservations
WHERE DATEDIFF(check_out_date, check_in_date) > 3
ORDER BY nights DESC;
