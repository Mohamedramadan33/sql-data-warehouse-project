/*
Bronze layer DDL
Raw landing tables. Every source column is NVARCHAR so ingestion never
fails on a bad type; typing and cleaning happen in Silver.
Staging tables (stg_*) mirror the CSV shape of the source files and are
filled either by load_sample_data.sql (demo) or by BULK INSERT / SSIS /
any loader pointing at real CSV extracts with the same columns.
Idempotent: safe to re-run, tables are dropped and recreated empty.
*/
USE DataWarehouse;
GO

DROP TABLE IF EXISTS bronze.crm_customers;
CREATE TABLE bronze.crm_customers (
    customer_id     NVARCHAR(50),
    first_name      NVARCHAR(100),
    last_name       NVARCHAR(100),
    gender          NVARCHAR(20),
    marital_status  NVARCHAR(20),
    country         NVARCHAR(100),
    birthdate       NVARCHAR(20),
    create_date     NVARCHAR(20),
    dwh_load_date   DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

DROP TABLE IF EXISTS bronze.crm_products;
CREATE TABLE bronze.crm_products (
    product_key     NVARCHAR(50),
    product_name    NVARCHAR(200),
    unit_price      NVARCHAR(50),
    dwh_load_date   DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

DROP TABLE IF EXISTS bronze.erp_product_categories;
CREATE TABLE bronze.erp_product_categories (
    product_key     NVARCHAR(50),
    category        NVARCHAR(100),
    subcategory     NVARCHAR(100),
    dwh_load_date   DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

DROP TABLE IF EXISTS bronze.crm_sales;
CREATE TABLE bronze.crm_sales (
    order_number    NVARCHAR(50),
    product_key     NVARCHAR(50),
    customer_id     NVARCHAR(50),
    order_date      NVARCHAR(20),
    quantity        NVARCHAR(50),
    unit_price      NVARCHAR(50),
    sales_amount    NVARCHAR(50),
    dwh_load_date   DATETIME2 NOT NULL DEFAULT SYSDATETIME()
);
GO

-- Staging tables: same shape as the source CSV files, no load timestamp.
DROP TABLE IF EXISTS bronze.stg_crm_customers;
CREATE TABLE bronze.stg_crm_customers (
    customer_id NVARCHAR(50), first_name NVARCHAR(100), last_name NVARCHAR(100),
    gender NVARCHAR(20), marital_status NVARCHAR(20), country NVARCHAR(100),
    birthdate NVARCHAR(20), create_date NVARCHAR(20)
);
GO

DROP TABLE IF EXISTS bronze.stg_crm_products;
CREATE TABLE bronze.stg_crm_products (
    product_key NVARCHAR(50), product_name NVARCHAR(200), unit_price NVARCHAR(50)
);
GO

DROP TABLE IF EXISTS bronze.stg_erp_product_categories;
CREATE TABLE bronze.stg_erp_product_categories (
    product_key NVARCHAR(50), category NVARCHAR(100), subcategory NVARCHAR(100)
);
GO

DROP TABLE IF EXISTS bronze.stg_crm_sales;
CREATE TABLE bronze.stg_crm_sales (
    order_number NVARCHAR(50), product_key NVARCHAR(50), customer_id NVARCHAR(50),
    order_date NVARCHAR(20), quantity NVARCHAR(50), unit_price NVARCHAR(50),
    sales_amount NVARCHAR(50)
);
GO
