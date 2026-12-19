/* ============================================================
   Q12: Diabetes Customers with No October Orders
   Question : Find customers with at least three delivered orders
              containing Diabetes products and no orders in October 2026.
   Tables   : customers, orders, order_items, products
   Logic    : CTE, conditional COUNT(DISTINCT), HAVING, and NOT EXISTS.
   Rules    : Count distinct delivered orders containing fulfilled
              Diabetes items (one order = one purchase); exclude
              customers with any order, regardless of status, placed
              from 1 October to 31 October 2026.
   Result   : 503 customers qualify.
   ============================================================ */

USE tata1mg_db;

WITH filter_cust AS(
	SELECT 
		c.customer_id, c.customer_name,
		COUNT( DISTINCT
			CASE
				WHEN p.category = 'Diabetes' THEN  o.order_id
			END
		) AS diabetes_count
	FROM customers c 
	JOIN orders o ON c.customer_id = o.customer_id
	JOIN order_items oi ON o.order_id = oi.order_id
	JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status = 'Delivered' AND oi.item_status = 'Fulfilled'
    AND NOT EXISTS(
		SELECT 1
		FROM orders o2
		WHERE o2.customer_id = c.customer_id
		AND o2.order_datetime >= '2026-10-01'
		AND o2.order_datetime < '2026-11-01'
    )
	GROUP BY c.customer_id, c.customer_name
	HAVING diabetes_count >= 3
)
SELECT customer_id, customer_name
FROM filter_cust;




