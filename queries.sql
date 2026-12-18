-- Query 1: Booking history (all bookings, including cancelled)
SELECT
    b.id AS booking_id,
    u.name AS attendee_name,
    e.id AS event_id,
    e.title AS event_title,
    b.tickets_booked,
    b.total_price,
    b.status
FROM bookings b
INNER JOIN users u ON u.id = b.attendee_id
INNER JOIN events e ON e.id = b.event_id
ORDER BY b.id;

-- Query 2: Events that never got any booking
SELECT
    e.id AS event_id,
    e.title,
    e.category
FROM events e
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.event_id = e.id
)
ORDER BY e.id;

-- Query 3: Tech events with seats left, from cutoff time
SELECT
    e.id AS event_id,
    e.title,
    e.available_seats,
    e.price
FROM events e
WHERE e.category = 'tech'
  AND e.available_seats >= 1
  AND e.date >= TIMESTAMP WITH TIME ZONE '2027-02-01 09:00:00+06'
ORDER BY e.date ASC, e.id ASC;

-- Query 4: Sales for events with more than 2 confirmed bookings
SELECT
    e.id AS event_id,
    e.title,
    COUNT(b.id) AS confirmed_bookings,
    SUM(b.tickets_booked) AS tickets_sold,
    SUM(b.total_price) AS revenue
FROM events e
INNER JOIN bookings b ON b.event_id = e.id
WHERE b.status = 'confirmed'
GROUP BY e.id, e.title
HAVING COUNT(b.id) > 2
ORDER BY revenue DESC, e.id ASC;
