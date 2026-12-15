# Logistics & Supply Chain Delay Analytics Dashboard

An end-to-end Big Data and Business Intelligence project analyzing e-commerce shipping delays, warehouse performance, and customer support trends using **Databricks SQL** and **Microsoft Power BI**.

![Dashboard Preview](dashboard_preview.png)

## Architecture & Workflow
1. **Data Ingestion & Storage (Databricks):** Ingested raw e-commerce shipping records (`raw_ecommerce_shipping`) into Databricks Lakehouse.
2. **Medallion Transformation (`ecommerce_shipping_etl.sql`):**
   - **Silver Layer (`silver_shipping_clean`):** Standardized text fields (`warehouse`, `shipment_mode`, `importance`), handled null values, and engineered delivery status flags.
   - **Gold Layer (`gold_logistics_summary`):** Aggregated order counts, delay percentages, and support call metrics for fast BI querying.
3. **Interactive Visualization (Power BI):** Connected Power BI to Databricks tables, built custom DAX measures, and styled the report using a custom JSON theme (`logistics_theme.json`).

## Key Metrics & DAX Measures
- **Total Orders:** `10,999`
- **Delayed Orders:** `6,563` (~60% delay rate)
- **Customer Support Calls:** `44,484`
- **Shipment Breakdown:** Ship (`67.84%`), Flight (`16.16%`), Road (`16.00%`)

## Repository Files
- `ecommerce_shipping_etl.sql` — Databricks SQL queries for Silver and Gold layer transformations.
- `Logistics_Delay_Dashboard.pbix` — Interactive Power BI dashboard file.
- `logistics_theme.json` — Custom UI color and typography theme for Power BI.
- `dashboard_preview.png` — Final dashboard snapshot.
