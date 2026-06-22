/*
Project:
Sales Data ETL Pipeline & Data Warehouse

Technology:
- Python
- Google BigQuery
- SQL
- Looker Studio

Author:
Bagas Setiadi

Description:
This script creates the Star Schema data warehouse,
analytics views, and data quality monitoring tables
used for business intelligence reporting.
*/
-- =====================================================
-- SALES DATA WAREHOUSE PROJECT
-- STAR SCHEMA CREATION
-- =====================================================

-- =====================================================
-- DIMENSION CUSTOMER
-- =====================================================

CREATE OR REPLACE TABLE sales_dw.dim_customer AS

SELECT
    customer_id,
    customer_name,
    gender,
    age,
    city,
    customer_segment

FROM sales_dw.customers;


-- =====================================================
-- DIMENSION PRODUCT
-- =====================================================

CREATE OR REPLACE TABLE sales_dw.dim_product AS

SELECT
    product_id,
    product_name,
    category,
    brand,
    price,
    cost

FROM sales_dw.products;


-- =====================================================
-- DIMENSION DATE
-- =====================================================

CREATE OR REPLACE TABLE sales_dw.dim_date AS

SELECT DISTINCT

    order_date,

    EXTRACT(YEAR FROM order_date) AS year,

    EXTRACT(MONTH FROM order_date) AS month,

    FORMAT_DATE(
        '%B',
        order_date
    ) AS month_name,

    EXTRACT(
        QUARTER
        FROM order_date
    ) AS quarter

FROM sales_dw.sales;


-- =====================================================
-- FACT SALES
-- =====================================================

CREATE OR REPLACE TABLE sales_dw.fact_sales AS

SELECT

    order_id,

    customer_id,

    product_id,

    order_date,

    quantity,

    unit_price,

    revenue,

    payment_method,

    channel

FROM sales_dw.sales;


-- =====================================================
-- ANALYTICS VIEW
-- =====================================================

CREATE OR REPLACE VIEW sales_dw.vw_sales_summary AS

SELECT

    f.order_id,

    f.customer_id,

    f.product_id,

    f.order_date,

    c.customer_name,

    c.gender,

    c.city,

    c.customer_segment,

    p.product_name,

    p.category,

    p.brand,

    f.quantity,

    f.unit_price,

    f.revenue,

    f.payment_method,

    f.channel

FROM sales_dw.fact_sales f

JOIN sales_dw.dim_customer c
    ON f.customer_id = c.customer_id

JOIN sales_dw.dim_product p
    ON f.product_id = p.product_id;


-- =====================================================
-- MONTHLY REVENUE VIEW
-- =====================================================

CREATE OR REPLACE VIEW sales_dw.vw_monthly_revenue AS

SELECT

    DATE_TRUNC(order_date, MONTH) AS month,

    SUM(revenue) AS total_revenue

FROM sales_dw.fact_sales

GROUP BY month

ORDER BY month;


-- =====================================================
-- DATA QUALITY ISSUES TABLE
-- =====================================================

CREATE OR REPLACE TABLE sales_dw.data_quality_issues AS

SELECT
    'Missing Values' AS issue,
    2000 AS issue_count

UNION ALL

SELECT
    'Duplicates',
    1000

UNION ALL

SELECT
    'Invalid IDs',
    1000

UNION ALL

SELECT
    'Outliers',
    255

UNION ALL

SELECT
    'Negative Quantity',
    153;