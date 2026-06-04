-- Bronze reconciliation

SELECT
(
SELECT COUNT(*) FROM bronze.online_retail_raw
)
=
(
SELECT COUNT(*) FROM silver.valid_sales
)
+
(
SELECT COUNT(*) FROM silver.invalid_sales
)
AS bronze_reconciliation;
