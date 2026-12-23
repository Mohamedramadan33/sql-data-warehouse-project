# Naming conventions

- Schemas are the Medallion layers: `bronze`, `silver`, `gold`.
- Tables: `snake_case`, plural nouns in Silver/Gold (`customers`, `fact_sales`);
  Bronze keeps the source system prefix (`crm_customers`, `erp_product_categories`).
- Staging tables are prefixed `stg_` inside the `bronze` schema.
- Load procedures: `<layer>.load_<layer>` (e.g. `silver.load_silver`).
- Surrogate keys end in `_key` (or `_key_sk` when the business key already
  ends in `_key`, as with products). Business keys keep their source names.
- Audit column: `dwh_load_date` on Bronze and Silver tables.
- Scripts: `ddl_<layer>.sql`, `proc_load_<layer>.sql`, numbered run order
  is documented in the README rather than in file names.
