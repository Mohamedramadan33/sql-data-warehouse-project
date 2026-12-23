# Data catalog

## Bronze (raw, all NVARCHAR, plus `dwh_load_date`)

| Table | Grain | Source |
|---|---|---|
| `bronze.crm_customers` | one row per customer version in the extract | CRM customers CSV |
| `bronze.crm_products` | one row per product | CRM products CSV |
| `bronze.erp_product_categories` | one row per product | ERP categories CSV |
| `bronze.crm_sales` | one row per order line | CRM sales CSV |
| `bronze.stg_*` | staging mirrors of the CSV files, filled before `bronze.load_bronze` | loader / sample script |

## Silver (cleaned and typed)

| Table | Key | Notes |
|---|---|---|
| `silver.customers` | `customer_id` PK | deduplicated to latest `create_date`; gender/marital/country standardized |
| `silver.products` | `product_key` PK | CRM product joined to ERP category |
| `silver.sales` | (`order_number`, `product_key`) PK | orphans and invalid rows rejected; `sales_amount = quantity * unit_price` always |

## Gold (star schema)

| Table | Key | Notes |
|---|---|---|
| `gold.dim_customers` | `customer_key` surrogate PK, `customer_id` unique | |
| `gold.dim_products` | `product_key_sk` surrogate PK, `product_key` unique | |
| `gold.dim_date` | `date_key` (yyyymmdd) PK | generated for the full sales date range |
| `gold.fact_sales` | `sales_key` PK | measures: `quantity`, `unit_price`, `sales_amount`; FKs to all three dimensions |
