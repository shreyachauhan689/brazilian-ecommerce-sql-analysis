#TOTAL ORDERS

SELECT * FROM orders
LIMIT 10;
SELECT COUNT(*) FROM orders;

#TOTAL REVENUE

SELECT ROUND(SUM(payment_value),2) AS total_revenue
FROM order_payments;

#TOTAL SELLERS

SELECT COUNT(DISTINCT seller_id) AS total_sellers
FROM sellers;

#TOP 10 SELLERS

SELECT
    oi.seller_id,
    ROUND(SUM(op.payment_value),2) AS revenue
FROM order_items oi
JOIN order_payments op
ON oi.order_id = op.order_id
GROUP BY oi.seller_id
ORDER BY revenue DESC
LIMIT 10;

#ORDERS STATUS DISTRIBUTION

SELECT
    order_status,
    COUNT(*) AS orders
FROM orders
GROUP BY order_status
ORDER BY orders DESC;

#MONTHLY ORDERS TREND

SELECT
    DATE_TRUNC('month', order_purchase_timestamp) AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY month
ORDER BY month;

#PAYMENT METHODS USAGES

SELECT
    payment_type,
    COUNT(*) AS transactions
FROM order_payments
GROUP BY payment_type
ORDER BY transactions DESC;

#REVENUE BY PAYMENT METHODS

SELECT
    payment_type,
    ROUND(SUM(payment_value),2) AS revenue
FROM order_payments
GROUP BY payment_type
ORDER BY revenue DESC;

#TOP SELLERS STATE

SELECT
    seller_state,
    COUNT(*) AS sellers
FROM sellers
GROUP BY seller_state
ORDER BY sellers DESC;

#AVERAGE ORDER VALUE

SELECT
    ROUND(AVG(payment_value),2) AS avg_order_value
FROM order_payments;

#SELLERS PERFORMANCE

SELECT
seller_id,
COUNT(DISTINCT order_id) AS total_orders
FROM order_items
GROUP BY seller_id
ORDER BY total_orders DESC
LIMIT 10;
