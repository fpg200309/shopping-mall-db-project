-- Project: Shopping Mall DB Project
-- Day: 05
-- File: Day05_group_by.sql
-- Topic: GROUP BY
-- DBMS: MySQL 8.x

USE shopping_mall_db;

-- 1. 주문상태별 주문 건수 조회
SELECT 
    order_status, 
    COUNT(*) AS order_count
FROM orders
GROUP BY order_status
ORDER BY order_status ASC;


-- 2. 카테고리별 상품 수 조회
SELECT 
    category, 
    COUNT(*) AS product_count
FROM products
GROUP BY category
ORDER BY category ASC;


-- 3. 카테고리별 평균 상품 가격 조회
SELECT 
    category, 
    AVG(price) AS avg_price
FROM products
GROUP BY category
ORDER BY avg_price DESC;


-- 4. 카테고리별 재고 합계 조회
SELECT 
    category, 
    SUM(stock_qty) AS total_stock_qty
FROM products
GROUP BY category
ORDER BY total_stock_qty DESC;


-- 5. 상품별 총 판매 수량 조회
SELECT 
    p.product_id, 
    p.product_name, 
    SUM(oi.quantity) AS total_quantity 
FROM order_items oi 
INNER JOIN products p 
    ON oi.product_id = p.product_id
GROUP BY 
    p.product_id, 
    p.product_name 
ORDER BY 
    total_quantity DESC;


-- 6. 상품별 총 매출 조회
SELECT 
    p.product_id, 
    p.product_name, 
    SUM(oi.quantity * oi.unit_price) AS total_sales_amount 
FROM order_items oi 
INNER JOIN products p
    ON oi.product_id = p.product_id 
GROUP BY 
    p.product_id, 
    p.product_name 
ORDER BY 
    total_sales_amount DESC;


-- 7. 주문별 총 주문금액 조회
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
ORDER BY
    o.order_id ASC;


-- 8. 회원별 주문 건수 조회
SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS order_count
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY
    order_count DESC,
    c.customer_id ASC;


-- 9. 회원별 총 구매금액 조회
-- CANCELLED 주문도 포함
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_purchase_amount
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY
    total_purchase_amount DESC;


-- 10. 취소 주문 제외 회원별 총 구매금액 조회
SELECT
    c.customer_id,
    c.customer_name,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_purchase_amount
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
    AND o.order_status <> 'CANCELLED'
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY 
    c.customer_id,
    c.customer_name
ORDER BY 
    total_purchase_amount DESC;


-- 11. 카테고리별 총 매출 조회
SELECT
    p.category,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_sales_amount
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.category
ORDER BY
    total_sales_amount DESC;


-- 12. 주문상태별 총 주문금액 조회
SELECT
    o.order_status,
    SUM(oi.quantity * oi.unit_price) AS total_order_amount
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_status
ORDER BY
    total_order_amount DESC;


-- 13. 상품별 판매 건수와 판매 수량 조회
SELECT
    p.product_id,
    p.product_name,
    COUNT(oi.order_item_id) AS sales_line_count,
    SUM(oi.quantity) AS total_quantity
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY 
    p.product_id,
    p.product_name
ORDER BY 
    total_quantity DESC;


-- 14. 주문별 상품 종류 수 조회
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
ORDER BY
    product_type_count DESC,
    o.order_id ASC;


-- 15. 회원별 주문상태별 주문 건수 조회
SELECT
    c.customer_id,
    c.customer_name,
    o.order_status,
    COUNT(o.order_id) AS order_count
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id, 
    c.customer_name, 
    o.order_status
ORDER BY
    c.customer_id ASC,
    o.order_status ASC;