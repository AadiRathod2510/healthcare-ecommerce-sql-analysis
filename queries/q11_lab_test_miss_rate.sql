/* ============================================================
   Q11: Missed or Rescheduled Lab Collections
   Question : Identify lab tests with the highest percentage of
              missed or rescheduled collections.
   Tables   : lab_tests, lab_bookings
   Logic    : Conditional COUNT(), percentage calculation, and
              DENSE_RANK() by missed/rescheduled share.
   Rules    : Include all bookings for each test; classify collection
              statuses 'Missed' and 'Rescheduled' as unsuccessful
              collections for this analysis.
   Result   : Malaria Antigen is highest (16.27%), then Full Body
              Checkup Basic (16.04%) and PSA Total (14.08%).
   ============================================================ */

USE tata1mg_db;

SELECT 
	t.test_id, t.test_name,
    COUNT(b.booking_id) AS total_tests,
    COUNT(
		CASE 
			WHEN collection_status IN('Missed', 'Rescheduled') THEN b.booking_id
        END
    ) AS missed_rescheduled_tests,
    ROUND(COUNT(CASE WHEN collection_status IN('Missed', 'Rescheduled') THEN b.booking_id END) / COUNT(b.booking_id) * 100.0,2) AS pct,
    DENSE_RANK() OVER(
		ORDER BY COUNT(CASE WHEN collection_status IN('Missed', 'Rescheduled') THEN b.booking_id END) / COUNT(b.booking_id) * 100.0 DESC
    ) AS test_rank
FROM lab_tests t 
JOIN lab_bookings b ON t.test_id = b.test_id
GROUP BY t.test_id, t.test_name
ORDER BY test_rank;

