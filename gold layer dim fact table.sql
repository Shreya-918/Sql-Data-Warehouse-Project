CREATE VIEW gold.dim_customers AS -- this dimensions describes about customers 
SELECT 
        ROW_NUMBER() OVER(ORDER BY cst_id) AS customer_key,
		ci.cst_id AS customer_id ,
		ci.cst_key AS customer_number,
		ci.cst_firstname AS first_name,
		ci.cst_lastname AS last_name,
		el.cntry AS country,
		ci.cst_marital_status AS marital_status,
		CASE WHEN ci.cst_gndr!='N/A' THEN ci.cst_gndr
	    ELSE COALESCE(ec.gen,'N/A')
        END gender,
		ec.bdate AS birth_date,
		ci.cst_create_date AS create_date
	FROM silver.crm_cust_info as ci
	LEFT JOIN silver.erp_cust_az12 as ec
	ON ci.cst_key=ec.cid
	LEFT JOIN silver.erp_loc_a101 as el
	ON ci.cst_key =el.cid;

CREATE VIEW gold.dim_products AS -- this dimensions describes about products 
SELECT 
ROW_NUMBER() OVER(ORDER BY pn.prd_start_dt,pn.prd_key ) AS product_key,
		pn.prd_id AS product_id,
		pn.prd_key AS product_number,
		pn.prd_nm AS product_name,
		pn.cat_id AS category_id,
		pc.cat AS category,
		pc.subcat AS subcategory,
		pc.maintenance,
		pn.prd_cost AS cost,
		pn.prd_line AS product_line ,
		pn.prd_start_dt AS start_date 
		FROM silver.crm_prd_info as pn 
		LEFT JOIN silver.erp_px_cat_g1v2 as pc
		ON pn.cat_id=pc.id
		WHERE prd_end_dt IS NULL


CREATE VIEW gold.fact_sales AS 
SELECT                     -- in fact table needs dimension key to join the data model 
sd.sls_ord_num as order_number,
pr.product_key ,
cu.customer_key,
sd.sls_order_dt AS order_date,
sd.sls_ship_dt AS shipping_date,
sd.sls_due_dt AS due_date,
sd.sls_sales AS sales_amount,
sd.sls_quantity AS quantity,
sd.sls_price AS price
FROM silver.crm_sales_details as sd
LEFT JOIN gold.dim_products pr 
ON sd.sls_prd_key=pr.product_number
LEFT JOIN gold.dim_customers cu
ON sd.sls_cust_id=cu.customer_id 

