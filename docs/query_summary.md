# SQL 정리

Day별로 작성한 SQL 내용을 정리한 문서입니다.

---

## Day01. 테이블 생성

`customers`, `products`, `orders`, `order_items` 테이블을 만들었습니다.

사용한 내용

- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- CHECK
- DEFAULT CURRENT_TIMESTAMP

---

## Day02. 데이터 입력

각 테이블에 테스트 데이터를 넣었습니다.

사용한 내용

- INSERT INTO
- 여러 행 데이터 입력
- 제약조건 테스트

---

## Day03. 기본 조회

상품, 회원, 주문 데이터를 조건에 맞게 조회했습니다.

사용한 내용

- SELECT
- WHERE
- ORDER BY
- 비교 조건
- NULL 조회

---

## Day04. JOIN

여러 테이블에 나뉜 주문 데이터를 JOIN으로 연결했습니다.

주로 연결한 테이블

- orders + customers
- orders + order_items
- order_items + products
- customers + orders + order_items + products

---

## Day05. GROUP BY

상품별, 회원별, 카테고리별로 데이터를 묶어서 집계했습니다.

사용한 내용

- GROUP BY
- COUNT
- SUM
- AVG
- MIN
- MAX

---

## Day06. HAVING

GROUP BY로 집계한 결과에 조건을 걸었습니다.

예시

- 매출이 일정 금액 이상인 상품
- 주문 수가 일정 개수 이상인 회원
- 평균 가격이 일정 금액 이상인 카테고리

---

## Day07. Subquery

서브쿼리를 사용해서 다른 조회 결과를 조건으로 활용했습니다.

예시

- 평균 가격보다 비싼 상품
- 가장 비싼 상품
- 주문한 적 있는 회원
- PAID 주문을 한 회원

---

## Day08. EXISTS / NOT EXISTS

데이터가 존재하는지 여부를 기준으로 조회했습니다.

예시

- 주문한 적 있는 회원
- 주문한 적 없는 회원
- 판매된 적 있는 상품
- 한 번도 판매되지 않은 상품
- PAID 주문에는 있지만 CANCELLED 주문에는 없는 상품

---

## Day09. Window Function

행을 유지한 상태로 순위, 평균, 누적합을 계산했습니다.

사용한 함수

- ROW_NUMBER()
- RANK()
- DENSE_RANK()
- SUM() OVER()
- AVG() OVER()

예시

- 상품 가격 순위
- 카테고리별 가격 순위
- 상품 가격 누적합
- 회원별 구매금액 순위

---

## Day10. VIEW

자주 사용하는 조회 쿼리를 VIEW로 만들었습니다.

생성한 VIEW

| VIEW명 | 설명 |
|---|---|
| v_order_detail | 주문상세 기준 통합 조회 |
| v_order_summary | 주문별 총 주문금액 |
| v_customer_order_summary | 회원별 구매요약 |
| v_product_sales_summary | 상품별 판매요약 |

VIEW를 사용해서 복잡한 JOIN 쿼리를 다시 작성하지 않고 조회할 수 있게 했습니다.

---

## Day11. INDEX

자주 조회하는 컬럼에 인덱스를 만들었습니다.

생성한 인덱스

| 인덱스명 | 테이블 | 컬럼 |
|---|---|---|
| idx_orders_order_status | orders | order_status |
| idx_orders_status_customer | orders | order_status, customer_id |
| idx_products_category | products | category |
| idx_products_price | products | price |
| idx_products_product_name | products | product_name |
| idx_order_items_order_product | order_items | order_id, product_id |

---

## Day12. EXPLAIN

EXPLAIN으로 SQL 실행계획을 확인했습니다.

주로 확인한 항목

| 항목 | 의미 |
|---|---|
| type | 데이터를 찾는 방식 |
| key | 사용한 인덱스 |
| rows | 예상으로 읽는 행 수 |
| Extra | 추가 작업 여부 |

확인한 내용

- 인덱스를 타면 `key`에 인덱스명이 나옴
- 인덱스를 안 타면 `key = NULL`
- `type = ALL`이면 전체 테이블 스캔
- `type = ref`는 일반 인덱스 조회
- `type = range`는 범위 조건 조회
- `Using filesort`는 정렬 작업
- `Using temporary`는 임시 테이블 사용

---

## Day13. 인덱스 전후 비교

인덱스를 삭제한 상태와 다시 생성한 상태에서 EXPLAIN 결과를 비교했습니다.

비교한 내용

- category 인덱스 전후
- price 인덱스 전후
- order_status 인덱스 전후
- 복합 인덱스 전후
- LIKE 검색
- ORDER BY
- GROUP BY
- JOIN

정리

- 인덱스가 없으면 `type = ALL`, `key = NULL`이 나올 수 있음
- 인덱스가 있으면 `type = ref` 또는 `range`가 나올 수 있음
- 데이터가 적으면 인덱스가 있어도 MySQL이 안 쓸 수 있음
- 복합 인덱스는 조건을 같이 좁힐 때 유리함

---

## Day14. 리포트 SQL

실무에서 볼 수 있는 형태의 매출 리포트 SQL을 작성했습니다.

작성한 리포트

- 상품별 매출 TOP 리포트
- 회원별 구매금액 리포트
- 카테고리별 매출 리포트
- 주문상태별 매출 리포트
- 미판매 상품 조회
- 재고 0 상품 조회
- 취소 주문 제외 매출 리포트
- 회원별 구매 순위 리포트
- 상품별 매출 순위 리포트

---

## 정리

이번 프로젝트에서는 단순 조회부터 시작해서 JOIN, GROUP BY, Subquery, EXISTS, Window Function, VIEW, INDEX, EXPLAIN까지 순서대로 사용했습니다.

마지막에는 작성한 SQL을 바탕으로 상품별 매출, 회원별 구매금액, 카테고리별 매출 같은 리포트 쿼리를 만들었습니다.