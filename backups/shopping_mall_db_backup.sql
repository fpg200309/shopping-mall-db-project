-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: shopping_mall_db
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `customer_id` bigint NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `chk_customers_phone` CHECK ((regexp_like(`phone`,_utf8mb4'^[0-9]+$') or (`phone` is null)))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'김현수','fo234345@naver.com','01011111349','2026-08-13 17:28:20'),(2,'김덕수','fo23200308@gmail.com','01022222249','2026-08-13 17:28:20'),(3,'김자권','dffog1974@gmail.com','01047622349','2026-08-13 17:28:20'),(4,'최너굴','fogwer9277@naver.com','01023337405','2026-08-13 17:28:20'),(5,'박지가','fog8192@naver.com',NULL,'2026-08-13 17:28:20');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `order_item_id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `quantity` int NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`order_item_id`),
  KEY `fk_order_items_product_id` (`product_id`),
  KEY `idx_order_items_order_product` (`order_id`,`product_id`),
  CONSTRAINT `fk_order_items_order_id` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  CONSTRAINT `fk_order_items_product_id` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`),
  CONSTRAINT `chk_order_items_quantity` CHECK ((`quantity` >= 1)),
  CONSTRAINT `chk_order_items_unit_price` CHECK ((`unit_price` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,2,3,20000.00),(2,1,3,2,50000.00),(3,2,1,4,10000.00),(4,2,2,1,20000.00),(5,2,4,1,100000.00),(6,3,5,1,1000000.00),(7,4,8,20,1000.00),(8,4,3,2,50000.00),(9,5,2,1,20000.00),(10,6,4,1,100000.00),(11,6,7,1,1000000.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `order_id` bigint NOT NULL AUTO_INCREMENT,
  `customer_id` bigint NOT NULL,
  `order_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `order_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`order_id`),
  KEY `fk_orders_customer_id` (`customer_id`),
  KEY `idx_orders_order_status` (`order_status`),
  KEY `idx_orders_status_customer` (`order_status`,`customer_id`),
  CONSTRAINT `fk_orders_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`),
  CONSTRAINT `chk_orders_order_status` CHECK ((`order_status` in (_utf8mb4'PAID',_utf8mb4'CANCELLED',_utf8mb4'SHIPPED')))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,'2026-08-13 17:28:20','PAID'),(2,3,'2026-08-13 17:28:20','CANCELLED'),(3,5,'2026-08-13 17:28:20','SHIPPED'),(4,3,'2026-08-13 17:28:20','PAID'),(5,2,'2026-08-13 17:28:20','PAID'),(6,4,'2026-08-13 17:28:20','CANCELLED');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `product_id` bigint NOT NULL AUTO_INCREMENT,
  `product_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_qty` int NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`),
  KEY `idx_products_category` (`category`),
  KEY `idx_products_price` (`price`),
  KEY `idx_products_product_name` (`product_name`),
  CONSTRAINT `chk_products_price` CHECK ((`price` > 0)),
  CONSTRAINT `chk_products_stock_qty` CHECK ((`stock_qty` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'상의','패션',10000.00,30,'2026-08-13 17:28:20'),(2,'하의','패션',20000.00,40,'2026-08-13 17:28:20'),(3,'이불','침구',50000.00,10,'2026-08-13 17:28:20'),(4,'전자레인지','전자제품',100000.00,10,'2026-08-13 17:28:20'),(5,'핸드폰','전자제품',1000000.00,3,'2026-08-13 17:28:20'),(6,'가방','패션',35000.00,0,'2026-08-13 17:28:20'),(7,'노트북','전자제품',1000000.00,3,'2026-08-13 17:28:20'),(8,'사과','식품',1000.00,100,'2026-08-13 17:28:20');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_customer_order_summary`
--

DROP TABLE IF EXISTS `v_customer_order_summary`;
/*!50001 DROP VIEW IF EXISTS `v_customer_order_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_customer_order_summary` AS SELECT 
 1 AS `customer_id`,
 1 AS `customer_name`,
 1 AS `order_count`,
 1 AS `customer_total_amount`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_order_detail`
--

DROP TABLE IF EXISTS `v_order_detail`;
/*!50001 DROP VIEW IF EXISTS `v_order_detail`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_order_detail` AS SELECT 
 1 AS `order_id`,
 1 AS `customer_id`,
 1 AS `customer_name`,
 1 AS `order_status`,
 1 AS `order_date`,
 1 AS `product_id`,
 1 AS `product_name`,
 1 AS `category`,
 1 AS `quantity`,
 1 AS `unit_price`,
 1 AS `item_amount`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_order_summary`
--

DROP TABLE IF EXISTS `v_order_summary`;
/*!50001 DROP VIEW IF EXISTS `v_order_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_order_summary` AS SELECT 
 1 AS `order_id`,
 1 AS `customer_id`,
 1 AS `customer_name`,
 1 AS `order_status`,
 1 AS `order_date`,
 1 AS `order_total_amount`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_product_sales_summary`
--

DROP TABLE IF EXISTS `v_product_sales_summary`;
/*!50001 DROP VIEW IF EXISTS `v_product_sales_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_product_sales_summary` AS SELECT 
 1 AS `product_id`,
 1 AS `product_name`,
 1 AS `category`,
 1 AS `total_quantity`,
 1 AS `total_sales_amount`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_customer_order_summary`
--

/*!50001 DROP VIEW IF EXISTS `v_customer_order_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_customer_order_summary` AS select `v_order_summary`.`customer_id` AS `customer_id`,`v_order_summary`.`customer_name` AS `customer_name`,count(`v_order_summary`.`order_id`) AS `order_count`,sum(`v_order_summary`.`order_total_amount`) AS `customer_total_amount` from `v_order_summary` group by `v_order_summary`.`customer_id`,`v_order_summary`.`customer_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_order_detail`
--

/*!50001 DROP VIEW IF EXISTS `v_order_detail`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_order_detail` AS select `o`.`order_id` AS `order_id`,`c`.`customer_id` AS `customer_id`,`c`.`customer_name` AS `customer_name`,`o`.`order_status` AS `order_status`,`o`.`order_date` AS `order_date`,`p`.`product_id` AS `product_id`,`p`.`product_name` AS `product_name`,`p`.`category` AS `category`,`oi`.`quantity` AS `quantity`,`oi`.`unit_price` AS `unit_price`,(`oi`.`quantity` * `oi`.`unit_price`) AS `item_amount` from (((`order_items` `oi` join `orders` `o` on((`oi`.`order_id` = `o`.`order_id`))) join `customers` `c` on((`o`.`customer_id` = `c`.`customer_id`))) join `products` `p` on((`oi`.`product_id` = `p`.`product_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_order_summary`
--

/*!50001 DROP VIEW IF EXISTS `v_order_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_order_summary` AS select `v_order_detail`.`order_id` AS `order_id`,`v_order_detail`.`customer_id` AS `customer_id`,`v_order_detail`.`customer_name` AS `customer_name`,`v_order_detail`.`order_status` AS `order_status`,`v_order_detail`.`order_date` AS `order_date`,sum(`v_order_detail`.`item_amount`) AS `order_total_amount` from `v_order_detail` group by `v_order_detail`.`order_id`,`v_order_detail`.`customer_id`,`v_order_detail`.`customer_name`,`v_order_detail`.`order_status`,`v_order_detail`.`order_date` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_product_sales_summary`
--

/*!50001 DROP VIEW IF EXISTS `v_product_sales_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_product_sales_summary` AS select `v_order_detail`.`product_id` AS `product_id`,`v_order_detail`.`product_name` AS `product_name`,`v_order_detail`.`category` AS `category`,sum(`v_order_detail`.`quantity`) AS `total_quantity`,sum(`v_order_detail`.`item_amount`) AS `total_sales_amount` from `v_order_detail` group by `v_order_detail`.`product_id`,`v_order_detail`.`product_name`,`v_order_detail`.`category` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-14 13:16:11
