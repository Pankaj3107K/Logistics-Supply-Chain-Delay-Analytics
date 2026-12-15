# Logistics & Supply Chain Delay Analytics Dashboard

An end-to-end Big Data and Business Intelligence project analyzing e-commerce shipping delays, warehouse performance, and customer support trends using **Databricks SQL** and **Microsoft Power BI**.

![Dashboard Preview](https://github.com/Pankaj3107K/Logistics-Supply-Chain-Delay-Analytics/blob/5d99cdc24b3c3bcb71ce5815dd28683c299855f1/Dashboard%20Preview.jpeg)

## Architecture & Workflow
1. **Data Ingestion & Storage (Databricks):** Ingested raw e-commerce shipping records (`Train.csv` -> `raw_ecommerce_shipping`) into Databricks Lakehouse.
2. **Medallion Transformation (`ecommerce_shipping_etl.sql`):**
   - **Silver Layer (`silver_shipping_clean`):** Standardized text fields (`warehouse`, `shipment_mode`, `importance`), handled null values, and engineered delivery status flags.
   - **Gold Layer (`gold_logistics_summary`):** Aggregated order counts, delay percentages, and support call metrics for fast BI querying.
3. **Interactive Visualization (Power BI):** Connected Power BI to Databricks tables, built custom DAX measures, and designed an interactive executive dashboard.

## Key Metrics & DAX Measures
- **Total Orders:** `10,999`
- **Delayed Orders:** `6,563` (~60% delay rate)
- **Customer Support Calls:** `44,484`
- **Shipment Breakdown:** Ship (`67.84%`), Flight (`16.16%`), Road (`16.00%`)

## Repository Files
- `ecommerce_shipping_etl.sql` — Databricks SQL queries for Silver and Gold layer transformations.
- `Logistics & Supply Chain Delay Analytics Dashboard.pbix` — Interactive Power BI dashboard file.
- `Train.csv` — Raw e-commerce logistics dataset (`10,999` records).
- `Dashboard Preview.jpeg` — Final dashboard snapshot.
