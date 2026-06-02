CREATE DATABASE quick_commerce;
USE quick_commerce;
CREATE TABLE orders (
    order_id VARCHAR(50),
    platform VARCHAR(50),
    product_category VARCHAR(100),
    order_value DECIMAL(10,2),
    delivery_time_minutes INT,
    service_rating INT,
    delivery_delay VARCHAR(10),
    refund_requested VARCHAR(10),
    order_datetime DATETIME,
    year INT,
    month_name VARCHAR(20),
    month_num INT,
    day_num INT,
    weekday_name VARCHAR(20),
    hour_num INT
);
SHOW TABLES;
DROP TABLE orders;
SELECT COUNT(*) AS total_rows
FROM orders;
SELECT *
FROM orders
LIMIT 10;
SELECT `Platform`,
COUNT(*) AS total_orders
FROM orders
GROUP BY `Platform`
ORDER BY total_orders DESC;


SELECT `Platform`,
SUM(`Order Value (INR)`) AS revenue
FROM orders
GROUP BY `Platform`
ORDER BY revenue DESC;

SELECT `Platform`,
AVG(`Delivery Time (Minutes)`) AS avg_delivery_time
FROM orders
GROUP BY `Platform`
ORDER BY avg_delivery_time;

SELECT `Platform`,
AVG(`Service Rating`) AS avg_rating
FROM orders
GROUP BY `Platform`
ORDER BY avg_rating DESC;

SELECT `Product Category`,
COUNT(*) AS total_orders
FROM orders
GROUP BY `Product Category`
ORDER BY total_orders DESC;

SELECT `Product Category`,
SUM(`Order Value (INR)`) AS revenue
FROM orders
GROUP BY `Product Category`
ORDER BY revenue DESC;

SELECT `Platform`,
COUNT(*) AS total_orders,
SUM(`Delivery Delay`='Yes') AS delayed_orders,
ROUND(100 * SUM(`Delivery Delay`='Yes') / COUNT(*),2) AS delay_percent
FROM orders
GROUP BY `Platform`;

SELECT `Platform`,
ROUND(100 * SUM(`Refund Requested`='Yes') / COUNT(*),2) AS refund_percent
FROM orders
GROUP BY `Platform`;

SELECT `Hour`,
COUNT(*) AS total_orders
FROM orders
GROUP BY `Hour`
ORDER BY total_orders DESC;