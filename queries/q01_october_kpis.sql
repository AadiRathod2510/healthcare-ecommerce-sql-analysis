/* ============================================================
   Q1: October 2026 Order Performance
   Question : Find total orders, delivered orders, delivered revenue,
              and average order value (AOV) for October 2026.
   Tables   : orders
   Logic    : Conditional aggregation using COUNT, SUM, and AVG.
   Rules    : Total orders include all statuses; revenue and AOV
              include only orders with status 'Delivered'.
   Result   : 1,800 orders, 1,658 delivered; delivered revenue
              INR 1,897,452.05; AOV INR 1,144.42.
   ============================================================ */

USE tata1mg_db;
SELECT 
COUNT(order_id) AS oct_total_orders,
COUNT(CASE WHEN order_status = 'Delivered' THEN order_id END) AS oct_delivered_orders,
SUM(CASE WHEN order_status = 'Delivered' THEN order_value END)  AS revenue,
ROUND(AVG(CASE WHEN order_status = 'Delivered' THEN order_value END),2) AS AOV
FROM orders 
WHERE order_datetime >= '2026-10-01' AND order_datetime < '2026-11-01' ;
