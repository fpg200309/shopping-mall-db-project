-- Project: Shopping Mall DB Project
-- Day: 04
-- File: Day04_join.sql
-- Topic: JOIN
-- DBMS: MySQL 8.x

USE shopping_mall_db;

-- 1. 주문 + 회원 정보 조회
SELECT
    o.order_id,
    o.customer_id,
    c.customer_name,
    c.email,
    o.order_status,
    o.order_date
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_id ASC;


-- 2. 주문상세 + 상품 정보 조회
SELECT
    oi.order_item_id,
    oi.order_id,
    oi.product_id,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price
FROM order_items oi
INNER JOIN products p
    ON oi.product_id = p.product_id
ORDER BY oi.order_item_id ASC;


-- 3. 주문상세 금액 포함 조회
SELECT
    oi.order_item_id,
    oi.order_id,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_amount
FROM order_items oi
INNER JOIN products p
    ON oi.product_id = p.product_id
ORDER BY item_amount DESC;


-- 4. 주문 + 주문상세 조회
SELECT
    o.order_id,
    o.order_status,
    o.order_date,
    oi.order_item_id,
    oi.product_id,
    oi.quantity,
    oi.unit_price
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
ORDER BY
    o.order_id ASC,
    oi.order_item_id ASC;


-- 5. 회원 + 주문 + 주문상세 조회
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_status,
    oi.order_item_id,
    oi.product_id,
    oi.quantity,
    oi.unit_price
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
ORDER BY
    c.customer_id ASC,
    o.order_id ASC,
    oi.order_item_id ASC;


-- 6. 전체 주문 상세 내역 조회
SELECT
    o.order_id,
    c.customer_name,
    c.email,
    o.order_status,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
ORDER BY
    o.order_id ASC,
    p.product_name ASC;


-- 7. PAID 주문의 상세 내역 조회
SELECT
    o.order_id,
    c.customer_name,
    o.order_status,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'PAID'
ORDER BY
    o.order_id ASC,
    item_amount DESC;


-- 8. CANCELLED 주문의 상세 내역 조회
SELECT
    o.order_id,
    c.customer_name,
    o.order_status,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_amount
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'CANCELLED'
ORDER BY o.order_id ASC;


-- 9. customer_id = 3 회원의 주문 상세 조회
SELECT 
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_status,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
WHERE c.customer_id = 3
ORDER BY 
    o.order_id ASC,
    item_amount DESC;


-- 10. 전자제품 주문 상세 조회
SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_amount
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
INNER JOIN customers c
    ON o.customer_id = c.customer_id
WHERE p.category = '전자제품'
ORDER BY item_amount DESC;


-- 11. 주문상세 금액이 100,000원 이상인 주문 상세 조회
SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_amount
FROM order_items oi
INNER JOIN orders o
    ON oi.order_id = o.order_id
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN products p
    ON oi.product_id = p.product_id
WHERE oi.quantity * oi.unit_price >= 100000
ORDER BY item_amount DESC;


-- 12. 주문 내역을 보기 좋은 형태로 조회
SELECT
    o.order_id,
    o.order_date,
    c.customer_name,
    c.email,
    o.order_status,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_amount
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN customers c
    ON o.customer_id = c.customer_id
INNER JOIN products p
    ON oi.product_id = p.product_id
ORDER BY
    o.order_date DESC,
    o.order_id ASC;