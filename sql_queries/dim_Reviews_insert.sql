WITH CTE_Reviews AS 
(
    SELECT 
        CAST(order_id AS VARCHAR(50)) AS c_order_id,
        CAST(review_id AS VARCHAR(50)) AS c_review_id,
        CAST(review_score AS SMALLINT) AS c_review_score,
        CAST(review_comment_title AS NVARCHAR(50)) AS c_review_comment_title,
        CAST(review_comment_message AS NVARCHAR(MAX)) AS c_review_comment_message,
        CAST(review_creation_date AS DATETIME2) AS c_review_creation_date,
        CAST(review_answer_timestamp AS DATETIME2) AS c_review_answer_timestamp,
        ROW_NUMBER() OVER(PARTITION BY order_id ORDER BY review_creation_date DESC) AS row_num
    FROM [dbo].[t_olist_order_reviews_dataset]
    WHERE order_id IS NOT NULL
)
INSERT INTO dim_Reviews 
SELECT 
    c_order_id,
    c_review_id,
    c_review_score,
    c_review_comment_title,
    c_review_comment_message,
    c_review_creation_date,
    c_review_answer_timestamp
FROM CTE_Reviews
WHERE row_num = 1;