```sql
/*
Project: Brazilian E-Commerce Data Analysis (Olist)
Database: PostgreSQL
Objective: Analyze sales, customer reviews, and logistics performance.

Notes:
- The scripts use tables imported from the Olist dataset.
- Run the queries in order or individually.
- Financial values use price (products); freight is analyzed separately.
*/

-- =========================================================
-- 01. ORDER OVERVIEW
-- =========================================================

-- Number of orders by status
SELECT
    order_status,
    COUNT(*) AS count
FROM olist_orders
GROUP BY order_status
ORDER BY count DESC;

-- Percentage of canceled orders
SELECT
    COUNT(*) FILTER (WHERE order_status = 'canceled') AS canceled_orders,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) FILTER (WHERE order_status = 'canceled') * 100.0 / COUNT(*),
        2
    ) AS canceled_percentage
FROM olist_orders;

-- Monthly order trends
SELECT
    DATE_TRUNC('month', order_purchase_timestamp) AS month,
    COUNT(*) AS order_count
FROM olist_orders
GROUP BY month
ORDER BY month;


-- =========================================================
-- 02. FINANCIAL ANALYSIS
-- =========================================================

-- Product revenue, freight, and total revenue including freight
SELECT
    ROUND(SUM(price)::numeric, 2) AS product_revenue,
    ROUND(SUM(freight_value)::numeric, 2) AS total_freight,
    ROUND(SUM(price + freight_value)::numeric, 2) AS total_revenue_including_freight
FROM olist_order_items;

-- Revenue by category, including products without a specified category
SELECT
    COALESCE(p.product_category_name, 'Uncategorized') AS category,
    ROUND(SUM(i.price)::numeric, 2) AS revenue
FROM olist_order_items i
INNER JOIN olist_products p
    ON i.product_id = p.product_id
GROUP BY category
ORDER BY revenue DESC;

-- Average product value per order (all orders with recorded items)
SELECT
    ROUND(AVG(order_value)::numeric, 2) AS average_order_value
FROM (
    SELECT
        order_id,
        SUM(price) AS order_value
    FROM olist_order_items
    GROUP BY order_id
) AS orders;

-- Average product value per delivered order (with recorded items)
SELECT
    ROUND(AVG(order_value)::numeric, 2) AS average_order_value_delivered
FROM (
    SELECT
        i.order_id,
        SUM(i.price) AS order_value
    FROM olist_order_items i
    INNER JOIN olist_orders o
        ON i.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY i.order_id
) AS delivered_orders;


-- =========================================================
-- 03. CUSTOMER REVIEWS
-- =========================================================

-- Average review score
SELECT
    ROUND(AVG(review_score)::numeric, 2) AS average_review_score
FROM olist_order_reviews;

-- Review score distribution
SELECT
    review_score,
    COUNT(*) AS count
FROM olist_order_reviews
GROUP BY review_score
ORDER BY review_score;

-- Percentage of negative reviews (scores 1 and 2)
SELECT
    COUNT(*) FILTER (
        WHERE review_score IN (1, 2)
    ) AS negative_reviews,
    COUNT(*) AS total_reviews,
    ROUND(
        COUNT(*) FILTER (
            WHERE review_score IN (1, 2)
        ) * 100.0 / COUNT(*),
        2
    ) AS negative_review_percentage
FROM olist_order_reviews;

-- Monthly percentage of negative reviews
SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS month,
    COUNT(*) FILTER (
        WHERE r.review_score IN (1, 2)
    ) AS negative_reviews,
    COUNT(*) AS total_reviews,
    ROUND(
        COUNT(*) FILTER (
            WHERE r.review_score IN (1, 2)
        ) * 100.0 / COUNT(*),
        2
    ) AS negative_review_percentage
FROM olist_order_reviews r
INNER JOIN olist_orders o
    ON r.order_id = o.order_id
GROUP BY month
ORDER BY month;


-- =========================================================
-- 04. LOGISTICS ANALYSIS
-- =========================================================

-- Number and percentage of delivered orders with delays
SELECT
    COUNT(*) FILTER (
        WHERE order_delivered_customer_date > order_estimated_delivery_date
    ) AS delayed_orders,
    COUNT(*) FILTER (
        WHERE order_delivered_customer_date <= order_estimated_delivery_date
    ) AS on_time_orders,
    COUNT(*) AS total_delivered_orders,
    ROUND(
        COUNT(*) FILTER (
            WHERE order_delivered_customer_date > order_estimated_delivery_date
        ) * 100.0 / COUNT(*),
        2
    ) AS delayed_percentage
FROM olist_orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;

-- Delivery delay rate by customer state (minimum of 500 orders)
SELECT
    c.customer_state AS state,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE o.order_delivered_customer_date > o.order_estimated_delivery_date
    ) AS delayed_orders,
    ROUND(
        COUNT(*) FILTER (
            WHERE o.order_delivered_customer_date > o.order_estimated_delivery_date
        ) * 100.0 / COUNT(*),
        2
    ) AS delayed_percentage
FROM olist_orders o
INNER JOIN olist_customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY c.customer_state
HAVING COUNT(*) >= 500
ORDER BY delayed_percentage DESC;

-- Average delivery time by state (minimum of 500 orders)
SELECT
    c.customer_state AS state,
    ROUND(
        (
            AVG(
                EXTRACT(EPOCH FROM (
                    o.order_delivered_customer_date - o.order_purchase_timestamp
                )) / 86400
            )
        )::numeric,
        2
    ) AS average_delivery_days
FROM olist_orders o
INNER JOIN olist_customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
HAVING COUNT(*) >= 500
ORDER BY average_delivery_days DESC;

-- Consolidated logistics performance indicators by state
SELECT
    c.customer_state AS state,
    COUNT(*) AS total_orders,
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM (
                o.order_delivered_customer_date - o.order_purchase_timestamp
            )) / 86400
        )::numeric,
        2
    ) AS average_delivery_days,
    COUNT(*) FILTER (
        WHERE o.order_delivered_customer_date > o.order_estimated_delivery_date
    ) AS delayed_orders,
    ROUND(
        COUNT(*) FILTER (
            WHERE o.order_delivered_customer_date > o.order_estimated_delivery_date
        ) * 100.0 / COUNT(*),
        2
    ) AS delayed_percentage
FROM olist_orders o
INNER JOIN olist_customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY c.customer_state
HAVING COUNT(*) >= 500
ORDER BY delayed_percentage DESC;
```
