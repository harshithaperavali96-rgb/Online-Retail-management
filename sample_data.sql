USE online_retail_management;

START TRANSACTION;

INSERT INTO customers (customer_id, full_name, email)
VALUES
    (1, 'Ananya Rao', 'ananya@example.com'),
    (2, 'Rohan Kumar', 'rohan@example.com'),
    (3, 'Meera Patel', 'meera@example.com');

INSERT INTO products (product_id, product_name, category, unit_price, stock_quantity)
VALUES
    (1, 'Wireless Mouse', 'Electronics', 799.00, 25),
    (2, 'Mechanical Keyboard', 'Electronics', 2499.00, 4),
    (3, 'USB-C Cable', 'Accessories', 399.00, 40),
    (4, 'Laptop Stand', 'Accessories', 1299.00, 2);

INSERT INTO orders (order_id, customer_id, ordered_at, order_status)
VALUES
    (1, 1, '2026-11-10 10:30:00', 'Delivered'),
    (2, 2, '2026-11-12 14:00:00', 'Shipped'),
    (3, 1, '2026-11-15 16:45:00', 'Pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_purchase)
VALUES
    (1, 1, 1, 799.00),
    (1, 3, 2, 399.00),
    (2, 2, 1, 2499.00),
    (3, 4, 1, 1299.00);

COMMIT;
