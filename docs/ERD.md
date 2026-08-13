# ERD

## 개요

쇼핑몰 주문 데이터를 다루기 위한 DB 구조입니다.

회원, 상품, 주문, 주문상세를 각각 분리해서 관리하고, 주문상세 테이블을 통해 하나의 주문에 여러 상품이 들어갈 수 있도록 구성했습니다.

## 테이블 관계

```text
customers 1 : N orders
orders 1 : N order_items
products 1 : N order_items
```

## 관계 설명

### customers - orders

회원 한 명은 여러 주문을 가질 수 있습니다.

```text
customers.customer_id = orders.customer_id
```

### orders - order_items

주문 한 건은 여러 주문상세를 가질 수 있습니다.

```text
orders.order_id = order_items.order_id
```

### products - order_items

상품 한 개는 여러 주문상세에 포함될 수 있습니다.

```text
products.product_id = order_items.product_id
```

## 구조

```text
customers
- customer_id PK
- customer_name
- email
- phone
- created_at

orders
- order_id PK
- customer_id FK
- order_date
- order_status

order_items
- order_item_id PK
- order_id FK
- product_id FK
- quantity
- unit_price

products
- product_id PK
- product_name
- category
- price
- stock_qty
- created_at
```

## 설계 메모

주문 기본 정보와 주문 상품 정보를 분리했습니다.

`orders`에는 주문자와 주문상태를 저장하고, `order_items`에는 주문에 포함된 상품, 수량, 주문 당시 단가를 저장했습니다.

이 구조를 사용하면 상품별 매출, 회원별 구매금액, 카테고리별 매출 같은 리포트 SQL을 작성하기 쉽습니다.