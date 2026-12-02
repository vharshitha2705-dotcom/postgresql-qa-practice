-- Retrieve all records from the users table.
SELECT 
    * 
FROM users;

-- Retrieve only user ID, full name and email.
SELECT 
    user_id,
	full_name,
	email 
FROM users;

-- Retrieve all products with their names and prices.
SELECT 
    product_name,
	price 
FROM products;

-- Find all users whose status is inactive.
SELECT 
    *
FROM users
WHERE
    status = 'Inactive';

-- Find all users from Hyderabad.
SELECT 
    *
FROM users
WHERE
    city = 'Hyderabad';

-- Find all products with a price greater than 1,000.
SELECT 
    *
FROM products
WHERE
    price > 1000;

-- Find all orders with delivered status.
SELECT 
    *
FROM orders
WHERE
    status = 'Delivered';

-- Find all products that are currently inactive.
SELECT 
    *
FROM products
WHERE
    is_active = false;

-- Display products sorted by price in ascending order.
SELECT 
    *
FROM products
ORDER BY
    price;

-- Display products sorted by price in descending order.
SELECT 
    *
FROM products
ORDER BY
    price DESC;

-- Find the five most expensive products.
SELECT 
    *
FROM products
ORDER BY
    price DESC
LIMIT 5;

-- Display the latest 10 orders based on order date.
SELECT 
    *
FROM orders
ORDER BY 
    order_date DESC, order_id DESC
LIMIT 10;

-- Find all unique cities from the users table.
SELECT 
    DISTINCT city as unique_cities
FROM users;

-- Find all unique product categories.
SELECT 
    DISTINCT category as unique_categories
FROM products;

-- Find all distinct payment methods.
SELECT 
    DISTINCT payment_method as payment_methods
FROM payments;

-- Find users whose names start with the letter A.
SELECT 
    *
FROM users
WHERE
    full_name ILIKE 'A%';

-- Find users whose email contains Gmail.
SELECT 
    *
FROM users
WHERE
    email ILIKE '%@gmail.com';

-- Find products whose names contain the word Phone.
SELECT 
    *
FROM products
WHERE
    product_name ILIKE '%phone%';

-- Find users whose names end with the letter A.
SELECT 
    *
FROM users
WHERE
    full_name ILIKE '%a';

-- Find users whose status is either active or inactive.
SELECT 
    *
FROM users
WHERE
    status IN('Active','Inactive');

-- Find orders with status placed, shipped or delivered.
SELECT 
    *
FROM orders
WHERE
    status IN('Placed','Shipped','Delivered');
	
-- Find products with prices between ₹500 and ₹5,000.
SELECT 
    *
FROM products
WHERE
    price BETWEEN 500 AND 5000;

-- Find orders placed within a particular date range.
SELECT 
    *
FROM orders
WHERE order_date >= '2026-11-27'
  AND order_date < '2026-12-02';
  
-- Find users whose phone numbers are missing.
SELECT 
    *
FROM users
WHERE
    phone is NULL;

-- Find orders where the user ID is missing.
SELECT 
    *
FROM orders
WHERE
    user_id is NULL;

-- Find records where a particular optional field is NULL.
SELECT 
    *
FROM users
WHERE
    city is NULL;

-- Identify users with duplicate email addresses.
SELECT
     email,COUNT(email) as email_count
FROM users
GROUP BY 
     email 
HAVING COUNT(email)>1;

-- Find products with zero stock.
SELECT
     *
FROM products
WHERE 
    stock_qty = 0;

-- Identify products with negative stock quantities.
SELECT
     *
FROM products
WHERE 
    stock_qty < 0;

-- Find orders with invalid status values.
SELECT
     *
FROM orders
WHERE 
    status NOT IN ('Placed','Shipped','Delivered','Cancelled');

-- Find users who have a NULL phone number.
SELECT
     *
FROM users
WHERE phone is NULL;

-- Identify orders with unusually high total amounts.
SELECT
     *
FROM orders
WHERE 
    total_amount > 3000
ORDER BY 
    total_amount DESC;
