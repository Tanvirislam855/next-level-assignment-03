-- Query 1: Booking history (all bookings, including cancelled)
SELECT
    bookings.id AS booking_id,
    users.name AS attendee_name,
    events.id AS event_id,
    events.title AS event_title,
    bookings.tickets_booked,
    bookings.total_price,
    bookings.status
FROM bookings
INNER JOIN users ON users.id = bookings.attendee_id
INNER JOIN events ON events.id = bookings.event_id
ORDER BY bookings.id;

-- Query 2: Events that never got any booking
SELECT
    events.id AS event_id,
    events.title,
    events.category
FROM events
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings
    WHERE bookings.event_id = events.id
)
ORDER BY events.id;

-- Query 3: Tech events with seats left, from cutoff time
SELECT
    events.id AS event_id,
    events.title,
    events.available_seats,
    events.price
FROM events
WHERE events.category = 'tech'
  AND events.available_seats >= 1
  AND events.date >= TIMESTAMP WITH TIME ZONE '2027-02-01 09:00:00+06'
ORDER BY events.date ASC, events.id ASC;

-- Query 4: Sales for events with more than 2 confirmed bookings
SELECT
    events.id AS event_id,
    events.title,
    COUNT(bookings.id) AS confirmed_bookings,
    SUM(bookings.tickets_booked) AS tickets_sold,
    SUM(bookings.total_price) AS revenue
FROM events
INNER JOIN bookings ON bookings.event_id = events.id
WHERE bookings.status = 'confirmed'
GROUP BY events.id, events.title
HAVING COUNT(bookings.id) > 2
ORDER BY revenue DESC, events.id ASC;
