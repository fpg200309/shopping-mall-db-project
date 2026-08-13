-- Project: Shopping Mall DB Project
-- Day: 08
-- File: Day08_exists.sql
-- Topic: EXISTS / NOT EXISTS
-- DBMS: MySQL 8.x

USE shopping_mall_db;


-- 1. 주문한 적 있는 회원 조회
SELECT
    c.customer_id,
    c.customer_name,
    c.email
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
)
ORDER BY
    c.customer_id ASC;


-- 2. 주문한 적 없는 회원 조회
SELECT
    c.customer_id,
    c.customer_name,
    c.email
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
)
ORDER BY
    c.customer_id ASC;


-- 3. PAID 주문을 한 회원 조회
SELECT
    c.customer_id,
    c.customer_name,
    c.email
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
      AND o.order_status = 'PAID'
)
ORDER BY
    c.customer_id ASC;


-- 4. 주문상세가 존재하는 주문 조회
SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_date
FROM orders o
WHERE EXISTS (
    SELECT 1
    FROM order_items oi
    WHERE oi.order_id = o.order_id
)
ORDER BY
    o.order_id ASC;


-- 5. PAID 주문에서 팔린 적 있는 상품 조회
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM products p
WHERE EXISTS (
    SELECT 1
    FROM order_items oi
    INNER JOIN orders o
        ON oi.order_id = o.order_id
    WHERE oi.product_id = p.product_id
      AND o.order_status = 'PAID'
)
ORDER BY
    p.product_id ASC;


-- 6. PAID 주문을 한 회원 중, 주문상세가 실제로 존재하는 회원 조회
SELECT
    c.customer_id,
    c.customer_name,
    c.email
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM order_items oi
    INNER JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.customer_id = c.customer_id
      AND o.order_status = 'PAID'
)
ORDER BY
    c.customer_id ASC;


-- 7. PAID 주문에는 한 번도 포함된 적 없는 상품 조회
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    p.stock_qty
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items oi
    INNER JOIN orders o
        ON oi.order_id = o.order_id
    WHERE oi.product_id = p.product_id
      AND o.order_status = 'PAID'
)
ORDER BY
    p.product_id ASC;


-- 8. 주문상세에 한 번도 등장하지 않은 상품 조회
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price,
    p.stock_qty
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items oi
    WHERE oi.product_id = p.product_id
)
ORDER BY
    p.product_id ASC;


-- 9. CANCELLED 주문에 포함된 적 있는 상품 조회
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM products p
WHERE EXISTS (
    SELECT 1
    FROM order_items oi
    INNER JOIN orders o
        ON oi.order_id = o.order_id
    WHERE oi.product_id = p.product_id
      AND o.order_status = 'CANCELLED'
)
ORDER BY
    p.product_id ASC;


-- 10. PAID 주문에는 포함됐지만 CANCELLED 주문에는 포함된 적 없는 상품 조회
SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.price
FROM products p
WHERE EXISTS (
    SELECT 1
    FROM order_items oi
    INNER JOIN orders o
        ON oi.order_id = o.order_id
    WHERE oi.product_id = p.product_id
      AND o.order_status = 'PAID'
)
AND NOT EXISTS (
    SELECT 1
    FROM order_items oi
    INNER JOIN orders o
        ON oi.order_id = o.order_id
    WHERE oi.product_id = p.product_id
      AND o.order_status = 'CANCELLED'
)
ORDER BY
    p.product_id ASC;