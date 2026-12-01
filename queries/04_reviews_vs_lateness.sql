-- Q4: Do late deliveries get lower review scores?
-- Trap handled: some orders have more than one review, so we keep only the latest
-- review per order (ROW_NUMBER) before joining, otherwise those orders count twice.
-- "Late" = delivered after the estimated delivery date.

WITH ranked AS (
    SELECT
        order_id,
        review_score,
        ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY review_answer_timestamp DESC) AS rn
    FROM order_reviews
),
latest_review AS (
    SELECT order_id, review_score
    FROM ranked
    WHERE rn = 1
)
SELECT
    CASE WHEN order_estimated_delivery_date < order_delivered_customer_date THEN 'late' ELSE 'on_time' END AS delivery,
    COUNT(*) AS orders,
    ROUND(AVG(review_score), 2) AS avg_review
FROM orders
JOIN latest_review ON orders.order_id = latest_review.order_id
WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL
GROUP BY delivery;