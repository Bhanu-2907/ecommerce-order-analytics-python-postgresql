-- E-Commerce Order & Customer Analytics (PostgreSQL)

-- 1. Customers table
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT CHECK (age > 0),
    phone_number VARCHAR(15),
    email VARCHAR(50) UNIQUE NOT NULL
);

INSERT INTO customers (customer_id, name, age, phone_number, email)
VALUES
    (1, 'Rahul Sharma', 25, '9876543210', 'rahul@gmail.com'),
    (2, 'Priya Reddy', 23, '9876543211', 'priya@gmail.com'),
    (3, 'Kiran Kumar', 28, '9876543212', 'kiran@gmail.com'),
    (4, 'Sneha Patel', 24, '9876543213', 'sneha@gmail.com'),
    (5, 'Arjun Rao', 30, '9876543214', 'arjun@gmail.com'),
    (6, 'Divya Sharma', 26, '9876543215', 'divya@gmail.com'),
    (7, 'Vijay Kumar', 32, '9876543216', 'vijay@gmail.com'),
    (8, 'Ananya Reddy', 22, '9876543217', 'ananya@gmail.com'),
    (9, 'Rohit Verma', 27, '9876543218', 'rohit@gmail.com'),
    (10, 'Pooja Singh', 29, '9876543219', 'pooja@gmail.com'),
    (11, 'Sandeep Rao', 35, '9876543220', 'sandeep@gmail.com'),
    (12, 'Meena Devi', 31, '9876543221', 'meena@gmail.com'),
    (13, 'Varun Teja', 24, '9876543222', 'varun@gmail.com'),
    (14, 'Keerthi Reddy', 27, '9876543223', 'keerthi@gmail.com'),
    (15, 'Naveen Kumar', 33, '9876543224', 'naveen@gmail.com')
ON CONFLICT (customer_id) DO NOTHING;

-- 2. Products table
CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    rating NUMERIC(3, 1),
    price NUMERIC(10, 2) NOT NULL
);

INSERT INTO products (product_id, name, rating, price)
VALUES
    (1, 'Laptop', 4.5, 55000.00),
    (2, 'Smartphone', 4.8, 25000.00),
    (3, 'Headphones', 4.2, 1999.99),
    (4, 'Keyboard', 3.9, 1499.50),
    (5, 'Mouse', 4.1, 799.99),
    (6, 'Monitor', 4.6, 12500.00),
    (7, 'Smartwatch', 4.3, 4999.00),
    (8, 'Tablet', 4.4, 18000.00),
    (9, 'Bluetooth Speaker', 4.0, 2499.99),
    (10, 'Power Bank', 3.8, 1299.00),
    (11, 'Gaming Laptop', 4.9, 85000.00),
    (12, 'Webcam', 3.7, 1899.00),
    (13, 'Printer', 4.2, 7500.00),
    (14, 'External SSD', 4.7, 5999.99),
    (15, 'USB Hub', 3.5, 899.00)
ON CONFLICT (product_id) DO NOTHING;

-- 3. Orders table
CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending'
);

INSERT INTO orders (order_id, customer_id, order_date, order_status)
VALUES
    (301, 1, '2026-01-05', 'Delivered'),
    (302, 2, '2026-01-06', 'Pending'),
    (303, 3, '2026-01-07', 'Shipped'),
    (304, 4, '2026-01-08', 'Processing'),
    (305, 5, '2026-01-09', 'Delivered'),
    (306, 6, '2026-01-10', 'Cancelled'),
    (307, 7, '2026-01-11', 'Delivered'),
    (308, 8, '2026-01-12', 'Pending'),
    (309, 9, '2026-01-13', 'Shipped'),
    (310, 10, '2026-01-14', 'Processing'),
    (311, 1, '2026-01-15', 'Delivered'),
    (312, 2, '2026-01-16', 'Cancelled'),
    (313, 3, '2026-01-17', 'Delivered'),
    (314, 4, '2026-01-18', 'Pending'),
    (315, 5, '2026-01-19', 'Shipped'),
    (316, 11, '2026-01-20', 'Delivered'),
    (317, 12, '2026-01-21', 'Processing'),
    (318, 13, '2026-01-22', 'Pending'),
    (319, 14, '2026-01-23', 'Delivered'),
    (320, 15, '2026-01-24', 'Shipped')
ON CONFLICT (order_id) DO NOTHING;

-- 4. Order items table
CREATE TABLE IF NOT EXISTS order_items (
    item_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL,
    subtotal NUMERIC(10, 2) NOT NULL
);

INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price, subtotal)
VALUES
    (401, 301, 1, 1, 55000.00, 55000.00),
    (402, 301, 3, 2, 1999.99, 3999.98),
    (403, 302, 2, 1, 25000.00, 25000.00),
    (404, 302, 5, 2, 799.99, 1599.98),
    (405, 303, 4, 1, 1499.50, 1499.50),
    (406, 303, 6, 1, 12500.00, 12500.00),
    (407, 304, 7, 2, 4999.00, 9998.00),
    (408, 305, 8, 1, 18000.00, 18000.00),
    (409, 305, 9, 2, 2499.99, 4999.98),
    (410, 306, 10, 1, 1299.00, 1299.00),
    (411, 307, 11, 1, 85000.00, 85000.00),
    (412, 308, 12, 2, 1899.00, 3798.00),
    (413, 309, 13, 1, 7500.00, 7500.00),
    (414, 310, 14, 2, 5999.99, 11999.98),
    (415, 311, 15, 3, 899.00, 2697.00),
    (416, 312, 1, 1, 55000.00, 55000.00),
    (417, 313, 2, 2, 25000.00, 50000.00),
    (418, 314, 3, 3, 1999.99, 5999.97),
    (419, 315, 4, 2, 1499.50, 2999.00),
    (420, 316, 5, 4, 799.99, 3199.96)
ON CONFLICT (item_id) DO NOTHING;

-- 5. Payment table
CREATE TABLE IF NOT EXISTS payment (
    payment_id INT PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    payment_date DATE NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    amount NUMERIC(10, 2) NOT NULL,
    payment_status VARCHAR(30) DEFAULT 'Pending',
    transaction_id VARCHAR(50) UNIQUE
);

INSERT INTO payment (payment_id, order_id, payment_date, payment_method, amount, payment_status, transaction_id)
VALUES
    (501, 301, '2026-01-05', 'UPI', 58999.98, 'Paid', 'TXN1001'),
    (502, 302, '2026-01-06', 'Credit Card', 26599.98, 'Paid', 'TXN1002'),
    (503, 303, '2026-01-07', 'Debit Card', 13999.50, 'Paid', 'TXN1003'),
    (504, 304, '2026-01-08', 'UPI', 9998.00, 'Pending', 'TXN1004'),
    (505, 305, '2026-01-09', 'Net Banking', 22999.98, 'Paid', 'TXN1005'),
    (506, 306, '2026-01-10', 'Cash', 1299.00, 'Failed', 'TXN1006'),
    (507, 307, '2026-01-11', 'Credit Card', 85000.00, 'Paid', 'TXN1007'),
    (508, 308, '2026-01-12', 'UPI', 3798.00, 'Paid', 'TXN1008'),
    (509, 303, '2026-01-13', 'Debit Card', 7500.00, 'Paid', 'TXN1009'),
    (510, 310, '2026-01-14', 'UPI', 11999.98, 'Pending', 'TXN1010'),
    (511, 311, '2026-01-15', 'Credit Card', 2697.00, 'Paid', 'TXN1011'),
    (512, 305, '2026-01-16', 'Net Banking', 55000.00, 'Refunded', 'TXN1012'),
    (513, 313, '2026-01-17', 'UPI', 50000.00, 'Paid', 'TXN1013'),
    (514, 314, '2026-01-18', 'Debit Card', 5999.97, 'Paid', 'TXN1014'),
    (515, 315, '2026-01-19', 'Cash', 2999.00, 'Failed', 'TXN1015'),
    (516, 315, '2026-01-20', 'UPI', 3199.96, 'Paid', 'TXN1016'),
    (517, 317, '2026-01-21', 'Credit Card', 12500.00, 'Paid', 'TXN1017'),
    (518, 318, '2026-01-22', 'Net Banking', 4999.00, 'Pending', 'TXN1018'),
    (519, 319, '2026-01-23', 'UPI', 36000.00, 'Paid', 'TXN1019'),
    (520, 320, '2026-01-24', 'Debit Card', 2499.99, 'Paid', 'TXN1020')
ON CONFLICT (payment_id) DO NOTHING;

-- Analytical Queries

-- 1. Customer order and payment details
SELECT
    c.name AS customer_name,
    o.order_id,
    o.order_date,
    o.order_status,
    p.payment_method,
    p.amount,
    p.payment_status
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payment p ON o.order_id = p.order_id
ORDER BY o.order_id ASC;

-- 2. Total orders and paid spending per customer
SELECT
    c.customer_id,
    c.name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(p.amount) AS total_spending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payment p ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid'
GROUP BY c.customer_id, c.name
ORDER BY total_spending DESC;

-- 3. High-value customers (paid spend > 50,000)
SELECT
    c.customer_id,
    c.name,
    SUM(p.amount) AS total_payments,
    COUNT(p.transaction_id) AS number_of_transactions
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payment p ON o.order_id = p.order_id
WHERE p.payment_status = 'Paid'
GROUP BY c.customer_id, c.name
HAVING SUM(p.amount) > 50000
ORDER BY total_payments DESC;

-- 4. Top 5 best-selling products by units sold and revenue
SELECT
    p.product_id,
    p.name,
    SUM(oi.quantity) AS total_quantity,
    SUM(oi.subtotal) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
ORDER BY total_quantity DESC, total_revenue DESC
LIMIT 5;

-- 5. Payment method success rate and revenue
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    COUNT(CASE WHEN payment_status = 'Paid' THEN 1 END) AS paid_transactions,
    ROUND(COUNT(CASE WHEN payment_status = 'Paid' THEN 1 END) * 100.0 / COUNT(*), 2) AS success_rate_pct,
    COALESCE(SUM(CASE WHEN payment_status = 'Paid' THEN amount END), 0) AS collected_revenue
FROM payment
GROUP BY payment_method
ORDER BY collected_revenue DESC;

-- 6. Order status breakdown
SELECT
    o.order_status,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(oi.subtotal), 0) AS gross_order_value
FROM orders o
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_status
ORDER BY total_orders DESC;

-- 7. Repeat customers with more than 1 order
SELECT
    c.customer_id,
    c.name,
    c.email,
    COUNT(o.order_id) AS order_count
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name, c.email
HAVING COUNT(o.order_id) > 1
ORDER BY order_count DESC, c.name ASC;

-- 8. Products priced above catalog average
SELECT
    product_id,
    name,
    rating,
    price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- 9. Customer loyalty tier segmentation
WITH customer_totals AS (
    SELECT
        c.customer_id,
        c.name,
        COALESCE(SUM(p.amount), 0) AS total_paid
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    LEFT JOIN payment p ON o.order_id = p.order_id AND p.payment_status = 'Paid'
    GROUP BY c.customer_id, c.name
)
SELECT
    customer_id,
    name,
    total_paid,
    CASE
        WHEN total_paid >= 50000 THEN 'Platinum'
        WHEN total_paid >= 20000 THEN 'Gold'
        WHEN total_paid > 0 THEN 'Silver'
        ELSE 'Inactive'
    END AS loyalty_tier
FROM customer_totals
ORDER BY total_paid DESC, customer_id ASC;
