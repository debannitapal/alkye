# Retail ETL Pipeline

## Architecture

Bronze -> Silver -> Gold

## Dataset

UCI Online Retail Dataset

## Bronze Layer

Stores raw ERP data.

## Silver Layer

Applies business rules.

### Rules

- InvoiceNo required
- StockCode required
- InvoiceDate required
- Quantity != 0
- UnitPrice >= 0

## Gold Layer

### Dimensions

- dim_product
- dim_customer
- dim_country

### Fact

- fact_sales

### Aggregates

- invoice_summary
- product_sales_summary
- country_sales_summary
- customer_sales_summary
- final_business_summary

## Data Quality

Implemented using:

- invalid_sales
- data_quality_report

## Optimizations

- Partitioning
- Clustering
- Summary tables

## Assumptions

- CustomerID can be null
- InvoiceNo starting with C is cancelled
- Negative quantity indicates return
