USE ecommerce_analytics;

-- Total revenue
SELECT
    SUM(revenue) AS total_revenue
FROM orders;

-- Total profit
SELECT
    SUM(profit) AS total_profit
FROM orders;

-- Monthly revenue
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(revenue) AS revenue,
    SUM(profit) AS profit
FROM orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

-- Revenue by category
SELECT
    category,
    SUM(revenue) AS revenue,
    SUM(profit) AS profit
FROM orders
GROUP BY category
ORDER BY revenue DESC;

-- Average Order Value
SELECT
    SUM(revenue) / COUNT(DISTINCT order_id) AS average_order_value
FROM orders;

-- Regional revenue
SELECT
    region,
    SUM(revenue) AS revenue,
    SUM(profit) AS profit
FROM orders
GROUP BY region
ORDER BY revenue DESC;
