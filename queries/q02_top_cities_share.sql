/* ============================================================
   Q2: Top 10 Cities by Orders
   Question : Identify the top 10 cities by order count and calculate
              each city's percentage share of all orders.
   Tables   : cities, customers, orders
   Logic    : CTEs, GROUP BY, CROSS JOIN, and DENSE_RANK().
   Rules    : Count all orders linked to customers and cities;
              city share uses total orders across the entire table.
   Result   : Delhi leads with 5,022 orders (16.74%), then Bengaluru
              (15.00%) and Mumbai (13.10%); the top 3 cities bring
              about 45% of all orders.
   ============================================================ */
   
USE tata1mg_db;

WITH count_city_orders AS(
	SELECT s.city_id, s.city_name,
	COUNT(o.order_id) as order_per_city
	FROM cities s
	JOIN customers c ON s.city_id = c.city_id
	JOIN orders o ON c.customer_id = o.customer_id
	GROUP BY s.city_id, s.city_name
),
total_orders AS(
	SELECT COUNT(order_id) as total
    FROM orders
)
SELECT 
city_id, city_name, order_per_city, ROUND((order_per_city / total) * 100.0,2) AS percentage, city_rank
FROM
(
	SELECT cco.*,t.total ,
	DENSE_RANK() OVER(
		ORDER BY order_per_city DESC
	) AS city_rank
	FROM count_city_orders cco CROSS JOIN total_orders t
) AS temp
WHERE city_rank <= 10
ORDER BY city_rank;
