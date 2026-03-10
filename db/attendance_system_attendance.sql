-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: attendance_system
-- ------------------------------------------------------
-- Server version	8.0.42

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `sid` varchar(64) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `ts` datetime DEFAULT CURRENT_TIMESTAMP,
  `score` float DEFAULT NULL,
  `region` enum('full','upper','left','right') DEFAULT NULL,
  `method` varchar(64) DEFAULT NULL,
  `source` text,
  `notes` text,
  PRIMARY KEY (`id`),
  KEY `sid` (`sid`),
  KEY `idx_attendance_ts` (`ts`),
  CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`sid`) REFERENCES `students` (`sid`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2453 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
INSERT INTO `attendance` VALUES (2401,'s072','gagan','2025-11-25 09:40:46',0.671988,'full','global','0',''),(2402,'A088','Bhavish.R','2025-11-25 09:40:46',0.611128,'full','global','0',''),(2403,'072','gagan','2025-11-25 09:40:47',0.458251,'full','global','0',''),(2404,'A327','Vaibhav.M','2025-11-25 09:41:06',0.630499,'full','global','0',''),(2405,'A309','Tejas RK','2025-11-25 09:41:19',0.445478,'full','global','0',''),(2406,'A191','P Karthik Mohan','2025-11-25 09:41:24',0.400167,'full','global','0',''),(2407,'A408-T','Akshaya kini s','2025-11-25 09:41:36',0.723173,'full','global','0',''),(2408,'A320','Vishnu Raj','2025-11-25 09:41:58',0.485677,'full','global','0',''),(2409,'A117','Habbu kedar','2025-11-25 09:42:04',0.640637,'full','global','0',''),(2410,'A113','Hemanth Raj','2025-11-25 09:42:21',0.391435,'full','global','0',''),(2411,'A417','Abu Sufiyan','2025-11-25 09:42:42',0.418656,'full','global','0',''),(2412,'A015','Abhinav Mishra','2025-11-25 09:42:45',0.358167,'full','global','0',''),(2413,'A100','N Suhas','2025-11-25 09:43:21',0.585121,'full','global','0',''),(2414,'A018','Aman','2025-11-25 09:43:36',0.510889,'full','global','0',''),(2415,'A090','Bishal Yadav','2025-11-25 09:43:54',0.638076,'full','global','0',''),(2416,'A213','R Yashas','2025-11-25 09:44:01',0.631305,'full','global','0',''),(2417,'A310','Vanapala Adithya Varma','2025-11-25 09:44:06',0.373139,'full','global','0',''),(2418,'A301','Sunder Gandhi Ningappa','2025-11-25 09:44:11',0.519334,'full','global','0',''),(2419,'A133','M Karthik','2025-11-25 09:44:25',0.490091,'full','global','0',''),(2420,'A261','SHANKARGOUDA','2025-11-25 09:44:29',0.642586,'full','global','0',''),(2421,'A198','Ponuganti Mahidhar','2025-11-25 09:44:31',0.392553,'full','global','0',''),(2422,'A126','Himansh Khadayat','2025-11-25 09:44:58',0.603164,'full','focus-robust','0',''),(2423,'A115','Laxmi singh','2025-11-25 09:45:33',0.622368,'full','global','0',''),(2424,'A311','Vandita jain','2025-11-25 09:45:37',0.483796,'full','global','0',''),(2425,'072','gagan','2025-11-25 09:45:50',0.470335,'full','global','0',''),(2426,'A088','Bhavish.R','2025-11-25 09:45:53',0.600737,'full','global','0',''),(2427,'A327','Vaibhav.M','2025-11-25 09:46:26',0.730946,'full','focus-robust','0',''),(2428,'A309','Tejas RK','2025-11-25 09:46:26',0.434476,'full','focus-robust','0',''),(2429,'A191','P Karthik Mohan','2025-11-25 09:46:26',0.688303,'full','global','0',''),(2430,'s072','gagan','2025-11-25 09:47:02',0.701655,'full','global','0',''),(2431,'s072','gagan','2025-11-25 13:45:34',0.727861,'full','global','0',''),(2432,'9','Dishant','2025-11-25 13:45:34',0.660498,'full','global','0',''),(2433,'072','gagan','2025-11-25 13:45:45',0.520899,'full','global','0',''),(2434,'s072','gagan','2025-12-11 08:38:23',0.430989,'full','global','0',''),(2435,'072','gagan','2025-12-11 08:38:25',0.581487,'full','global','0',''),(2436,'s072','gagan','2025-12-17 09:20:21',0.562317,'full','global','0',''),(2437,'072','gagan','2025-12-17 09:20:38',0.712219,'full','global','0',''),(2438,'s072','gagan','2026-01-06 07:05:12',0.622935,'full','global','0',''),(2439,'072','gagan','2026-01-06 07:05:14',0.627074,'full','global','0',''),(2440,'s072','gagan','2026-01-06 10:56:37',0.568118,'full','global','0',''),(2441,'072','gagan','2026-01-06 10:56:45',0.357272,'full','global','0',''),(2442,'119','Manikantha','2026-01-06 10:56:50',0.431298,'full','global','0',''),(2443,'73','Ganesh Y Dalawai','2026-01-06 10:57:07',0.398373,'full','global','0',''),(2444,'s072','gagan','2026-01-06 11:20:24',0.666292,'full','global','0',''),(2445,'072','gagan','2026-01-06 11:20:26',0.626912,'full','global','0',''),(2446,'119','Manikantha','2026-01-06 11:20:36',0.425341,'full','global','0',''),(2447,'114','m mani shankar','2026-01-06 11:21:44',0.387631,'full','global','0',''),(2448,'73','Ganesh Y Dalawai','2026-01-06 15:09:44',0.53742,'full','global','0',''),(2449,'114','m mani shankar','2026-01-06 15:09:44',0.511654,'full','global','0',''),(2450,'s072','gagan','2026-01-06 15:09:45',0.676007,'full','global','0',''),(2451,'072','gagan','2026-01-06 15:09:56',0.392933,'full','global','0',''),(2452,'119','Manikantha','2026-01-06 15:10:06',0.544446,'full','global','0','');
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-06 15:59:45
