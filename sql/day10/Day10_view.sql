-- Project: Shopping Mall DB Project
-- Day: 10
-- File: Day10_view.sql
-- Topic: VIEW
-- DBMS: MySQL 8.x

USE shopping_mall_db;


-- =========================================================
-- 0. 기존 VIEW 삭제
-- 주의: 참조하는 VIEW부터 먼저 삭제
-- =========================================================

DROP VIEW IF EXISTS v_product_sales_summary;
DROP VIEW IF EXISTS v_customer_order_summary;
DROP VIEW IF EXISTS v_order_summary;
DROP VIEW IF EXISTS v_order_detail;


-- =========================================================
-- 1. 주문상세 VIEW 만들기
-- 기준: 주문상세 1줄
-- =========================================================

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


-- =========================================================
-- 2. 주문별 요약 VIEW 만들기
-- 기준: 주문 1건
-- =========================================================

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


-- =========================================================
-- 3. 회원별 구매요약 VIEW 만들기
-- 기준: 회원 1명
-- =========================================================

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


-- =========================================================
-- 4. 상품별 판매요약 VIEW 만들기
-- 기준: 상품 1개
-- =========================================================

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


-- =========================================================
-- 5. VIEW 조회 확인
-- =========================================================

SELECT *
FROM v_order_detail;

SELECT *
FROM v_order_summary;

SELECT *
FROM v_customer_order_summary;

SELECT *
FROM v_product_sales_summary;


-- =========================================================
-- 6. 상품별 매출 순위 조회
-- =========================================================

SELECT 
    product_id,
    product_name,
    category,
    total_quantity,
    total_sales_amount,
    RANK() OVER (
        ORDER BY total_sales_amount DESC
    ) AS sales_rank
FROM v_product_sales_summary
ORDER BY
    total_sales_amount DESC,
    product_id ASC;