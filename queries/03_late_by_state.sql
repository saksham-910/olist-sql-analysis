-- Q3: Which customer states have the most late deliveries?
-- Only delivered orders with a delivery date are counted.
-- "Late" = delivered after the estimated delivery date.
-- States with fewer than 500 delivered orders are excluded (too small to compare fairly).

SELECT
    customer_state,
    COUNT(*) AS delivered_orders,
    ROUND(AVG(julianday(order_delivered_customer_date) - julianday(order_purchase_timestamp)), 1) AS avg_actual_days,
    ROUND(100 * AVG(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END), 1) AS pct_late
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL
GROUP BY customer_state
HAVING COUNT(*) >=