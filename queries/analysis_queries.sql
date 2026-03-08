-- Orders with customers

SELECT 
    o.order_id,
    c.name,
    o.order_date
FROM orders o
JOIN customers c 
ON o.customer_id = c.customer_id;



-- Products sold

SELECT 
    p.product_name,
    oi.quantity
FROM order_items oi
JOIN products p 
ON oi.product_id = p.product_id;



-- Total revenue

SELECT 
    SUM(p.price * oi.quantity) AS total_revenue
FROM order_items oi
JOIN products p 
ON oi.product_id = p.product_id;



-- Revenue by product

SELECT 
    p.product_name,
    SUM(p.price * oi.quantity) AS revenue
FROM order_items oi
JOIN products p 
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC;



-- Revenue by customer

SELECT 
    c.name,
    SUM(p.price * oi.quantity) AS total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.name
ORDER BY total_spent DESC;



-- Revenue by month

SELECT 
    DATE_TRUNC('month', o.order_date) AS month,
    SUM(p.price * oi.quantity) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;