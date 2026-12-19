/* ============================================================
   Q13: COD vs UPI/Card Cancellation Rates
   Question : Determine whether Cash on Delivery orders are cancelled
              more often than UPI or card orders.
   Tables   : orders
   Logic    : Conditional aggregation in separate CTEs and CROSS JOIN
              to compare cancellation percentages.
   Rules    : COD is evaluated separately; UPI and Card are combined.
              Cancellation rate = cancelled orders / total orders
              within each payment group.
   Result   : COD 4.62% (277 of 5,991) vs UPI/Card 4.33% (947 of
              21,880). COD is slightly higher, but the gap is small.
   ============================================================ */
   
USE tata1mg_db;

WITH cod AS (
    SELECT
        COUNT(order_id) AS cod_total,
        COUNT(
            CASE
                WHEN order_status = 'Cancelled' THEN order_id
            END
        ) AS cod_cancelled,
        ROUND(
            COUNT(
                CASE
                    WHEN order_status = 'Cancelled' THEN order_id
                END
            ) * 100.0 / COUNT(order_id),
            2
        ) AS cod_cancellation_pct
    FROM orders
    WHERE payment_mode = 'COD'
),

upi_card AS (
    SELECT
        COUNT(order_id) AS upi_card_total,
        COUNT(
            CASE
                WHEN order_status = 'Cancelled' THEN order_id
            END
        ) AS upi_card_cancelled,
        ROUND(
            COUNT(
                CASE
                    WHEN order_status = 'Cancelled' THEN order_id
                END
            ) * 100.0 / COUNT(order_id),
            2
        ) AS upi_card_cancellation_pct
    FROM orders
    WHERE payment_mode IN ('UPI', 'Card')
)

SELECT 
	c.cod_total, c.cod_cancelled, u.upi_card_total, u.upi_card_cancelled,
	c.cod_cancellation_pct, u.upi_card_cancellation_pct,
    CASE 	
		WHEN c.cod_cancellation_pct > u.upi_card_cancellation_pct THEN 'COD'
        WHEN u.upi_card_cancellation_pct > c.cod_cancellation_pct THEN 'UPI and Card'
        ELSE 'Equal'
	END AS higher_cancellation_mode
FROM cod c
CROSS JOIN upi_card u;
