CREATE TABLE fact_Order_items(
order_id VARCHAR(50),
product_id VARCHAR(50) FOREIGN KEY REFERENCES dim_Products(p_id),
seller_id VARCHAR(50) FOREIGN KEY REFERENCES dim_Sellers(s_id),
customer_id VARCHAR(50) FOREIGN KEY REFERENCES dim_Customers(c_id),
order_item_id VARCHAR(50), 
price FLOAT,
freight_value FLOAT,
order_status VARCHAR(50),
order_purchase_date DATETIME2,
order_estimated_delivery_date DATETIME2,
order_delivered_customer_date DATETIME2
)