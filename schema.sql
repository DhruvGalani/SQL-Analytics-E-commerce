-- ============================================
-- PROJECT 3: SQL E-commerce Analytics
-- File: schema.sql
-- Author: Dhruv Galani | TU Chemnitz
-- Run this file first to create the database
-- ============================================

CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

-- Table 1: Customers
CREATE TABLE customers (
    customer_id   INT AUTO_INCREMENT PRIMARY KEY,
    name          VARCHAR(100) NOT NULL,
    email         VARCHAR(150) UNIQUE NOT NULL,
    city          VARCHAR(80),
    signup_date   DATE DEFAULT (CURDATE())
);

-- Table 2: Products
CREATE TABLE products (
    product_id    INT AUTO_INCREMENT PRIMARY KEY,
    product_name  VARCHAR(200) NOT NULL,
    category      VARCHAR(80),
    price         DECIMAL(10,2) NOT NULL,
    stock         INT DEFAULT 0
);

-- Table 3: Orders
CREATE TABLE orders (
    order_id      INT AUTO_INCREMENT PRIMARY KEY,
    customer_id   INT,
    order_date    DATE DEFAULT (CURDATE()),
    status        ENUM('Pending','Shipped','Delivered','Cancelled') DEFAULT 'Pending',
    total_amount  DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Table 4: Order Items
CREATE TABLE order_items (
    item_id       INT AUTO_INCREMENT PRIMARY KEY,
    order_id      INT,
    product_id    INT,
    quantity      INT NOT NULL DEFAULT 1,
    unit_price    DECIMAL(10,2),
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Table 5: Reviews
CREATE TABLE reviews (
    review_id     INT AUTO_INCREMENT PRIMARY KEY,
    product_id    INT,
    customer_id   INT,
    rating        TINYINT CHECK (rating BETWEEN 1 AND 5),
    review_text   TEXT,
    review_date   DATE DEFAULT (CURDATE()),
    FOREIGN KEY (product_id)  REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

SELECT 'Database and all 5 tables created successfully!' AS Status;
