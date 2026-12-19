/* ============================================================
   Q14: Monthly Delivered Revenue and MoM Growth
   Question : Show monthly delivered revenue from January 2025 through
              October 2026 and calculate month-over-month growth.
   Tables   : orders
   Logic    : Monthly aggregation using YEAR(), MONTH(), SUM(), and
              LAG() to retrieve the previous month's revenue.
   Rules    : Include only delivered orders within the date range;
              MoM growth = (current - previous) / previous * 100.
              LAG is safe here because every month has data.
   Result   : 22 months; October 2026 is the strongest (INR 1,897,452,
              +14.7% MoM). September 2026 is the largest dip (-6.0%).
   ============================================================ */

USE tata1mg_db;

WITH current_revenue AS(
SELECT 
	YEAR(o.order_datetime) as year,
    MONTH(o.order_datetime) as month,
    SUM(o.order_value) as revenue
FROM orders o
WHERE o.order_status = 'Delivered' AND
o.order_datetime >= '2025-01-01 00:00:00' AND o.order_datetime < '2026-11-01 00:00:00'
GROUP BY YEAR(o.order_datetime), MONTH(o.order_datetime)
),
previous_revenue AS(
	SELECT 
		year, month, revenue,
        LAG(revenue) OVER(ORDER BY year,month) as previous_revenue
	FROM current_revenue
)
SELECT
	year, month, revenue, previous_revenue,
    ROUND(((revenue - previous_revenue) / previous_revenue ) * 100.0,1) AS mom
FROM previous_revenue;
