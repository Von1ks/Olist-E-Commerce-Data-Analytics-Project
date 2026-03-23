INSERT INTO dim_Customers
SELECT
CAST(customer_id AS VARCHAR(50)),
CAST(customer_unique_id AS VARCHAR(50)),
CAST(customer_zip_code_prefix AS VARCHAR(50)),
CAST(customer_city AS NVARCHAR(50)),
CAST(customer_state AS VARCHAR(50))
FROM [dbo].[t_olist_customers_dataset]
WHERE customer_id IS NOT NULL;