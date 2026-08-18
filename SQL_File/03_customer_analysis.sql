USE ecommerce_analytics;

-- Customer revenue
SELECT
    customer_id,
    SUM(revenue) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders,
    AVG(revenue) AS average_order_value
FROM orders
GROUP BY customer_id
ORDER BY total_revenue DESC;

-- Repeat customers
SELECT
    COUNT(*) AS repeat_customers
FROM (
    SELECT
        customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(DISTINCT order_id) > 1
) AS customers;

-- Top customers
SELECT
    customer_id,
    SUM(revenue) AS total_revenue
FROM orders
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 20;
