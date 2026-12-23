/*
Load Gold star schema from Silver (full truncate-and-load, idempotent).
dim_date is generated for every day between the first and last sale.
*/
USE DataWarehouse;
GO

CREATE OR ALTER PROCEDURE gold.load_gold
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @start DATETIME2 = SYSDATETIME();

    TRUNCATE TABLE gold.fact_sales;
    DELETE FROM gold.dim_customers;
    DELETE FROM gold.dim_products;
    DELETE FROM gold.dim_date;
    DBCC CHECKIDENT ('gold.dim_customers', RESEED, 0);
    DBCC CHECKIDENT ('gold.dim_products', RESEED, 0);
    DBCC CHECKIDENT ('gold.fact_sales', RESEED, 0);

    INSERT INTO gold.dim_customers
        (customer_id, customer_name, gender, marital_status, country, birthdate)
    SELECT
        customer_id,
        NULLIF(TRIM(CONCAT(first_name, ' ', last_name)), ''),
        gender, marital_status, country, birthdate
    FROM silver.customers;

    INSERT INTO gold.dim_products
        (product_key, product_name, category, subcategory, unit_price)
    SELECT product_key, product_name, category, subcategory, unit_price
    FROM silver.products;

    DECLARE @min_date DATE = (SELECT MIN(order_date) FROM silver.sales);
    DECLARE @max_date DATE = (SELECT MAX(order_date) FROM silver.sales);

    IF @min_date IS NOT NULL
    BEGIN
        ;WITH dates AS (
            SELECT @min_date AS d
            UNION ALL
            SELECT DATEADD(DAY, 1, d) FROM dates WHERE d < @max_date
        )
        INSERT INTO gold.dim_date
            (date_key, [date], [year], [quarter], [month], month_name, year_month, [day], day_name, is_weekend)
        SELECT
            CAST(FORMAT(d, 'yyyyMMdd') AS INT),
            d,
            YEAR(d),
            DATEPART(QUARTER, d),
            MONTH(d),
            DATENAME(MONTH, d),
            FORMAT(d, 'yyyy-MM'),
            DAY(d),
            DATENAME(WEEKDAY, d),
            CASE WHEN DATEPART(WEEKDAY, d) IN (1, 7) THEN 1 ELSE 0 END
        FROM dates
        OPTION (MAXRECURSION 0);
    END;

    INSERT INTO gold.fact_sales
        (order_number, customer_key, product_key_sk, date_key, quantity, unit_price, sales_amount)
    SELECT
        s.order_number,
        c.customer_key,
        p.product_key_sk,
        CAST(FORMAT(s.order_date, 'yyyyMMdd') AS INT),
        s.quantity,
        s.unit_price,
        s.sales_amount
    FROM silver.sales AS s
    INNER JOIN gold.dim_customers AS c ON c.customer_id = s.customer_id
    INNER JOIN gold.dim_products AS p ON p.product_key = s.product_key;

    PRINT 'Gold load finished in '
        + CAST(DATEDIFF(MILLISECOND, @start, SYSDATETIME()) AS NVARCHAR(20)) + ' ms';
END;
GO
