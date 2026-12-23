/*
Load Bronze from staging (full truncate-and-load, idempotent).
Run load_sample_data.sql first for the demo, or fill the stg_* tables
from CSV extracts, e.g.:

    BULK INSERT bronze.stg_crm_customers
    FROM 'C:\path\to\sample_crm_customers.csv'
    WITH (FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n', TABLOCK);
*/
USE DataWarehouse;
GO

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @start DATETIME2 = SYSDATETIME();

    TRUNCATE TABLE bronze.crm_customers;
    INSERT INTO bronze.crm_customers
        (customer_id, first_name, last_name, gender, marital_status, country, birthdate, create_date)
    SELECT customer_id, first_name, last_name, gender, marital_status, country, birthdate, create_date
    FROM bronze.stg_crm_customers;

    TRUNCATE TABLE bronze.crm_products;
    INSERT INTO bronze.crm_products (product_key, product_name, unit_price)
    SELECT product_key, product_name, unit_price
    FROM bronze.stg_crm_products;

    TRUNCATE TABLE bronze.erp_product_categories;
    INSERT INTO bronze.erp_product_categories (product_key, category, subcategory)
    SELECT product_key, category, subcategory
    FROM bronze.stg_erp_product_categories;

    TRUNCATE TABLE bronze.crm_sales;
    INSERT INTO bronze.crm_sales
        (order_number, product_key, customer_id, order_date, quantity, unit_price, sales_amount)
    SELECT order_number, product_key, customer_id, order_date, quantity, unit_price, sales_amount
    FROM bronze.stg_crm_sales;

    PRINT 'Bronze load finished in '
        + CAST(DATEDIFF(MILLISECOND, @start, SYSDATETIME()) AS NVARCHAR(20)) + ' ms';
END;
GO
