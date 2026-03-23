INSERT INTO dim_Sellers
SELECT
CAST(seller_id AS VARCHAR(50)),
CAST(seller_zip_code_prefix AS VARCHAR(50)),
CAST(seller_city AS NVARCHAR(50)),
CAST(seller_state AS VARCHAR(50))
FROM [dbo].[t_olist_sellers_dataset]
WHERE seller_id IS NOT NULL;