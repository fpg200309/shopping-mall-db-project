# MySQL 기반 쇼핑몰 데이터베이스 설계 및 Python 리포트 자동화 프로젝트

## 1. 프로젝트 개요

쇼핑몰의 회원, 상품, 주문, 주문상세 데이터를 기준으로 MySQL 데이터베이스를 설계하고, SQL을 활용해 주문 및 매출 데이터를 분석한 프로젝트입니다.

테이블 설계, 제약조건, JOIN, GROUP BY, Subquery, EXISTS, Window Function, VIEW, INDEX, EXPLAIN을 순서대로 학습하고 적용했습니다.

이후 Python과 pandas를 활용해 MySQL 데이터를 조회하고, 회원별/상품별/카테고리별 매출 리포트를 CSV 파일로 자동 생성하는 스크립트를 추가했습니다.

---

## 2. 사용 기술

* MySQL 8.x
* SQL
* MySQL Workbench
* Python
* pandas
* mysql-connector-python
* python-dotenv
* INDEX
* EXPLAIN
* mysqldump
* MySQL Backup / Restore
* Windows Batch Script

---

## 3. 프로젝트 목표

이 프로젝트의 목표는 단순 SQL 문법 학습이 아니라, 쇼핑몰 데이터를 기준으로 DB 설계부터 리포트 자동화까지 전체 흐름을 경험하는 것입니다.

주요 목표는 다음과 같습니다.

* 쇼핑몰 도메인 기반 테이블 설계
* PK, FK, UNIQUE, CHECK 제약조건 적용
* JOIN, GROUP BY, HAVING을 활용한 매출 분석
* Subquery, EXISTS를 활용한 조건 조회
* Window Function을 활용한 순위 분석
* VIEW를 활용한 리포트용 조회 구조화
* INDEX 생성 및 EXPLAIN 실행계획 확인
* Python을 활용한 MySQL 데이터 조회
* pandas를 활용한 CSV 리포트 자동 생성

---

## 4. 데이터베이스 구조

데이터베이스명은 다음과 같습니다.

```sql
shopping_mall_db
```

주요 테이블은 다음과 같습니다.

| 테이블명        | 설명      |
| ----------- | ------- |
| customers   | 회원 정보   |
| products    | 상품 정보   |
| orders      | 주문 정보   |
| order_items | 주문상세 정보 |

테이블 관계는 다음과 같습니다.

```text
customers 1 : N orders
orders 1 : N order_items
products 1 : N order_items
```

---

## 5. 테이블 설명

### customers

회원 정보를 저장하는 테이블입니다.

| 컬럼명           | 설명    |
| ------------- | ----- |
| customer_id   | 회원 ID |
| customer_name | 회원명   |
| email         | 이메일   |
| phone         | 전화번호  |
| created_at    | 생성일시  |

### products

상품 정보를 저장하는 테이블입니다.

| 컬럼명          | 설명    |
| ------------ | ----- |
| product_id   | 상품 ID |
| product_name | 상품명   |
| category     | 카테고리  |
| price        | 가격    |
| stock_qty    | 재고 수량 |
| created_at   | 생성일시  |

### orders

주문 기본 정보를 저장하는 테이블입니다.

| 컬럼명          | 설명       |
| ------------ | -------- |
| order_id     | 주문 ID    |
| customer_id  | 주문 회원 ID |
| order_date   | 주문일시     |
| order_status | 주문상태     |

주문상태는 다음 값만 사용했습니다.

```text
PAID, CANCELLED, SHIPPED
```

### order_items

주문에 포함된 상품 정보를 저장하는 테이블입니다.

| 컬럼명           | 설명       |
| ------------- | -------- |
| order_item_id | 주문상세 ID  |
| order_id      | 주문 ID    |
| product_id    | 상품 ID    |
| quantity      | 주문 수량    |
| unit_price    | 주문 당시 단가 |

상품 가격은 나중에 변경될 수 있기 때문에, 주문 당시 가격을 `unit_price`에 저장했습니다.

---

## 6. 폴더 구조

```text
shopping-mall-db-project/
│
├── README.md
├── requirements.txt
├── .env.example
├── .gitignore
│
├── schema/
│   └── schema_current.sql
│
├── sql/
│   ├── day01/
│   ├── day02/
│   ├── day03/
│   ├── day04/
│   ├── day05/
│   ├── day06/
│   ├── day07/
│   ├── day08/
│   ├── day09/
│   ├── day10/
│   ├── day11/
│   ├── day12/
│   ├── day13/
│   └── day14/
│
├── python/
│   ├── db_connection.py
│   ├── generate_reports.py
│   ├── customer_sales_report.py
│   ├── product_sales_report.py
│   └── category_sales_report.py
│
├── reports/
│   ├── customer_sales_report.csv
│   ├── product_sales_report.csv
│   └── category_sales_report.csv
│
└── docs/
    ├── erd.md
    ├── table_description.md
    └── query_summary.md
```

---

## 7. SQL 학습 내용

### 테이블 설계

회원, 상품, 주문, 주문상세 테이블을 설계하고 PK, FK, UNIQUE, CHECK 제약조건을 적용했습니다.

### JOIN

여러 테이블에 나뉘어 있는 주문 데이터를 JOIN으로 연결했습니다.

주로 조회한 데이터는 다음과 같습니다.

* 회원별 주문 정보
* 주문별 상품 정보
* 상품별 매출 정보
* 회원별 구매금액

### GROUP BY / HAVING

상품별, 회원별, 카테고리별 데이터를 집계했습니다.

예시:

* 상품별 총 판매수량
* 상품별 총 매출액
* 회원별 주문 수
* 회원별 구매금액
* 카테고리별 매출액

### Subquery

다른 조회 결과를 조건으로 사용하는 쿼리를 작성했습니다.

예시:

* 평균 가격보다 비싼 상품
* 가장 비싼 상품
* 주문한 적 있는 회원
* 특정 주문상태를 가진 회원

### EXISTS / NOT EXISTS

데이터 존재 여부를 기준으로 조회했습니다.

예시:

* 주문한 적 있는 회원
* 주문한 적 없는 회원
* 판매된 적 있는 상품
* 한 번도 판매되지 않은 상품

### Window Function

RANK 함수를 사용해 순위 리포트를 작성했습니다.

예시:

* 상품별 매출 순위
* 회원별 구매금액 순위
* 카테고리별 가격 순위

### VIEW

반복적으로 사용하는 조회 쿼리를 VIEW로 만들었습니다.

| VIEW명                    | 설명            |
| ------------------------ | ------------- |
| v_order_detail           | 주문상세 기준 통합 조회 |
| v_order_summary          | 주문별 총 주문금액    |
| v_customer_order_summary | 회원별 구매요약      |
| v_product_sales_summary  | 상품별 판매요약      |

### INDEX / EXPLAIN

자주 조회되는 컬럼에 인덱스를 생성하고, EXPLAIN으로 실행계획을 확인했습니다.

생성한 주요 인덱스는 다음과 같습니다.

| 인덱스명                          | 테이블         | 컬럼                        |
| ----------------------------- | ----------- | ------------------------- |
| idx_orders_order_status       | orders      | order_status              |
| idx_orders_status_customer    | orders      | order_status, customer_id |
| idx_products_category         | products    | category                  |
| idx_products_price            | products    | price                     |
| idx_products_product_name     | products    | product_name              |
| idx_order_items_order_product | order_items | order_id, product_id      |

---

## 8. 주요 리포트 SQL

작성한 리포트 SQL은 다음과 같습니다.

* 상품별 매출 TOP 리포트
* 회원별 구매금액 리포트
* 카테고리별 매출 리포트
* 주문상태별 매출 리포트
* 미판매 상품 조회
* 재고 0 상품 조회
* 취소 주문 제외 매출 리포트
* 회원별 구매 순위 리포트
* 상품별 매출 순위 리포트

---

## 9. Python 리포트 자동화

MySQL에 저장된 데이터를 Python으로 조회하고, pandas를 사용해 CSV 리포트 파일을 생성했습니다.

생성되는 리포트는 다음과 같습니다.

| 파일명                       | 설명           |
| ------------------------- | ------------ |
| customer_sales_report.csv | 회원별 구매금액 리포트 |
| product_sales_report.csv  | 상품별 매출 리포트   |
| category_sales_report.csv | 카테고리별 매출 리포트 |

리포트 생성 명령어는 다음과 같습니다.

```bash
python python/generate_reports.py
```

실행하면 `reports` 폴더에 CSV 파일이 생성됩니다.

---

## 10. 환경변수 설정

DB 접속 정보는 `.env` 파일로 분리했습니다.

`.env` 파일은 GitHub에 올리지 않고, 예시 파일인 `.env.example`만 제공합니다.

`.env.example` 내용은 다음과 같습니다.

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=shopping_mall_db
```

실제 실행 시에는 프로젝트 루트에 `.env` 파일을 만들고 본인의 MySQL 비밀번호를 입력해야 합니다.

---

## 11. 실행 방법

### 1. Python 패키지 설치

```bash
pip install -r requirements.txt
```

### 2. MySQL DB 생성

MySQL Workbench 또는 MySQL CLI에서 아래 파일을 실행합니다.

```text
schema/schema_current.sql
```

### 3. 환경변수 파일 생성

프로젝트 루트에 `.env` 파일을 만들고 아래 형식으로 작성합니다.

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=본인_MySQL_비밀번호
DB_NAME=shopping_mall_db
```

### 4. 리포트 생성

```bash
python python/generate_reports.py
```

실행 후 아래 파일들이 생성됩니다.

```text
reports/customer_sales_report.csv
reports/product_sales_report.csv
reports/category_sales_report.csv
```

---
## 12. MySQL 백업 및 복구

`mysqldump`를 사용해 `shopping_mall_db` 데이터베이스를 백업하고, 별도의 테스트 DB에 복구하는 실습을 진행했습니다.

기존 데이터베이스를 직접 덮어쓰지 않고, `shopping_mall_db_restore_test` 데이터베이스를 새로 생성하여 복구 테스트를 진행했습니다.

백업 파일은 아래 위치에 생성했습니다.

```text
backups/shopping_mall_db_backup.sql
```

백업 명령어는 다음과 같습니다.

```cmd
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqldump.exe" -u root -p --result-file=backups\shopping_mall_db_backup.sql shopping_mall_db
```

복구 테스트용 데이터베이스 생성 명령어는 다음과 같습니다.

```cmd
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p -e "DROP DATABASE IF EXISTS shopping_mall_db_restore_test; CREATE DATABASE shopping_mall_db_restore_test DEFAULT CHARACTER SET utf8mb4 DEFAULT COLLATE utf8mb4_unicode_ci;"
```

백업 파일 복구 명령어는 다음과 같습니다.

```cmd
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p shopping_mall_db_restore_test < backups\shopping_mall_db_backup.sql
```

복구 후 아래 명령어로 테이블과 VIEW가 정상 생성되었는지 확인했습니다.

```cmd
"C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -p -e "USE shopping_mall_db_restore_test; SHOW TABLES;"
```

확인한 주요 테이블과 VIEW는 다음과 같습니다.

```text
customers
orders
order_items
products
v_customer_order_summary
v_order_detail
v_order_summary
v_product_sales_summary
```

이번 실습을 통해 MySQL 데이터베이스 백업 파일 생성과 복구 검증 흐름을 확인했습니다.

---

### 백업 및 복구 스크립트

반복적으로 긴 백업/복구 명령어를 입력하지 않기 위해 Windows 배치 파일을 작성했습니다.

| 파일명 | 설명 |
|---|---|
| `scripts/backup_mysql.bat` | `shopping_mall_db` 데이터베이스 백업 |
| `scripts/restore_mysql_test.bat` | 백업 파일을 테스트 DB에 복구 |

백업 스크립트 실행 명령어는 다음과 같습니다.

```cmd
scripts\backup_mysql.bat
```

복구 테스트 스크립트 실행 명령어는 다음과 같습니다.

```cmd
scripts\restore_mysql_test.bat
```

복구 스크립트는 기존 DB를 직접 덮어쓰지 않고, `shopping_mall_db_restore_test` 데이터베이스를 새로 생성한 뒤 백업 파일을 복구합니다.

복구 후 MySQL Workbench 또는 `SHOW TABLES` 명령어를 통해 테이블과 VIEW가 정상 생성되었는지 확인했습니다.

이번 작업을 통해 `mysqldump` 기반 백업 파일 생성, 테스트 DB 복구, 백업/복구 스크립트화를 실습했습니다.

---

## 13. 프로젝트를 통해 학습한 점

이 프로젝트를 통해 MySQL 기반 데이터베이스 설계부터 SQL 분석, Python 리포트 자동화까지 하나의 흐름으로 경험했습니다.

처음에는 테이블을 설계하고 데이터를 입력한 뒤, JOIN과 GROUP BY를 활용해 주문 및 매출 데이터를 분석했습니다.

이후 VIEW를 사용해 반복되는 조회 구조를 정리하고, INDEX와 EXPLAIN을 통해 SQL 실행계획을 확인했습니다.

마지막으로 Python과 pandas를 활용해 MySQL 데이터를 조회하고 CSV 리포트를 자동으로 생성하는 스크립트를 구현했습니다.

---

## 14. 핵심 정리

* MySQL 기반 쇼핑몰 데이터베이스 설계
* 회원, 상품, 주문, 주문상세 테이블 구성
* PK, FK, UNIQUE, CHECK 제약조건 적용
* JOIN, GROUP BY, HAVING 기반 매출 분석
* Subquery, EXISTS, Window Function 활용
* VIEW를 활용한 리포트 조회 구조화
* INDEX 생성 및 EXPLAIN 실행계획 확인
* Python으로 MySQL 데이터 조회
* pandas를 활용한 CSV 리포트 자동 생성
* `.env`를 활용한 DB 접속정보 분리
