-- users table creation

DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id     SERIAL PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    email       VARCHAR(150) UNIQUE,
    phone       VARCHAR(15),
    city        VARCHAR(50),
    status      VARCHAR(20) DEFAULT 'Active'
                CHECK (status IN ('Active', 'Inactive', 'Blocked')),
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- products table creation

DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id   SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category     VARCHAR(50) NOT NULL,
    price        NUMERIC(10,2) NOT NULL
                 CHECK (price > 0),
    stock_qty    INT NOT NULL
                 CHECK (stock_qty >= 0),
    is_active    BOOLEAN DEFAULT TRUE
);

-- orders table creation

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id     SERIAL PRIMARY KEY,
    user_id      INT NOT NULL,
    order_date   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status       VARCHAR(20) DEFAULT 'Placed'
                 CHECK (status IN (
                     'Placed',
                     'Shipped',
                     'Delivered',
                     'Cancelled'
                 )),
    total_amount NUMERIC(10,2) NOT NULL
                 CHECK (total_amount >= 0),
    FOREIGN KEY (user_id) 
	    REFERENCES users(user_id)
);

-- order_items table creation

DROP TABLE IF EXISTS order_items;

CREATE TABLE order_items (
    item_id     SERIAL PRIMARY KEY,
    order_id    INT NOT NULL,
    product_id  INT NOT NULL,
    quantity    INT NOT NULL
                CHECK (quantity > 0),
    unit_price  NUMERIC(10,2) NOT NULL
                CHECK (unit_price > 0),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);
-- payments table creation

DROP TABLE IF EXISTS payments;

CREATE TABLE payments (
    payment_id      SERIAL PRIMARY KEY,
    order_id        INT NOT NULL,
    payment_method  VARCHAR(20)
                    CHECK (payment_method IN (
                        'Card',
                        'UPI',
                        'COD'
                    )),
    payment_status  VARCHAR(20)
                    CHECK (payment_status IN (
                        'Success',
                        'Failed',
                        'Pending'
                    )),
    amount          NUMERIC(10,2) NOT NULL
                    CHECK (amount > 0),
    paid_at         TIMESTAMP,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);
