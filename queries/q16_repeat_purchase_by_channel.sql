/* ============================================================
   Q16: Second Delivered Order Within 60 Days
   Question : By acquisition channel, calculate the percentage of
              eligible customers who placed a second delivered order
              within 60 days of their first delivered order which 
              must appear before 1 Sep 2026.
   Tables   : customers, orders
   Logic    : CTEs, ROW_NUMBER(), conditional aggregation, and
              DATE_ADD() to compare first and second delivered orders.
   Rules    : First delivered order must be before 1 September 2026;
              only delivered orders determine order sequence.
              The second order must occur on or before day 60.
   Result   : Returns eligible customers, customers who reordered
              within 60 days, and the reorder percentage per channel.
   ============================================================ */

USE tata1mg_db;

WITH delivered_orders AS (
    SELECT
        c.customer_id,
        c.customer_name,
        c.acquisition_channel,
        o.order_id,
        o.order_datetime
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'Delivered'
),
ranked_orders AS (
    SELECT
        customer_id,
        customer_name,
        acquisition_channel,
        order_id,
        order_datetime,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_datetime, order_id
        ) AS order_rank
    FROM delivered_orders
),

customer_first_second AS (
    SELECT
        customer_id,
        customer_name,
        acquisition_channel,
        MAX(CASE WHEN order_rank = 1 THEN order_datetime END) AS first_order_date,
        MAX(CASE WHEN order_rank = 2 THEN order_datetime END) AS second_order_date
    FROM ranked_orders
    WHERE order_rank <= 2
    GROUP BY
        customer_id,
        customer_name,
        acquisition_channel
),

eligible_customers AS (
    SELECT *,
        CASE
            WHEN second_order_date IS NOT NULL AND second_order_date <= DATE_ADD(first_order_date, INTERVAL 60 DAY) THEN 1
            ELSE 0
        END AS reordered_within_60_days
    FROM customer_first_second
    WHERE first_order_date < '2026-09-01'
)

SELECT
    acquisition_channel,
    COUNT(*) AS eligible_customers,
    SUM(reordered_within_60_days) AS customers_reordered_within_60_days,
    ROUND(SUM(reordered_within_60_days) * 100.0 / COUNT(*),2) AS pct_reordered_within_60_days
FROM eligible_customers
GROUP BY acquisition_channel
ORDER BY pct_reordered_within_60_days DESC;
