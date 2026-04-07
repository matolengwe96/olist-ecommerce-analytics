DROP TABLE IF EXISTS staging.order_reviews;
CREATE TABLE staging.order_reviews AS
SELECT review_id,
    order_id,
    NULLIF(review_score, '')::int AS review_score,
    NULLIF(review_comment_title, '') AS review_comment_title,
    NULLIF(review_comment_message, '') AS review_comment_message,
    NULLIF(review_creation_date, '')::timestamp AS review_creation_ts,
    NULLIF(review_answer_timestamp, '')::timestamp AS review_answer_ts
FROM raw.order_reviews;