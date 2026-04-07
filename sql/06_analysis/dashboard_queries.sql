---1. Monthly revenue by trend

SELECT
    DATE_TRUNC('month', purchase_ts) AS month,
    SUM(total_payment_value) AS revenue
FROM marts.fact_order_master
GROUP BY 1
ORDER BY 1;
--2.  Revenue by customer state

SELECT
    c.customer_state,
    SUM(total_payment_value) AS revenue
FROM marts.fact_order_master
GROUP BY  customer_state
ORDER BY revenue DESC;


--3. Average review by state

SELECT
    customer_state,
    AVG(avg_review_score) AS avg_review_score,
    COUNT(*) AS orders
FROM marts.fact_order_master
WHERE avg_review_score IS NOT NULL
GROUP BY customer_state
ORDER BY avg_review_score DESC;

--4. Order by status

SELECT
    order_status,
    COUNT(*) AS orders_count
FROM marts.fact_order_master
GROUP BY order_status
ORDER BY orders_count DESC;

--5. Average order value

SELECT
    AVG(total_payment_value) AS avg_order_value
FROM marts.fact_order_master;

--6 Top customers by spend

SELECT
    customer_unique_id,
    SUM(total_payment_value) AS total_spent
    Count(*) AS total_orders

FROM marts.fact_order_master
GROUP BY customer_unique_id
ORDER BY total_spent DESC
LIMIT 20;

