-- Q5: Do customers punish long waits, or broken promises?
-- Splits delivered orders into wait-time buckets, then compares review scores
-- for late vs on-time orders inside each bucket.
-- Trap handled: only the latest review per order is used (some orders have several).
-- Caution: the "late, under 7 days" group is tiny (224 orders), so treat it as noise.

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
    CASE
        WHEN julianday(order_delivered_customer_date) - julianday(order_purchase_timestamp) < 7  THEN '1. under 7 days'
        WHEN julianday(order_delivered_customer_date) - julianday(order_purchase_timestamp) < 14 THEN '2. 7-14 days'
        WHEN julianday(order_delivered_customer_date) - julianday(order_purchase_timestamp) < 21 THEN '3. 14-21 days'
        ELSE '4. over 21 days'
    END AS wait_bucket,
    CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 'late' ELSE 'on_time' END AS delivery,
    COUNT(*) AS orders,
    ROUND(AVG(review_score), 2) AS avg_review
FROM orders
JOIN latest_review ON orders.order_id = latest_review.order_id
WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL
GROUP BY wait_bucket, delivery
ORDER BY wait_bucket, delivery;