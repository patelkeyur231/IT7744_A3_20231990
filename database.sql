-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: my_app
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `my_app`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `my_app` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `my_app`;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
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
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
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
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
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
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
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
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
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
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_10_30_000000_create_posts_table',1),(5,'2026_11_27_000000_add_avatar_to_users_table',1),(6,'2026_11_27_000001_add_role_to_users_table',1),(7,'2026_11_27_000002_create_personal_access_tokens_table',1),(8,'2026_11_27_000003_add_filter_to_posts_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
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
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `posts` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `title` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `filter` varchar(255) NOT NULL DEFAULT 'none',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `posts_user_id_foreign` (`user_id`),
  CONSTRAINT `posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` VALUES (1,6,'My first week learning Laravel','I started learning Laravel this week and I am surprised how much it does for you. Routes, controllers and Blade views all fit together nicely once you understand the folder structure.',NULL,'grayscale','2026-11-12 11:16:06','2026-11-30 13:25:38'),(2,1,'Weekend trip to Akaroa','We drove out to Akaroa on Saturday morning. The road over the hill has amazing views of the harbour and we stopped for fish and chips by the water before heading home.',NULL,'warm','2026-11-15 17:56:15','2026-11-30 13:25:38'),(3,4,'Best coffee spots in town','I have been trying a new cafe every week. So far my favourite is a small place near the river that does a great flat white and has plenty of seats by the window.','post_images/0JafXwL2JyRAZsLTNWLH4InE2Iqh7O7TnjtN5Y3O.jpg','vivid','2026-11-17 20:24:49','2026-11-30 13:25:38'),(4,6,'Tips for taking better phone photos','Clean your lens, turn on the grid and try to shoot during golden hour. Tapping on the subject to set the focus also makes a big difference.',NULL,'cool','2026-11-19 21:28:43','2026-11-30 13:25:38'),(5,1,'Walking the Port Hills','The Port Hills track was busy today but the weather was perfect. It took about two hours return and you can see all the way to the mountains on a clear day.',NULL,'none','2026-11-11 15:59:50','2026-11-30 13:25:38'),(6,2,'Homemade pizza night','We made pizza from scratch tonight. The dough needs about an hour to rise, so start early. Simple toppings like tomato, mozzarella and basil work best.','post_images/o9eXoBPTkFCO7tYJtFbVzd7bzVEBQ3OSXC4cJFbA.jpg','none','2026-11-28 16:13:48','2026-11-30 13:25:38'),(7,4,'Why I started a photo blog','I take a lot of photos on my phone and most of them never get seen again. Sharing a few each week here is a good way to look back on what I have been up to.',NULL,'cool','2026-11-26 12:27:44','2026-11-30 13:25:38'),(8,2,'Autumn colours in Hagley Park','The trees in Hagley Park are turning orange and red. It is one of the best times of the year to go for a walk or a bike ride through the park.','post_images/diitE4qtBNn62jfJtX4CSGLaaph44ohsKOtbgH2Y.jpg','warm','2026-11-14 11:44:29','2026-11-30 13:25:38'),(9,4,'Study tips for exam week','Break your study into short sessions with small breaks, keep your phone in another room and test yourself instead of just reading notes again.','post_images/n8508FODiIstz5uhMeXhusCF6fB1DOZBrwoU6IKz.jpg','warm','2026-11-18 02:33:34','2026-11-30 13:25:38'),(10,6,'Sunrise at New Brighton','I got up early to watch the sunrise at New Brighton beach. It was cold but worth it, the sky turned pink and gold just before the sun came up.','post_images/KvcRosmT2Z7XEBTqevQFomIp252ReFnf20eC55aV.jpg','none','2026-11-29 13:50:00','2026-11-30 13:25:38'),(11,6,'Trying out a new recipe','Tonight I cooked a simple butter chicken. It was easier than I expected and tasted much better than the takeaway version.',NULL,'grayscale','2026-11-23 19:20:51','2026-11-30 13:25:38'),(12,5,'A rainy day indoors','It rained all day so I stayed in, caught up on some reading and finally sorted out the photos on my laptop into folders.',NULL,'grayscale','2026-11-10 14:51:56','2026-11-30 13:25:38'),(13,6,'Road trip to Tekapo','Lake Tekapo is even bluer in real life. We stayed one night so we could see the stars, and the sky was full of them.','post_images/0L7REzPHLf4tOglWa4kgJLj1GEVyUEKf5m6FKjHX.jpg','sepia','2026-11-25 03:52:34','2026-11-30 13:25:38'),(14,6,'Building my first website','My first website was just one page with a picture and a few links. Looking back it was very basic, but it is what got me interested in web development.','post_images/9K2vLhB0VY7ju8vRXwcD8YjBvyOlU6HlT3N5tIki.jpg','warm','2026-11-09 21:39:03','2026-11-30 13:25:38'),(15,2,'Saturday market finds','The local market had fresh bread, strawberries and some handmade cards. It is a nice way to spend a Saturday morning and support small businesses.','post_images/mAGOhSaMx2JxUQ3JzJY7aMccvlzWrpCfkrh5qUpQ.jpg','none','2026-11-26 20:37:19','2026-11-30 13:25:38'),(16,1,'Learning to cook rice properly','Rinse the rice first, use the right amount of water and let it rest with the lid on for ten minutes after cooking. No more sticky rice.',NULL,'warm','2026-11-19 10:32:39','2026-11-30 13:25:38'),(17,6,'Cycling around the city','The new cycle lanes make it easy to get around the city by bike. I rode to class every day this week instead of taking the car.','post_images/ZomQXLxQpe0SQwTr7C1CKV319mB6oTG5jwlaeek6.jpg','cool','2026-11-26 03:37:34','2026-11-30 13:25:38'),(18,2,'Favourite places to study','The library is great when I need quiet, but sometimes a busy cafe helps me focus more. It depends on what kind of work I am doing.',NULL,'warm','2026-11-22 07:04:58','2026-11-30 13:25:38'),(19,1,'Snow on the mountains','There was fresh snow on the mountains this morning. You could see it clearly from the city and it looked beautiful against the blue sky.','post_images/of3iILk2eoveEglG9L647UHAEgrkTuNqc5eXl9Za.jpg','cool','2026-11-24 02:28:18','2026-11-30 13:25:38'),(20,4,'Small goals for next month','Next month I want to read two books, walk at least three times a week and finish the photo gallery project I have been working on.',NULL,'sepia','2026-11-23 22:40:52','2026-11-30 13:25:38'),(21,2,'Sunset at the beach','Golden hour at the beach with the sun going down over the water.','post_images/C3XjKlohH3GeIotQkONax47TmGgppdSHg2rqX7No.jpg','warm','2026-11-30 13:25:38','2026-11-30 13:25:38'),(22,2,'Mountain view','A clear day in the mountains with snow on the highest peak.','post_images/FRVHK84Oh8wG4TrVeg4EqJo39BwO1Og1NINrC1ib.jpg','none','2026-11-30 13:25:38','2026-11-30 13:25:38'),(23,1,'City lights','The city at night, taken from the top of a hill.','post_images/JhITWdJW8Ovibo1gpPxhAq67o4Wn9L9he8PLzfBo.jpg','vivid','2026-11-30 13:25:38','2026-11-30 13:25:38'),(24,1,'Forest lake','A quiet lake surrounded by pine trees.','post_images/Hr1KWocUv6aF7bl9qccyTu0HE8vBNnAZ2mqWuC1F.jpg','grayscale','2026-11-30 13:25:38','2026-11-30 13:25:38');
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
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
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_username_unique` (`username`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','admin@example.com','2026-11-30 13:25:37','$2y$12$hvJtt2Wao.1B18ZeR5NnhOYWYfxZqPOQ9CH9k0JVdwZN1UV1iDKFu','admin','W45WNpx08k','2026-11-30 13:25:37','2026-11-30 13:25:37',NULL),(2,'testuser','test@example.com','2026-11-30 13:25:38','$2y$12$oiR8AO9LwK89hu9kdLe/deUQK4jChMSS9nK7b65asxKviNZsHvEoe','user','AcCUaD5VkN','2026-11-30 13:25:38','2026-11-30 13:25:38',NULL),(3,'sarah','sarah@example.com','2026-11-30 13:25:38','$2y$12$oiR8AO9LwK89hu9kdLe/deUQK4jChMSS9nK7b65asxKviNZsHvEoe','user','8PFZr55II8','2026-11-30 13:25:38','2026-11-30 13:25:38',NULL),(4,'james','james@example.com','2026-11-30 13:25:38','$2y$12$oiR8AO9LwK89hu9kdLe/deUQK4jChMSS9nK7b65asxKviNZsHvEoe','user','TLLwBSyhZ0','2026-11-30 13:25:38','2026-11-30 13:25:38',NULL),(5,'mia','mia@example.com','2026-11-30 13:25:38','$2y$12$oiR8AO9LwK89hu9kdLe/deUQK4jChMSS9nK7b65asxKviNZsHvEoe','user','rJwtGeYYf6','2026-11-30 13:25:38','2026-11-30 13:25:38',NULL),(6,'liam','liam@example.com','2026-11-30 13:25:38','$2y$12$oiR8AO9LwK89hu9kdLe/deUQK4jChMSS9nK7b65asxKviNZsHvEoe','user','pbJPbrZ0vI','2026-11-30 13:25:38','2026-11-30 13:25:38',NULL);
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

-- Dump completed on 2026-12-01  9:25:38
