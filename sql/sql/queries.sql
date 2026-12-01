-- 1. Order totals by order and customer (excluding cancelled orders)
SELECT
    o.order_id,
    c.full_name,
    o.order_date,
    o.status,
    SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status <> 'CANCELLED'
GROUP BY o.order_id, c.full_name, o.order_date, o.status
ORDER BY o.order_date;

-- 2. Monthly revenue summary
SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS month_start,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS gross_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status IN ('PAID', 'SHIPPED')
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY month_start;

-- 3. Customer spend ranking using a CTE and window function
WITH customer_spend AS (
    SELECT
        c.customer_id,
        c.full_name,
        c.city,
        COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_spent
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id AND o.status <> 'CANCELLED'
    LEFT JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id, c.full_name, c.city
)
SELECT
    customer_id,
    full_name,
    city,
    total_spent,
    RANK() OVER (ORDER BY total_spent DESC) AS spend_rank
FROM customer_spend
ORDER BY spend_rank, full_name;

-- 4. Audit check: compare ordered quantities against current stock
SELECT
    p.sku,
    p.product_name,
    p.stock_qty AS current_stock,
    COALESCE(SUM(CASE WHEN o.status <> 'CANCELLED' THEN oi.quantity ELSE 0 END), 0) AS active_ordered_qty
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o ON oi.order_id = o.order_id
GROUP BY p.product_id, p.sku, p.product_name, p.stock_qty
ORDER BY p.sku;
