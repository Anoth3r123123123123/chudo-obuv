-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: localhost    Database: chudo_obuv
-- ------------------------------------------------------
-- Server version	8.4.3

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
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Детская обувь'),(2,'Женская обувь'),(3,'Мужская обувь');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manufacturers`
--

DROP TABLE IF EXISTS `manufacturers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manufacturers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `manufacturers_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manufacturers`
--

LOCK TABLES `manufacturers` WRITE;
/*!40000 ALTER TABLE `manufacturers` DISABLE KEYS */;
INSERT INTO `manufacturers` VALUES (15,'Азимут'),(10,'Барбари'),(16,'Берестов'),(6,'Весна'),(7,'Здоровый шаг'),(8,'Карапуз'),(13,'Кожевенные традиции'),(3,'Лапушка'),(9,'Маленький франт'),(1,'Малыш-Спорт'),(14,'Модный силуэт'),(5,'Северята'),(12,'Стиль и комфорт'),(11,'Твой комфорт'),(4,'Тёплые ножки'),(2,'Топ-Топ');
/*!40000 ALTER TABLE `manufacturers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `stock_item_id` bigint unsigned NOT NULL,
  `quantity` int unsigned NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_items_order_id_stock_item_id_unique` (`order_id`,`stock_item_id`),
  KEY `order_items_stock_item_id_foreign` (`stock_item_id`),
  CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_stock_item_id_foreign` FOREIGN KEY (`stock_item_id`) REFERENCES `stock_items` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,1,1,2190.00),(2,1,20,1,2790.00),(3,2,30,1,25000.00),(4,2,39,1,7500.00),(5,3,34,1,17000.00),(6,3,57,1,8565.00),(7,3,65,1,7795.00),(8,4,50,1,7757.00),(9,4,48,1,12340.00),(10,4,44,1,7130.00),(11,4,62,1,8765.00),(12,4,32,1,15000.00),(13,5,77,1,9567.00),(14,5,87,1,21500.00),(15,5,73,1,7890.00),(16,6,80,1,24569.00),(17,6,89,1,14567.00),(18,6,91,1,15670.00),(19,7,16,1,4290.00),(20,7,2,2,2190.00),(21,7,24,1,1690.00),(22,8,86,1,25625.00),(23,8,75,3,7890.00),(24,8,70,2,6550.00),(25,9,7,1,2490.00),(26,9,14,2,3190.00),(27,10,53,1,7550.00),(28,10,43,1,7130.00),(29,10,46,1,12340.00),(30,10,61,2,8765.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `order_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `total_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_user_id_foreign` (`user_id`),
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,3,'2026-04-02 08:00:00',4980.00,NULL,NULL),(2,17,'2026-04-05 08:00:00',32500.00,NULL,NULL),(3,7,'2026-04-08 08:00:00',33360.00,NULL,NULL),(4,15,'2026-04-12 08:00:00',50992.00,NULL,NULL),(5,12,'2026-04-18 08:00:00',38957.00,NULL,NULL),(6,9,'2026-04-22 08:00:00',54806.00,NULL,NULL),(7,14,'2026-04-25 08:00:00',10360.00,NULL,NULL),(8,20,'2026-04-28 08:00:00',62395.00,NULL,NULL),(9,5,'2026-05-05 08:00:00',8870.00,NULL,NULL),(10,17,'2026-05-08 08:00:00',44550.00,NULL,NULL);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `subcategory_id` bigint unsigned NOT NULL,
  `manufacturer_id` bigint unsigned NOT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `composition` text COLLATE utf8mb4_unicode_ci,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `products_subcategory_id_foreign` (`subcategory_id`),
  KEY `products_manufacturer_id_foreign` (`manufacturer_id`),
  CONSTRAINT `products_manufacturer_id_foreign` FOREIGN KEY (`manufacturer_id`) REFERENCES `manufacturers` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `products_subcategory_id_foreign` FOREIGN KEY (`subcategory_id`) REFERENCES `subcategories` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,1,'Кроссовки детские «Звёздочка» экокожа','IMG_KS_195217.png','Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ','Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск',2190.00,NULL,NULL),(2,1,2,'Кроссовки детские «Гонщик» экокожа','IMG_KS_195213.png','Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — термопластичная резина (ТЭП)','Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров',2490.00,NULL,NULL),(3,1,3,'Кроссовки детские «Радуга» экокожа перфорированная','IMG_KS_195222.png','Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА','Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда',1990.00,NULL,NULL),(4,2,4,'Сапожки детские «Снежинка» зимние на меху','IMG_KB_185501.png','Верх — экокожа морозостойкая, утеплитель — искусственный мех (акрил 70%, полиэстер 30%), подкладка — флис, подошва — термоэластопласт (ТЭП)','Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск',3490.00,NULL,NULL),(5,2,5,'Сапожки детские «Медвежонок» демисезонные непромокаемые','IMG_KB_164816.png','Верх — плащёвая ткань с водоотталкивающей пропиткой (полиэстер 100%), отделка — экокожа, подкладка — микрофибра, мембрана — AirTex, подошва — резина','Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск',3190.00,NULL,NULL),(6,2,6,'Сапожки детские «Принцесса» кожаные','IMG_KB_164811.png','Верх — натуральная кожа (КРС), подкладка — шерсть натуральная (70%), байка (30%), стелька — войлочная, подошва — полиуретан','Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула',4290.00,NULL,NULL),(7,3,7,'Сандалии детские «Пчёлка» ортопедические летние','IMG_KSd_195207.png','Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором (латекс + пробка), подошва — каучук','Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж',2790.00,NULL,NULL),(8,3,8,'Сандалии детские «Морячок» текстильные с фиксатором','IMG_KSd_185508.png','Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая','Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар',1690.00,NULL,NULL),(9,4,9,'Туфли детские «Бантик» лаковые праздничные','IMG_KSho_185512.png','Верх — искусственная лаковая кожа (ПВХ), носок усиленный — термопластичный полиуретан, подкладка — кожа искусственная дышащая, стелька — анатомическая с амортизацией, подошва — полиуретан','Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва',2390.00,NULL,NULL),(10,5,10,'Сапоги зимние натуральная кожа','IMG_WB_170905.png','Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина','Сапоги женские зимние, нескользящая, устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск',25000.00,NULL,NULL),(11,5,10,'Сапоги осенние натуральная кожа','IMG_WB_170859.png','Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР','Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск',15000.00,NULL,NULL),(12,5,11,'Сапоги трубы демисезонные замшевые','IMG_WB_170906.png','Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина','Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль',17000.00,NULL,NULL),(13,6,12,'Босоножки «Песчаный берег» коричневые','IMG_WSd_174332.png','Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа','Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург',7500.00,NULL,NULL),(14,6,13,'Женские босоножки «Черный кофе» со скульптурным каблуком','IMG_WSd_185156.png','Верх — кожа собственного производств, подкладка — кожа; подошва: резина','Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва гарантируют комфорт. Производитель: ЗАО «Кожевенные традиции», г. Вятка',5600.00,NULL,NULL),(15,6,14,'Босоножки женские «Летний бриз»','IMG_WSd_185551.png','Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа','Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома',7130.00,NULL,NULL),(16,7,14,'Демисезонные туфли натуральная кожа','IMG_WSho_174409.png','Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина','Комфортные лаконичные лодочки, классический дизайна с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома',12340.00,NULL,NULL),(17,7,13,'Туфли женские натуральная кожа с металлическими вставками','IMG_WSho_185202.png','Верх — натуральная телячьей кожа, металлическая пряжка, подкладка и стелька— натуральная овечья кожа, подошва — резина','Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка',7757.00,NULL,NULL),(18,7,12,'Туфли классические лодочки натуральная кожа','IMG_WSho_185545.png','Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит','Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург',7550.00,NULL,NULL),(19,8,2,'Кроссовки белые с оранжевым и красным','IMG_WS_174110.png','Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина','Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров',9450.00,NULL,NULL),(20,8,2,'Кроссовки летние кожаные','IMG_WS_185528.png','Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик','Уверенность на каждом шагу. Материал обеспечивает долговечность и комфорт при носке. Производитель: Фабрика «Топ-Топ», г. Киров',8565.00,NULL,NULL),(21,8,12,'Кроссовки кожаные','IMG_WS_185535.png','Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан','Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург',8765.00,NULL,NULL),(22,8,12,'Кроссовки «Стиль и комфорт»','IMG_WS_185538.png','Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ','Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург',7795.00,NULL,NULL),(23,9,15,'Кроссовки для бега «Драйв»','IMG_MS_185531.png','Верх —  сетка, подкладка — текстиль, подошва —  резина','Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург',6550.00,NULL,NULL),(24,9,15,'Кроссовки «Азимут Бег»','IMG_MS_185532.png','Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина','Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург',7890.00,NULL,NULL),(25,9,2,'Кроссовки','IMG_MS_185533.png','Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина','Кроссовки для мужчин, идеальное сочетание стиля и комфорта. Производитель: Фабрика «Топ-Топ», г. Киров',9567.00,NULL,NULL),(26,10,10,'Черные туфли в классическом стиле — база для деловых образов','IMG_MSho_190514.png','Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина','Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск',24569.00,NULL,NULL),(27,10,16,'Туфли мужские светлые классика демисезонные','IMG_MSho_190518.png','Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП','Туфли на низком каблуке кожаные',10155.00,NULL,NULL),(28,10,16,'Туфли из натуральной кожи','IMG_MSho_191612.png','Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина','Модель выполнена из натуральной кожи, на резиновой подошве, поддеживает классический и деловой стиль образов. Производитель: Дом обуви «Берестов», г. Москва',25625.00,NULL,NULL),(29,11,10,'Ботинки мужские демисезонные','IMG_MB_174349.png','Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал','Ботинки из натуральной кожи темно-коричневого и черного цвета на шнурках. Производитель: Дом обуви «Берестов», г. Москва',21500.00,NULL,NULL),(30,11,13,'Ботинки черные из натуральной кожи','IMG_MB_191200.png','Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит','Ботинки представляют баланс традиций и современности. Выполнены из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка',14567.00,NULL,NULL),(31,11,10,'Ботинки зимние классические','IMG_MB_191205.png','Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП','Выбор на каждый день — натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск',15670.00,NULL,NULL);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (3,'Авторизованный пользователь'),(1,'Администратор'),(2,'Менеджер');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sizes`
--

DROP TABLE IF EXISTS `sizes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sizes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `size_value` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sizes_size_value_unique` (`size_value`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sizes`
--

LOCK TABLES `sizes` WRITE;
/*!40000 ALTER TABLE `sizes` DISABLE KEYS */;
INSERT INTO `sizes` VALUES (1,'18'),(2,'19'),(3,'20'),(4,'21'),(5,'22'),(6,'23'),(7,'24'),(8,'25'),(9,'26'),(10,'27'),(11,'28'),(12,'29'),(13,'30'),(14,'31'),(15,'32'),(16,'33'),(17,'34'),(18,'35'),(19,'36'),(20,'36.5'),(21,'37'),(22,'37.5'),(23,'38'),(24,'38.5'),(25,'39'),(26,'39.5'),(27,'40'),(28,'40.5'),(29,'41'),(30,'41.5'),(31,'42'),(32,'42.5'),(33,'43'),(34,'44'),(35,'45');
/*!40000 ALTER TABLE `sizes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_items`
--

DROP TABLE IF EXISTS `stock_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint unsigned NOT NULL,
  `size_id` bigint unsigned NOT NULL,
  `quantity` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `stock_items_product_id_size_id_unique` (`product_id`,`size_id`),
  KEY `stock_items_size_id_foreign` (`size_id`),
  CONSTRAINT `stock_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `stock_items_size_id_foreign` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_items`
--

LOCK TABLES `stock_items` WRITE;
/*!40000 ALTER TABLE `stock_items` DISABLE KEYS */;
INSERT INTO `stock_items` VALUES (1,1,3,20),(2,1,4,20),(3,1,5,20),(4,1,6,20),(5,1,7,20),(6,1,8,20),(7,2,16,2),(8,2,17,2),(9,3,2,30),(10,3,3,30),(11,4,2,15),(12,4,3,15),(13,5,4,5),(14,5,5,5),(15,5,6,5),(16,6,1,4),(17,6,2,4),(18,6,3,4),(19,7,4,4),(20,7,5,4),(21,7,6,4),(22,7,7,4),(23,8,10,7),(24,8,11,7),(25,8,12,7),(26,8,13,7),(27,9,1,7),(28,9,2,7),(29,9,3,7),(30,10,19,12),(31,10,21,12),(32,11,25,2),(33,11,27,2),(34,12,21,5),(35,12,25,5),(36,12,27,5),(37,13,19,10),(38,13,21,10),(39,13,23,10),(40,13,25,10),(41,13,27,10),(42,14,18,3),(43,15,21,23),(44,15,25,23),(45,15,27,23),(46,16,19,25),(47,16,21,25),(48,16,23,25),(49,17,19,4),(50,17,23,4),(51,17,25,4),(52,17,27,4),(53,18,18,9),(54,18,23,9),(55,19,18,2),(56,19,19,2),(57,20,21,5),(58,20,22,5),(59,20,23,5),(60,20,24,5),(61,21,18,16),(62,21,19,16),(63,21,23,16),(64,21,25,16),(65,22,18,3),(66,22,23,3),(67,23,30,18),(68,23,31,18),(69,23,32,18),(70,23,33,18),(71,24,23,50),(72,24,24,50),(73,24,25,50),(74,24,26,50),(75,24,27,50),(76,24,29,50),(77,25,29,3),(78,25,31,3),(79,25,34,3),(80,26,27,23),(81,26,29,23),(82,26,33,23),(83,27,31,15),(84,27,33,15),(85,27,34,15),(86,28,34,3),(87,29,29,1),(88,29,31,1),(89,30,31,20),(90,30,33,20),(91,31,29,30),(92,31,31,30);
/*!40000 ALTER TABLE `stock_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subcategories`
--

DROP TABLE IF EXISTS `subcategories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subcategories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint unsigned NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `subcategories_category_id_name_unique` (`category_id`,`name`),
  CONSTRAINT `subcategories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subcategories`
--

LOCK TABLES `subcategories` WRITE;
/*!40000 ALTER TABLE `subcategories` DISABLE KEYS */;
INSERT INTO `subcategories` VALUES (3,1,'Босоножки'),(1,1,'Кроссовки'),(2,1,'Сапоги'),(4,1,'Туфли'),(6,2,'Босоножки'),(8,2,'Кроссовки'),(5,2,'Сапоги'),(7,2,'Туфли'),(11,3,'Ботинки'),(9,3,'Кроссовки'),(10,3,'Туфли');
/*!40000 ALTER TABLE `subcategories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `role_id` bigint unsigned NOT NULL,
  `login` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `first_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `middle_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_login_unique` (`login`),
  UNIQUE KEY `users_phone_unique` (`phone`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_role_id_foreign` (`role_id`),
  CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,1,'isivanov',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Иванов','Иван','Сергеевич',NULL,NULL,NULL),(2,2,'papetrov',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Петров','Пётр','Алексеевич',NULL,NULL,NULL),(3,3,'asidorova',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Сидорова','Анна','Дмитриевна',NULL,NULL,NULL),(4,2,'ekuznetsova',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Кузнецова','Екатерина','Андреевна',NULL,NULL,NULL),(5,3,'dsmirnov',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Смирнов','Дмитрий','Владимирович',NULL,NULL,NULL),(6,1,'apopov',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Попов','Алексей','Николаевич',NULL,NULL,NULL),(7,3,'ovasileva',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Васильева','Ольга','Игоревна',NULL,NULL,NULL),(8,2,'psokolov',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Соколов','Павел','Викторович',NULL,NULL,NULL),(9,3,'tmikhailova',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Михайлова','Татьяна','Юрьевна',NULL,NULL,NULL),(10,2,'nnovikova',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Новикова','Наталья','Сергеевна',NULL,NULL,NULL),(11,1,'afedorov',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Фёдоров','Андрей','Максимович',NULL,NULL,NULL),(12,3,'smorozov',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Морозов','Сергей','Павлович',NULL,NULL,NULL),(13,2,'jvolkova',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Волкова','Юлия','Александровна',NULL,NULL,NULL),(14,3,'aalekseev',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Алексеев','Артём','Евгеньевич',NULL,NULL,NULL),(15,3,'ilebedeva',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Лебедева','Ирина','Владимировна',NULL,NULL,NULL),(16,2,'negorov',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Егоров','Никита','Денисович',NULL,NULL,NULL),(17,3,'epavlova',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Павлова','Елена','Петровна',NULL,NULL,NULL),(18,1,'rkozlov',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Козлов','Роман','Олегович',NULL,NULL,NULL),(19,2,'vstepanova',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Степанова','Виктория','Романовна',NULL,NULL,NULL),(20,3,'vnikolaev',NULL,NULL,'$2y$12$n73y/C0q.7VJnaK1VNj.JOnTqYbjeIFi73N3kGrUyOLOwDidA67hO','Николаев','Владимир','Иванович',NULL,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-25 19:44:17
