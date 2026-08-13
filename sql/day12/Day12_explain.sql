-- Project: Shopping Mall DB Project
-- Day: 12
-- File: Day12_explain.sql
-- Topic: EXPLAIN
-- DBMS: MySQL 8.x

USE shopping_mall_db;

-- =========================================================
-- 1. 카테고리 조건 조회 실행계획
-- idx_products_category 인덱스 확인
-- =========================================================

EXPLAIN
SELECT
    product_id,
    product_name,
    category,
    price,
    stock_qty
FROM products
WHERE category = '패션';


-- =========================================================
-- 2. 주문상태 조건 조회 실행계획
-- idx_orders_order_status 또는 idx_orders_status_customer 확인
-- =========================================================

EXPLAIN
SELECT
    order_id,
    customer_id,
    order_status,
    order_date
FROM orders
WHERE order_status = 'PAID';


-- =========================================================
-- 3. 주문상태 + 회원번호 조건 조회 실행계획
-- 복합 인덱스 idx_orders_status_customer 확인
-- =========================================================

EXPLAIN
SELECT
    order_id,
    customer_id,
    order_status,
    order_date
FROM orders
WHERE order_status = 'PAID'
  AND customer_id = 3;


-- =========================================================
-- 4. 주문상세 복합 인덱스 실행계획
-- idx_order_items_order_product 확인
-- =========================================================

EXPLAIN
SELECT
    order_item_id,
    order_id,
    product_id,
    quantity,
    unit_price
FROM order_items
WHERE order_id = 1
  AND product_id = 2;


-- =========================================================
-- 5. 가격 범위 조건 조회 실행계획
-- idx_products_price 확인
-- type = range 확인
-- =========================================================

EXPLAIN
SELECT
    product_id,
    product_name,
    category,
    price,
    stock_qty
FROM products
WHERE price >= 50000;


-- =========================================================
-- 6. 인덱스를 타기 어려운 LIKE 조건 실행계획
-- 앞에 %가 붙으면 일반 인덱스 사용이 어려움
-- =========================================================

EXPLAIN
SELECT
    product_id,
    product_name,
    category,
    price,
    stock_qty
FROM products
WHERE product_name LIKE '%폰%';


-- =========================================================
-- 7. ORDER BY 실행계획
-- 데이터가 적으면 인덱스가 있어도 Using filesort가 나올 수 있음
-- =========================================================

EXPLAIN
SELECT
    product_id,
    product_name,
    category,
    price,
    stock_qty
FROM products
ORDER BY price DESC;


-- =========================================================
-- 8. JOIN 실행계획
-- customers는 PRIMARY KEY
-- orders는 FK 인덱스 확인
-- =========================================================

EXPLAIN
SELECT
    o.order_id,
    o.customer_id,
    c.customer_name,
    o.order_status
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.customer_id = 3;


-- =========================================================
-- 9. VIEW 실행계획
-- VIEW는 내부 SELECT가 풀려서 원본 테이블 기준으로 실행계획이 나옴
-- =========================================================

EXPLAIN
SELECT
    product_id,
    product_name,
    category,
    total_quantity,
    total_sales_amount
FROM v_product_sales_summary
WHERE category = '패션';