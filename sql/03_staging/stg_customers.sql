DROP TABLE IF EXISTS staging.customers;
CREATE TABLE staging.customers AS
SELECT customer_id,
    customer_unique_id,
    NULLIF(customer_zip_code_prefix, '')::int AS customer_zip_code_prefix,
    customer_city,
    customer_state
FROM raw.customers;