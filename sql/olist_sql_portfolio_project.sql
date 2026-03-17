-- =========================================
-- OLIST E-COMMERCE DATA ANALYSIS
-- Author: Benny Adenugba-Omonubi
-- Tools: MySQL, Power BI
-- =========================================


-- =========================================
-- 1. DATA PREPARATION (JOINED DATASET)
-- =========================================

SELECT 
    o.order_id,
    c.customer_id,
    c.customer_city,
    c.customer_state,
    p.payment_value,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_delivered_customer_date,

    -- Delivery Days Calculation
    DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp) 
        AS delivery_days

FROM orders o
JOIN customers c 
    ON o.customer_id = c.customer_id
JOIN payments p 
    ON o.order_id = p.order_id;


-- =========================================
-- 2. CUSTOMER ANALYSIS
-- =========================================

-- Total customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- Customers by state
SELECT
    customer_state,
    COUNT(*) AS number_of_customers
FROM customers
GROUP BY customer_state
ORDER BY number_of_customers DESC;


-- =========================================
-- 3. ORDER ANALYSIS
-- =========================================

-- Total orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- Order status distribution
SELECT
    order_status,
    COUNT(*) AS number_of_orders
FROM orders
GROUP BY order_status
ORDER BY number_of_orders DESC;


-- =========================================
-- 4. REVENUE ANALYSIS
-- =========================================

-- Total revenue
SELECT
    ROUND(SUM(payment_value),2) AS total_revenue
FROM payments;

-- Average order value
SELECT
    ROUND(AVG(payment_value),2) AS avg_order_value
FROM payments;

-- Revenue by state
SELECT
    c.customer_state,
    ROUND(SUM(p.payment_value),2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC;


-- =========================================
-- 5. CUSTOMER VALUE ANALYSIS
-- =========================================

-- Top 10 highest spending customers
SELECT
    c.customer_id,
    ROUND(SUM(p.payment_value),2) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 10;


-- =========================================
-- 6. PRODUCT ANALYSIS
-- =========================================

-- Top 10 best-selling products
SELECT
    oi.product_id,
    COUNT(oi.order_id) AS total_sales
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY oi.product_id
ORDER BY total_sales DESC
LIMIT 10;


-- =========================================
-- 7. TIME-BASED ANALYSIS
-- =========================================

-- Monthly revenue trend
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
    ROUND(SUM(p.payment_value),2) AS monthly_revenue
FROM orders o
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY order_month
ORDER BY order_month;

-- Month-over-month revenue growth
SELECT
    order_month,
    monthly_revenue,
    ROUND(
        monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY order_month),
        2
    ) AS revenue_change
FROM (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS order_month,
        ROUND(SUM(p.payment_value),2) AS monthly_revenue
    FROM orders o
    JOIN payments p
        ON o.order_id = p.order_id
    GROUP BY order_month
) AS monthly_data
ORDER BY order_month;


-- =========================================
-- 8. DELIVERY & PERFORMANCE ANALYSIS
-- =========================================

-- Average delivery time
SELECT
    ROUND(AVG(DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)),2)
    AS avg_delivery_days
FROM orders
WHERE order_status = 'delivered';

-- Delivery time by state
SELECT
    c.customer_state,
    ROUND(AVG(DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp)),2)
    AS avg_delivery_days
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY avg_delivery_days;


-- =========================================
-- 9. TOP PERFORMING REGIONS
-- =========================================

-- Top 5 revenue states
SELECT
    c.customer_state,
    ROUND(SUM(p.payment_value),2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN payments p
    ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC
LIMIT 5;