-- Project: Shopping Mall DB Project
-- Day: 06
-- File: Day06_having.sql
-- Topic: HAVING
-- DBMS: MySQL 8.x

USE shopping_mall_db;

-- 1. 주문 건수가 2건 이상인 회원 조회
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS order_count
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING COUNT(o.order_id) >= 2
ORDER BY
    order_count DESC;


-- 2. 총 구매금액이 100,000원 이상인 회원 조회
-- CANCELLED 주문도 포함
SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_purchase_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING SUM(oi.quantity * oi.unit_price) >= 100000
ORDER BY
    total_purchase_amount DESC;


-- 3. 취소 주문 제외 후 총 구매금액이 100,000원 이상인 회원 조회
SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_purchase_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status <> 'CANCELLED'
GROUP BY
    c.customer_id,
    c.customer_name
HAVING SUM(oi.quantity * oi.unit_price) >= 100000
ORDER BY
    total_purchase_amount DESC;


-- 4. 총 판매수량이 3개 이상인 상품 조회
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name
HAVING SUM(oi.quantity) >= 3
ORDER BY
    total_quantity DESC;


-- 5. 총 매출이 100,000원 이상인 상품 조회
SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_sales_amount
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name
HAVING SUM(oi.quantity * oi.unit_price) >= 100000
ORDER BY
    total_sales_amount DESC;


-- 6. 총 매출이 100,000원 이상인 카테고리 조회
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_sales_amount
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.category
HAVING SUM(oi.quantity * oi.unit_price) >= 100000
ORDER BY
    total_sales_amount DESC;


-- 7. 총 주문금액이 100,000원 이상인 주문 조회
SELECT
    o.order_id,
    o.order_status,
    SUM(oi.quantity * oi.unit_price) AS order_total_amount
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    o.order_status
HAVING SUM(oi.quantity * oi.unit_price) >= 100000
ORDER BY
    order_total_amount DESC;


-- 8. 상품 종류 수가 2개 이상인 주문 조회
SELECT
    o.order_id,
    o.order_status,
    COUNT(oi.order_item_id) AS product_type_count
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    o.order_status
HAVING COUNT(oi.order_item_id) >= 2
ORDER BY
    product_type_count DESC,
    o.order_id ASC;


-- 9. 주문상태별 주문 건수가 2건 이상인 상태 조회
SELECT
    o.order_status,
    COUNT(o.order_id) AS order_count
FROM orders o
GROUP BY
    o.order_status
HAVING COUNT(o.order_id) >= 2
ORDER BY
    order_count DESC;


-- 10. 평균 상품 가격이 50,000원 이상인 카테고리 조회
SELECT
    p.category,
    AVG(p.price) AS avg_price
FROM products p
GROUP BY
    p.category
HAVING AVG(p.price) >= 50000
ORDER BY
    avg_price DESC;