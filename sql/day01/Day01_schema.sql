DROP DATABASE  IF EXISTS shopping_mall_db;

CREATE DATABASE  shopping_mall_db
	DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_0900_ai_ci;
    
USE shopping_mall_db;

CREATE TABLE customers (
	customer_id BIGINT AUTO_INCREMENT,
    customer_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT pk_customers PRIMARY KEY(customer_id),
    CONSTRAINT uk_customers_email UNIQUE(email),
    CONSTRAINT chk_customers_phone CHECK (
		phone IS NULL OR phone REGEXP '^[0-9]+$'
	)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    
CREATE TABLE products (
	product_id BIGINT AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_qty INT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT pk_products PRIMARY KEY(product_id),
    CONSTRAINT chk_products_price CHECK (price > 0),
    CONSTRAINT chk_products_stock_qty CHECK (stock_qty >= 0)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE orders (
	order_id BIGINT AUTO_INCREMENT,
    customer_id BIGINT NOT NULL,
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(20) NOT NULL,
    
    CONSTRAINT pk_orders PRIMARY KEY(order_id),
    CONSTRAINT fk_orders_customer_id 
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),
    CONSTRAINT chk_orders_status CHECK (
        order_status IN ('PAID', 'CANCELLED', 'SHIPPED')
    )
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE order_items (
	order_item_id BIGINT AUTO_INCREMENT,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    
    CONSTRAINT pk_order_items PRIMARY KEY(order_item_id),
    CONSTRAINT fk_order_items_order_id
		FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
	CONSTRAINT fk_order_items_product_id
		FOREIGN KEY (product_id)
        REFERENCES products(product_id),
	CONSTRAINT chk_order_items_quantity CHECK (quantity >= 1),
    CONSTRAINT chk_order_items_unit_price CHECK (unit_price > 0)
)ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SHOW TABLES;

DESC customers;
DESC products;
DESC orders;
DESC order_items;