-- Project: Shopping Mall DB Project
-- Day: 02
-- File: Day02_insert_data.sql
-- Topic: Insert test data and validate constraints
-- DBMS: MySQL 8.x

USE shopping_mall_db;

-- 1. customers 정상 데이터 INSERT
INSERT INTO customers (customer_name, email, phone)
VALUES
('김현수', 'fog200309@naver.com', '01071992349'),
('김진수', 'fog200308@gmail.com', '01092772349'),
('김일권', 'fog1974@gmail.com', '01068782349'),
('최현숙', 'fog9277@naver.com', '01064327405'),
('박지훈', 'fog8192@naver.com', NULL);


-- 2. products 정상 데이터 INSERT
INSERT INTO products (product_name, category, price, stock_qty)
VALUES
('상의', '패션', 10000, 30),
('하의', '패션', 20000, 40),
('이불', '침구', 50000, 10),
('전자레인지', '전자제품', 100000, 10),
('핸드폰', '전자제품', 1000000, 3),
('가방', '패션', 35000, 0),
('노트북', '전자제품', 1000000, 3),
('사과', '식품', 1000, 100);


-- 3. orders 정상 데이터 INSERT
INSERT INTO orders (customer_id, order_status)
VALUES
(1, 'PAID'),
(3, 'CANCELLED'),
(5, 'SHIPPED'),
(3, 'PAID'),
(2, 'PAID'),
(4, 'CANCELLED');


-- 4. order_items 정상 데이터 INSERT
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
(1, 2, 3, 20000),
(1, 3, 2, 50000),
(2, 1, 4, 10000),
(2, 2, 1, 20000),
(2, 4, 1, 100000),
(3, 5, 1, 1000000),
(4, 8, 20, 1000),
(4, 3, 2, 50000),
(5, 2, 1, 20000),
(6, 4, 1, 100000),
(6, 7, 1, 1000000);


/*
실패 테스트 SQL

1. email UNIQUE 위반
INSERT INTO customers (customer_name, email, phone)
VALUES ('하우리', 'fog200309@naver.com', '01072839428');

2. phone CHECK 위반
INSERT INTO customers (customer_name, email, phone)
VALUES ('하우리', 'fog2939@gmail.com', '010-2748-2281');

3. price CHECK 위반
INSERT INTO products (product_name, category, price, stock_qty)
VALUES ('아우터', '패션', 0, 1);

4. order_status CHECK 위반
INSERT INTO orders (customer_id, order_status)
VALUES (3, 'ALEK');

5. orders.customer_id FK 위반
INSERT INTO orders (customer_id, order_status)
VALUES (10, 'CANCELLED');

6. order_items.product_id FK 위반
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES (1, 10, 1, 1000000);
*/


-- 6. 데이터 확인
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;


-- 7. 건수 확인
SELECT COUNT(*) AS customer_count FROM customers;
SELECT COUNT(*) AS product_count FROM products;
SELECT COUNT(*) AS order_count FROM orders;
SELECT COUNT(*) AS order_item_count FROM order_items;