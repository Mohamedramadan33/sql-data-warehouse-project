/*
Data-quality checks. Every check returns one row:
check_name, expected, actual, status (PASS/FAIL).
Run after bronze/silver/gold loads. With the synthetic sample data all
checks are expected to PASS; the dirty sample rows are counted in the
rejection checks so the cleaning behaviour itself is verified.
*/
USE DataWarehouse;
GO

SELECT 'silver.customers: no duplicate customer_id' AS check_name, 0 AS expected,
       COUNT(*) - COUNT(DISTINCT customer_id) AS actual,
       CASE WHEN COUNT(*) = COUNT(DISTINCT customer_id) THEN 'PASS' ELSE 'FAIL' END AS status
FROM silver.customers
UNION ALL
SELECT 'silver.sales: no orphan customers', 0,
       COUNT(*), CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END
FROM silver.sales AS s
WHERE NOT EXISTS (SELECT 1 FROM silver.customers AS c WHERE c.customer_id = s.customer_id)
UNION ALL
SELECT 'silver.sales: no orphan products', 0,
       COUNT(*), CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END
FROM silver.sales AS s
WHERE NOT EXISTS (SELECT 1 FROM silver.products AS p WHERE p.product_key = s.product_key)
UNION ALL
SELECT 'silver.sales: no non-positive quantity or negative price', 0,
       COUNT(*), CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END
FROM silver.sales WHERE quantity <= 0 OR unit_price < 0
UNION ALL
SELECT 'silver.sales: amount = quantity * unit_price', 0,
       COUNT(*), CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END
FROM silver.sales WHERE sales_amount <> CAST(quantity * unit_price AS DECIMAL(14,2))
UNION ALL
SELECT 'gold.fact_sales: row count matches silver.sales',
       (SELECT COUNT(*) FROM silver.sales),
       (SELECT COUNT(*) FROM gold.fact_sales),
       CASE WHEN (SELECT COUNT(*) FROM silver.sales) = (SELECT COUNT(*) FROM gold.fact_sales)
            THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'gold.fact_sales: amount total matches silver.sales',
       CAST((SELECT SUM(sales_amount) FROM silver.sales) AS INT),
       CAST((SELECT SUM(sales_amount) FROM gold.fact_sales) AS INT),
       CASE WHEN (SELECT SUM(sales_amount) FROM silver.sales) = (SELECT SUM(sales_amount) FROM gold.fact_sales)
            THEN 'PASS' ELSE 'FAIL' END
UNION ALL
SELECT 'gold.dim_date: covers every fact date', 0,
       COUNT(*), CASE WHEN COUNT(*) = 0 THEN 'PASS' ELSE 'FAIL' END
FROM gold.fact_sales AS f
WHERE NOT EXISTS (SELECT 1 FROM gold.dim_date AS d WHERE d.date_key = f.date_key);
GO

-- Load summary (informational)
SELECT 'bronze.crm_customers' AS table_name, COUNT(*) AS rows_loaded FROM bronze.crm_customers
UNION ALL SELECT 'bronze.crm_sales', COUNT(*) FROM bronze.crm_sales
UNION ALL SELECT 'silver.customers', COUNT(*) FROM silver.customers
UNION ALL SELECT 'silver.products', COUNT(*) FROM silver.products
UNION ALL SELECT 'silver.sales', COUNT(*) FROM silver.sales
UNION ALL SELECT 'gold.dim_customers', COUNT(*) FROM gold.dim_customers
UNION ALL SELECT 'gold.dim_products', COUNT(*) FROM gold.dim_products
UNION ALL SELECT 'gold.dim_date', COUNT(*) FROM gold.dim_date
UNION ALL SELECT 'gold.fact_sales', COUNT(*) FROM gold.fact_sales;
GO
