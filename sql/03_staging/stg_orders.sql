DROP TABLE IF EXISTS staging.orders;
CREATE TABLE staging.orders AS
SELECT order_id,
    customer_id,
    order_status,
    NULLIF(order_purchase_timestamp, '')::timestamp AS purchase_ts,
    NULLIF(order_approved_at, '')::timestamp AS approved_ts,
    NULLIF(order_delivered_carrier_date, '')::timestamp AS delivered_carrier_ts,
    NULLIF(order_delivered_customer_date, '')::timestamp AS delivered_customer_ts,
    NULLIF(order_estimated_delivery_date, '')::timestamp AS estimated_delivery_ts
FROM raw.orders;