CREATE TABLE dim_Customers(
c_id VARCHAR(50) PRIMARY KEY,
c_unique_id VARCHAR(50),
c_zip_code_prefix VARCHAR(50),
c_city NVARCHAR(50),
c_state VARCHAR(50),
avg_longtitude FLOAT,
avg_latitude FLOAT
)