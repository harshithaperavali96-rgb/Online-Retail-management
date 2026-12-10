USE online_retail_management;

-- 1. How much is each order worth?
SELECT
    o.order_id,
    c.full_name,
    o.order_status,
    SUM(oi.quantity * oi.unit_price_at_purchase) AS order_total
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN order_items AS oi ON oi.order_id = o.order_id
GROUP BY o.order_id, c.full_name, o.order_status
ORDER BY o.order_id;

-- 2. Which products have fewer than 5 units in stock?
SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity < 5
ORDER BY stock_quantity ASC, product_name ASC;

-- 3. Which products sold the most units in delivered orders?
SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold
FROM order_items AS oi
JOIN products AS p ON p.product_id = oi.product_id
JOIN orders AS o ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC, p.product_name ASC;
