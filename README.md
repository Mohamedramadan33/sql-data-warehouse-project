# SQL Data Warehouse — Medallion Architecture in SQL Server

A runnable data warehouse portfolio project: CRM sales data and ERP product
categories go through Bronze → Silver → Gold layers in T-SQL, ending in a
star schema with analytics queries and data-quality checks.

> **Honest scope:** the bundled dataset is **synthetic demo data**
> (generated sample rows, clearly labelled in `datasets/` and in the load
> script). It exists so the whole pipeline runs end to end on any SQL
> Server instance. This is a portfolio project, not a production system:
> loads are full truncate-and-load batches, there is no scheduler or
> incremental loading, and no real business results are claimed.

## Architecture

```mermaid
flowchart LR
    subgraph Sources
        CRM[CRM CSV extracts<br/>customers / products / sales]
        ERP[ERP CSV extract<br/>product categories]
    end
    subgraph Bronze
        STG[bronze.stg_* staging]
        BR[bronze.crm_* / erp_*<br/>raw, all NVARCHAR]
    end
    subgraph Silver
        SI[silver.customers / products / sales<br/>typed, standardized, deduplicated]
    end
    subgraph Gold
        DIM[dim_customers / dim_products / dim_date]
        FACT[fact_sales]
    end
    CRM --> STG
    ERP --> STG
    STG -->|bronze.load_bronze| BR
    BR -->|silver.load_silver| SI
    SI -->|gold.load_gold| DIM
    SI -->|gold.load_gold| FACT
    FACT --> AN[Analytics queries]
    SI --> QC[Quality checks]
    FACT --> QC
```

- **Bronze** — raw landing. Every source column is `NVARCHAR` so ingestion
  never fails on a bad type. Staging tables mirror the CSV shape.
- **Silver** — cleaned and typed. Standardizes gender/marital status/country,
  deduplicates customers to their latest version, joins ERP categories onto
  products, rejects orphan/invalid sales rows, and always recalculates
  `sales_amount = quantity * unit_price`.
- **Gold** — star schema for reporting: `fact_sales` with surrogate-key
  dimensions `dim_customers`, `dim_products`, and a generated `dim_date`.

## Sample data

`datasets/` contains the synthetic sample as CSVs (13 customer rows
including 1 duplicate version, 10 products, 10 category rows, 64 sales
rows). The sales sample intentionally includes dirty rows so the Silver
rules are visible: 1 duplicate order line, 1 orphan customer, 1 orphan
product, 1 negative quantity, 1 missing amount, and 1 wrong amount.
After cleaning, Silver/Gold hold 12 customers, 10 products, and 60 sales
lines. `scripts/bronze/load_sample_data.sql` loads the same rows into
staging without needing file paths.

## How to run

Requirements: SQL Server (Express is enough) and SSMS or `sqlcmd`.
Run the scripts in this order:

| # | Script | What it does |
|---|---|---|
| 1 | `scripts/init_database.sql` | Drops and recreates the `DataWarehouse` database and the three schemas. **Warning: destructive** — it deletes the existing `DataWarehouse` database if present. |
| 2 | `scripts/bronze/ddl_bronze.sql` | Bronze + staging tables |
| 3 | `scripts/silver/ddl_silver.sql` | Silver tables |
| 4 | `scripts/gold/ddl_gold.sql` | Gold star schema |
| 5 | `scripts/bronze/load_sample_data.sql` | Synthetic sample into staging (or `BULK INSERT` your own CSVs with the same columns — example in `proc_load_bronze.sql`) |
| 6 | `scripts/bronze/proc_load_bronze.sql` then `EXEC bronze.load_bronze;` | Staging → Bronze |
| 7 | `scripts/silver/proc_load_silver.sql` then `EXEC silver.load_silver;` | Bronze → Silver cleaning |
| 8 | `scripts/gold/proc_load_gold.sql` then `EXEC gold.load_gold;` | Silver → Gold star schema |
| 9 | `tests/quality_checks.sql` | Pass/fail data-quality checks + row-count summary |
| 10 | `scripts/analytics/analytics_queries.sql` | Monthly trend + running total, YoY, category/customer/country/product analytics |

Every DDL and load script is idempotent (drop-if-exists / create-or-alter /
truncate-and-load), so the sequence from step 2 onward can be re-run safely.
Step 1 is the only destructive one.

## Data model

See `docs/data_catalog.md` for every table and key, `docs/requirements.md`
for scope, and `docs/naming-conventions.md` for naming rules.

## Repository structure

```
datasets/    Synthetic sample CSVs
docs/        requirements.md, data_catalog.md, naming-conventions.md
scripts/
  init_database.sql
  bronze/    ddl_bronze.sql, load_sample_data.sql, proc_load_bronze.sql
  silver/    ddl_silver.sql, proc_load_silver.sql
  gold/      ddl_gold.sql, proc_load_gold.sql
  analytics/ analytics_queries.sql
tests/       quality_checks.sql
```

## Tools

SQL Server, T-SQL, SSMS/`sqlcmd`, Git.

## License

MIT — see `LICENSE`.

## About me

Mohamed Ramadan — Senior Data Analyst and BI/data instructor
(Power BI, SQL, Python, Excel).
[LinkedIn](https://www.linkedin.com/in/mo-ramadan99/) ·
[GitHub](https://github.com/Mohamedramadan33)
