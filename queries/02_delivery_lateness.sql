-- Q2: How long do deliveries take, and how often are they late?
-- Compares actual delivery time with the delivery time Olist promised.
-- "Late" = delivered after the estimated delivery date.
-- Note: 8 orders are marked 'delivered' but have no delivery date, so they are excluded.

SELECT
    ROUND(AVG(julianday(order_delivered_customer_date) - julianday(order_purchase_timestamp)), 1) AS avg_actual_days,
    ROUND(AVG(julianday(order_estimated_delivery_date) - julianday(order_purchase_timestamp)), 1) AS avg_estimated_days,
    ROUND(100 * AVG(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END), 1) AS pct_late
FROM orders
WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL;