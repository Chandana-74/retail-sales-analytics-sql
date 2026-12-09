-- Business Analysis Queries
-- Run after schema.sql and seed_data.sql.
USE retail_analytics;

-- Q1. Executive KPIs: paid revenue, paid orders, average order value and buyers.
SELECT
    COUNT(DISTINCT o.order_id) AS paid_orders,
    COUNT(DISTINCT o.customer_id) AS unique_buyers,
    ROUND(SUM(p.amount), 2) AS total_revenue,
    ROUND(SUM(p.amount) / NULLIF(COUNT(DISTINCT o.order_id), 0), 2) AS average_order_value
FROM orders o
JOIN payments p ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
  AND o.order_status <> 'Cancelled';

-- Q2. Monthly revenue and order volume.
SELECT
    DATE_FORMAT(p.payment_date, '%Y-%m') AS sales_month,
    COUNT(DISTINCT o.order_id) AS paid_orders,
    ROUND(SUM(p.amount), 2) AS monthly_revenue
FROM orders o
JOIN payments p ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
GROUP BY DATE_FORMAT(p.payment_date, '%Y-%m')
ORDER BY sales_month;

-- Q3. Revenue contribution by product category.
SELECT
    c.category_name,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS item_revenue,
    SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN payments p ON p.order_id = o.order_id AND p.payment_status = 'Paid'
JOIN products pr ON pr.product_id = oi.product_id
JOIN categories c ON c.category_id = pr.category_id
GROUP BY c.category_id, c.category_name
ORDER BY item_revenue DESC;

-- Q4. Top five products by units sold (paid orders only).
SELECT
    pr.product_name,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS product_revenue
FROM order_items oi
JOIN products pr ON pr.product_id = oi.product_id
JOIN orders o ON o.order_id = oi.order_id
JOIN payments p ON p.order_id = o.order_id AND p.payment_status = 'Paid'
GROUP BY pr.product_id, pr.product_name
ORDER BY units_sold DESC, product_revenue DESC
LIMIT 5;

-- Q5. Customer lifetime value: total paid spend per customer.
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS paid_order_count,
    ROUND(SUM(p.amount), 2) AS lifetime_value
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN payments p ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
GROUP BY c.customer_id, c.customer_name
ORDER BY lifetime_value DESC;

-- Q6. Repeat customers: customers with more than one paid order.
SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS paid_orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN payments p ON p.order_id = o.order_id
WHERE p.payment_status = 'Paid'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY paid_orders DESC, c.customer_name;

-- Q7. Payment method performance.
SELECT
    p.payment_method,
    COUNT(*) AS transaction_count,
    SUM(p.payment_status = 'Paid') AS successful_payments,
    SUM(p.payment_status IN ('Failed', 'Pending')) AS unresolved_or_failed,
    ROUND(SUM(CASE WHEN p.payment_status = 'Paid' THEN p.amount ELSE 0 END), 2) AS collected_amount
FROM payments p
GROUP BY p.payment_method
ORDER BY collected_amount DESC;

-- Q8. Order fulfilment status summary.
SELECT
    order_status,
    COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

-- Q9. City-level customer and revenue analysis.
SELECT
    c.city,
    COUNT(DISTINCT c.customer_id) AS customers,
    COUNT(DISTINCT CASE WHEN p.payment_status = 'Paid' THEN o.order_id END) AS paid_orders,
    ROUND(SUM(CASE WHEN p.payment_status = 'Paid' THEN p.amount ELSE 0 END), 2) AS revenue
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
LEFT JOIN payments p ON p.order_id = o.order_id
GROUP BY c.city
ORDER BY revenue DESC;

-- Q10. Rank products within each category using a window function.
WITH product_sales AS (
    SELECT
        c.category_name,
        pr.product_name,
        SUM(oi.quantity) AS units_sold,
        SUM(oi.quantity * oi.unit_price) AS revenue
    FROM order_items oi
    JOIN products pr ON pr.product_id = oi.product_id
    JOIN categories c ON c.category_id = pr.category_id
    JOIN orders o ON o.order_id = oi.order_id
    JOIN payments p ON p.order_id = o.order_id AND p.payment_status = 'Paid'
    GROUP BY c.category_name, pr.product_id, pr.product_name
)
SELECT
    category_name,
    product_name,
    units_sold,
    ROUND(revenue, 2) AS revenue,
    DENSE_RANK() OVER (PARTITION BY category_name ORDER BY revenue DESC) AS category_rank
FROM product_sales
ORDER BY category_name, category_rank;

-- Q11. Running monthly revenue using a window function.
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(payment_date, '%Y-%m') AS sales_month,
        SUM(amount) AS revenue
    FROM payments
    WHERE payment_status = 'Paid'
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
)
SELECT
    sales_month,
    ROUND(revenue, 2) AS monthly_revenue,
    ROUND(SUM(revenue) OVER (ORDER BY sales_month), 2) AS cumulative_revenue
FROM monthly_sales
ORDER BY sales_month;

-- Q12. Products that have never been sold in a paid order.
SELECT
    pr.product_id,
    pr.product_name
FROM products pr
LEFT JOIN order_items oi ON oi.product_id = pr.product_id
LEFT JOIN orders o ON o.order_id = oi.order_id
LEFT JOIN payments p ON p.order_id = o.order_id AND p.payment_status = 'Paid'
GROUP BY pr.product_id, pr.product_name
HAVING COUNT(p.payment_id) = 0;

-- Q13. Inventory watchlist: products with stock below 30.
SELECT
    product_name,
    stock_quantity
FROM products
WHERE stock_quantity < 30
ORDER BY stock_quantity ASC;

-- Q14. Detail report for a selected customer (change customer_id as needed).
SELECT
    o.order_id,
    o.order_date,
    o.order_status,
    p.payment_status,
    p.payment_method,
    pr.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS line_total
FROM orders o
JOIN payments p ON p.order_id = o.order_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products pr ON pr.product_id = oi.product_id
WHERE o.customer_id = 1
ORDER BY o.order_date DESC, o.order_id;
