-- PART 5: REQUIRED BUSINESS QUERIES

-- Q1: All rooms, confirmed booking count and total value
SELECT r.id, r.room_number, r.room_type,
       COUNT(b.id) FILTER (
           WHERE LOWER(b.status) = 'confirmed'
       ) AS confirmed_booking_count,
       COALESCE(SUM(b.totalprice) FILTER (
           WHERE LOWER(b.status) = 'confirmed'
       ), 0) AS total_booked_value
FROM rooms r
LEFT JOIN bookings b ON b.room_id = r.id
GROUP BY r.id, r.room_number, r.room_type
ORDER BY r.id;


-- Q2: Guests with more than one booking
SELECT g.id, g.firstname, g.lastname,
       COUNT(b.id) AS booking_count
FROM guests g
JOIN bookings b ON b.guest_id = g.id
GROUP BY g.id, g.firstname, g.lastname
HAVING COUNT(b.id) > 1
ORDER BY booking_count DESC;


-- Q3: Rooms available for nights March 12 and 13
SELECT r.id, r.room_number, r.room_type
FROM rooms r
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.room_id = r.id
      AND LOWER(b.status) = 'confirmed'
      AND b.checkin < DATE '2026-03-14'
      AND b.checkout > DATE '2026-03-12'
)
ORDER BY r.id;


-- Q4: Nights booked per room in March
SELECT r.id, r.room_number,
       COALESCE(SUM(
           GREATEST(
               0,
               LEAST(b.checkout, DATE '2026-04-01')
               - GREATEST(b.checkin, DATE '2026-03-01')
           )
       ) FILTER (
           WHERE LOWER(b.status) = 'confirmed'
       ), 0) AS march_nights_booked
FROM rooms r
LEFT JOIN bookings b ON b.room_id = r.id
GROUP BY r.id, r.room_number
ORDER BY r.id;


-- PART 5: DATA QUALITY AUDIT

-- Q5: Duplicate room numbers
SELECT room_number, COUNT(*) AS occurrences
FROM rooms
GROUP BY room_number
HAVING COUNT(*) > 1;


-- Q6: Missing or zero room prices
SELECT id, room_number, price_per_night
FROM rooms
WHERE price_per_night IS NULL
   OR price_per_night <= 0;


-- Q7: Invalid booking dates
SELECT id, checkin, checkout
FROM bookings
WHERE checkout <= checkin;


-- Q8: Bookings referencing nonexistent rooms
SELECT b.id, b.room_id
FROM bookings b
LEFT JOIN rooms r ON r.id = b.room_id
WHERE r.id IS NULL;


-- Q9: Bookings referencing nonexistent guests
SELECT b.id, b.guest_id
FROM bookings b
LEFT JOIN guests g ON g.id = b.guest_id
WHERE g.id IS NULL;


-- Q10: Duplicate captured payments
SELECT booking_id, amount, COUNT(*) AS payment_count
FROM payments
WHERE LOWER(status) = 'captured'
GROUP BY booking_id, amount
HAVING COUNT(*) > 1;


-- Q11: Payments referencing nonexistent bookings
SELECT p.id, p.booking_id, p.amount
FROM payments p
LEFT JOIN bookings b ON b.id = p.booking_id
WHERE b.id IS NULL;


-- Q12: Captured payments for cancelled bookings
SELECT p.id, p.booking_id, p.amount
FROM payments p
JOIN bookings b ON b.id = p.booking_id
WHERE LOWER(b.status) = 'cancelled'
  AND LOWER(p.status) = 'captured';


-- Q13: Messages referencing nonexistent guests
SELECT m.id, m.guest_id, m.subject
FROM messages m
LEFT JOIN guests g ON g.id = m.guest_id
WHERE g.id IS NULL;


-- Q14: Invalid email formats
SELECT id, email
FROM guests
WHERE email IS NULL
   OR email NOT LIKE '%_@_%._%';


-- Q15: Duplicate guest email addresses (case-insensitive)
SELECT LOWER(email) AS email, COUNT(*) AS occurrences
FROM guests
WHERE email IS NOT NULL
GROUP BY LOWER(email)
HAVING COUNT(*) > 1;


-- Q16: Bookings with overlapping confirmed stays
SELECT b1.id AS booking_1,
       b2.id AS booking_2,
       b1.room_id
FROM bookings b1
JOIN bookings b2
  ON b1.room_id = b2.room_id
 AND b1.id < b2.id
WHERE LOWER(b1.status) = 'confirmed'
  AND LOWER(b2.status) = 'confirmed'
  AND b1.checkin < b2.checkout
  AND b2.checkin < b1.checkout
  AND b1.checkout > b1.checkin
  AND b2.checkout > b2.checkin;


-- Q17: Deposit paid but no captured payment
SELECT b.id, b.depositpaid
FROM bookings b
WHERE b.depositpaid = TRUE
  AND NOT EXISTS (
      SELECT 1
      FROM payments p
      WHERE p.booking_id = b.id
        AND LOWER(p.status) = 'captured'
  );


-- Q18: Failed payments marked against deposit-paid bookings
SELECT b.id AS booking_id, p.id AS payment_id,
       p.status AS payment_status
FROM bookings b
JOIN payments p ON p.booking_id = b.id
WHERE b.depositpaid = TRUE
  AND LOWER(p.status) = 'failed';
