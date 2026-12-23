# Requirements

## Building the data warehouse

**Objective:** consolidate CRM sales data and ERP product categories into a
SQL Server warehouse modelled for analytical reporting.

**Specifications**

- **Sources:** CRM customers/products/sales and ERP product categories, as CSV-shaped extracts.
- **Data quality:** cleanse and standardize before analysis (Silver layer rules are documented in `scripts/silver/proc_load_silver.sql`).
- **Integration:** combine both sources into one star schema (Gold layer).
- **Scope:** latest dataset only; historization (SCD) is out of scope.
- **Documentation:** data catalog and naming conventions in this folder.

## Analytics

SQL-based analytics on Gold covering customer behaviour, product
performance, and sales trends — see `scripts/analytics/analytics_queries.sql`.

## Honest scope

This is a portfolio/demo project. The bundled dataset is synthetic
(generated sample rows in `datasets/`), the pipeline is a full
truncate-and-load batch (no incremental loads, no scheduler), and it has
not been run against production data.
