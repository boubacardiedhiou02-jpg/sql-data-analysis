
-- ============================================
-- PROJECT: SALES DATA ANALYSIS
-- STEP 3: SALES ANALYSIS
-- ============================================

-- 1. Display all orders with customer and product details
SELECT
    o.order_id,
    c.first_name,
    c.last_name,
    p.product_name,
    p.category,
    p.price,
    o.quantity,
    o.order_date,
    (p.price * o.quantity) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
ORDER BY o.order_date;

-- 2. Calculate total revenue
SELECT
    SUM(p.price * o.quantity) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id;

-- 3. Calculate total quantity sold
SELECT
    SUM(quantity) AS total_quantity_sold
FROM orders;

-- 4. Revenue by product
SELECT
    p.product_name,
    SUM(p.price * o.quantity) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;

-- 5. Revenue by country
SELECT
    c.country,
    SUM(p.price * o.quantity) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.country
ORDER BY revenue DESC;
