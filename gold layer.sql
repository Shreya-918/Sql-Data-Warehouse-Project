-- GOLD LAYER DATA INJESTION
SELECT cst_id ,COUNT(*)
FROM( 
	SELECT 
		ci.cst_id,
		ci.cst_key,
		ci.cst_firstname,
		ci.cst_lastname,
		ci.cst_material_status,
		ci.cst_gndr,
		ci.cst_create_date,
		ec.bdate,
		ec.gen,
		el.cntry
	FROM silver.crm_cust_info as ci
	LEFT JOIN silver.erp_cust_az12 as ec
	ON ci.cst_key=ec.cid
	LEFT JOIN silver.erp_loc_a101 as el
	ON ci.cst_key =el.cid)t
GROUP BY cst_id
HAVING COUNT(*)>1-- CHECK IF AN DUPLICATE IS THEIR OR NOT 

--After joining table contain gender has two column so it have an data integartion

SELECT DISTINCT
ci.cst_gndr,
ec.gen,
CASE WHEN ci.cst_gndr!='N/A' THEN ci.cst_gndr
	ELSE COALESCE(ec.gen,'N/A')
END new_gen
FROM silver.crm_cust_info as ci
	LEFT JOIN silver.erp_cust_az12 as ec
	ON ci.cst_key=ec.cid
	LEFT JOIN silver.erp_loc_a101 as el
	ON ci.cst_key =el.cid
	ORDER BY 1,2;

	SELECT prd_key,COUNT(*)
	FROM
		(SELECT 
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
		WHERE prd_end_dt IS NULL)t --filter out it removes historical data
		GROUP BY prd_key
		HAVING COUNT(*)>1;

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



		


