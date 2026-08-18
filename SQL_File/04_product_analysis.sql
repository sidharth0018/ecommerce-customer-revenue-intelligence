USE ecommerce_analytics;

-- Top products by revenue
SELECT
    product_id,
    product_name,
    SUM(quantity) AS units_sold,
    SUM(revenue) AS revenue,
    SUM(profit) AS profit
FROM orders
GROUP BY product_id, product_name
ORDER BY revenue DESC
LIMIT 20;

-- Most profitable products
SELECT
    product_id,
    product_name,
    SUM(profit) AS total_profit
FROM orders
GROUP BY product_id, product_name
ORDER BY total_profit DESC
LIMIT 20;

-- Category profitability
SELECT
    category,
    SUM(revenue) AS revenue,
    SUM(profit) AS profit,
    SUM(profit) / NULLIF(SUM(revenue), 0) * 100 AS profit_margin
FROM orders
GROUP BY category
ORDER BY profit_margin DESC;
