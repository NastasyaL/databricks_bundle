USE CATALOG retail;
USE SCHEMA default;

CREATE OR REPLACE STREAMING TABLE customers
AS SELECT * 
FROM STREAM read_files('/Volumes/databricks_simulated_retail_customer_data/v02/customer_changes_daily/*.json',
format => 'json') 

