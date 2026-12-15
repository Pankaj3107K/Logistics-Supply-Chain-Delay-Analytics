E-Commerce Delivery Delay & Logistics Bottleneck Analyzer



1. RAW DATA LAYER (Uploaded CSV Table: raw_ecommerce_shipping)
SELECT * FROM workspace.default.raw_ecommerce_shipping LIMIT 10;

2. SILVER LAYER: Data Cleaning & Standardization
CREATE OR REPLACE TABLE workspace.default.silver_shipping_clean AS
SELECT 
    ID AS order_id,
    UPPER(TRIM(Warehouse_block)) AS warehouse,
    INITCAP(TRIM(Mode_of_Shipment)) AS shipment_mode,
    Customer_care_calls AS support_calls,
    Customer_rating AS rating,
    Cost_of_the_Product AS product_cost,
    Prior_purchases AS prior_purchases,
    INITCAP(TRIM(Product_importance)) AS importance,
    UPPER(TRIM(Gender)) AS gender,
    Discount_offered AS discount,
    Weight_in_gms AS weight_gms,
    CAST(`Reached.on.Time_Y.N` AS INT) AS is_delayed,
    CASE 
        WHEN `Reached.on.Time_Y.N` = 1 THEN 'Delayed' 
        ELSE 'On-Time' 
    END AS delivery_status
FROM workspace.default.raw_ecommerce_shipping
WHERE ID IS NOT NULL;

3. GOLD LAYER: Aggregated Business Summary
CREATE OR REPLACE TABLE workspace.default.gold_logistics_summary AS
SELECT 
    warehouse,
    shipment_mode,
    importance,
    COUNT(order_id) AS total_orders,
    SUM(is_delayed) AS delayed_orders,
    ROUND(AVG(is_delayed) * 100, 2) AS delay_percentage,
    SUM(support_calls) AS total_support_calls,
    ROUND(AVG(rating), 2) AS avg_rating,
    ROUND(AVG(discount), 2) AS avg_discount
FROM workspace.default.silver_shipping_clean
GROUP BY warehouse, shipment_mode, importance;

4. VERIFY GOLD TABLE OUTPUT
SELECT * FROM workspace.default.gold_logistics_summary LIMIT 10;
