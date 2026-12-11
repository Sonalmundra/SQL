-- https://datavidhya.com/coding-problems/questionDetails/question/duplicate-record-identification/

CREATE TABLE customers (
    customer_id INT,
    email VARCHAR(255),
    name VARCHAR(100),
    phone VARCHAR(50),
    updated_at DATE
);

INSERT INTO customers (customer_id, email, name, phone, updated_at) VALUES
(3, 'bob@example.com', 'Bob Brown', '555-2002', '2024-01-05'),
(5, 'bob@example.com', 'Bob B', '555-2002', '2024-01-25'),
(6, 'david@example.com', 'David D', '555-4004', '2024-01-12'),
(8, 'eve@example.com', 'Eve E', '555-5005', '2024-01-08'),
(11, 'bob@example.com', 'Bob Beta', '555-2002', '2024-01-28'),
(16, 'david@example.com', 'David Davis', '555-4004', '2024-01-22'),
(21, NULL, 'Unknown', '555-0012', '2024-01-17');

WITH cte AS (
    SELECT
        customer_id,
        email,
        name,
        phone,
        updated_at,
        ROW_NUMBER() OVER (
            PARTITION BY email
            ORDER BY updated_at DESC, customer_id ASC
        ) AS rk
    FROM customers
)
SELECT
    customer_id,
    email,
    name,
    phone,
    updated_at,
    CASE
        WHEN email IS NULL OR email = '' THEN 0
        WHEN rk = 1 THEN 0
        ELSE 1
    END AS is_duplicate
FROM cte
ORDER BY customer_id;
