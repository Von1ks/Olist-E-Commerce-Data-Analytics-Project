INSERT INTO dim_products
SELECT
CAST(p.product_id AS VARCHAR(50)),
CAST(p.product_category_name AS VARCHAR(50)),
CAST(p.product_name_lenght AS SMALLINT),
CAST(p.product_description_lenght AS SMALLINT),
CAST(p.product_photos_qty AS SMALLINT),
CAST(p.product_weight_g AS INT),
CAST(p.product_length_cm AS INT),
CAST(p.product_height_cm AS INT),
CAST(p.product_width_cm AS INT),
CAST(t.column2 AS VARCHAR(50))
FROM t_olist_products_dataset p
LEFT JOIN t_product_category_name_translation t
ON p.product_category_name = t.column1
WHERE p.product_id IS NOT NULL;