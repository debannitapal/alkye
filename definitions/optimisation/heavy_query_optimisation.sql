-- ORIGINAL QUERY

SELECT
Country,
stock_code,
DATE_TRUNC(DATE(invoice_timestamp), MONTH) AS month,
SUM(line_revenue) AS revenue
FROM gold.fact_sales
GROUP BY 1,2,3;

-- OPTIMIZED APPROACH

-- Use pre-aggregated summary tables
-- Partition fact_sales by invoice date
-- Cluster by stock_code and country
-- Reduce full table scans
