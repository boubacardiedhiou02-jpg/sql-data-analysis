
-- ============================================
-- PROJECT: SALES DATA ANALYSIS
-- STEP 4: KEY PERFORMANCE INDICATORS (KPIs)
-- ============================================

-- 1. Total Revenue
SELECT
    SUM(p.price * o.quantity) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id;

-- 2. Total Orders
SELECT
    COUNT(*) AS total_orders
FROM orders;

-- 3. Total Customers
SELECT
    COUNT(*) AS total_customers
FROM customers;

-- 4. Average Order Value
SELECT
    ROUND(AVG(p.price * o.quantity), 2) AS average_order_value
FROM orders o
JOIN products p ON o.product_id = p.product_id;

-- 5. Best Selling Product
SELECT
    p.product_name,
    SUM(o.quantity) AS total_quantity_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC
LIMIT 1;

-- 6. Revenue by Month
SELECT
    TO_CHAR(o.order_date, 'YYYY-MM') AS sales_month,
    SUM(p.price * o.quantity) AS monthly_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY sales_month
ORDER BY sales_month;
