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
-- Table structure for table `timetable`
--

DROP TABLE IF EXISTS `timetable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `timetable` (
  `id` int NOT NULL AUTO_INCREMENT,
  `day_of_week` enum('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday') NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `course_name` varchar(100) DEFAULT NULL,
  `course_code` varchar(20) DEFAULT NULL,
  `room` varchar(50) DEFAULT NULL,
  `instructor` varchar(100) DEFAULT NULL,
  `slot_type` enum('Class','Interval','Lunch') DEFAULT 'Class',
  PRIMARY KEY (`id`),
  KEY `idx_day_time` (`day_of_week`,`start_time`,`end_time`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `timetable`
--

LOCK TABLES `timetable` WRITE;
/*!40000 ALTER TABLE `timetable` DISABLE KEYS */;
INSERT INTO `timetable` VALUES (1,'Monday','08:30:00','09:25:00','Data Structures','CSE201','Lab 1','Dr. Mehta','Class'),(2,'Monday','09:30:00','10:25:00','Computer Organization','CSE202','Room A2','Prof. Reddy','Class'),(3,'Monday','10:30:00','11:15:00','Discrete Mathematics','CSE203','Room B3','Dr. Rao','Class'),(4,'Monday','11:15:00','11:30:00',NULL,NULL,NULL,NULL,'Interval'),(5,'Monday','11:30:00','12:25:00','Operating Systems','CSE204','Room C4','Prof. Sharma','Class'),(6,'Monday','12:30:00','13:25:00','Database Management Systems','CSE205','Room D5','Dr. Patel','Class'),(7,'Monday','13:30:00','14:15:00',NULL,NULL,NULL,NULL,'Lunch'),(8,'Monday','14:15:00','15:10:00','Computer Networks','CSE206','Room E6','Prof. Iyer','Class'),(9,'Monday','15:15:00','16:10:00','Software Engineering','CSE207','Room F7','Dr. Nair','Class'),(10,'Tuesday','08:30:00','09:25:00','Algorithms','CSE208','Room A1','Dr. Mehta','Class'),(11,'Tuesday','09:30:00','10:25:00','Theory of Computation','CSE209','Room B2','Prof. Reddy','Class'),(12,'Tuesday','10:30:00','11:15:00','Operating Systems Lab','CSE210','Lab 2','Dr. Rao','Class'),(13,'Tuesday','11:15:00','11:30:00',NULL,NULL,NULL,NULL,'Interval'),(14,'Tuesday','11:30:00','12:25:00','Database Lab','CSE211','Lab 3','Prof. Sharma','Class'),(15,'Tuesday','12:30:00','13:25:00','Artificial Intelligence Basics','CSE212','Room C3','Dr. Patel','Class'),(16,'Tuesday','13:30:00','14:15:00',NULL,NULL,NULL,NULL,'Lunch'),(17,'Tuesday','14:15:00','15:10:00','Computer Networks','CSE206','Room D4','Prof. Iyer','Class'),(18,'Tuesday','15:15:00','16:10:00','Software Engineering','CSE207','Room E5','Dr. Nair','Class'),(19,'Wednesday','08:30:00','09:25:00','Compiler Design','CSE213','Room A1','Dr. Mehta','Class'),(20,'Wednesday','09:30:00','10:25:00','Cloud Computing','CSE214','Room B2','Prof. Reddy','Class'),(21,'Wednesday','10:30:00','11:15:00','Database Management Systems','CSE205','Room C3','Dr. Rao','Class'),(22,'Wednesday','11:15:00','11:30:00',NULL,NULL,NULL,NULL,'Interval'),(23,'Wednesday','11:30:00','12:25:00','Networks Lab','CSE215','Lab 4','Prof. Sharma','Class'),(24,'Wednesday','12:30:00','13:25:00','Cybersecurity','CSE216','Room D5','Dr. Patel','Class'),(25,'Wednesday','13:30:00','14:15:00',NULL,NULL,NULL,NULL,'Lunch'),(26,'Wednesday','14:15:00','15:10:00','Operating Systems','CSE204','Room E6','Prof. Iyer','Class'),(27,'Wednesday','15:15:00','16:10:00','Discrete Mathematics','CSE203','Room F7','Dr. Nair','Class'),(28,'Thursday','08:30:00','09:25:00','Machine Learning','CSE217','Room A1','Dr. Mehta','Class'),(29,'Thursday','09:30:00','10:25:00','Parallel Computing','CSE218','Room B2','Prof. Reddy','Class'),(30,'Thursday','10:30:00','11:15:00','Operating Systems','CSE204','Room C3','Dr. Rao','Class'),(31,'Thursday','11:15:00','11:30:00',NULL,NULL,NULL,NULL,'Interval'),(32,'Thursday','11:30:00','12:25:00','Database Management Systems','CSE205','Room D4','Prof. Sharma','Class'),(33,'Thursday','12:30:00','13:25:00','Web Technologies','CSE219','Room E5','Dr. Patel','Class'),(34,'Thursday','13:30:00','14:15:00',NULL,NULL,NULL,NULL,'Lunch'),(35,'Thursday','14:15:00','15:10:00','Computer Networks','CSE206','Room F6','Prof. Iyer','Class'),(36,'Thursday','15:15:00','16:10:00','Software Engineering','CSE207','Room G7','Dr. Nair','Class'),(37,'Friday','08:30:00','09:25:00','Big Data Analytics','CSE220','Room A1','Dr. Mehta','Class'),(38,'Friday','09:30:00','10:25:00','Computer Graphics','CSE221','Room B2','Prof. Reddy','Class'),(39,'Friday','10:30:00','11:15:00','Computer Networks','CSE206','Room C3','Dr. Rao','Class'),(40,'Friday','11:15:00','11:30:00',NULL,NULL,NULL,NULL,'Interval'),(41,'Friday','11:30:00','12:25:00','Software Testing','CSE222','Room D4','Prof. Sharma','Class'),(42,'Friday','12:30:00','13:25:00','Operating Systems','CSE204','Room E5','Dr. Patel','Class'),(43,'Friday','13:30:00','14:15:00',NULL,NULL,NULL,NULL,'Lunch'),(44,'Friday','14:15:00','15:10:00','Database Management Systems','CSE205','Room F6','Prof. Iyer','Class'),(45,'Friday','15:15:00','16:10:00','Theory of Computation','CSE209','Room G7','Dr. Nair','Class');
/*!40000 ALTER TABLE `timetable` ENABLE KEYS */;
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
