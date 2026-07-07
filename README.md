# SQL E-commerce Analysis

## Project Overview
This project analyzes an E-commerce dataset using MySQL. The goal is to extract useful business insights by writing SQL queries.

## Tools Used
- MySQL Workbench
- SQL
- GitHub

## Database
E-commerce Dataset

## SQL Queries

### 1. Total Sellers by State
```sql
SELECT seller_state,
COUNT(*) AS total_sellers
FROM sellers
GROUP BY seller_state
ORDER BY total_sellers DESC;
```

### 2. Orders by Status
```sql
SELECT order_status,
COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;
```

### 3. Sellers by City
```sql
SELECT seller_city,
COUNT(*) AS total_sellers
FROM sellers
GROUP BY seller_city
ORDER BY total_sellers DESC
LIMIT 10;
```

### 4. Average Product Weight by Category
```sql
SELECT product_category,
ROUND(AVG(product_weight_g),2) AS avg_weight
FROM products
GROUP BY product_category
ORDER BY avg_weight DESC
LIMIT 10;
```

### 5. Payment Type Analysis
```sql
SELECT payment_type,
COUNT(*) AS total_payments
FROM payments
GROUP BY payment_type
ORDER BY total_payments DESC;
```

### 6. Top Customers by Orders
```sql
SELECT customer_id,
COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC
LIMIT 10;
```

## Screenshots
Screenshots of query results are included in this repository.

## Author
Akhyar Rajpoot
