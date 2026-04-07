DROP TABLE IF EXISTS staging.products;
CREATE TABLE staging.products AS
SELECT product_id,
    product_category_name,
    NULLIF(product_name_length, '')::int AS product_name_length,
    NULLIF(product_description_length, '')::int AS product_description_length,
    NULLIF(product_photos_qty, '')::int AS product_photos_qty,
    NULLIF(product_weight_g, '')::numeric(12, 2) AS product_weight_g,
    NULLIF(product_length_cm, '')::numeric(12, 2) AS product_length_cm,
    NULLIF(product_height_cm, '')::numeric(12, 2) AS product_height_cm,
    NULLIF(product_width_cm, '')::numeric(12, 2) AS product_width_cm
FROM raw.products;