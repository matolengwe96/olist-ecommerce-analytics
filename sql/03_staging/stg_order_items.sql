DROP TABLE IF EXISTS staging.order_items;
CREATE TABLE staging.order_items AS
SELECT order_id,
    order_item_id::int AS order_item_id,
    product_id,
    seller_id,
    NULLIF(shipping_limit_date, '')::timestamp AS shipping_limit_ts,
    NULLIF(price, '')::numeric(12, 2) AS price,
    NULLIF(freight_value, '')::numeric(12, 2) AS freight_value
FROM raw.order_items;