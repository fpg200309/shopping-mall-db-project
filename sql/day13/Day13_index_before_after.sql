-- Project: Shopping Mall DB Project
-- Day: 13
-- File: Day13_index_before_after.sql
-- Topic: Index Before / After Comparison
-- DBMS: MySQL 8.x

USE shopping_mall_db;

-- =========================================================
-- 1. category 인덱스 전/후 비교
-- =========================================================

-- 1-1. 인덱스 삭제
DROP INDEX idx_products_category
ON products;

-- 1-2. 인덱스 없는 상태 실행계획
EXPLAIN
SELECT
    product_id,
    product_name,
    category,
    price,
    stock_qty
FROM products
WHERE category = '패션';

-- 1-3. 인덱스 재생성
CREATE INDEX idx_products_category
ON products (category);

-- 1-4. 인덱스 있는 상태 실행계획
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
-- 2. price 인덱스 전/후 비교
-- =========================================================

-- 2-1. 인덱스 삭제
DROP INDEX idx_products_price
ON products;

-- 2-2. 인덱스 없는 상태 실행계획
EXPLAIN
SELECT
    product_id,
    product_name,
    category,
    price,
    stock_qty
FROM products
WHERE price >= 50000;

-- 2-3. 인덱스 재생성
CREATE INDEX idx_products_price
ON products (price);

-- 2-4. 인덱스 있는 상태 실행계획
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
-- 3. order_status 인덱스 전/후 비교
-- =========================================================

-- 3-1. 단일 인덱스 삭제
DROP INDEX idx_orders_order_status
ON orders;

-- 3-2. 단일 인덱스 삭제 후 실행계획
-- 주의: idx_orders_status_customer 복합 인덱스가 있으면 대신 사용될 수 있음
EXPLAIN
SELECT
    order_id,
    customer_id,
    order_status,
    order_date
FROM orders
WHERE order_status = 'PAID';

-- 3-3. 단일 인덱스 재생성
CREATE INDEX idx_orders_order_status
ON orders (order_status);

-- 3-4. 단일 인덱스 생성 후 실행계획
EXPLAIN
SELECT
    order_id,
    customer_id,
    order_status,
    order_date
FROM orders
WHERE order_status = 'PAID';


-- =========================================================
-- 4. 복합 인덱스 전/후 비교
-- idx_orders_status_customer(order_status, customer_id)
-- =========================================================

-- 4-1. 복합 인덱스 삭제
DROP INDEX idx_orders_status_customer
ON orders;

-- 4-2. 복합 인덱스 없는 상태 실행계획
-- 단일 인덱스 또는 FK 인덱스를 사용할 수 있음
EXPLAIN
SELECT
    order_id,
    customer_id,
    order_status,
    order_date
FROM orders
WHERE order_status = 'PAID'
  AND customer_id = 3;

-- 4-3. 복합 인덱스 재생성
CREATE INDEX idx_orders_status_customer
ON orders (order_status, customer_id);

-- 4-4. 복합 인덱스 있는 상태 실행계획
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
-- 5. ORDER BY 인덱스 전/후 비교
-- =========================================================

-- 5-1. price 인덱스 삭제
DROP INDEX idx_products_price
ON products;

-- 5-2. price 인덱스 없는 상태 정렬 실행계획
EXPLAIN
SELECT
    product_id,
    product_name,
    category,
    price,
    stock_qty
FROM products
ORDER BY price DESC;

-- 5-3. price 인덱스 재생성
CREATE INDEX idx_products_price
ON products (price);

-- 5-4. price 인덱스 있는 상태 정렬 실행계획
-- 데이터가 적으면 인덱스가 있어도 Using filesort가 나올 수 있음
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
-- 6. LIKE 검색 인덱스 비교
-- =========================================================

-- 6-1. 상품명 인덱스 생성
CREATE INDEX idx_products_product_name
ON products (product_name);

-- 6-2. 앞에 %가 있는 LIKE
-- 일반 인덱스를 타기 어려움
EXPLAIN
SELECT
    product_id,
    product_name,
    category,
    price,
    stock_qty
FROM products
WHERE product_name LIKE '%폰%';

-- 6-3. 앞부분이 고정된 LIKE
-- 인덱스를 탈 수 있음
EXPLAIN
SELECT
    product_id,
    product_name,
    category,
    price,
    stock_qty
FROM products
WHERE product_name LIKE '핸드%';


-- =========================================================
-- 7. JOIN 인덱스 확인
-- FK 인덱스는 삭제하지 않고 확인만 진행
-- =========================================================

EXPLAIN
SELECT
    o.order_id,
    o.customer_id,
    c.customer_name,
    o.order_status,
    o.order_date
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.customer_id = 3;


-- =========================================================
-- 8. GROUP BY 실행계획 확인
-- =========================================================

EXPLAIN
SELECT
    category,
    COUNT(*) AS product_count,
    SUM(stock_qty) AS total_stock_qty
FROM products
GROUP BY category;


-- =========================================================
-- 9. GROUP BY + ORDER BY 실행계획 확인
-- 집계값 기준 정렬이라 Using filesort가 나올 수 있음
-- =========================================================

EXPLAIN
SELECT
    category,
    COUNT(*) AS product_count,
    SUM(stock_qty) AS total_stock_qty
FROM products
GROUP BY category
ORDER BY total_stock_qty DESC;


-- =========================================================
-- 10. 실무형 PAID 주문상세 JOIN 실행계획 확인
-- =========================================================

EXPLAIN
SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    p.category,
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
WHERE o.order_status = 'PAID';


-- =========================================================
-- 11. 최종 인덱스 확인
-- =========================================================

SHOW INDEX FROM products;
SHOW INDEX FROM orders;
SHOW INDEX FROM order_items;