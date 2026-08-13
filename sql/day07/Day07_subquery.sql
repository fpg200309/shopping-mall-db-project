-- Project: Shopping Mall DB Project
-- Day: 07
-- File: Day07_subquery.sql
-- Topic: Subquery
-- DBMS: MySQL 8.x

USE shopping_mall_db;


-- 1. 평균 가격보다 비싼 상품 조회
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM products p
WHERE p.price > (
    SELECT AVG(price)
    FROM products
)
ORDER BY
    p.price DESC;


-- 2. 평균 가격보다 저렴한 상품 조회
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM products p
WHERE p.price < (
    SELECT AVG(price)
    FROM products
)
ORDER BY
    p.price ASC;


-- 3. 가장 비싼 상품 가격과 같은 상품 조회
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM products p
WHERE p.price = (
    SELECT MAX(price)
    FROM products
)
ORDER BY
    p.product_id ASC;


-- 4. 가장 저렴한 상품 가격과 같은 상품 조회
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM products p
WHERE p.price = (
    SELECT MIN(price)
    FROM products
)
ORDER BY
    p.product_id ASC;


-- 5. 주문한 적 있는 회원 조회
SELECT
    c.customer_id,
    c.customer_name,
    c.email
FROM customers c
WHERE c.customer_id IN (
    SELECT o.customer_id
    FROM orders o
)
ORDER BY
    c.customer_id ASC;


-- 6. 주문한 적 없는 회원 조회
SELECT
    c.customer_id,
    c.customer_name,
    c.email
FROM customers c
WHERE c.customer_id NOT IN (
    SELECT o.customer_id
    FROM orders o
)
ORDER BY
    c.customer_id ASC;


-- 7. PAID 주문을 한 회원 조회
SELECT
    c.customer_id,
    c.customer_name,
    c.email
FROM customers c
WHERE c.customer_id IN (
    SELECT o.customer_id
    FROM orders o
    WHERE o.order_status = 'PAID'
)
ORDER BY
    c.customer_id ASC;


-- 8. CANCELLED 주문을 한 회원 조회
SELECT
    c.customer_id,
    c.customer_name,
    c.email
FROM customers c
WHERE c.customer_id IN (
    SELECT o.customer_id
    FROM orders o
    WHERE o.order_status = 'CANCELLED'
)
ORDER BY
    c.customer_id ASC;


-- 9. SHIPPED 주문을 한 회원 조회
SELECT
    c.customer_id,
    c.customer_name,
    c.email
FROM customers c
WHERE c.customer_id IN (
    SELECT o.customer_id
    FROM orders o
    WHERE o.order_status = 'SHIPPED'
)
ORDER BY
    c.customer_id ASC;


-- 10. 주문상세 금액이 평균 주문상세 금액보다 큰 주문상세 조회
SELECT
    oi.order_item_id,
    oi.order_id,
    oi.product_id,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_amount
FROM order_items oi
WHERE oi.quantity * oi.unit_price > (
    SELECT AVG(quantity * unit_price)
    FROM order_items
)
ORDER BY
    item_amount DESC;