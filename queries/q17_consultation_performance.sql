/* ============================================================
   Q17: Consultation Completion and Revenue Analysis
   Question : Calculate total consultations, completion rates, and
              completed-consultation revenue by specialty and
              consultation mode.
   Tables   : consultations
   Logic    : Two GROUP BY queries using conditional COUNT(), SUM(),
              and percentage calculations.
   Rules    : Only consultations with consult_status = 'Completed'
              contribute to completed counts and revenue; revenue is
              the sum of fees for completed consultations.
   Result   : General Physician earns the most (INR 663,780).
              Paediatrics has the lowest completion rate (89.82%).
              By mode, Audio brings the most revenue (INR 1,233,540).
   ============================================================ */
USE tata1mg_db;
	
SELECT
	specialty, 
    COUNT(consult_id) AS total_consultations,
    COUNT(CASE WHEN consult_status = 'Completed' THEN consult_id END) as completed_consultations,
    ROUND(COUNT(CASE WHEN consult_status = 'Completed' THEN consult_id END) / COUNT(consult_id) * 100.0 ,2)AS completion_rate,
    SUM(CASE WHEN consult_status = 'Completed' THEN fee ELSE 0 END) AS revenue_from_completed_consultations
FROM consultations
GROUP BY specialty
ORDER BY revenue_from_completed_consultations DESC;


SELECT
    consult_mode,
    COUNT(consult_id) AS total_consultations,
    ROUND(COUNT(CASE WHEN consult_status = 'Completed' THEN consult_id END) * 100.0 / COUNT(consult_id),2) AS completion_rate_pct,
    SUM(CASE WHEN consult_status = 'Completed' THEN fee ELSE 0 END) AS completed_revenue
FROM consultations
GROUP BY consult_mode
ORDER BY consult_mode;
