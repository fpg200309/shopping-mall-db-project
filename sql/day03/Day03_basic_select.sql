-- Project: Shopping Mall DB Project
-- Day: 03
-- File: Day03_basic_select.sql
-- Topic: SELECT, WHERE, ORDER BY
-- DBMS: MySQL 8.x

USE shopping_mall_db;

-- 1. 전체 회원 조회
SELECT *
FROM customers;

-- 2. 전화번호가 없는 회원 조회
SELECT *
FROM customers
WHERE phone IS NULL;

-- 3. 네이버 이메일 회원 조회
SELECT *
FROM customers
WHERE email LIKE '%@naver.com';

-- 4. 전체 상품 조회
SELECT *
FROM products;

-- 5. 재고가 0인 상품 조회
SELECT *
FROM products
WHERE stock_qty = 0;

-- 6. 가격이 10만 원 이상인 상품 조회
SELECT *
FROM products
WHERE price >= 100000;

-- 7. 가격이 1만 원 이상 5만 원 이하인 상품 조회
SELECT *
FROM products
WHERE price BETWEEN 10000 AND 50000;

-- 8. 패션 또는 전자제품 카테고리 상품 조회
SELECT *
FROM products
WHERE category IN ('패션', '전자제품');

-- 9. 상품명에 '전'이 들어가는 상품 조회
SELECT *
FROM products
WHERE product_name LIKE '%전%';

-- 10. PAID 주문 조회
SELECT 
    order_id, 
    customer_id, 
    order_date, 
    order_status
FROM orders
WHERE order_status = 'PAID';

-- 11. CANCELLED 주문 조회
SELECT 
    order_id, 
    customer_id, 
    order_date, 
    order_status
FROM orders
WHERE order_status = 'CANCELLED'
ORDER BY order_date DESC;

-- 12. customer_id = 3 주문 조회
SELECT 
    order_id, 
    customer_id, 
    order_status, 
    order_date
FROM orders
WHERE customer_id = 3;

-- 13. 수량이 2개 이상인 주문상세 조회
SELECT 
    order_item_id, 
    order_id, 
    product_id, 
    quantity, 
    unit_price
FROM order_items
WHERE quantity >= 2
ORDER BY quantity DESC;

-- 14. 주문상세 금액 계산 조회
SELECT 
    order_item_id, 
    order_id, 
    product_id, 
    quantity, 
    unit_price, 
    quantity * unit_price AS item_amount
FROM order_items
ORDER BY item_amount DESC;

-- 15. 주문상세 금액이 100,000원 이상인 데이터 조회
SELECT 
    order_item_id, 
    order_id, 
    product_id, 
    quantity, 
    unit_price, 
    quantity * unit_price AS item_amount
FROM order_items
WHERE quantity * unit_price >= 100000
ORDER BY item_amount DESC;

-- 16. 가장 비싼 상품 3개 조회
SELECT 
    product_id, 
    product_name, 
    category, 
    price
FROM products
ORDER BY price DESC
LIMIT 3;