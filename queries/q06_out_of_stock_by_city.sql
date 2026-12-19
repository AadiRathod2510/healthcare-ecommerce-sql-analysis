/* ============================================================
   Q6: Out-of-Stock Fever & Cold Products
   Question : Identify Fever & Cold products marked Out of Stock,
              with affected orders and units lost by city.
   Tables   : cities, customers, orders, order_items, products
   Logic    : Multi-table JOIN, COUNT(DISTINCT), SUM(), and HAVING.
   Rules    : Include orders of any status placed from 1 September to
              31 October 2026; count only items marked 'Out of Stock';
              show city-product combinations affecting at least 5
              distinct orders.
   Result   : Only Delhi and Gurugram qualify (6 city-product rows).
              Worst case: Delhi, Hydrolyte ORS Powder (Orange), with
              23 affected orders and 39 units lost.
   ============================================================ */
   
USE tata1mg_db;

SELECT c.city_id, c.city_name, p.product_name,
COUNT(DISTINCT o.order_id) AS orders_affected,
SUM(oi.quantity) AS units_lost
FROM cities c 
JOIN customers s ON c.city_id = s.city_id
JOIN orders o ON s.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE oi.item_status = 'Out of Stock' AND
o.order_datetime >= '2026-09-01 00:00:00' AND o.order_datetime < '2026-11-01 00:00:00' AND
p.category = 'Fever & Cold'
GROUP BY  c.city_id, c.city_name, p.product_name
HAVING COUNT(DISTINCT o.order_id) >= 5
ORDER BY c.city_name, orders_affected DESC;
