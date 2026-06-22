/*
=====================================================
SALES DATA ETL PIPELINE & DATA WAREHOUSE PROJECT
=====================================================

Author  : Bagas Setiadi
Database: sales_dw
Platform: Google BigQuery

Description:
Business analytics queries used for dashboarding,
reporting, and decision-making.

=====================================================
*/


-- =====================================================
-- 1. TOTAL REVENUE
-- =====================================================

SELECT
    ROUND(SUM(revenue), 2) AS total_revenue
FROM sales_dw.fact_sales;


-- =====================================================
-- 2. TOTAL ORDERS
-- =====================================================

SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_dw.fact_sales;


-- =====================================================
-- 3. TOTAL CUSTOMERS
-- =====================================================

SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM sales_dw.fact_sales;


-- =====================================================
-- 4. TOTAL UNITS SOLD
-- =====================================================

SELECT
    SUM(quantity) AS total_units_sold
FROM sales_dw.fact_sales;


-- =====================================================
-- 5. AVERAGE ORDER VALUE
-- =====================================================

SELECT
    ROUND(
        SUM(revenue) /
        COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM sales_dw.fact_sales;


-- =====================================================
-- 6. MONTHLY REVENUE TREND
-- =====================================================

SELECT
    DATE_TRUNC(order_date, MONTH) AS month,
    SUM(revenue) AS total_revenue
FROM sales_dw.fact_sales
GROUP BY month
ORDER BY month;


-- =====================================================
-- 7. REVENUE BY CATEGORY
-- =====================================================

SELECT
    p.category,
    ROUND(
        SUM(f.revenue),
        2
    ) AS revenue
FROM sales_dw.fact_sales f
JOIN sales_dw.dim_product p
    ON f.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;


-- =====================================================
-- 8. TOP 10 PRODUCTS BY REVENUE
-- =====================================================

SELECT
    p.product_name,
    ROUND(
        SUM(f.revenue),
        2
    ) AS revenue
FROM sales_dw.fact_sales f
JOIN sales_dw.dim_product p
    ON f.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 10;


-- =====================================================
-- 9. TOP 10 PRODUCTS BY QUANTITY SOLD
-- =====================================================

SELECT
    p.product_name,
    SUM(f.quantity) AS total_units_sold
FROM sales_dw.fact_sales f
JOIN sales_dw.dim_product p
    ON f.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_units_sold DESC
LIMIT 10;


-- =====================================================
-- 10. REVENUE BY CHANNEL
-- =====================================================

SELECT
    channel,
    ROUND(
        SUM(revenue),
        2
    ) AS revenue
FROM sales_dw.fact_sales
GROUP BY channel
ORDER BY revenue DESC;


-- =====================================================
-- 11. REVENUE BY PAYMENT METHOD
-- =====================================================

SELECT
    payment_method,
    ROUND(
        SUM(revenue),
        2
    ) AS revenue
FROM sales_dw.fact_sales
GROUP BY payment_method
ORDER BY revenue DESC;


-- =====================================================
-- 12. REVENUE BY CITY
-- =====================================================

SELECT
    c.city,
    ROUND(
        SUM(f.revenue),
        2
    ) AS revenue
FROM sales_dw.fact_sales f
JOIN sales_dw.dim_customer c
    ON f.customer_id = c.customer_id
GROUP BY c.city
ORDER BY revenue DESC;


-- =====================================================
-- 13. REVENUE BY CUSTOMER SEGMENT
-- =====================================================

SELECT
    c.customer_segment,
    ROUND(
        SUM(f.revenue),
        2
    ) AS revenue
FROM sales_dw.fact_sales f
JOIN sales_dw.dim_customer c
    ON f.customer_id = c.customer_id
GROUP BY c.customer_segment
ORDER BY revenue DESC;


-- =====================================================
-- 14. REVENUE BY GENDER
-- =====================================================

SELECT
    c.gender,
    ROUND(
        SUM(f.revenue),
        2
    ) AS revenue
FROM sales_dw.fact_sales f
JOIN sales_dw.dim_customer c
    ON f.customer_id = c.customer_id
GROUP BY c.gender
ORDER BY revenue DESC;


-- =====================================================
-- 15. TOP 10 CUSTOMERS BY REVENUE
-- =====================================================

SELECT
    c.customer_name,
    ROUND(
        SUM(f.revenue),
        2
    ) AS total_revenue
FROM sales_dw.fact_sales f
JOIN sales_dw.dim_customer c
    ON f.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_revenue DESC
LIMIT 10;


-- =====================================================
-- 16. MONTHLY REVENUE BY CATEGORY
-- =====================================================

SELECT
    DATE_TRUNC(f.order_date, MONTH) AS month,
    p.category,
    ROUND(
        SUM(f.revenue),
        2
    ) AS revenue
FROM sales_dw.fact_sales f
JOIN sales_dw.dim_product p
    ON f.product_id = p.product_id
GROUP BY month, p.category
ORDER BY month, revenue DESC;


-- =====================================================
-- 17. CUSTOMER SEGMENT PERFORMANCE
-- =====================================================

SELECT
    c.customer_segment,
    COUNT(DISTINCT f.customer_id) AS total_customers,
    COUNT(DISTINCT f.order_id) AS total_orders,
    ROUND(SUM(f.revenue),2) AS revenue,
    ROUND(
        SUM(f.revenue) /
        COUNT(DISTINCT f.order_id),
        2
    ) AS avg_order_value
FROM sales_dw.fact_sales f
JOIN sales_dw.dim_customer c
    ON f.customer_id = c.customer_id
GROUP BY c.customer_segment
ORDER BY revenue DESC;


-- =====================================================
-- 18. DATA QUALITY MONITORING
-- =====================================================

SELECT
    issue,
    issue_count
FROM sales_dw.data_quality_issues
ORDER BY issue_count DESC;


-- =====================================================
-- 19. DATA WAREHOUSE SUMMARY
-- =====================================================

SELECT
    (SELECT COUNT(*) FROM sales_dw.fact_sales) AS total_transactions,
    (SELECT COUNT(*) FROM sales_dw.dim_customer) AS total_customers,
    (SELECT COUNT(*) FROM sales_dw.dim_product) AS total_products,
    (SELECT COUNT(*) FROM sales_dw.dim_date) AS total_dates;