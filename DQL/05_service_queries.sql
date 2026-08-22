-- Service queries

-- Which services generate the most revenue (quantity ordered x price),
-- ranked highest first?
-- [SUM, GROUP BY, ORDER BY]
SELECT
    sv.service_name,
    SUM(rs.quantity) AS total_units_ordered,
    SUM(rs.quantity * sv.price) AS total_revenue
FROM services sv
JOIN reservation_services rs ON sv.service_id = rs.service_id
GROUP BY sv.service_id, sv.service_name
ORDER BY total_revenue DESC;

-- Which reservations included at least one Spa Treatment?
-- [correlated subquery / EXISTS]
SELECT
    r.reservation_id,
    r.guest_id,
    r.check_in_date
FROM reservations r
WHERE EXISTS (
    SELECT 1
    FROM reservation_services rs
    JOIN services sv ON rs.service_id = sv.service_id
    WHERE rs.reservation_id = r.reservation_id
      AND sv.service_name = 'Spa Treatment'
);

-- Which services have never been booked by any guest?
-- [correlated subquery / NOT EXISTS]
SELECT
    sv.service_id,
    sv.service_name
FROM services sv
WHERE NOT EXISTS (
    SELECT 1
    FROM reservation_services rs
    WHERE rs.service_id = sv.service_id
);