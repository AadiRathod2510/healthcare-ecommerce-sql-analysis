/* ============================================================
   Q15: Regional Monthly and Cumulative Revenue
   Question : Show monthly delivered revenue and cumulative
              revenue over time for each region.
   Tables   : cities, customers, orders
   Logic    : Aggregate revenue by region, year, and month; use
              SUM() OVER() with PARTITION BY and ORDER BY.
   Rules    : Include only delivered orders; cumulative revenue resets
              for each region and increases chronologically by month.
              No explicit date filter is applied.
   Result   : North is the largest region (INR 677K in Oct 2026).
              The final cumulative values of all five regions add up
              to INR 32.61 million of total delivered revenue.
   ============================================================ */

USE tata1mg_db;

WITH current_revenue AS(
SELECT
	region,
    YEAR(o.order_datetime) as year,
    MONTH(o.order_datetime) as month,
    SUM(o.order_value) as revenue
    FROM cities s 
    JOIN customers c ON s.city_id = c.city_id
    JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status = 'Delivered'
    GROUP BY region, YEAR(o.order_datetime), MONTH(o.order_datetime) 
),
running_revenue AS(
	SELECT region, year, month, revenue,
    SUM(revenue) OVER(
    PARTITION BY region
		ORDER BY year,month
    ) as cumulative_revenue
    FROM current_revenue
)
SELECT * FROM running_revenue ORDER BY region, year, month;