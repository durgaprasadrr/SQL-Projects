
-- Sales Analytics SQL Script

CREATE DATABASE IF NOT EXISTS sales_db;
USE sales_db;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    product VARCHAR(100),
    category VARCHAR(100),
    quantity INT,
    price DECIMAL(10,2),
    sale_date DATE,
    customer_id INT
);

-- Monthly Revenue
SELECT DATE_FORMAT(sale_date, '%Y-%m') AS month,
SUM(quantity * price) AS total_revenue
FROM sales
GROUP BY month
ORDER BY month;

-- Best-selling category
SELECT category, SUM(quantity) AS total_qty
FROM sales
GROUP BY category
ORDER BY total_qty DESC;

-- Customer purchase frequency
SELECT customer_id, COUNT(*) AS orders
FROM sales
GROUP BY customer_id
ORDER BY orders DESC;
