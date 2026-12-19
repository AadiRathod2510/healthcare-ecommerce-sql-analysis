/* ============================================================
   Q3: Late Express Deliveries by City
   Question : For each express-enabled city, calculate the percentage
              of completed express deliveries taking over 60 minutes.
   Tables   : cities, customers, orders
   Logic    : CTEs, COUNT(), TIMESTAMPDIFF(), and percentage calculation.
   Rules    : Include express-enabled cities and orders with a non-NULL
              delivery timestamp; late means delivery time > 60 minutes.
              Cities with zero late deliveries would be dropped by the
              join (none in this data).
   Result   : Pune is the outlier: 28.2% of express deliveries are
              late vs 6.1%-8.1% in the other nine express cities.
   ============================================================ */

USE tata1mg_db;

WITH express_count AS(
	SELECT c.city_id, c.city_name,
    COUNT(o.order_id) AS express_orders_per_city
	FROM cities c 
	JOIN customers s ON c.city_id = s.city_id
	JOIN orders o ON s.customer_id = o.customer_id
	WHERE o.delivery_type = 'Express' AND c.has_express > 0 AND o.delivered_datetime IS NOT NULL 
	GROUP BY c.city_id, c.city_name
),
late_count AS(
	SELECT c.city_id, c.city_name,
	COUNT(o.order_id) AS late_orders_per_city
	FROM cities c 
	JOIN customers s ON c.city_id = s.city_id
	JOIN orders o ON s.customer_id = o.customer_id
	WHERE o.delivery_type = 'Express' AND c.has_express > 0 AND o.delivered_datetime IS NOT NULL AND 
	timestampdiff(MINUTE, o.order_datetime, o.delivered_datetime) > 60
	GROUP BY c.city_id, c.city_name
)
SELECT 
e.city_id, e.city_name,
ROUND((l.late_orders_per_city / e.express_orders_per_city) * 100.0, 2)AS late_delivery_percentage
FROM late_count l
LEFT JOIN express_count e ON l.city_id = e.city_id
ORDER BY late_delivery_percentage DESC;



