/*
===============================================================================================
DDL Script: Create Gold Views
===============================================================================================
Script Purpose:
  This script creates views for the gold layer in the data warehouse.
  The gold layer represents the final dimension and fact tables (Star Schema)
   Each view performs transformations and combine data from the silver layer
  to produce clean enriched and business ready dataset.
usage:
- These views and be queried directly from analytics and reporting.
==============================================================================================
*/

--====================================================
-- Create dimension gold.dm_customers
--===================================================
IF OBJECT_ID('gold.dim_customers', 'v') IS NOT NULL 
DROP VIEW gold.dim_customers;

GO

CREATE VIEW gold.dim_customers AS
SELECT 
	ROW_NUMBER() OVER(ORDER BY cst_id) AS customer_key, 
	ci.cst_id AS customer_id,
	ci.cst_key AS customer_name,
	ci.cst_firstname AS firstname,
	ci.cst_lastname AS lastname,
	ci.cst_marital_status AS marital_status,
	ce.cntry AS country,
	CASE WHEN ci.cst_gndr != 'n/a'
		THEN ci.cst_gndr -- crm is master for dender
		ELSE COALESCE(ca.gen, 'n/a')
	END AS gender,
	ca.bdate AS birthdate,
	ci.cst_create_date AS create_date
FROM silver.crm_cust_info ci
LEFT JOIN silver.erp_cust_az12 ca
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 ce
ON ci.cst_key = ce.cid;

--====================================================
-- Create dimension gold.dm_products
--===================================================
IF OBJECT_ID('gold.dim_products', 'v') IS NOT NULL 
DROP VIEW gold.dim_products;

GO

CREATE VIEW gold.dim_products AS
SELECT
	ROW_NUMBER() OVER(ORDER BY pr.prd_key,pr.prd_start_dt ) AS product_key, 
	pr.prd_id AS product_id,
	pr.prd_key AS product_number,
	pr.prd_nm AS product_name,
	pr.cat_id AS category_id,
	pd.cat AS category,
	pd.subcat AS subcategory,
	pd.maintenance,
	pr.prd_cost AS product_cost,
	pr.prd_line AS product_line,
	pr.prd_start_dt AS product_start_date
FROM silver.crm_prd_info pr
LEFT JOIN silver.erp_px_cat_g1v2 pd
ON pr.cat_id = pd.id
WHERE prd_end_dt IS NULL; -- Filter out historical data


--====================================================
-- Create fact gold.fact_sales
--===================================================
IF OBJECT_ID('gold.fact_sales', 'v') IS NOT NULL 
DROP VIEW gold.fact_sales;

GO

CREATE VIEW gold.fact_sales AS
SELECT 
	sa.sls_ord_num AS order_number,
	pd.product_key,
	cu.customer_key,
	sa.sls_order_dt AS order_date,
	sa.sls_ship_dt AS shipping_date,
	sa.sls_due_dt AS due_date,
	sa.sls_sales AS sales_amount,
	sls_quantity AS quantity,
	sa.sls_price AS price
FROM silver.crm_sales_details sa
LEFT JOIN gold.dim_customers cu
ON sls_cust_id = customer_id
LEFT JOIN gold.dim_products pd
ON sa.sls_prd_key = pd.product_number;
