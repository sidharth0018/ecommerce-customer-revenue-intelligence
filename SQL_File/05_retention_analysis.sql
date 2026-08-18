USE ecommerce_analytics;

-- First purchase date
SELECT
    customer_id,
    MIN(order_date) AS first_purchase_date
FROM orders
GROUP BY customer_id;

-- Customer purchase frequency
SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS purchase_count
FROM orders
GROUP BY customer_id
ORDER BY purchase_count DESC;

-- Customers with more than one purchase
SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS orders
FROM orders
GROUP BY customer_id
HAVING COUNT(DISTINCT order_id) > 1
ORDER BY orders DESC;
