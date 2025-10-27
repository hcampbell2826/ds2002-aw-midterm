-- ======================================================
-- DS 2002 Midterm Verification Script
-- Author: Henry Campbell
-- Purpose: Validate the AdventureWorks Data Mart build
-- ======================================================

USE adw_mart;

-- 1. Verify record counts for major tables
SELECT 'dim_product_mart' AS table_name, COUNT(*) AS row_count FROM adw_mart.dim_product_mart
UNION ALL
SELECT 'dim_date_mart', COUNT(*) FROM adw_mart.dim_date_mart
UNION ALL
SELECT 'fct_daily_sales', COUNT(*) FROM adw_mart.fct_daily_sales
UNION ALL
SELECT 'fct_daily_purchases', COUNT(*) FROM adw_mart.fct_daily_purchases
UNION ALL
SELECT 'dim_customer_conformed', COUNT(*) FROM adw_mart.dim_customer_conformed
UNION ALL
SELECT 'dim_employee_conformed', COUNT(*) FROM adw_mart.dim_employee_conformed;

-- 2. Quick data previews
SELECT * FROM adw_mart.dim_product_mart LIMIT 5;
SELECT * FROM adw_mart.fct_daily_sales LIMIT 5;
SELECT * FROM adw_mart.dim_customer_conformed LIMIT 5;
SELECT * FROM adw_mart.dim_employee_conformed LIMIT 5;

-- 3. Check for NULLs in key fields
SELECT COUNT(*) AS null_dates FROM adw_mart.dim_date_mart WHERE date_value IS NULL;
SELECT COUNT(*) AS null_products FROM adw_mart.dim_product_mart WHERE product_id IS NULL;
SELECT COUNT(*) AS null_sales_dates FROM adw_mart.fct_daily_sales WHERE date_value IS NULL;

-- 4. Validate referential consistency
SELECT COUNT(*) AS unmatched_product_ids
FROM adw_mart.fct_daily_sales s
LEFT JOIN adw_mart.dim_product_mart p ON s.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 5. Verify the summary table exists and contains data
SELECT 'sales_by_product_line' AS table_name, COUNT(*) AS row_count
FROM adw_mart.sales_by_product_line;

SELECT product_line, total_sales, total_units
FROM adw_mart.sales_by_product_line
ORDER BY total_sales DESC
LIMIT 10;

-- 6. Optional: Year-over-year trend check
SELECT YEAR(date_value) AS year, SUM(units_sold) AS total_units
FROM adw_mart.fct_daily_sales
GROUP BY YEAR(date_value)
ORDER BY year;
