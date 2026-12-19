/* ============================================================
   Q9: Pune's Slowest Express Delivery Hour
   Question : Identify the hour of the day with the highest average
              delivery time for express orders in Pune.
   Tables   : cities, customers, orders
   Logic    : Extract order hour, calculate average delivery minutes,
              group by hour, and sort in descending order.
   Rules    : Include only delivered express orders in Pune; consider
              only hours with at least 20 orders, because small samples
              (hour 1 has just 4 orders) give unreliable averages.
   Result   : Hour 21 (9 PM) is slowest, averaging 58.5 minutes.
   ============================================================ */

USE tata1mg_db;


SELECT 
    HOUR(o.order_datetime) AS order_hour,
    COUNT(*) AS orders,
    ROUND(AVG(TIMESTAMPDIFF(MINUTE, o.order_datetime, o.delivered_datetime)), 1) AS avg_delivery_min
FROM cities c
JOIN customers s ON c.city_id = s.city_id
JOIN orders o    ON o.customer_id = s.customer_id
WHERE c.city_name = 'Pune' 
  AND o.order_status = 'Delivered' 
  AND o.delivery_type = 'Express'
GROUP BY HOUR(o.order_datetime)
HAVING COUNT(*) >= 20
ORDER BY avg_delivery_min DESC
LIMIT 1;