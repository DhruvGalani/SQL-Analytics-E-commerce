-- ============================================
-- PROJECT 3: SQL E-commerce Analytics
-- File: queries.sql
-- Author: Dhruv Galani | TU Chemnitz
-- Run schema.sql and seed_data.sql first!
-- ============================================

USE ecommerce_db;

-- ============================================
-- BASIC QUERIES (Q1 - Q5)
-- ============================================

-- Q1: Total Revenue by Month
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    COUNT(order_id)                  AS total_orders,
    SUM(total_amount)                AS monthly_revenue,
    ROUND(AVG(total_amount), 2)      AS avg_order_value
FROM orders
WHERE status != 'Cancelled'
GROUP BY month
ORDER BY month;

-- -----------------------------------------------

-- Q2: Top 10 Customers by Total Spending
SELECT
    c.name,
    c.city,
    COUNT(o.order_id)    AS total_orders,
    SUM(o.total_amount)  AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_id, c.name, c.city
ORDER BY total_spent DESC
LIMIT 10;

-- -----------------------------------------------

-- Q3: Best Selling Products (by units sold)
SELECT
    p.product_name,
    p.category,
    SUM(oi.quantity)                     AS units_sold,
    SUM(oi.quantity * oi.unit_price)     AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY units_sold DESC
LIMIT 10;

-- -----------------------------------------------

-- Q4: Customers Who Never Placed an Order
SELECT
    c.customer_id,
    c.name,
    c.email,
    c.city,
    c.signup_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
ORDER BY c.signup_date DESC;

-- -----------------------------------------------

-- Q5: Low Stock Products Alert
SELECT
    product_id,
    product_name,
    category,
    stock,
    price,
    CASE
        WHEN stock = 0   THEN 'OUT OF STOCK'
        WHEN stock < 10  THEN 'CRITICAL'
        WHEN stock < 50  THEN 'LOW'
        ELSE                  'OK'
    END AS stock_status
FROM products
WHERE stock < 100
ORDER BY stock ASC;

-- ============================================
-- INTERMEDIATE QUERIES (Q6 - Q10)
-- ============================================

-- Q6: Revenue and Order Count by Category
SELECT
    p.category,
    COUNT(DISTINCT o.order_id)           AS total_orders,
    SUM(oi.quantity)                     AS units_sold,
    SUM(oi.quantity * oi.unit_price)     AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o       ON oi.order_id  = o.order_id
WHERE o.status != 'Cancelled'
GROUP BY p.category
ORDER BY total_revenue DESC;

-- -----------------------------------------------

-- Q7: Average Product Rating (only products with 3+ reviews)
SELECT
    p.product_name,
    p.category,
    COUNT(r.review_id)        AS review_count,
    ROUND(AVG(r.rating), 2)   AS avg_rating,
    MIN(r.rating)             AS lowest_rating,
    MAX(r.rating)             AS highest_rating
FROM products p
LEFT JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name, p.category
HAVING review_count >= 3
ORDER BY avg_rating DESC;

-- -----------------------------------------------

-- Q8: Orders with Full Details (JOIN 4 tables)
SELECT
    o.order_id,
    c.name           AS customer_name,
    c.city,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_total,
    o.order_date,
    o.status
FROM orders o
JOIN customers   c  ON o.customer_id  = c.customer_id
JOIN order_items oi ON o.order_id     = oi.order_id
JOIN products    p  ON oi.product_id  = p.product_id
ORDER BY o.order_date DESC;

-- -----------------------------------------------

-- Q9: Category Revenue Share Percentage
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price) * 100.0 /
        SUM(SUM(oi.quantity * oi.unit_price)) OVER(),
    2) AS revenue_pct
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- -----------------------------------------------

-- Q10: Orders by Status Summary
SELECT
    status,
    COUNT(order_id)       AS order_count,
    SUM(total_amount)     AS total_value,
    ROUND(AVG(total_amount), 2) AS avg_value
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- ============================================
-- ADVANCED QUERIES — WINDOW FUNCTIONS (Q11-Q15)
-- ============================================

-- Q11: Running Total Revenue Over Time
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(total_amount) AS monthly_revenue,
    SUM(SUM(total_amount)) OVER (
        ORDER BY DATE_FORMAT(order_date, '%Y-%m')
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM orders
WHERE status != 'Cancelled'
GROUP BY month
ORDER BY month;

-- -----------------------------------------------

-- Q12: Customer Rank by Total Spending
SELECT
    c.name,
    c.city,
    SUM(o.total_amount) AS total_spent,
    RANK() OVER (
        ORDER BY SUM(o.total_amount) DESC
    ) AS spend_rank,
    NTILE(4) OVER (
        ORDER BY SUM(o.total_amount) DESC
    ) AS quartile
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_id, c.name, c.city
ORDER BY spend_rank;

-- -----------------------------------------------

-- Q13: Month-over-Month Revenue Growth %
WITH monthly AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(total_amount) AS revenue
    FROM orders
    WHERE status != 'Cancelled'
    GROUP BY month
)
SELECT
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month) AS prev_revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month)) * 100.0 /
        NULLIF(LAG(revenue) OVER (ORDER BY month), 0)
    , 2) AS growth_pct
FROM monthly
ORDER BY month;

-- -----------------------------------------------

-- Q14: Product Revenue Rank Within Category
SELECT
    p.category,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS revenue,
    RANK() OVER (
        PARTITION BY p.category
        ORDER BY SUM(oi.quantity * oi.unit_price) DESC
    ) AS rank_in_category
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY p.category, rank_in_category;

-- -----------------------------------------------

-- Q15: Customer Order Frequency with LAG (days between orders)
SELECT
    c.name,
    o.order_id,
    o.order_date,
    LAG(o.order_date) OVER (
        PARTITION BY c.customer_id
        ORDER BY o.order_date
    ) AS previous_order_date,
    DATEDIFF(
        o.order_date,
        LAG(o.order_date) OVER (
            PARTITION BY c.customer_id
            ORDER BY o.order_date
        )
    ) AS days_since_last_order
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
ORDER BY c.name, o.order_date;
