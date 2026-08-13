-- Project: Shopping Mall DB Project
-- Day: 14
-- File: Day14_report_sql.sql
-- Topic: Business Report SQL
-- DBMS: MySQL 8.x

USE shopping_mall_db;


-- =========================================================
-- 1. 상품별 매출 TOP 리포트
-- PAID 주문만 기준으로 상품별 판매수량과 매출액 조회
-- =========================================================

SELECT 
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_quantity,
    SUM(oi.quantity * oi.unit_price) AS total_sales_amount
FROM order_items oi
INNER JOIN products p
    ON oi.product_id = p.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'PAID'
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY
    total_sales_amount DESC,
    p.product_id ASC;


-- =========================================================
-- 2. 회원별 구매금액 리포트
-- PAID 주문만 기준으로 회원별 주문 수와 구매금액 조회
-- =========================================================

SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    SUM(oi.quantity * oi.unit_price) AS customer_total_amount
FROM order_items oi
INNER JOIN orders o
    ON o.order_id = oi.order_id
INNER JOIN customers c
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'PAID'
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY
    customer_total_amount DESC,
    c.customer_id ASC;


-- =========================================================
-- 3. 카테고리별 매출 리포트
-- PAID 주문만 기준으로 카테고리별 판매수량과 매출액 조회
-- =========================================================

SELECT
    p.category,
    SUM(oi.quantity) AS total_quantity,
    SUM(oi.quantity * oi.unit_price) AS total_sales_amount
FROM order_items oi
INNER JOIN orders o
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON p.product_id = oi.product_id
WHERE o.order_status = 'PAID'
GROUP BY
    p.category
ORDER BY 
    total_sales_amount DESC,
    p.category ASC;


-- =========================================================
-- 4. 주문상태별 매출 리포트
-- 전체 주문상태 기준으로 주문 수와 매출액 조회
-- =========================================================

SELECT
    o.order_status,
    COUNT(DISTINCT o.order_id) AS order_count,
    SUM(oi.quantity * oi.unit_price) AS total_sales_amount
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_status
ORDER BY
    total_sales_amount DESC,
    o.order_status ASC;


-- =========================================================
-- 5. 미판매 상품 조회
-- 주문상세에 한 번도 등장하지 않은 상품 조회
-- =========================================================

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


-- =========================================================
-- 6. 재고 0 상품 조회
-- 현재 재고가 없는 상품 조회
-- =========================================================

SELECT
    product_id,
    product_name,
    category,
    price,
    stock_qty
FROM products
WHERE stock_qty = 0
ORDER BY
    product_id ASC;


-- =========================================================
-- 7. 취소 주문 제외 매출 리포트
-- CANCELLED 주문을 제외하고 상품별 판매수량과 매출액 조회
-- =========================================================

SELECT 
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_quantity,
    SUM(oi.quantity * oi.unit_price) AS total_sales_amount
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status <> 'CANCELLED'
GROUP BY 
    p.product_id,
    p.product_name,
    p.category
ORDER BY
    total_sales_amount DESC,
    p.product_id ASC;


-- =========================================================
-- 8. 회원별 구매 순위 리포트
-- PAID 주문만 기준으로 회원별 구매금액 순위 조회
-- =========================================================

SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS customer_total_amount,
    RANK() OVER (
        ORDER BY SUM(oi.quantity * oi.unit_price) DESC
    ) AS amount_rank
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'PAID'
GROUP BY
    c.customer_id,
    c.customer_name
ORDER BY
    amount_rank ASC,
    c.customer_id ASC;


-- =========================================================
-- 9. 상품별 매출 순위 리포트
-- PAID 주문만 기준으로 상품별 매출 순위 조회
-- =========================================================

SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity * oi.unit_price) AS total_sales_amount,
    RANK() OVER (
        ORDER BY SUM(oi.quantity * oi.unit_price) DESC
    ) AS sales_rank
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'PAID'
GROUP BY 
    p.product_id,
    p.product_name,
    p.category
ORDER BY
    sales_rank ASC,
    p.product_id ASC;