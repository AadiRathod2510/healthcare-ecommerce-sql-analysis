/* ============================================================
   Q18: Customer Spend Groups and Revenue Contribution
   Question : Divide customers with delivered orders into five groups
              by lifetime delivered spend and calculate each group's
              percentage contribution to revenue.
   Tables   : orders
   Logic    : Aggregate lifetime spend per customer, assign NTILE(5)
              groups ordered by spend descending, and aggregate revenue.
   Rules    : Include only customers with at least one delivered order;
              groups contain approximately equal numbers of customers.
              Revenue share uses total delivered spend across all groups.
   Result   : The top 20% of customers bring 54.13% of revenue; the
              bottom 20% bring only 1.95%.
   ============================================================ */
   
USE tata1mg_db;

WITH customer_spend AS (
    SELECT
        o.customer_id,
        SUM(o.order_value) AS lifetime_spend
    FROM orders o
    WHERE o.order_status = 'Delivered'
    GROUP BY o.customer_id
),
customer_groups AS (
    SELECT
        customer_id,
        lifetime_spend,
        NTILE(5) OVER (
            ORDER BY lifetime_spend DESC
        ) AS spend_group
    FROM customer_spend
),
group_revenue AS (
    SELECT
        spend_group,
        SUM(lifetime_spend) AS group_revenue
    FROM customer_groups
    GROUP BY spend_group
)
SELECT
    spend_group,
    group_revenue,
    ROUND(group_revenue * 100.0 / SUM(group_revenue) OVER (),2) AS revenue_pct
FROM group_revenue
ORDER BY spend_group;