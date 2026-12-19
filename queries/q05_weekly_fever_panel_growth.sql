/* ============================================================
   Q5: Weekly Fever Panel Booking Spikes
   Question : Count weekly Fever Panel bookings per city since August
              2026 and flag weeks with growth above 50%.
   Tables   : cities, customers, lab_bookings, lab_tests
   Logic    : Weekly aggregation using a CTE and a self-join to the
              week exactly 7 days earlier (week_start - 7 days).
   Rules    : Weeks start on Monday; current-week bookings must be at
              least 15 and growth must exceed 50%. The previous week
              must exist. A self-join is used instead of LAG, because
              LAG would skip empty weeks and compare the wrong week.
   Result   : 4 flagged city-weeks: Delhi (week of 14 Sep, 5 to 25),
              Jaipur (21 Sep, 3 to 17; 28 Sep, 17 to 27), and
              Lucknow (5 Oct, 15 to 24).
   ============================================================ */
   
USE tata1mg_db;

WITH weekly AS (
    SELECT ci.city_id, ci.city_name,
           DATE_SUB(DATE(lb.booking_datetime), INTERVAL WEEKDAY(lb.booking_datetime) DAY) AS week_start,
           COUNT(*) AS bookings
    FROM cities ci
    JOIN customers c      ON c.city_id = ci.city_id
    JOIN lab_bookings lb  ON lb.customer_id = c.customer_id
    JOIN lab_tests lt     ON lt.test_id = lb.test_id
    WHERE lt.test_category = 'Fever Panel'
      AND lb.booking_datetime >= '2026-08-01'
    GROUP BY ci.city_id, ci.city_name, week_start
)
SELECT 
	cur.city_id, cur.city_name, cur.week_start,
	prev.bookings AS prev_week_bookings,
	cur.bookings  AS this_week_bookings,
	ROUND(100.0 * (cur.bookings - prev.bookings) / prev.bookings, 1) AS wow_growth_pct
FROM weekly cur
JOIN weekly prev
  ON  prev.city_id = cur.city_id
  AND prev.week_start = DATE_SUB(cur.week_start, INTERVAL 7 DAY)
WHERE cur.bookings >= 15
  AND (cur.bookings - prev.bookings) * 100.0 / prev.bookings > 50
ORDER BY cur.city_name, cur.week_start;