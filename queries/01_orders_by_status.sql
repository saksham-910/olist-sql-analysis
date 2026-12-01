-- Q1: How many orders are in each status?
-- Why: shows how many orders were delivered, since lateness only applies to those.


SELECT
    order_status,
    COUNT(*) AS orders
FROM orders
GROUP BY order_status
ORDER BY COUNT(*) DESC;