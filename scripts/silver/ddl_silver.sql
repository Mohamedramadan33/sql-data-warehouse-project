/*
Silver layer DDL
Cleaned, typed, deduplicated tables. Business keys stay as source keys;
surrogate keys are a Gold concern.
Idempotent: safe to re-run, tables are dropped and recreated empty.
*/
USE DataWarehouse;
GO

DROP TABLE IF EXISTS silver.customers;
CREATE TABLE silver.customers (
    customer_id     INT           NOT NULL PRIMARY KEY,
    first_name      NVARCHAR(100) NULL,
    last_name       NVARCHAR(100) NULL,
    gender          NVARCHAR(10)  NULL,   -- Male / Female / n/a
    marital_status  NVARCHAR(10)  NULL,   -- Single / Married / n/a
    country         NVARCHAR(100) NULL,
    birthdate       DATE          NULL,
    create_date     DATE          NULL,
    dwh_load_date   DATETIME2     NOT NULL DEFAULT SYSDATETIME()
);
GO

DROP TABLE IF EXISTS silver.products;
CREATE TABLE silver.products (
    product_key     NVARCHAR(50)  NOT NULL PRIMARY KEY,
    product_name    NVARCHAR(200) NULL,
    category        NVARCHAR(100) NULL,
    subcategory     NVARCHAR(100) NULL,
    unit_price      DECIMAL(12,2) NULL,
    dwh_load_date   DATETIME2     NOT NULL DEFAULT SYSDATETIME()
);
GO

DROP TABLE IF EXISTS silver.sales;
CREATE TABLE silver.sales (
    order_number    NVARCHAR(50)  NOT NULL,
    product_key     NVARCHAR(50)  NOT NULL,
    customer_id     INT           NOT NULL,
    order_date      DATE          NOT NULL,
    quantity        INT           NOT NULL,
    unit_price      DECIMAL(12,2) NOT NULL,
    sales_amount    DECIMAL(14,2) NOT NULL,
    dwh_load_date   DATETIME2     NOT NULL DEFAULT SYSDATETIME(),
    CONSTRAINT PK_silver_sales PRIMARY KEY (order_number, product_key)
);
GO
