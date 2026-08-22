-- Room queries

-- What is the average nightly price per room type?
-- [AVG, GROUP BY]
SELECT
    room_type,
    ROUND(AVG(price_per_night), 2) AS avg_nightly_price
FROM rooms
GROUP BY room_type
ORDER BY avg_nightly_price DESC;

-- What are the cheapest and most expensive rooms currently in inventory?
-- [MIN, MAX]
SELECT
    MIN(price_per_night) AS cheapest_room,
    MAX(price_per_night) AS most_expensive_room
FROM rooms;

-- Which rooms are priced above the hotel's overall average nightly rate?
-- [scalar subquery]
SELECT
    room_number,
    room_type,
    price_per_night
FROM rooms
WHERE price_per_night > (
    SELECT AVG(price_per_night) FROM rooms
)
ORDER BY price_per_night DESC;

-- Which room types have an average nightly rate over $100, and how many
-- rooms of that type do we have?
-- [GROUP BY, HAVING, COUNT]
SELECT
    room_type,
    COUNT(*) AS room_count,
    ROUND(AVG(price_per_night), 2) AS avg_price
FROM rooms
GROUP BY room_type
HAVING AVG(price_per_night) > 100
ORDER BY avg_price DESC;
