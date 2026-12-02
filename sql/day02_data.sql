INSERT INTO users (full_name, email, phone, city, status)
VALUES
('Harshitha', 'harshi@gmail.com', '8921839211', 'Hyderabad', 'Active'),
('Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Bangalore', 'Active'),
('Priya Reddy', 'priya@gmail.com', NULL, 'Hyderabad', 'Active'),
('Arjun Kumar', 'arjun@gmail.com', '9123456780', 'Chennai', 'Inactive'),
('Sneha Rao', 'sneha@gmail.com', '9988776655', 'Pune', 'Active'),
('Kiran Kumar', 'kiran@gmail.com', NULL, 'Hyderabad', 'Blocked'),
('Divya Sharma', 'divya@gmail.com', '9876501234', 'Mumbai', 'Active'),
('Vijay Reddy', 'vijay@gmail.com', '9000011111', 'Vijayawada', 'Inactive'),
('Ananya Das', 'ananya@gmail.com', '9000022222', 'Kolkata', 'Active'),
('Rohit Verma', 'rohit@gmail.com', NULL, 'Delhi', 'Active'),
('Meena Devi', 'meena@gmail.com', '9000033333', 'Hyderabad', 'Active'),
('Suresh Babu', 'suresh@gmail.com', '9000044444', 'Chennai', 'Blocked'),
('Pooja Singh', 'pooja@gmail.com', '9000055555', 'Pune', 'Active'),
('Nikhil Rao', 'nikhil@gmail.com', NULL, 'Bangalore', 'Inactive'),
('Kavya Reddy', 'kavya@gmail.com', '9000066666', 'Hyderabad', 'Active'),
('Ajay Kumar', 'ajay@gmail.com', '9000077777', 'Mumbai', 'Active'),
('Swathi Nair', 'swathi@gmail.com', NULL, 'Kochi', 'Inactive'),
('Manoj Gupta', 'manoj@gmail.com', '9000088888', 'Delhi', 'Active'),
('Lakshmi Devi', 'lakshmi@gmail.com', '9000099999', 'Hyderabad', 'Active'),
('Tarun Kumar', 'tarun@gmail.com', '9000012345', 'Bangalore', 'Blocked');


INSERT INTO products
(product_name, category, price, stock_qty, is_active)
VALUES
('Laptop', 'Electronics', 55000, 10, TRUE),
('Mobile Phone', 'Electronics', 25000, 20, TRUE),
('Headphones', 'Electronics', 1500, 50, TRUE),
('Keyboard', 'Accessories', 1200, 30, TRUE),
('Mouse', 'Accessories', 600, 40, TRUE),
('Office Chair', 'Furniture', 7500, 12, TRUE),
('Study Table', 'Furniture', 5000, 8, TRUE),
('Water Bottle', 'Home', 500, 60, TRUE),
('Backpack', 'Fashion', 1800, 25, TRUE),
('Shoes', 'Fashion', 3000, 15, TRUE),
('Smart Watch', 'Electronics', 4500, 18, TRUE),
('Monitor', 'Electronics', 12000, 10, TRUE),
('Desk Lamp', 'Home', 900, 35, TRUE),
('Notebook', 'Stationery', 100, 100, TRUE),
('Pen Set', 'Stationery', 250, 75, FALSE);


INSERT INTO orders
(user_id, order_date, status, total_amount)
SELECT
    ((n - 1) % 20) + 1,
    CURRENT_TIMESTAMP - (n || ' days')::INTERVAL,
    CASE
        WHEN n % 4 = 0 THEN 'Delivered'
        WHEN n % 4 = 1 THEN 'Placed'
        WHEN n % 4 = 2 THEN 'Shipped'
        ELSE 'Cancelled'
    END,
    CASE
        WHEN n = 40 THEN 999
        ELSE 150
    END
FROM generate_series(1, 40) AS n;


INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
SELECT
    n,
    ((n + item_no - 2) % 15) + 1,
    1,
    CASE
        WHEN item_no = 1 THEN 100
        ELSE 50
    END
FROM generate_series(1, 40) AS n
CROSS JOIN generate_series(1, 2) AS item_no;


INSERT INTO payments
(order_id, payment_method, payment_status, amount, paid_at)
SELECT
    n,
    CASE
        WHEN n % 3 = 0 THEN 'UPI'
        WHEN n % 3 = 1 THEN 'Card'
        ELSE 'COD'
    END,
    CASE
        WHEN n % 4 = 0 THEN 'Failed'
        WHEN n % 4 = 1 THEN 'Success'
        ELSE 'Pending'
    END,
    150,
    CURRENT_TIMESTAMP - (n || ' days')::INTERVAL
FROM generate_series(1, 38) AS n;


SELECT 'users' AS table_name, COUNT(*) AS total_records FROM users
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;

