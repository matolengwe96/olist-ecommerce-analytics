\copy raw.orders
FROM 'C:/Users/CONDORGREEN/Downloads/olist-advanced-analytics/data/raw/olist_orders_dataset.csv' DELIMITER ',' CSV HEADER;
\copy raw.order_items
FROM 'C:/Users/CONDORGREEN/Downloads/olist-advanced-analytics/data/raw/olist_order_items_dataset.csv' DELIMITER ',' CSV HEADER;
\copy raw.order_payments
FROM 'C:/Users/CONDORGREEN/Downloads/olist-advanced-analytics/data/raw/olist_order_payments_dataset.csv' DELIMITER ',' CSV HEADER;
\copy raw.order_reviews (
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp
)
FROM 'C:/Users/CONDORGREEN/Downloads/olist-advanced-analytics/data/raw/olist_order_reviews_dataset.csv' WITH (
        FORMAT csv,
        HEADER true,
        DELIMITER ',',
        ENCODING 'LATIN1'
    );
\copy raw.customers
FROM 'C:/Users/CONDORGREEN/Downloads/olist-advanced-analytics/data/raw/olist_customers_dataset.csv' DELIMITER ',' CSV HEADER;
\copy raw.products
FROM 'C:/Users/CONDORGREEN/Downloads/olist-advanced-analytics/data/raw/olist_products_dataset.csv' DELIMITER ',' CSV HEADER;
\copy raw.sellers
FROM 'C:/Users/CONDORGREEN/Downloads/olist-advanced-analytics/data/raw/olist_sellers_dataset.csv' DELIMITER ',' CSV HEADER;
\copy raw.geolocation
FROM 'C:/Users/CONDORGREEN/Downloads/olist-advanced-analytics/data/raw/olist_geolocation_dataset.csv' DELIMITER ',' CSV HEADER;
\copy raw.category_translation
FROM 'C:/Users/CONDORGREEN/Downloads/olist-advanced-analytics/data/raw/product_category_name_translation.csv' DELIMITER ',' CSV HEADER;