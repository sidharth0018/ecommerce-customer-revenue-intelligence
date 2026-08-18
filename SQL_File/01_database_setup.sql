CREATE DATABASE ecommerce_analytics;

USE ecommerce_analytics;

CREATE TABLE orders (
    order_id VARCHAR(50),
    order_date DATE,
    customer_id VARCHAR(50),
    product_id VARCHAR(50),
    product_name VARCHAR(255),
    category VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(12,2),
    discount DECIMAL(12,2),
    product_cost DECIMAL(12,2),
    shipping_cost DECIMAL(12,2),
    revenue DECIMAL(12,2),
    profit DECIMAL(12,2),
    region VARCHAR(100),
    payment_method VARCHAR(50),
    shipping_method VARCHAR(50),
    delivery_date DATE,
    return_status BOOLEAN,
    cancellation_status BOOLEAN
);
