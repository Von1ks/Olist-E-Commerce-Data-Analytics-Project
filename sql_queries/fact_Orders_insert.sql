INSERT INTO fact_Order_items
SELECT
CAST(oi.order_id AS VARCHAR(50)),
CAST(oi.product_id AS VARCHAR(50)),
CAST(oi.seller_id AS VARCHAR(50)),
CAST(od.customer_id AS VARCHAR(50)),
CAST(oi.order_item_id AS VARCHAR(50)),
CAST(oi.price AS FLOAT),
CAST(oi.freight_value AS FLOAT),
CAST(od.order_status AS VARCHAR(50)),
order_purchase_timestamp,
order_estimated_delivery_date,
order_delivered_customer_date
FROM [dbo].[t_olist_order_items_dataset] oi
JOIN [dbo].[t_olist_orders_dataset] od
ON oi.order_id = od.order_id
WHERE oi.order_id IS NOT NULL;