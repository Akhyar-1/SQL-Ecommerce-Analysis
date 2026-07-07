SELECT seller_state,
       COUNT(*) AS total_sellers
FROM sellers
GROUP BY seller_state
ORDER BY total_sellers DESC;

SELECT order_status,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

SELECT seller_city,
       COUNT(*) AS total_sellers
FROM sellers
GROUP BY seller_city
ORDER BY total_sellers DESC
LIMIT 10;

SELECT product_category_name,
       ROUND(AVG(product_weight_g), 2) AS avg_weight
FROM products
GROUP BY product_category_name
ORDER BY avg_weight DESC
LIMIT 10;

SELECT product_category,
       ROUND(AVG(product_weight_g), 2) AS avg_weight
FROM products
GROUP BY product_category
ORDER BY avg_weight DESC
LIMIT 10;

SELECT payment_type,
       ROUND(AVG(payment_value), 2) AS avg_payment
FROM payments
GROUP BY payment_type
ORDER BY avg_payment DESC;

SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 10;

SELECT payment_type,
       ROUND(SUM(payment_value), 2) AS total_payment
FROM payments
GROUP BY payment_type
ORDER BY total_payment DESC;

SELECT customer_id,
       ROUND(SUM(payment_value), 2) AS total_spent
FROM orders o
JOIN payments p
ON o.order_id = p.order_id
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;
SELECT
    seller_id,
    COUNT(order_id) AS total_orders
FROM order_items
GROUP BY seller_id
ORDER BY total_orders DESC
LIMIT 10;

SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS order_month,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_month
ORDER BY order_month;
-- SHOW COLUMNS FROM products;