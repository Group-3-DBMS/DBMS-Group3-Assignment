-- Staff queries

-- How many reservations has each staff member booked, ranked highest first?
-- [COUNT, GROUP BY, ORDER BY]
SELECT
    s.staff_id,
    s.first_name,
    s.last_name,
    s.position,
    COUNT(r.reservation_id) AS reservations_booked
FROM staff s
LEFT JOIN reservations r ON s.staff_id = r.booked_by_staff_id
GROUP BY s.staff_id, s.first_name, s.last_name, s.position
ORDER BY reservations_booked DESC;

-- Which staff members have personally booked more than 3 reservations?
-- [HAVING]
SELECT
    s.staff_id,
    s.first_name,
    s.last_name,
    COUNT(r.reservation_id) AS reservations_booked
FROM staff s
JOIN reservations r ON s.staff_id = r.booked_by_staff_id
GROUP BY s.staff_id, s.first_name, s.last_name
HAVING COUNT(r.reservation_id) > 3;

-- What is the average salary per staff position, highest paid first?
-- [AVG, GROUP BY, ORDER BY]
SELECT
    position,
    COUNT(*) AS staff_count,
    ROUND(AVG(salary), 2) AS avg_salary
FROM staff
GROUP BY position
ORDER BY avg_salary DESC;