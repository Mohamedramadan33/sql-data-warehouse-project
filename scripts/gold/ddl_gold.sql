/*
Gold layer DDL - star schema for reporting.
Dimensions carry surrogate keys; the fact references dimensions only.
Idempotent: safe to re-run, tables are dropped (fact first) and recreated.
*/
USE DataWarehouse;
GO

DROP TABLE IF EXISTS gold.fact_sales;
DROP TABLE IF EXISTS gold.dim_customers;
DROP TABLE IF EXISTS gold.dim_products;
DROP TABLE IF EXISTS gold.dim_date;
GO

CREATE TABLE gold.dim_customers (
    customer_key    INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    customer_id     INT           NOT NULL UNIQUE,
    customer_name   NVARCHAR(210) NULL,
    gender          NVARCHAR(10)  NULL,
    marital_status  NVARCHAR(10)  NULL,
    country         NVARCHAR(100) NULL,
    birthdate       DATE          NULL
);
GO

CREATE TABLE gold.dim_products (
    product_key_sk  INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    product_key     NVARCHAR(50)  NOT NULL UNIQUE,
    product_name    NVARCHAR(200) NULL,
    category        NVARCHAR(100) NULL,
    subcategory     NVARCHAR(100) NULL,
    unit_price      DECIMAL(12,2) NULL
);
GO

CREATE TABLE gold.dim_date (
    date_key        INT  NOT NULL PRIMARY KEY,  -- yyyymmdd
    [date]          DATE NOT NULL UNIQUE,
    [year]          INT  NOT NULL,
    [quarter]       INT  NOT NULL,
    [month]         INT  NOT NULL,
    month_name      NVARCHAR(20) NOT NULL,
    year_month      CHAR(7) NOT NULL,          -- yyyy-MM
    [day]           INT  NOT NULL,
    day_name        NVARCHAR(20) NOT NULL,
    is_weekend      BIT  NOT NULL
);
GO

CREATE TABLE gold.fact_sales (
    sales_key       BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    order_number    NVARCHAR(50)  NOT NULL,
    customer_key    INT NOT NULL REFERENCES gold.dim_customers (customer_key),
    product_key_sk  INT NOT NULL REFERENCES gold.dim_products (product_key_sk),
    date_key        INT NOT NULL REFERENCES gold.dim_date (date_key),
    quantity        INT NOT NULL,
    unit_price      DECIMAL(12,2) NOT NULL,
    sales_amount    DECIMAL(14,2) NOT NULL
);
GO
