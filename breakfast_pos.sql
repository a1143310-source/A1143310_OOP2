-- MySQL dump 10.13  Distrib 9.7.0, for macos15 (arm64)
--
-- Host: localhost    Database: breakfast_pos
-- ------------------------------------------------------
-- Server version	9.7.0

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
-- Table structure for table `addon_ingredients`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addon_ingredients` (
  `addon_id` bigint NOT NULL,
  `ingredient_id` bigint NOT NULL,
  PRIMARY KEY (`addon_id`,`ingredient_id`),
  KEY `ingredient_id` (`ingredient_id`),
  CONSTRAINT `addon_ingredients_ibfk_1` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addon_ingredients`
--

LOCK TABLES `addon_ingredients` WRITE;
/*!40000 ALTER TABLE `addon_ingredients` DISABLE KEYS */;
INSERT INTO `addon_ingredients` VALUES (6,65),(2,100),(1,104);
/*!40000 ALTER TABLE `addon_ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `addons`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addons` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` int DEFAULT '0',
  `is_sold_out` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addons`
--

LOCK TABLES `addons` WRITE;
/*!40000 ALTER TABLE `addons` DISABLE KEYS */;
INSERT INTO `addons` VALUES (1,'加蛋',15,0),(2,'加起司',10,0),(3,'升級雙層肉',25,0),(4,'去美乃滋',0,0),(5,'微冰',0,0),(6,'加培根',15,0),(7,'去洋蔥',0,0),(8,'不加胡椒',0,0),(9,'不加醬',0,0),(10,'醬料另外放',0,0);
/*!40000 ALTER TABLE `addons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `business_opened_v6`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `business_opened_v6` (
  `session_id` bigint NOT NULL,
  `opened_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `business_opened_v6`
--

LOCK TABLES `business_opened_v6` WRITE;
/*!40000 ALTER TABLE `business_opened_v6` DISABLE KEYS */;
INSERT INTO `business_opened_v6` VALUES (5,'2026-12-11 02:05:31');
/*!40000 ALTER TABLE `business_opened_v6` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `business_sessions`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `business_sessions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `opened_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `closed_at` datetime DEFAULT NULL,
  `active_slot` tinyint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `active_slot` (`active_slot`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `business_sessions`
--

LOCK TABLES `business_sessions` WRITE;
/*!40000 ALTER TABLE `business_sessions` DISABLE KEYS */;
INSERT INTO `business_sessions` VALUES (2,'2026-12-11 00:59:17','2026-12-11 01:16:44',NULL),(3,'2026-12-11 01:16:44','2026-12-11 01:18:13',NULL),(4,'2026-12-11 01:18:13','2026-12-11 01:43:24',NULL),(5,'2026-12-11 01:43:24',NULL,1);
/*!40000 ALTER TABLE `business_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'漢堡類'),(2,'吐司類'),(3,'蛋餅類'),(4,'飲料類'),(5,'超值套餐'),(6,'漢堡'),(7,'滿福堡'),(8,'地鐵堡'),(9,'吐司'),(10,'蛋餅'),(11,'總匯'),(12,'燒餅'),(13,'厚片／薄片'),(14,'鐵板麵'),(15,'點心'),(16,'飲料');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `combo_options`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `combo_options` (
  `product_id` bigint NOT NULL,
  `main_product_id` bigint NOT NULL,
  `display_name` varchar(150) NOT NULL,
  `drink_credit` decimal(10,2) NOT NULL,
  PRIMARY KEY (`product_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `combo_options`
--

LOCK TABLES `combo_options` WRITE;
/*!40000 ALTER TABLE `combo_options` DISABLE KEYS */;
INSERT INTO `combo_options` VALUES (8,1,'雞腿堡套餐',25.00),(9,61,'蘋果沙拉燒餅套餐',25.00),(10,21,'起司牛肉堡套餐',25.00),(11,5,'培根蛋餅套餐',25.00),(12,52,'里肌總匯套餐',25.00),(13,25,'德國香腸地鐵堡套餐',25.00),(14,76,'黑胡椒鐵板麵套餐',20.00),(15,136,'照燒豬排蛋餅套餐',25.00);
/*!40000 ALTER TABLE `combo_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingredients`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredients` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `is_sold_out` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=114 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredients`
--

LOCK TABLES `ingredients` WRITE;
/*!40000 ALTER TABLE `ingredients` DISABLE KEYS */;
INSERT INTO `ingredients` VALUES (57,'九層塔',0),(58,'乳酪餅',0),(59,'卡啦雞腿排',1),(60,'厚片吐司',0),(61,'可可粉',0),(62,'吐司',0),(63,'咖啡豆',0),(64,'地鐵堡麵包',0),(65,'培根',0),(66,'奶油',0),(67,'奶精',0),(68,'奶酥醬',0),(69,'嫩雞肉',0),(70,'巧克力醬',0),(71,'德國香腸',0),(72,'柳橙汁',0),(73,'滿福堡麵包',0),(74,'漢堡麵包',0),(75,'火腿',0),(76,'炸豬排',0),(77,'烏龍麵',0),(78,'照燒豬肉',0),(79,'熱狗',0),(80,'燒餅',0),(81,'牛肉排',0),(82,'玉米',0),(83,'紅茶茶底',0),(84,'義大利肉醬',0),(85,'肉鬆',0),(86,'花生醬',0),(87,'草莓醬',0),(88,'蔥',0),(89,'蔬菜',0),(90,'薯條',0),(91,'薯餅',0),(92,'蘋果',0),(93,'蘑菇肉醬',0),(94,'蘿蔔糕',0),(95,'蛋餅皮',0),(96,'蝦排',0),(97,'豆漿',0),(98,'豚骨湯底',0),(99,'豬肉排',0),(100,'起司',0),(101,'辣椒',0),(102,'里肌肉',0),(103,'雞塊',0),(104,'雞蛋',0),(105,'香蒜醬',0),(106,'香雞排',0),(107,'魚排',0),(108,'鮪魚',0),(109,'鮮奶',0),(110,'鳳梨',0),(111,'麵條',0),(112,'黑胡椒肉醬',0);
/*!40000 ALTER TABLE `ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_runtime_v6`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_runtime_v6` (
  `item_id` bigint NOT NULL,
  `stage` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NEW',
  `required_ids` text COLLATE utf8mb4_unicode_ci,
  `cancel_reason` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  PRIMARY KEY (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_runtime_v6`
--

LOCK TABLES `item_runtime_v6` WRITE;
/*!40000 ALTER TABLE `item_runtime_v6` DISABLE KEYS */;
INSERT INTO `item_runtime_v6` VALUES (1,'COMPLETE',NULL,NULL,NULL),(2,'COMPLETE',NULL,NULL,NULL),(3,'COMPLETE',NULL,NULL,NULL),(4,'COMPLETE',NULL,NULL,NULL),(5,'COMPLETE',NULL,NULL,NULL),(6,'COMPLETE',NULL,NULL,NULL),(7,'COMPLETE',NULL,NULL,NULL),(8,'COMPLETE',NULL,NULL,NULL),(9,'COMPLETE',NULL,NULL,NULL),(10,'COMPLETE',NULL,NULL,NULL),(11,'COMPLETE',NULL,NULL,NULL),(12,'COMPLETE',NULL,NULL,NULL),(13,'COMPLETE',NULL,NULL,NULL),(14,'COMPLETE',NULL,NULL,NULL),(15,'COMPLETE',NULL,NULL,NULL),(16,'COMPLETE',NULL,NULL,NULL),(17,'COMPLETE',NULL,NULL,NULL),(18,'COMPLETE',NULL,NULL,NULL),(19,'COMPLETE',NULL,NULL,NULL),(20,'COMPLETE',NULL,NULL,NULL),(21,'COMPLETE',NULL,NULL,NULL),(22,'COMPLETE',NULL,NULL,NULL),(23,'COMPLETE',NULL,NULL,NULL),(24,'COMPLETE',NULL,NULL,NULL),(25,'COMPLETE',NULL,NULL,NULL),(26,'COMPLETE',NULL,NULL,NULL),(27,'COMPLETE',NULL,NULL,NULL),(28,'COMPLETE',NULL,NULL,NULL),(29,'COMPLETE',NULL,NULL,NULL),(30,'COMPLETE',NULL,NULL,NULL),(31,'COMPLETE',NULL,NULL,NULL),(32,'CANCELLED',NULL,NULL,NULL),(33,'CANCELLED',NULL,NULL,NULL),(34,'CANCELLED',NULL,NULL,NULL),(35,'CANCELLED',NULL,NULL,NULL),(36,'CANCELLED',NULL,NULL,NULL),(37,'CANCELLED',NULL,NULL,NULL),(38,'COMPLETE','[83]',NULL,NULL),(39,'COMPLETE','[60,68]',NULL,NULL),(40,'COMPLETE','[104,111,112]',NULL,NULL),(41,'COMPLETE','[65,80,104]',NULL,NULL),(42,'COMPLETE','[62,66]',NULL,NULL),(43,'COMPLETE','[84,111]',NULL,NULL),(44,'COMPLETE','[80,83,89,92,100]',NULL,NULL),(45,'COMPLETE','[65,80,108]',NULL,NULL),(46,'COMPLETE','[80,108]',NULL,NULL),(47,'COMPLETE','[62,86]',NULL,NULL),(48,'COMPLETE','[62,100,104]',NULL,NULL),(49,'COMPLETE','[72]',NULL,NULL),(50,'COOKING','[62,65,100,104,108]',NULL,NULL),(51,'COMPLETE','[62,65,102]',NULL,NULL),(52,'COMPLETE','[83,109]',NULL,NULL);
/*!40000 ALTER TABLE `item_runtime_v6` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_cancellations`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_cancellations` (
  `order_id` bigint NOT NULL,
  `reason` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cancelled_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_cancellations`
--

LOCK TABLES `order_cancellations` WRITE;
/*!40000 ALTER TABLE `order_cancellations` DISABLE KEYS */;
INSERT INTO `order_cancellations` VALUES (16,'r','2026-12-11 01:34:27'),(17,'顧客更改餐點／重新點餐','2026-12-11 01:43:15'),(18,'顧客更改餐點／重新點餐','2026-12-11 01:45:59');
/*!40000 ALTER TABLE `order_cancellations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_cash_v6`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_cash_v6` (
  `order_id` bigint NOT NULL,
  `received` decimal(12,2) NOT NULL,
  `change_due` decimal(12,2) NOT NULL,
  PRIMARY KEY (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_cash_v6`
--

LOCK TABLES `order_cash_v6` WRITE;
/*!40000 ALTER TABLE `order_cash_v6` DISABLE KEYS */;
INSERT INTO `order_cash_v6` VALUES (19,200.00,90.00),(20,175.00,50.00),(21,140.00,1.00),(22,60.00,0.00),(23,100.00,35.00),(24,500.00,425.00),(25,500.00,400.00);
/*!40000 ALTER TABLE `order_cash_v6` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `addons_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtotal` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,1,'卡啦雞腿堡','加蛋, 去美乃滋',70),(2,2,1,'卡啦雞腿堡','加蛋, 去美乃滋',70),(3,3,2,'豬肉滿福堡','加蛋, 加起司, 微冰, 去洋蔥, 醬料另外放',70),(4,3,5,'培根蛋餅','加蛋, 加起司, 升級雙層肉',85),(5,3,4,'肉片吐司','加起司, 去美乃滋',50),(6,4,23,'起司滿福堡','加蛋, 加起司, 升級雙層肉',90),(7,4,30,'起司吐司','加蛋, 加起司',50),(8,4,52,'里肌總匯','加蛋, 升級雙層肉',110),(9,4,52,'里肌總匯','加蛋, 升級雙層肉',110),(10,4,58,'培根燒餅','',40),(11,5,89,'紅茶（L）','熱飲, 少糖',20),(12,5,100,'可可（M）','微冰',20),(13,6,99,'豆漿（L）','去冰, 半糖',25),(14,6,97,'鮮奶咖啡（L）','正常冰, 正常糖',50),(15,7,95,'美式咖啡（L）','正常冰, 正常糖',35),(16,7,99,'豆漿（L）','正常冰, 正常糖',25),(17,8,92,'鮮奶茶（M）','去冰, 半糖',30),(18,9,1,'卡啦雞腿堡','加起司、升級雙層肉、去洋蔥',90),(19,9,8,'雞腿堡套餐','加起司、去美乃滋、套餐飲料：鮮奶茶（M）、飲料：微冰、飲料：少糖',94),(20,10,9,'蘋果沙拉燒餅套餐','套餐飲料：美式咖啡（L）、飲料：正常冰、飲料：正常糖',79),(21,11,39,'原味蛋餅','加蛋、加起司',50),(22,11,10,'起司牛肉堡套餐','加蛋、加起司、去美乃滋、醬料另外放、套餐飲料：奶茶（M）、飲料：微冰、飲料：少糖',114),(23,12,8,'雞腿堡套餐','加起司、套餐飲料：奶茶（L）、飲料：微冰、飲料：正常糖',89),(24,13,63,'奶油薄片','',15),(25,13,63,'奶油薄片','',15),(26,13,64,'花生薄片','',15),(27,13,66,'草莓厚片','',25),(28,13,59,'鮪魚燒餅','加起司',55),(29,14,26,'醬燒豬排地鐵堡','',55),(30,14,103,'冰柳橙汁（L）','正常冰、正常糖',35),(31,15,24,'雙層豬肉起司堡','升級雙層肉、去洋蔥',110),(32,16,5,'培根蛋餅','加起司',45),(33,16,12,'里肌總匯套餐','加起司、升級雙層肉、去洋蔥、套餐飲料：紅茶（L）、飲料：微冰、飲料：正常糖',124),(34,17,1,'卡啦雞腿堡','加起司、去洋蔥',65),(35,18,25,'德國香腸地鐵堡','加起司、加培根、去美乃滋',80),(36,18,27,'黑胡椒嫩雞地鐵堡','升級雙層肉、不加胡椒',80),(37,18,9,'蘋果沙拉燒餅套餐','加起司、不加胡椒、套餐飲料：紅茶（L）、飲料：微冰、飲料：正常糖',79),(38,19,7,'熱紅茶','熱飲、半糖',15),(39,19,70,'奶酥厚片','',25),(40,19,76,'黑胡椒肉醬鐵板麵','加蛋',70),(41,20,58,'培根燒餅','加蛋、去洋蔥',55),(42,20,63,'奶油薄片','',15),(43,20,75,'義大利肉醬鐵板麵','',55),(44,21,9,'蘋果沙拉燒餅套餐','加起司、去洋蔥、套餐飲料：熱紅茶、飲料：熱飲、飲料：微糖',79),(45,21,59,'鮪魚燒餅','加培根、去洋蔥',60),(46,22,59,'鮪魚燒餅','',45),(47,22,64,'花生薄片','',15),(48,23,30,'起司吐司','加蛋、去洋蔥、不加胡椒',40),(49,23,102,'冰柳橙汁（M）','正常冰、正常糖',25),(50,24,35,'鮪魚吐司','加蛋、加起司、加培根、去美乃滋、去洋蔥、備註：你好',75),(51,25,36,'里肌吐司','加培根',60),(52,25,93,'鮮奶茶（L）','熱飲、微糖',40);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_requests_v6`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_requests_v6` (
  `request_id` varchar(36) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `order_id` bigint NOT NULL,
  `payload_hash` char(64) CHARACTER SET ascii COLLATE ascii_general_ci NOT NULL,
  PRIMARY KEY (`request_id`),
  UNIQUE KEY `order_id` (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_requests_v6`
--

LOCK TABLES `order_requests_v6` WRITE;
/*!40000 ALTER TABLE `order_requests_v6` DISABLE KEYS */;
INSERT INTO `order_requests_v6` VALUES ('0b2fd148-0919-4bf3-ae30-b6599cecdc6f',21,'fe4dad0c4e0722576f4004e24e3210a723ee8b9d03e270b8ab04882503e5e27d'),('3e711e06-db83-4095-806c-1250a73269d0',25,'3f7b255e32cd0d7aa50daf3e132185e07c2fd66fb38fd6810cddcd52e7ace8b3'),('5fa21a56-58c2-49e7-b186-d94b442e0874',22,'cbc29e91d6c7f05cf6f4f2535f55602dcfa8cbf440d59c03c5b2a054e258aea9'),('8fc92887-fb4c-4c01-814d-9d23425a5260',24,'dd70310b9bd144105c6021d970e5e60b47972552d376eb3e0e65594a857e68f2'),('ba4c6fde-d301-4c30-bdae-aab26fd430f4',19,'89ac965ba99d0a76d24bae33882db836912d077bfc24f0e8f0494c6b16443169'),('d26dc55a-4062-4b00-be94-4432326c4927',23,'a31952c59e13ad1cde615d484370a1d396f26e4cc75d9c8f017528851661d5a3'),('f6d3e651-d1f8-4cc9-8c78-d85a44444686',20,'09335fe8ac812be8a635d0b7afe0b7156cb2dac39834b834a388d9ebad0557cf');
/*!40000 ALTER TABLE `order_requests_v6` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_runtime`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_runtime` (
  `order_id` bigint NOT NULL,
  `session_id` bigint NOT NULL,
  `display_number` bigint NOT NULL,
  `table_number` int DEFAULT NULL,
  `stage` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NEW',
  `completed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  UNIQUE KEY `uq_session_number` (`session_id`,`display_number`),
  CONSTRAINT `order_runtime_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `business_sessions` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_runtime`
--

LOCK TABLES `order_runtime` WRITE;
/*!40000 ALTER TABLE `order_runtime` DISABLE KEYS */;
INSERT INTO `order_runtime` VALUES (1,2,101,NULL,'COMPLETE','2026-12-11 01:01:26'),(2,2,102,NULL,'COMPLETE','2026-12-11 01:01:27'),(3,2,103,NULL,'COMPLETE',NULL),(4,2,104,NULL,'COMPLETE',NULL),(5,2,105,NULL,'COMPLETE',NULL),(6,2,106,NULL,'COMPLETE',NULL),(7,2,107,NULL,'COMPLETE',NULL),(8,2,108,NULL,'COMPLETE',NULL),(9,2,109,NULL,'COMPLETE',NULL),(10,2,110,NULL,'COMPLETE',NULL),(11,2,111,4,'COMPLETE','2026-12-11 01:16:27'),(12,3,101,2,'COMPLETE','2026-12-11 01:17:53'),(13,3,102,NULL,'COMPLETE','2026-12-11 01:17:55'),(14,4,101,NULL,'COMPLETE','2026-12-11 01:19:09'),(15,4,102,NULL,'COMPLETE','2026-12-11 01:27:53'),(16,4,103,3,'CANCELLED',NULL),(17,4,104,1,'CANCELLED',NULL),(18,5,101,4,'CANCELLED',NULL),(19,5,102,4,'COMPLETE','2026-12-11 02:08:27'),(20,5,103,3,'COMPLETE','2026-12-11 02:10:29'),(21,5,104,2,'COMPLETE','2026-12-11 02:10:31'),(22,5,105,2,'COMPLETE','2026-12-11 09:25:07'),(23,5,106,5,'COMPLETE','2026-12-11 09:35:39'),(24,5,107,2,'COOKING',NULL),(25,5,108,3,'COMPLETE','2026-12-18 09:28:13');
/*!40000 ALTER TABLE `order_runtime` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_number` int NOT NULL,
  `order_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_method` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_price` int NOT NULL,
  `is_completed` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,101,'DINE_IN','CASH',70,1,'2026-12-05 18:28:25'),(2,101,'DINE_IN','CASH',70,1,'2026-12-10 15:14:09'),(3,101,'DINE_IN','CASH',205,1,'2026-12-10 15:33:28'),(4,101,'DINE_IN','CASH',400,1,'2026-12-10 16:01:11'),(5,102,'DINE_IN','CASH',40,1,'2026-12-10 16:01:41'),(6,103,'DINE_IN','CASH',75,1,'2026-12-10 16:09:02'),(7,104,'DINE_IN','CASH',60,1,'2026-12-10 16:09:07'),(8,105,'DINE_IN','CASH',30,1,'2026-12-10 16:09:13'),(9,106,'DINE_IN','CASH',184,1,'2026-12-10 16:26:34'),(10,107,'DINE_IN','CASH',79,1,'2026-12-10 16:28:00'),(11,108,'DINE_IN','CASH',164,1,'2026-12-10 17:15:38'),(12,109,'DINE_IN','CASH',89,1,'2026-12-10 17:17:01'),(13,110,'TAKE_OUT','CASH',125,1,'2026-12-10 17:17:35'),(14,111,'TAKE_OUT','CASH',90,1,'2026-12-10 17:19:03'),(15,112,'TAKE_OUT','CASH',110,1,'2026-12-10 17:21:20'),(16,113,'DINE_IN','CASH',169,0,'2026-12-10 17:32:55'),(17,114,'DINE_IN','CASH',65,0,'2026-12-10 17:43:08'),(18,115,'DINE_IN','CASH',239,0,'2026-12-10 17:45:53'),(19,116,'DINE_IN','CASH',110,1,'2026-12-10 18:08:17'),(20,117,'DINE_IN','CASH',125,1,'2026-12-10 18:09:22'),(21,118,'DINE_IN','CASH',139,1,'2026-12-10 18:10:17'),(22,119,'DINE_IN','CASH',60,1,'2026-12-10 18:23:33'),(23,120,'DINE_IN','CASH',65,1,'2026-12-11 01:35:12'),(24,121,'DINE_IN','CASH',75,0,'2026-12-18 01:26:50'),(25,122,'DINE_IN','CASH',100,1,'2026-12-18 01:27:49');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_ingredients`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_ingredients` (
  `product_id` bigint NOT NULL,
  `ingredient_id` bigint NOT NULL,
  PRIMARY KEY (`product_id`,`ingredient_id`),
  KEY `ingredient_id` (`ingredient_id`),
  CONSTRAINT `product_ingredients_ibfk_1` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_ingredients`
--

LOCK TABLES `product_ingredients` WRITE;
/*!40000 ALTER TABLE `product_ingredients` DISABLE KEYS */;
INSERT INTO `product_ingredients` VALUES (42,57),(84,57),(79,58),(1,59),(3,59),(55,59),(66,60),(67,60),(68,60),(69,60),(70,60),(71,60),(72,60),(73,60),(100,61),(101,61),(4,62),(29,62),(30,62),(31,62),(32,62),(33,62),(34,62),(35,62),(36,62),(37,62),(38,62),(52,62),(53,62),(54,62),(55,62),(56,62),(57,62),(62,62),(63,62),(64,62),(65,62),(94,63),(95,63),(96,63),(97,63),(25,64),(26,64),(27,64),(28,64),(5,65),(34,65),(58,65),(63,66),(67,66),(6,67),(90,67),(91,67),(70,68),(27,69),(57,69),(65,70),(69,70),(25,71),(47,71),(83,71),(102,72),(103,72),(2,73),(23,73),(24,73),(1,74),(3,74),(16,74),(17,74),(18,74),(19,74),(20,74),(21,74),(22,74),(33,75),(38,75),(44,75),(73,75),(20,76),(50,76),(56,76),(77,77),(17,78),(26,78),(136,78),(85,79),(58,80),(59,80),(60,80),(61,80),(21,81),(43,82),(6,83),(7,83),(88,83),(89,83),(90,83),(91,83),(92,83),(93,83),(75,84),(31,85),(41,85),(64,86),(68,86),(62,87),(66,87),(28,88),(78,88),(37,89),(40,89),(48,89),(52,89),(53,89),(54,89),(55,89),(56,89),(57,89),(61,89),(81,90),(38,91),(49,91),(86,91),(61,92),(74,93),(78,94),(82,94),(5,95),(39,95),(40,95),(41,95),(42,95),(43,95),(44,95),(45,95),(46,95),(47,95),(48,95),(49,95),(50,95),(51,95),(136,95),(22,96),(51,96),(98,97),(99,97),(77,98),(2,99),(4,99),(24,99),(37,99),(21,100),(23,100),(24,100),(30,100),(38,100),(45,100),(49,100),(53,100),(57,100),(72,100),(73,100),(3,101),(48,101),(54,101),(55,101),(19,102),(28,102),(36,102),(52,102),(60,102),(80,103),(5,104),(28,104),(29,104),(37,104),(39,104),(40,104),(41,104),(42,104),(43,104),(44,104),(45,104),(46,104),(47,104),(48,104),(49,104),(50,104),(51,104),(52,104),(53,104),(54,104),(55,104),(56,104),(57,104),(78,104),(84,104),(87,104),(136,104),(71,105),(16,106),(32,106),(18,107),(53,107),(35,108),(46,108),(48,108),(54,108),(59,108),(72,108),(92,109),(93,109),(96,109),(97,109),(73,110),(74,111),(75,111),(76,111),(76,112);
/*!40000 ALTER TABLE `product_ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` int NOT NULL,
  `is_sold_out` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,'卡啦雞腿堡',55,0),(2,1,'豬肉滿福堡',45,0),(3,1,'勁辣雞腿堡',60,0),(4,2,'肉片吐司',40,0),(5,3,'培根蛋餅',35,0),(6,4,'大杯冰奶茶',20,0),(7,4,'熱紅茶',15,0),(8,5,'雞腿堡套餐＋奶茶（L）',79,0),(9,5,'蘋果沙拉燒餅套餐＋奶茶（L）',69,0),(10,5,'起司牛肉堡套餐＋奶茶（L）',89,0),(11,5,'培根蛋餅套餐＋奶茶（L）',59,0),(12,5,'里肌總匯套餐＋奶茶（L）',89,0),(13,5,'德國香腸地鐵堡套餐＋奶茶（L）',79,0),(14,5,'黑胡椒鐵板麵套餐＋奶茶（M）',75,0),(15,5,'照燒豬排蛋餅套餐＋奶茶（L）',79,0),(16,6,'香雞漢堡',35,0),(17,6,'照燒豬肉漢堡',45,0),(18,6,'魚排漢堡',45,0),(19,6,'里肌漢堡',50,0),(20,6,'日式炸豬排漢堡',70,0),(21,6,'起司牛肉堡',65,0),(22,6,'香檸黃金蝦排堡',75,0),(23,7,'起司滿福堡',40,0),(24,7,'雙層豬肉起司堡',85,0),(25,8,'德國香腸地鐵堡',55,0),(26,8,'醬燒豬排地鐵堡',55,0),(27,8,'黑胡椒嫩雞地鐵堡',55,0),(28,8,'香蔥里肌嫩蛋地鐵堡',65,0),(29,9,'煎蛋吐司',25,0),(30,9,'起司吐司',25,0),(31,9,'肉鬆吐司',25,0),(32,9,'香雞吐司',30,0),(33,9,'火腿吐司',30,0),(34,9,'培根吐司',30,0),(35,9,'鮪魚吐司',35,0),(36,9,'里肌吐司',45,0),(37,9,'鮮蔬肉蛋吐司',55,0),(38,9,'火腿起司薯餅吐司',50,0),(39,10,'原味蛋餅',25,0),(40,10,'蔬菜蛋餅',30,0),(41,10,'肉鬆蛋餅',30,0),(42,10,'九層塔蛋餅',30,0),(43,10,'玉米蛋餅',30,0),(44,10,'火腿蛋餅',30,0),(45,10,'起司蛋餅',35,0),(46,10,'鮪魚蛋餅',40,0),(47,10,'德國香腸蛋餅',45,0),(48,10,'辣鮪魚蔬菜蛋餅',50,0),(49,10,'薯餅起司蛋餅',50,0),(50,10,'日式炸豬排蛋餅',70,0),(51,10,'香檸黃金蝦排蛋餅',70,0),(52,11,'里肌總匯',70,0),(53,11,'魚排起司總匯',70,0),(54,11,'墨西哥辣椒鮪魚總匯',70,0),(55,11,'勁辣雞腿總匯',80,0),(56,11,'日式炸豬排總匯',90,0),(57,11,'舒肥雞起司總匯',70,0),(58,12,'培根燒餅',40,0),(59,12,'鮪魚燒餅',45,0),(60,12,'里肌燒餅',50,0),(61,12,'蘋果沙拉燒餅',45,0),(62,13,'草莓薄片',15,0),(63,13,'奶油薄片',15,0),(64,13,'花生薄片',15,0),(65,13,'巧克力薄片',15,0),(66,13,'草莓厚片',25,0),(67,13,'奶油厚片',25,0),(68,13,'花生厚片',25,0),(69,13,'巧克力厚片',25,0),(70,13,'奶酥厚片',25,0),(71,13,'香蒜厚片',25,0),(72,13,'焗烤鮪魚厚片',45,0),(73,13,'焗烤夏威夷厚片',45,0),(74,14,'蘑菇肉醬鐵板麵',55,0),(75,14,'義大利肉醬鐵板麵',55,0),(76,14,'黑胡椒肉醬鐵板麵',55,0),(77,14,'濃厚豚骨烏龍麵',95,0),(78,15,'炸蘿蔔糕佐蔥蛋',55,0),(79,15,'高鈣乳酪餅',35,0),(80,15,'麥克雞塊（5入）',35,0),(81,15,'脆薯',35,0),(82,15,'香煎蘿蔔糕',30,0),(83,15,'德國香腸',20,0),(84,15,'九層塔蛋',20,0),(85,15,'熱狗',15,0),(86,15,'薯餅',15,0),(87,15,'荷包蛋',10,0),(88,16,'紅茶（M）',15,0),(89,16,'紅茶（L）',20,0),(90,16,'奶茶（M）',20,0),(91,16,'奶茶（L）',25,0),(92,16,'鮮奶茶（M）',30,0),(93,16,'鮮奶茶（L）',40,0),(94,16,'美式咖啡（M）',25,0),(95,16,'美式咖啡（L）',35,0),(96,16,'鮮奶咖啡（M）',40,0),(97,16,'鮮奶咖啡（L）',50,0),(98,16,'豆漿（M）',20,0),(99,16,'豆漿（L）',25,0),(100,16,'可可（M）',20,0),(101,16,'可可（L）',30,0),(102,16,'冰柳橙汁（M）',25,0),(103,16,'冰柳橙汁（L）',35,0),(136,3,'照燒豬排蛋餅',55,0);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'breakfast_pos'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-27  1:09:55
