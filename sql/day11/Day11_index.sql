-- Project: Shopping Mall DB Project
-- Day: 11
-- File: Day11_index.sql
-- Topic: INDEX
-- DBMS: MySQL 8.x

USE shopping_mall_db;


-- =========================================================
-- 1. orders.order_status 인덱스
-- 주문상태 조건 조회 최적화
-- 예: WHERE order_status = 'PAID'
-- =========================================================

CREATE INDEX idx_orders_order_status
ON orders (order_status);


-- =========================================================
-- 2. products.category 인덱스
-- 상품 카테고리 조건 조회 최적화
-- 예: WHERE category = '패션'
-- =========================================================

CREATE INDEX idx_products_category
ON products (category);


-- =========================================================
-- 3. products.price 인덱스
-- 가격 조건 조회 / 가격 정렬 최적화
-- 예: WHERE price >= 50000
-- 예: ORDER BY price DESC
-- =========================================================

CREATE INDEX idx_products_price
ON products (price);


-- =========================================================
-- 4. orders 복합 인덱스
-- 주문상태 + 회원 조건 조회 최적화
-- 예: WHERE order_status = 'PAID'
--     AND customer_id = 3
-- =========================================================

CREATE INDEX idx_orders_status_customer
ON orders (order_status, customer_id);


-- =========================================================
-- 5. order_items 복합 인덱스
-- 주문상세에서 주문 + 상품 조건 조회 최적화
-- 예: WHERE order_id = 1
--     AND product_id = 2
-- =========================================================

CREATE INDEX idx_order_items_order_product
ON order_items (order_id, product_id);


-- =========================================================
-- 6. 인덱스 확인용
-- =========================================================

SHOW INDEX FROM orders;
SHOW INDEX FROM products;
SHOW INDEX FROM order_items;