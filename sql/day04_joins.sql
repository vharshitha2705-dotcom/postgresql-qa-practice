
-- 1. INNER JOIN
-- Objective: Find users who have placed orders.
-- Expected: Only users with matching orders.

SELECT
    u.user_id,
    u.full_name,
    o.order_id,
    o.order_date,
    o.total_amount
FROM users AS u
INNER JOIN orders AS o
    ON u.user_id = o.user_id;


-- 2. LEFT JOIN
-- Objective: Find users who have never placed an order.
-- QA Validation: Identify users without associated orders.

SELECT
    u.user_id,
    u.full_name,
    u.city
FROM users AS u
LEFT JOIN orders AS o
    ON u.user_id = o.user_id
WHERE o.order_id IS NULL;


-- 3. LEFT JOIN
-- Objective: Find orders without corresponding payment records.
-- QA Validation: Identify orders with missing payment entries.
-- Note: Failed and pending payments are not included.

SELECT
    o.order_id,
    o.user_id,
    o.order_date,
    o.status
FROM orders AS o
LEFT JOIN payments AS p
    ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;


-- 4. MULTI-TABLE JOIN
-- Objective: Retrieve order details with customer and product information.
-- Tables: users, orders, order_items, products

SELECT
    u.user_id,
    u.full_name,
    o.order_id,
    o.order_date,
    p.product_id,
    p.product_name,
    oi.quantity,
    oi.unit_price
FROM orders AS o
INNER JOIN users AS u
    ON o.user_id = u.user_id
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id;


-- 5. LEFT JOIN
-- Objective: Identify order items referencing non-existent products.
-- QA Validation: Detect orphan product references.
-- Excludes NULL product IDs to distinguish missing references
-- from references to non-existent products.

SELECT
    oi.item_id,
    oi.order_id,
    oi.product_id
FROM order_items AS oi
LEFT JOIN products AS p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL
  AND oi.product_id IS NOT NULL;
