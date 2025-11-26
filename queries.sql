-- Online Retail Sales Database - Analysis Queries
-- Author: Antigravity
-- Date: 2025-11-26

-- 1. Sales by Category
-- Calculate total revenue for each product category
SELECT
    c.category_name,
    COUNT(oi.order_item_id) AS items_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM Categories c
JOIN Products p ON c.category_id = p.category_id
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY c.category_name
ORDER BY total_revenue DESC;

-- 2. Top Spending Customers
-- Identify customers who have spent the most money
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 5;

-- 3. Monthly Revenue Trends
-- Analyze revenue growth over time (Monthly)
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS revenue
FROM Orders
WHERE status != 'Cancelled'
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

-- 4. Low Stock Alert
-- List products that are running low on stock (e.g., less than 20)
SELECT
    p.product_id,
    p.name AS product_name,
    c.category_name,
    p.stock_quantity
FROM Products p
JOIN Categories c ON p.category_id = c.category_id
WHERE p.stock_quantity < 20
ORDER BY p.stock_quantity ASC;

-- 5. Order Details with Shipping Info
-- Comprehensive view of orders including customer and shipping status
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_date,
    o.status AS order_status,
    o.total_amount,
    s.carrier,
    s.tracking_number,
    s.status AS shipping_status
FROM Orders o
JOIN Customers c ON c.customer_id = o.customer_id
LEFT JOIN Shipping s ON o.order_id = s.order_id
ORDER BY o.order_date DESC;

-- 6. Customer Lifetime Value (CLV) & Average Order Value (AOV)
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(o.total_amount) AS lifetime_value,
    AVG(o.total_amount) AS avg_order_value
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.status != 'Cancelled'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY lifetime_value DESC;

-- 7. Product Performance
-- Revenue generated per product
SELECT
    p.name AS product_name,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM Products p
JOIN Order_Items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
ORDER BY total_revenue DESC;

-- 8. Unpaid Orders (Pending Payments)
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_date,
    o.total_amount,
    p.status AS payment_status
FROM Orders o
JOIN Customers c ON c.customer_id = o.customer_id
LEFT JOIN Payments p ON o.order_id = p.order_id
WHERE p.status = 'Pending' OR p.status IS NULL;
