WITH Geo_CTE AS (
    SELECT 
        geolocation_state,
        AVG(CAST(geolocation_lat AS FLOAT)) AS avg_lat,
        AVG(CAST(geolocation_lng AS FLOAT)) AS avg_lng
    FROM [dbo].[t_olist_geolocation_dataset]
    GROUP BY geolocation_state
)
INSERT INTO dim_Customers (
    c_id, 
    c_unique_id, 
    c_zip_code_prefix, 
    c_city, 
    c_state, 
    avg_longtitude, 
    avg_latitude
)
SELECT 
    CAST(cust.customer_id AS VARCHAR(50)),
    CAST(cust.customer_unique_id AS VARCHAR(50)),
    CAST(cust.customer_zip_code_prefix AS VARCHAR(50)),
    CAST(cust.customer_city AS NVARCHAR(50)),
    CAST(cust.customer_state AS VARCHAR(50)),
    geo.avg_lng,
    geo.avg_lat
FROM [dbo].[t_olist_customers_dataset] AS cust
LEFT JOIN Geo_CTE AS geo ON cust.customer_state = geo.geolocation_state
WHERE cust.customer_id IS NOT NULL;