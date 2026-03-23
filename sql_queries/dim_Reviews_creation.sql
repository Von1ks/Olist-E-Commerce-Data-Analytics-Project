CREATE TABLE dim_Reviews(
order_id VARCHAR(50) PRIMARY KEY,
review_id VARCHAR(50),
review_score SMALLINT,
review_comment_title NVARCHAR(50),
review_comment_message NVARCHAR(MAX),
review_creation_date DATETIME2,
review_answer_timestamp DATETIME2
)