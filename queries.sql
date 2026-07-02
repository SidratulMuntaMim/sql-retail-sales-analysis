-- ============================================
-- Retail Sales Analysis - SQL Queries
-- Dataset: retail_sales.csv (150 orders, Jan-Jun 2025)
-- ============================================

-- 1. Total revenue generated
SELECT ROUND(SUM(quantity * unit_price), 2) AS total_revenue
FROM retail_sales;

-- 2. Total number of orders and average order value
SELECT 
    COUNT(*) AS total_orders,
    ROUND(AVG(quantity * unit_price), 2) AS avg_order_value
FROM retail_sales;

-- 3. Top 5 best-selling products by revenue
SELECT 
    product,
    SUM(quantity) AS units_sold,
    ROUND(SUM(quantity * unit_price), 2) AS revenue
FROM retail_sales
GROUP BY product
ORDER BY revenue DESC
LIMIT 5;

-- 4. Revenue by category
SELECT 
    category,
    ROUND(SUM(quantity * unit_price), 2) AS revenue,
    ROUND(100.0 * SUM(quantity * unit_price) / (SELECT SUM(quantity * unit_price) FROM retail_sales), 1) AS pct_of_total
FROM retail_sales
GROUP BY category
ORDER BY revenue DESC;

-- 5. Revenue by region
SELECT 
    region,
    COUNT(*) AS orders,
    ROUND(SUM(quantity * unit_price), 2) AS revenue
FROM retail_sales
GROUP BY region
ORDER BY revenue DESC;

-- 6. Monthly sales trend
SELECT 
    strftime('%Y-%m', order_date) AS month,
    COUNT(*) AS orders,
    ROUND(SUM(quantity * unit_price), 2) AS revenue
FROM retail_sales
GROUP BY month
ORDER BY month;

-- 7. Top 5 customers by total spend
SELECT 
    customer_name,
    COUNT(*) AS orders,
    ROUND(SUM(quantity * unit_price), 2) AS total_spent
FROM retail_sales
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- 8. Orders with above-average order value (using a subquery)
SELECT order_id, customer_name, product, (quantity * unit_price) AS order_value
FROM retail_sales
WHERE (quantity * unit_price) > (SELECT AVG(quantity * unit_price) FROM retail_sales)
ORDER BY order_value DESC;
