/*
Load Silver from Bronze (full truncate-and-load, idempotent).

Cleaning rules:
- Customers: cast ids/dates, trim names, standardize gender
  (M/Male -> Male, F/Female -> Female), marital status (S/M), and country
  (EG -> Egypt, KSA -> Saudi Arabia, UAE -> United Arab Emirates).
  Duplicate customer versions keep the latest create_date.
  Future birthdates become NULL instead of failing the load.
- Products: CRM product joined to ERP category on product_key;
  negative prices become NULL.
- Sales: cast types; exact duplicate order lines removed; rows with
  quantity <= 0, negative price, unparseable date, or a customer/product
  that does not exist in Silver are rejected; sales_amount is always
  recalculated as quantity * unit_price so missing/wrong source amounts
  cannot leak into reporting.
*/
USE DataWarehouse;
GO

CREATE OR ALTER PROCEDURE silver.load_silver
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @start DATETIME2 = SYSDATETIME();

    TRUNCATE TABLE silver.sales;
    TRUNCATE TABLE silver.products;
    TRUNCATE TABLE silver.customers;

    -- Customers ------------------------------------------------------
    INSERT INTO silver.customers
        (customer_id, first_name, last_name, gender, marital_status, country, birthdate, create_date)
    SELECT
        customer_id, first_name, last_name, gender, marital_status, country, birthdate, create_date
    FROM (
        SELECT
            TRY_CAST(customer_id AS INT) AS customer_id,
            NULLIF(TRIM(first_name), '') AS first_name,
            NULLIF(TRIM(last_name), '') AS last_name,
            CASE UPPER(TRIM(gender))
                WHEN 'M' THEN 'Male' WHEN 'MALE' THEN 'Male'
                WHEN 'F' THEN 'Female' WHEN 'FEMALE' THEN 'Female'
                ELSE 'n/a'
            END AS gender,
            CASE UPPER(TRIM(marital_status))
                WHEN 'S' THEN 'Single' WHEN 'SINGLE' THEN 'Single'
                WHEN 'M' THEN 'Married' WHEN 'MARRIED' THEN 'Married'
                ELSE 'n/a'
            END AS marital_status,
            CASE UPPER(TRIM(country))
                WHEN 'EG' THEN 'Egypt' WHEN 'EGYPT' THEN 'Egypt'
                WHEN 'KSA' THEN 'Saudi Arabia' WHEN 'SAUDI ARABIA' THEN 'Saudi Arabia'
                WHEN 'UAE' THEN 'United Arab Emirates'
                WHEN 'UNITED ARAB EMIRATES' THEN 'United Arab Emirates'
                ELSE NULLIF(TRIM(country), '')
            END AS country,
            CASE
                WHEN TRY_CAST(birthdate AS DATE) > CAST(SYSDATETIME() AS DATE) THEN NULL
                ELSE TRY_CAST(birthdate AS DATE)
            END AS birthdate,
            TRY_CAST(create_date AS DATE) AS create_date,
            ROW_NUMBER() OVER (
                PARTITION BY TRY_CAST(customer_id AS INT)
                ORDER BY TRY_CAST(create_date AS DATE) DESC
            ) AS rn
        FROM bronze.crm_customers
        WHERE TRY_CAST(customer_id AS INT) IS NOT NULL
    ) AS deduped
    WHERE rn = 1;

    -- Products -------------------------------------------------------
    INSERT INTO silver.products (product_key, product_name, category, subcategory, unit_price)
    SELECT
        p.product_key,
        NULLIF(TRIM(p.product_name), ''),
        NULLIF(TRIM(c.category), ''),
        NULLIF(TRIM(c.subcategory), ''),
        CASE WHEN TRY_CAST(p.unit_price AS DECIMAL(12,2)) < 0 THEN NULL
             ELSE TRY_CAST(p.unit_price AS DECIMAL(12,2)) END
    FROM bronze.crm_products AS p
    LEFT JOIN bronze.erp_product_categories AS c
        ON c.product_key = p.product_key
    WHERE NULLIF(TRIM(p.product_key), '') IS NOT NULL;

    -- Sales ----------------------------------------------------------
    INSERT INTO silver.sales
        (order_number, product_key, customer_id, order_date, quantity, unit_price, sales_amount)
    SELECT
        order_number, product_key, customer_id, order_date, quantity, unit_price,
        CAST(quantity * unit_price AS DECIMAL(14,2)) AS sales_amount
    FROM (
        SELECT DISTINCT
            TRIM(s.order_number) AS order_number,
            TRIM(s.product_key) AS product_key,
            TRY_CAST(s.customer_id AS INT) AS customer_id,
            TRY_CAST(s.order_date AS DATE) AS order_date,
            TRY_CAST(s.quantity AS INT) AS quantity,
            TRY_CAST(s.unit_price AS DECIMAL(12,2)) AS unit_price
        FROM bronze.crm_sales AS s
    ) AS cleaned
    WHERE order_date IS NOT NULL
      AND quantity > 0
      AND unit_price >= 0
      AND EXISTS (SELECT 1 FROM silver.customers AS c WHERE c.customer_id = cleaned.customer_id)
      AND EXISTS (SELECT 1 FROM silver.products AS p WHERE p.product_key = cleaned.product_key);

    PRINT 'Silver load finished in '
        + CAST(DATEDIFF(MILLISECOND, @start, SYSDATETIME()) AS NVARCHAR(20)) + ' ms';
END;
GO
