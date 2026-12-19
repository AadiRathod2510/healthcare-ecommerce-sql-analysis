/* ============================================================
   Q19: Customer Usage Across Three Services
   Question : Group customers by how many services they use (medicine
              orders, lab tests, and consultations) and calculate
              customer count and average total spend per group.
   Tables   : customers, orders, lab_bookings, consultations
   Logic    : Aggregate service revenues in separate CTEs, LEFT JOIN
              them to customers, use COALESCE(), and group by the
              sum of three service-usage indicators.
   Rules    : Count a service only for delivered medicine orders,
              collected lab bookings, or completed consultations.
              Total spend sums the three corresponding revenues;
              customers with no qualifying activity remain included.
   Result   : 2,118 customers use all three services and spend
              INR 14,656.83 on average, about 6x the INR 2,422.09 of
              single-service customers (897 customers).
   ============================================================ */
   
USE tata1mg_db;

WITH medicine AS (
    SELECT
        customer_id,
        SUM(order_value) AS medicine_revenue
    FROM orders
    WHERE order_status = 'Delivered'
    GROUP BY customer_id
),
labs AS (
    SELECT
        customer_id,
        SUM(booking_amount) AS lab_revenue
    FROM lab_bookings
    WHERE collection_status = 'Collected'
    GROUP BY customer_id
),
consults AS (
    SELECT
        customer_id,
        SUM(fee) AS consultation_revenue
    FROM consultations
    WHERE consult_status = 'Completed'
    GROUP BY customer_id
),
customer_summary AS (
    SELECT
        c.customer_id,
        CASE WHEN m.customer_id IS NOT NULL
             THEN 1 ELSE 0 END AS uses_medicine,
        CASE WHEN l.customer_id IS NOT NULL
             THEN 1 ELSE 0 END AS uses_labs,
        CASE WHEN co.customer_id IS NOT NULL
             THEN 1 ELSE 0 END AS uses_consultations,
        COALESCE(m.medicine_revenue, 0) + COALESCE(l.lab_revenue, 0) + COALESCE(co.consultation_revenue, 0) AS total_spend
    FROM customers c
    LEFT JOIN medicine m
        ON c.customer_id = m.customer_id
    LEFT JOIN labs l
        ON c.customer_id = l.customer_id
    LEFT JOIN consults co
        ON c.customer_id = co.customer_id
),
customer_groups AS (
    SELECT
        customer_id,
        uses_medicine + uses_labs + uses_consultations
            AS services_used,
        total_spend
    FROM customer_summary
)
SELECT
    services_used,
    COUNT(*) AS customer_count,
    ROUND(AVG(total_spend), 2) AS avg_total_spend
FROM customer_groups
GROUP BY services_used
ORDER BY services_used;
