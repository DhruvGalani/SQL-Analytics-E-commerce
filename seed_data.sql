-- ============================================
-- PROJECT 3: SQL E-commerce Analytics
-- File: seed_data.sql
-- Author: Dhruv Galani | TU Chemnitz
-- Run this file AFTER schema.sql
-- ============================================

USE ecommerce_db;

-- =====================
-- INSERT: Customers (20)
-- =====================
INSERT INTO customers (name, email, city, signup_date) VALUES
('Alice Johnson',    'alice@email.com',    'New York',    '2022-01-15'),
('Bob Smith',        'bob@email.com',      'Los Angeles', '2022-02-20'),
('Carol White',      'carol@email.com',    'Chicago',     '2022-03-10'),
('David Brown',      'david@email.com',    'Houston',     '2022-04-05'),
('Eva Martinez',     'eva@email.com',      'Phoenix',     '2022-05-18'),
('Frank Wilson',     'frank@email.com',    'San Antonio', '2022-06-22'),
('Grace Lee',        'grace@email.com',    'San Diego',   '2022-07-30'),
('Henry Taylor',     'henry@email.com',    'Dallas',      '2022-08-14'),
('Isla Anderson',    'isla@email.com',     'San Jose',    '2022-09-09'),
('Jack Thomas',      'jack@email.com',     'Austin',      '2022-10-03'),
('Karen Jackson',    'karen@email.com',    'Jacksonville','2022-11-17'),
('Liam Harris',      'liam@email.com',     'Columbus',    '2022-12-25'),
('Mia Martin',       'mia@email.com',      'Charlotte',   '2023-01-08'),
('Noah Garcia',      'noah@email.com',     'Indianapolis','2023-02-14'),
('Olivia Rodriguez', 'olivia@email.com',   'Seattle',     '2023-03-20'),
('Paul Lewis',       'paul@email.com',     'Denver',      '2023-04-11'),
('Quinn Walker',     'quinn@email.com',    'Nashville',   '2023-05-26'),
('Rachel Hall',      'rachel@email.com',   'Portland',    '2023-06-30'),
('Sam Allen',        'sam@email.com',      'Las Vegas',   '2023-07-19'),
('Tina Young',       'tina@email.com',     'Memphis',     '2023-08-05');

-- =====================
-- INSERT: Products (15)
-- =====================
INSERT INTO products (product_name, category, price, stock) VALUES
('Wireless Earbuds Pro',       'Electronics',    79.99,  150),
('Smart Watch Series 5',       'Electronics',   199.99,   80),
('Portable Charger 20000mAh',  'Electronics',    34.99,  200),
('Bluetooth Speaker',          'Electronics',    59.99,   95),
('Laptop Bag 15 inch',         'Accessories',    29.99,  300),
('USB-C Hub 7-in-1',           'Electronics',    45.99,  120),
('Mechanical Keyboard',        'Electronics',   109.99,   60),
('Gaming Mouse',               'Electronics',    49.99,   75),
('Webcam HD 1080p',            'Electronics',    69.99,   40),
('Desk Lamp LED',              'Home & Office',  24.99,  180),
('Notebook Set (5 pack)',      'Stationery',      9.99,  500),
('Pen Set Premium',            'Stationery',     14.99,  400),
('Cable Organizer',            'Accessories',    12.99,  250),
('Phone Stand Adjustable',     'Accessories',    18.99,  320),
('Screen Cleaning Kit',        'Accessories',     8.99,  600);

-- =====================
-- INSERT: Orders (30)
-- =====================
INSERT INTO orders (customer_id, order_date, status, total_amount) VALUES
(1,  '2023-01-10', 'Delivered', 159.98),
(2,  '2023-01-15', 'Delivered', 199.99),
(3,  '2023-02-03', 'Delivered',  79.99),
(4,  '2023-02-20', 'Delivered', 244.98),
(5,  '2023-03-05', 'Delivered',  94.98),
(6,  '2023-03-18', 'Shipped',   109.99),
(7,  '2023-04-01', 'Delivered', 199.98),
(8,  '2023-04-22', 'Delivered',  34.99),
(9,  '2023-05-10', 'Cancelled',  59.99),
(10, '2023-05-25', 'Delivered', 329.97),
(11, '2023-06-08', 'Delivered',  79.99),
(12, '2023-06-19', 'Delivered', 154.98),
(13, '2023-07-04', 'Shipped',    69.99),
(14, '2023-07-15', 'Delivered',  44.98),
(15, '2023-08-01', 'Delivered', 259.98),
(16, '2023-08-20', 'Delivered',  49.99),
(17, '2023-09-05', 'Delivered', 139.98),
(18, '2023-09-22', 'Pending',    24.99),
(19, '2023-10-10', 'Delivered', 189.97),
(20, '2023-10-28', 'Delivered',  79.99),
(1,  '2023-11-11', 'Delivered', 199.99),
(3,  '2023-11-25', 'Delivered', 109.98),
(5,  '2023-12-01', 'Delivered',  94.97),
(7,  '2023-12-15', 'Delivered', 279.98),
(2,  '2024-01-08', 'Delivered', 159.98),
(4,  '2024-01-20', 'Shipped',    59.99),
(6,  '2024-02-05', 'Delivered', 199.99),
(8,  '2024-02-18', 'Delivered',  84.98),
(10, '2024-03-03', 'Delivered', 349.97),
(12, '2024-03-15', 'Delivered', 129.98);

-- =====================
-- INSERT: Order Items (40)
-- =====================
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,  1,  1, 79.99), (1,  10, 1, 24.99), (1,  11, 5,  9.99),
(2,  2,  1,199.99),
(3,  1,  1, 79.99),
(4,  2,  1,199.99), (4,  3,  1, 34.99),
(5,  4,  1, 59.99), (5,  14, 1, 18.99),
(6,  7,  1,109.99),
(7,  2,  1,199.99), (7,  5,  1, 29.99),
(8,  3,  1, 34.99),
(9,  4,  1, 59.99),
(10, 2,  1,199.99), (10, 1,  1, 79.99), (10, 3,  1, 34.99),
(11, 1,  1, 79.99),
(12, 6,  1, 45.99), (12, 7,  1,109.99),
(13, 9,  1, 69.99),
(14, 13, 2, 12.99), (14, 14, 1, 18.99),
(15, 2,  1,199.99), (15, 5,  2, 29.99),
(16, 8,  1, 49.99),
(17, 7,  1,109.99), (17, 14, 1, 18.99),
(18, 10, 1, 24.99),
(19, 1,  1, 79.99), (19, 6,  1, 45.99), (19, 13, 1, 12.99),
(20, 1,  1, 79.99),
(21, 2,  1,199.99),
(22, 7,  1,109.99), (22, 14, 1, 18.99),
(25, 1,  1, 79.99), (25, 5,  1, 29.99),
(29, 2,  1,199.99), (29, 1,  1, 79.99), (29, 3,  1, 34.99);

-- =====================
-- INSERT: Reviews (20)
-- =====================
INSERT INTO reviews (product_id, customer_id, rating, review_text, review_date) VALUES
(1,  1,  5, 'Excellent earbuds! Sound quality is amazing.',           '2023-01-20'),
(1,  3,  4, 'Good earbuds, battery could be better.',                 '2023-03-10'),
(2,  2,  5, 'Best smartwatch I have ever used. Love it!',             '2023-01-25'),
(2,  4,  3, 'Okay watch. Screen is good but app is slow.',            '2023-02-28'),
(2, 10,  2, 'Disappointed. Battery drains too fast.',                 '2023-06-01'),
(3,  8,  5, 'Great charger! Fast charging and compact.',              '2023-05-01'),
(4,  5,  4, 'Good speaker, loud sound. Happy with purchase.',         '2023-03-15'),
(5,  7,  5, 'Perfect laptop bag. Fits everything perfectly.',         '2023-04-10'),
(6,  9,  4, 'USB hub works great. All ports function well.',          '2023-05-20'),
(7,  6,  5, 'Amazing keyboard! Typing feels so satisfying.',          '2023-03-25'),
(7, 12,  4, 'Good keyboard but a bit loud for office use.',           '2023-06-25'),
(8, 16,  5, 'Perfect gaming mouse. Very responsive and comfortable.', '2023-08-28'),
(9, 13,  4, 'Clear webcam. Easy setup. Works well for video calls.',  '2023-07-15'),
(10, 18, 3, 'Decent lamp but brightness could be higher.',            '2023-09-30'),
(11,  1, 5, 'Great notebooks! Good quality paper.',                   '2023-01-22'),
(1,  15, 5, 'Superb earbuds! Worth every penny.',                     '2023-08-10'),
(2,  19, 4, 'Nice watch with many features. Recommended.',            '2023-10-15'),
(3,  20, 5, 'Fast charging! Very compact and portable.',              '2023-11-01'),
(7,  17, 5, 'Best keyboard ever! Clicky and satisfying.',             '2023-09-10'),
(4,  11, 2, 'Sound quality dropped after 1 month. Not happy.',        '2023-06-15');

SELECT 'Sample data inserted successfully!' AS Status;
SELECT 'Customers: ' AS Info, COUNT(*) AS Count FROM customers
UNION ALL SELECT 'Products: ',  COUNT(*) FROM products
UNION ALL SELECT 'Orders: ',    COUNT(*) FROM orders
UNION ALL SELECT 'Order Items: ', COUNT(*) FROM order_items
UNION ALL SELECT 'Reviews: ',   COUNT(*) FROM reviews;
