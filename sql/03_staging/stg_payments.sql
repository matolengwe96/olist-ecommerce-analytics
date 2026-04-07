DROP TABLE IF EXISTS staging.order_payments;
CREATE TABLE staging.order_payments AS
SELECT order_id,
    NULLIF(payment_sequential, '')::int AS payment_sequential,
    payment_type,
    NULLIF(payment_installments, '')::int AS payment_installments,
    NULLIF(payment_value, '')::numeric(12, 2) AS payment_value
FROM raw.order_payments;