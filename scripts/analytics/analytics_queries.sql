/*
Analytics on the Gold star schema.
All numbers come from the synthetic sample data; they demonstrate the
queries, not real business results.
*/
USE DataWarehouse;
GO

-- 1) Monthly sales trend with running total
SELECT
    d.year_month,
    SUM(f.sales_amount) AS monthly_sales,
    SUM(SUM(f.sales_amount)) OVER (ORDER BY d.year_month) AS running_total
FROM gold.fact_sales AS f
JOIN gold.dim_date AS d ON d.date_key = f.date_key
GROUP BY d.year_month
ORDER BY d.year_month;
GO

-- 2) Year-over-year monthly comparison (LAG over 12 months)
WITH monthly AS (
    SELECT d.year_month, SUM(f.sales_amount) AS monthly_sales
    FROM gold.fact_sales AS f
    JOIN gold.dim_date AS d ON d.date_key = f.date_key
    GROUP BY d.year_month
)
SELECT
    year_month,
    monthly_sales,
    LAG(monthly_sales, 12) OVER (ORDER BY year_month) AS same_month_last_year,
    monthly_sales - LAG(monthly_sales, 12) OVER (ORDER BY year_month) AS yoy_change
FROM monthly
ORDER BY year_month;
GO

-- 3) Sales by product category and subcategory
SELECT
    p.category,
    p.subcategory,
    COUNT(*) AS order_lines,
    SUM(f.quantity) AS units_sold,
    SUM(f.sales_amount) AS total_sales
FROM gold.fact_sales AS f
JOIN gold.dim_products AS p ON p.product_key_sk = f.product_key_sk
GROUP BY p.category, p.subcategory
ORDER BY total_sales DESC;
GO

-- 4) Top 5 customers by total sales
SELECT TOP (5)
    c.customer_name,
    c.country,
    COUNT(DISTINCT f.order_number) AS orders,
    SUM(f.sales_amount) AS total_sales
FROM gold.fact_sales AS f
JOIN gold.dim_customers AS c ON c.customer_key = f.customer_key
GROUP BY c.customer_name, c.country
ORDER BY total_sales DESC;
GO

-- 5) Sales by customer country
SELECT
    c.country,
    COUNT(DISTINCT c.customer_key) AS customers,
    SUM(f.sales_amount) AS total_sales
FROM gold.fact_sales AS f
JOIN gold.dim_customers AS c ON c.customer_key = f.customer_key
GROUP BY c.country
ORDER BY total_sales DESC;
GO

-- 6) Best-selling products by revenue
SELECT
    p.product_name,
    p.category,
    SUM(f.quantity) AS units_sold,
    SUM(f.sales_amount) AS total_sales,
    RANK() OVER (ORDER BY SUM(f.sales_amount) DESC) AS revenue_rank
FROM gold.fact_sales AS f
JOIN gold.dim_products AS p ON p.product_key_sk = f.product_key_sk
GROUP BY p.product_name, p.category
ORDER BY revenue_rank;
GO
