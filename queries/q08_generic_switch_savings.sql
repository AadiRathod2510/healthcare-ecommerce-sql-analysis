/* ============================================================
   Q8: Generic Substitution and Customer Savings
   Question : By product category, calculate items switched to cheaper
              generics, switching percentage, and customer savings.
   Tables   : order_items, orders, products
   Logic    : Self-join products to identify original branded items,
              conditional aggregation, and savings calculation.
   Rules    : Include fulfilled items in delivered orders; a non-NULL
              substituted_from_product_id indicates a substitution.
              Savings = (original selling price - purchased unit price)
              multiplied by quantity.
   Result   : Diabetes saves customers the most (INR 258,820; 17.8% of
              items switched). Cardiac has the highest switch rate
              (18.7%).
   ============================================================ */

USE tata1mg_db;

SELECT
    bought.category,
    COUNT(*) AS total_items,
    SUM(oi.substituted_from_product_id IS NOT NULL) AS switched_items,
    ROUND(
        100 * SUM(oi.substituted_from_product_id IS NOT NULL) / COUNT(*), 2
    ) AS switched_pct,
    ROUND(
        SUM((original.selling_price - oi.unit_price) * oi.quantity),
        2
    ) AS customer_savings
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN products bought
    ON bought.product_id = oi.product_id
LEFT JOIN products original
    ON original.product_id = oi.substituted_from_product_id
WHERE oi.item_status = 'Fulfilled' AND o.order_status = 'Delivered'
GROUP BY bought.category
HAVING SUM(oi.substituted_from_product_id IS NOT NULL) > 0
ORDER BY customer_savings DESC;