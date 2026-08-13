-- Project: Shopping Mall DB Project
-- File: schema_current.sql
-- Purpose: Final database schema and seed data
-- DBMS: MySQL 8.x

DROP DATABASE IF EXISTS shopping_mall_db;

CREATE DATABASE shopping_mall_db
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_unicode_ci;

USE shopping_mall_db;

CREATE TABLE customers (
    customer_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_customers_phone
        CHECK (phone REGEXP '^[0-9]+$' OR phone IS NULL)
);

CREATE TABLE products (
    product_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_qty INT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_products_price
        CHECK (price > 0),

    CONSTRAINT chk_products_stock_qty
        CHECK (stock_qty >= 0)
);

CREATE TABLE orders (
    order_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(20) NOT NULL,

    CONSTRAINT fk_orders_customer_id
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id),

    CONSTRAINT chk_orders_order_status
        CHECK (order_status IN ('PAID', 'CANCELLED', 'SHIPPED'))
);

CREATE TABLE order_items (
    order_item_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_order_items_order_id
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id),

    CONSTRAINT fk_order_items_product_id
        FOREIGN KEY (product_id)
        REFERENCES products (product_id),

    CONSTRAINT chk_order_items_quantity
        CHECK (quantity >= 1),

    CONSTRAINT chk_order_items_unit_price
        CHECK (unit_price > 0)
);

INSERT INTO customers (
    customer_name,
    email,
    phone
) VALUES
('김현수', 'fo234345@naver.com', '01011111349'),
('김덕수', 'fo23200308@gmail.com', '01022222249'),
('김자권', 'dffog1974@gmail.com', '01047622349'),
('최너굴', 'fogwer9277@naver.com', '01023337405'),
('박지가', 'fog8192@naver.com', NULL);

INSERT INTO products (
    product_name,
    category,
    price,
    stock_qty
) VALUES
('상의', '패션', 10000, 30),
('하의', '패션', 20000, 40),
('이불', '침구', 50000, 10),
('전자레인지', '전자제품', 100000, 10),
('핸드폰', '전자제품', 1000000, 3),
('가방', '패션', 35000, 0),
('노트북', '전자제품', 1000000, 3),
('사과', '식품', 1000, 100);

INSERT INTO orders (
    customer_id,
    order_status
) VALUES
(1, 'PAID'),
(3, 'CANCELLED'),
(5, 'SHIPPED'),
(3, 'PAID'),
(2, 'PAID'),
(4, 'CANCELLED');

INSERT INTO order_items (
    order_id,
    product_id,
    quantity,
    unit_price
) VALUES
(1, 2, 3, 20000),
(1, 3, 2, 50000),
(2, 1, 4, 10000),
(2, 2, 1, 20000),
(2, 4, 1, 100000),
(3, 5, 1, 1000000),
(4, 8, 20, 1000),
(4, 3, 2, 50000),
(5, 2, 1, 20000),
(6, 4, 1, 100000),
(6, 7, 1, 1000000);

CREATE VIEW v_order_detail AS
SELECT 
    o.order_id,
    c.customer_id,
    c.customer_name,
    o.order_status,
    o.order_date,
    p.product_id,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_amount
FROM order_items oi
INNER JOIN orders o
    ON oi.order_id = o.order_id
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN products p
    ON oi.product_id = p.product_id;

CREATE VIEW v_order_summary AS
SELECT
    order_id,
    customer_id,
    customer_name,
    order_status,
    order_date,
    SUM(item_amount) AS order_total_amount
FROM v_order_detail
GROUP BY
    order_id,
    customer_id,
    customer_name,
    order_status,
    order_date;

CREATE VIEW v_customer_order_summary AS
SELECT
    customer_id,
    customer_name,
    COUNT(order_id) AS order_count,
    SUM(order_total_amount) AS customer_total_amount
FROM v_order_summary
GROUP BY
    customer_id,
    customer_name;

CREATE VIEW v_product_sales_summary AS
SELECT
    product_id,
    product_name,
    category,
    SUM(quantity) AS total_quantity,
    SUM(item_amount) AS total_sales_amount
FROM v_order_detail
GROUP BY
    product_id,
    product_name,
    category;

CREATE INDEX idx_orders_order_status
ON orders (order_status);

CREATE INDEX idx_orders_status_customer
ON orders (order_status, customer_id);

CREATE INDEX idx_products_category
ON products (category);

CREATE INDEX idx_products_price
ON products (price);

CREATE INDEX idx_products_product_name
ON products (product_name);

CREATE INDEX idx_order_items_order_product
ON order_items (order_id, product_id);

SHOW TABLES;

SHOW INDEX FROM customers;
SHOW INDEX FROM products;
SHOW INDEX FROM orders;
SHOW INDEX FROM order_items;