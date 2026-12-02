CREATE TABLE api_test_logs (
    log_id SERIAL PRIMARY KEY,
    endpoint VARCHAR(150) NOT NULL,
    response_status INTEGER NOT NULL,
    response_body JSONB NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


INSERT INTO api_test_logs
(endpoint, response_status, response_body)
VALUES

(
    '/api/customers/101',
    200,
    '{
        "customerId": 101,
        "customerName": "Harshitha",
        "email": "harshi@gmail.com",
        "status": "Active",
        "address": {
            "houseNumber": "12-4-56",
            "city": "Hyderabad",
            "state": "Telangana",
            "pincode": "500081"
        },
        "contact": {
            "phone": "8921839211",
            "alternatePhone": null
        }
    }'
),

(
    '/api/customers/102',
    200,
    '{
        "customerId": 102,
        "customerName": "Rahul",
        "email": "rahul@gmail.com",
        "status": "Inactive",
        "address": {
            "houseNumber": "4-5-20",
            "city": "Bangalore",
            "state": "Karnataka",
            "pincode": "560001"
        },
        "contact": {
            "phone": "9876543210",
            "alternatePhone": "9876500000"
        }
    }'
),

(
    '/api/customers/103',
    201,
    '{
        "customerId": 103,
        "customerName": "Priya",
        "email": "priya@gmail.com",
        "status": "Active",
        "address": {
            "houseNumber": "8-2-10",
            "city": "Hyderabad",
            "state": "Telangana",
            "pincode": "500032"
        },
        "contact": {
            "phone": null,
            "alternatePhone": null
        }
    }'
),

(
    '/api/customers/104',
    400,
    '{
        "customerId": 104,
        "customerName": "Arjun",
        "status": "Error",
        "error": {
            "code": "INVALID_EMAIL",
            "message": "Email format is invalid"
        }
    }'
),

(
    '/api/customers/105',
    200,
    '{
        "customerId": 105,
        "customerName": "Sneha",
        "email": "sneha@gmail.com",
        "status": "Active",
        "address": {
            "houseNumber": "2-3-45",
            "city": "Chennai",
            "state": "Tamil Nadu",
            "pincode": "600001"
        },
        "contact": {
            "phone": "9988776655",
            "alternatePhone": null
        }
    }'
);

-- Display all customer names from JSON
SELECT 
    response_body->>'customerName' AS customer_names 
FROM api_test_logs;

-- Retrieve the complete address object
SELECT 
    response_body->'address' AS address 
FROM api_test_logs;

-- Extract the nested city
SELECT
    response_body->>'customerName' AS customer_name,
    response_body->'address'->>'city' AS city
FROM api_test_logs;

-- Find customers whose city is Hyderabad
SELECT
    response_body->>'customerName' AS customer_name
FROM api_test_logs
WHERE
    response_body->'address'->>'city' = 'Hyderabad';

-- Find customers with Active status
SELECT
    response_body->>'customerName' AS customer_name
FROM api_test_logs
WHERE
    response_body->'status' = 'Active';

-- Find API responses with HTTP status 200
SELECT
    endpoint 
FROM api_test_logs
WHERE
    response_status = 200;

-- Identify responses where the email key is missing
SELECT
    endpoint 
FROM api_test_logs
WHERE
    response_body->>'email' is null;

-- Identify customers whose phone is NULL
SELECT
    response_body->>'customerName' AS customer_name 
FROM api_test_logs
WHERE
    response_body->'contact'->>'phone' is null;

-- Find responses containing an error object
SELECT
    endpoint,
    response_body->'error' AS error_details
FROM api_test_logs
WHERE response_body ? 'error';

-- Find customers whose state is Telangana
SELECT
    response_body->>'customerName' AS customer_name 
FROM api_test_logs
WHERE
    response_body->'address'->>'state'='Telangana';
