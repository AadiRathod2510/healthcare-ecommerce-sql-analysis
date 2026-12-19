/* ============================================================
   Q10: Best Acquisition Channel by AOV
   Question : Determine which customer acquisition channel has the
              highest average order value.
   Tables   : customers, orders
   Logic    : GROUP BY acquisition_channel, AVG(order_value), and
              DENSE_RANK() to identify the highest-ranked channel.
   Rules    : Include only orders with status 'Delivered'; AOV is
              the average order_value across delivered orders.
   Result   : Corporate has the highest AOV at INR 1,212.61.
   ============================================================ */
   
USE tata1mg_db;

	SELECT * FROM(
	SELECT
		c.acquisition_channel, 
		ROUND(AVG(o.order_value),2) AS avg_order_value,
		DENSE_RANK() OVER(
			ORDER BY AVG(o.order_value) DESC
		) AS channel_rank
	FROM customers c
	JOIN orders o ON c.customer_id = o.customer_id
    WHERE o.order_status = 'Delivered'
	GROUP BY c.acquisition_channel
	) AS temp
WHERE channel_rank = 1;