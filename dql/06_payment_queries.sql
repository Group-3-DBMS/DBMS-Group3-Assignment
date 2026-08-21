-- Payment queries

-- What is the total revenue collected by payment method?
-- [SUM, GROUP BY]
SELECT
    payment_method,
    SUM(amount) AS total_collected
FROM payments
WHERE payment_status = 'completed'
GROUP BY payment_method
ORDER BY total_collected DESC;

-- Which individual payments are above the average payment amount?
-- [scalar subquery]
SELECT
    payment_id,
    reservation_id,
    amount,
    payment_status
FROM payments
WHERE amount > (
    SELECT AVG(amount) FROM payments
)
ORDER BY amount DESC;

-- How many payments are pending vs completed vs refunded, and what
-- share of total revenue does each status represent?
-- [COUNT, SUM, GROUP BY]
SELECT
    payment_status,
    COUNT(*) AS payment_count,
    SUM(amount) AS total_amount
FROM payments
GROUP BY payment_status
ORDER BY total_amount DESC;
