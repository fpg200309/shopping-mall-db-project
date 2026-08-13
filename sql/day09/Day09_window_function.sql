-- Project: Shopping Mall DB Project
-- Day: 09
-- File: Day09_window_function.sql
-- Topic: Window Function
-- DBMS: MySQL 8.x

USE shopping_mall_db;


-- 1. 상품 가격 순위 조회
SELECT
    product_id,
    product_name,
    category,
    price,
    RANK() OVER (
        ORDER BY price DESC
    ) AS price_rank
FROM products
ORDER BY
    price_rank ASC,
    product_id ASC;


-- 2. 상품 가격 순번 조회
SELECT
    product_id,
    product_name,
    category,
    price,
    ROW_NUMBER() OVER (
        ORDER BY price DESC
    ) AS row_num
FROM products
ORDER BY
    row_num ASC;


-- 3. 상품 가격이 전체 평균보다 비싼지 비교
SELECT
    product_id,
    product_name,
    category,
    price,
    AVG(price) OVER () AS avg_price,
    price - AVG(price) OVER () AS price_diff
FROM products
ORDER BY
    price_diff DESC;


-- 4. 카테고리별 평균 가격 비교
SELECT
    product_id,
    product_name,
    category,
    price,
    AVG(price) OVER (
        PARTITION BY category
    ) AS category_avg_price,
    price - AVG(price) OVER (
        PARTITION BY category
    ) AS price_diff_from_category_avg
FROM products
ORDER BY
    category ASC,
    price_diff_from_category_avg DESC;


-- 5. 상품 가격 누적합 조회
SELECT
    product_id,
    product_name,
    category,
    price,
    SUM(price) OVER (
        ORDER BY price DESC, product_id ASC
    ) AS cumulative_price
FROM products
ORDER BY
    price DESC,
    product_id ASC;


-- 6. 카테고리별 가격 누적합 조회
SELECT
    product_id,
    product_name,
    category,
    price,
    SUM(price) OVER (
        PARTITION BY category
        ORDER BY price DESC, product_id ASC
    ) AS category_cumulative_price
FROM products
ORDER BY
    category ASC,
    price DESC,
    product_id ASC;


-- 7. 카테고리별 가격 순위 조회
SELECT
    product_id,
    product_name,
    category,
    price,
    RANK() OVER (
        PARTITION BY category
        ORDER BY price DESC
    ) AS category_price_rank
FROM products
ORDER BY
    category ASC,
    category_price_rank ASC,
    product_id ASC;


-- 8. 주문별 총 주문금액과 전체 주문금액 비교
SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    SUM(oi.quantity * oi.unit_price) AS order_total_amount,
    SUM(SUM(oi.quantity * oi.unit_price)) OVER () AS total_order_amount
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    o.customer_id,
    o.order_status
ORDER BY
    o.order_id ASC;


-- 9. 회원별 총 구매금액과 전체 구매금액 비교
SELECT 
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS customer_total_amount,
    SUM(SUM(oi.quantity * oi.unit_price)) OVER () AS total_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY
    customer_total_amount DESC,
    c.customer_id ASC;


-- 10. 회원별 총 구매금액 순위 조회
SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS customer_total_amount,
    RANK() OVER (
        ORDER BY SUM(oi.quantity * oi.unit_price) DESC
    ) AS customer_amount_rank
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY 
    c.customer_id,
    c.customer_name
ORDER BY
    customer_amount_rank ASC,
    c.customer_id ASC;