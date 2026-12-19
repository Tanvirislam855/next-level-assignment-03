-- Query 1: Booking history (all bookings, including cancelled)
select
    bookings.id as booking_id,
    users.name as attendee_name,
    events.id as event_id,
    events.title as event_title,
    bookings.tickets_booked,
    bookings.total_price,
    bookings.status
from bookings
inner join users on users.id = bookings.attendee_id
inner join events on events.id = bookings.event_id
order by bookings.id;

-- Query 2: Events with no booking history
select
    events.id as event_id,
    events.title,
    events.category
from events
where not exists (
    select 1
    from bookings
    where bookings.event_id = events.id
)
order by events.id;

-- Query 3: Available tech events
select
    events.id as event_id,
    events.title,
    events.available_seats,
    events.price
from events
where events.category = 'tech'
  and events.available_seats >= 1
  and events.date >= timestamp with time zone '2027-02-01 09:00:00+06'
order by events.date asc, events.id asc;

-- Query 4: Ticket sales and revenue
select
    events.id as event_id,
    events.title,
    count(bookings.id) as confirmed_bookings,
    sum(bookings.tickets_booked) as tickets_sold,
    sum(bookings.total_price) as revenue
from events
inner join bookings on bookings.event_id = events.id
where bookings.status = 'confirmed'
group by events.id, events.title
having count(bookings.id) > 2
order by revenue desc, events.id asc;
