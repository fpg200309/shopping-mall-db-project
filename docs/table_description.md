# 테이블 설명

쇼핑몰 DB에서 사용한 테이블 정리입니다.

회원, 상품, 주문, 주문상세를 나눠서 저장했습니다.

---

## customers

회원 정보를 저장하는 테이블입니다.

| 컬럼명 | 설명 |
|---|---|
| customer_id | 회원 ID |
| customer_name | 회원명 |
| email | 이메일 |
| phone | 전화번호 |
| created_at | 생성일시 |

메모

- `customer_id`를 기본키로 사용했습니다.
- `email`은 중복되지 않도록 UNIQUE를 걸었습니다.
- `phone`은 NULL을 허용했습니다.

---

## products

상품 정보를 저장하는 테이블입니다.

| 컬럼명 | 설명 |
|---|---|
| product_id | 상품 ID |
| product_name | 상품명 |
| category | 카테고리 |
| price | 가격 |
| stock_qty | 재고 수량 |
| created_at | 생성일시 |

메모

- `product_id`를 기본키로 사용했습니다.
- 가격은 0보다 큰 값만 들어가도록 했습니다.
- 재고는 0 이상만 들어가도록 했습니다.

---

## orders

주문 기본 정보를 저장하는 테이블입니다.

| 컬럼명 | 설명 |
|---|---|
| order_id | 주문 ID |
| customer_id | 주문한 회원 ID |
| order_date | 주문일시 |
| order_status | 주문상태 |

메모

- `customer_id`는 `customers.customer_id`를 참조합니다.
- 주문상태는 `PAID`, `CANCELLED`, `SHIPPED`만 사용했습니다.

---

## order_items

주문에 포함된 상품 정보를 저장하는 테이블입니다.

| 컬럼명 | 설명 |
|---|---|
| order_item_id | 주문상세 ID |
| order_id | 주문 ID |
| product_id | 상품 ID |
| quantity | 주문 수량 |
| unit_price | 주문 당시 단가 |

메모

- `order_id`는 `orders.order_id`를 참조합니다.
- `product_id`는 `products.product_id`를 참조합니다.
- 하나의 주문에 여러 상품이 들어갈 수 있어서 주문상세 테이블을 따로 만들었습니다.
- 상품 가격은 나중에 바뀔 수 있어서 주문 당시 가격을 `unit_price`에 저장했습니다.

---

## 전체 구조 메모

주문 정보는 `orders`와 `order_items`로 나눴습니다.

`orders`에는 누가 주문했는지, 주문상태가 무엇인지 저장하고,  
`order_items`에는 그 주문에 어떤 상품이 몇 개 들어갔는지 저장했습니다.

이렇게 나누면 상품별 매출, 회원별 구매금액, 카테고리별 매출을 집계하기 편합니다.