CREATE TABLE dim_products(
p_id VARCHAR(50) PRIMARY KEY,
p_category_name VARCHAR(50),
p_name_length SMALLINT,
p_description_length SMALLINT,
p_photos_qty SMALLINT,
p_weight_g INT,
p_length_cm INT,
p_height_cm INT,
p_width_cm INT,
p_category_name_english VARCHAR(50)
);