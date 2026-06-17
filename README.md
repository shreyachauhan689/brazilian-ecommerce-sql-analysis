# Brazilian E-Commerce SQL Analysis

## Project Overview

This project analyzes the Brazilian E-Commerce Dataset using PostgreSQL to uncover sales trends, seller performance, customer payment behavior, and marketplace growth patterns.

The analysis focuses on answering key business questions through SQL queries and transforming raw transactional data into actionable business insights.

---

## Dataset

Source: Brazilian E-Commerce Public Dataset (Olist)

Tables Used:

* orders
* order_items
* order_payments
* sellers

---

## Tools Used

* PostgreSQL
* pgAdmin 4
* GitHub

---

## Business Questions Answered

### 1. How many total orders were placed?

```sql
SELECT COUNT(*) FROM orders;
```

### 2. What is the total revenue generated?

```sql
SELECT ROUND(SUM(payment_value),2) AS total_revenue
FROM order_payments;
```

### 3. How many active sellers are present?

```sql
SELECT COUNT(DISTINCT seller_id) AS total_sellers
FROM sellers;
```

### 4. Who are the top revenue-generating sellers?

```sql
SELECT
    oi.seller_id,
    ROUND(SUM(op.payment_value),2) AS revenue
FROM order_items oi
JOIN order_payments op
ON oi.order_id = op.order_id
GROUP BY oi.seller_id
ORDER BY revenue DESC
LIMIT 10;
```

### 5. What is the distribution of order statuses?

```sql
SELECT
    order_status,
    COUNT(*) AS orders
FROM orders
GROUP BY order_status
ORDER BY orders DESC;
```

### 6. What is the monthly order trend?

```sql
SELECT
    DATE_TRUNC('month', order_purchase_timestamp) AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY month
ORDER BY month;
```

### 7. Which payment methods are used most frequently?

```sql
SELECT
    payment_type,
    COUNT(*) AS transactions
FROM order
```
