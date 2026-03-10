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
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `sid` varchar(64) NOT NULL,
  `name` varchar(255) NOT NULL,
  `roll_no` varchar(64) DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `year` int DEFAULT NULL,
  `image_path` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `notes` text,
  PRIMARY KEY (`sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES ('069','nuthan','1by23cs69','cse',1,'dataset\\images\\069_nuthan.jpg','2025-11-04 22:30:39',NULL),('072','gagan','1by23cs072','cse',3,'dataset\\072_gagan.jpg','2025-11-03 20:23:28',NULL),('109','KUsha','1BY23CS109','CSE',3,'dataset\\images\\109_KUsha.jpg','2025-11-05 16:09:13',NULL),('114','m mani shankar','1by23cs114','cse',3,'dataset\\images\\114_m_mani_shankar.jpg','2026-01-06 11:16:36',NULL),('119','Manikantha','1BY23CS119','CSE',4,'dataset\\119_Manikantha.jpg','2025-11-03 15:44:45',NULL),('120','Manoj Y','1BY23CS120','CSE',2,'dataset\\images\\120_Manoj_Y.jpg','2025-11-05 14:40:05',NULL),('125','Mohammed Huzaifa','1BY23CS125','CSE',3,'dataset\\images\\125_Mohammed_Huzaifa.jpg','2025-11-05 14:38:03',NULL),('15','Thanvitha','1by23cs015','CSE',3,'dataset\\images\\15_Thanvitha.jpg','2025-11-04 22:37:07',NULL),('1by23cs073','udvith','3','cse',3,'1by23cs073.jpg','2025-10-29 19:55:02',NULL),('1by23cs090','hemanth','22','cse',3,NULL,'2025-10-24 10:33:52',NULL),('223','Rakshitha S','1TD24CS223','CSE',2,'dataset\\images\\223_Rakshitha_S.jpg','2025-11-25 09:40:06',NULL),('4','Abhilash Gowda V','1BY23CS004','CSE',3,'dataset\\images\\4_Abhilash_Gowda_V.jpg','2025-11-05 14:38:30',NULL),('566','Bavani','1by23cs566','CSE',1,'dataset\\images\\566_Bavani.jpg','2025-11-21 15:31:06',NULL),('73','Ganesh Y Dalawai','1BY23CS073','CSE',3,'dataset\\images\\73_Ganesh_Y_Dalawai.jpg','2025-11-05 14:38:19',NULL),('74','Thanmaya','1by23cs074','CSE',3,'dataset\\74_Thanmaya.jpg','2025-11-03 15:27:10',NULL),('76','Girish','1by23cs076','CSE',3,'dataset\\images\\76_Girish.jpg','2025-11-05 14:38:12',NULL),('789','abc','1by789','cse',1,'dataset\\images\\789_abc.jpg','2025-11-21 16:24:38',NULL),('86','Hars','1BY23CS086','CSE',3,'dataset\\images\\86_Hars.jpg','2025-11-05 14:38:25',NULL),('9','Dishant','1by23cs058','CSE',4,'dataset\\images\\9_Dishant.jpg','2025-11-05 14:38:36',NULL),('A 422','Aishwarya','25UG1BYCS422-T','CSE',2,'dataset\\images\\A_422_Aishwarya.jpg','2025-11-25 09:38:59',NULL),('A006','Abhiram R','1TD24CS006','CSE',2,'dataset\\images\\A006_Abhiram_R.jpg','2025-11-25 09:40:12',NULL),('A015','Abhinav Mishra','1TE24CS015','CSE',2,'dataset\\images\\A015_Abhinav_Mishra.jpg','2025-11-25 09:36:55',NULL),('A016','Akash','1TD24CS016','CSE',2,'dataset\\images\\A016_Akash.jpg','2026-01-06 07:22:25',NULL),('A018','Aman','1TD24CS018','CSE',2,'dataset\\images\\A018_Aman.jpg','2025-11-25 09:38:44',NULL),('A035','Altamash Sami','1TE24CS035','CSE',2,'dataset\\images\\A035_Altamash_Sami.jpg','2025-11-25 09:40:37',NULL),('A087','Gajjala  Manvitha Reddy','1BY24CS087','CSE',2,'dataset\\images\\A087_Gajjala__Manvitha_Reddy.jpg','2025-11-25 09:40:42',NULL),('A088','Bhavish.R','1TE24CS088','CSE',2,'dataset\\images\\A088_Bhavish_R.jpg','2025-11-25 09:37:38',NULL),('A090','Bishal Yadav','1TE24CS090','CSE',2,'dataset\\images\\A090_Bishal_Yadav.jpg','2025-11-25 09:37:05',NULL),('A100','N Suhas','1BY24EC100','CSE',2,'dataset\\images\\A100_N_Suhas.jpg','2025-11-25 09:37:52',NULL),('A101','Jagruthi Reddy B','1TD24CS101','CSE',2,'dataset\\images\\A101_Jagruthi_Reddy_B.jpg','2025-11-25 09:38:34',NULL),('A102','Harshini Kv','1by24cs102','CSE',2,'dataset\\images\\A102_Harshini_Kv.jpg','2025-11-25 09:39:30',NULL),('A113','Hemanth Raj','1BY23CS113','CSE',2,'dataset\\images\\A113_Hemanth_Raj.jpg','2025-11-25 09:36:47',NULL),('A115','Laxmi singh','1TE24CS155','CSE',2,'dataset\\images\\A115_Laxmi_singh.jpg','2025-11-25 09:37:22',NULL),('A117','Habbu kedar','1te24cs117','CSE',2,'dataset\\images\\A117_Habbu_kedar.jpg','2025-11-25 09:39:06',NULL),('A126','Himansh Khadayat','1TE24CS127','CSE',2,'dataset\\images\\A126_Himansh_Khadayat.jpg','2025-11-25 09:37:10',NULL),('A133','M Karthik','1TD24CS133','CSE',2,'dataset\\images\\A133_M_Karthik.jpg','2025-11-25 09:37:00',NULL),('A142','Maitri B Hallikeri','1TD24CS142','CSE',2,'dataset\\images\\A142_Maitri_B_Hallikeri.jpg','2025-11-25 09:40:21',NULL),('A149','Manoj AV','1TD24CS149','CSE',2,'dataset\\images\\A149_Manoj_AV.jpg','2025-11-25 09:39:59',NULL),('A159','Sinchana Anil Kumar','1BY24AI159','CSE',2,'dataset\\images\\A159_Sinchana_Anil_Kumar.jpg','2025-11-25 09:38:02',NULL),('A165','Mithun HR','1BY24CS165','CSE',2,'dataset\\images\\A165_Mithun_HR.jpg','2025-11-25 09:40:32',NULL),('A191','P Karthik Mohan','1TD24CS191','CSE',2,'dataset\\images\\A191_P_Karthik_Mohan.jpg','2025-11-25 09:39:21',NULL),('A194','P V Tanusha','1BY24CS194','CSE',2,'dataset\\images\\A194_P_V_Tanusha.jpg','2025-11-25 09:47:32',NULL),('A198','Ponuganti Mahidhar','1TD24CS198','CSE',2,'dataset\\images\\A198_Ponuganti_Mahidhar.jpg','2025-11-25 09:37:57',NULL),('A213','R Yashas','1TD24CS213','CSE',2,'dataset\\images\\A213_R_Yashas.jpg','2025-11-25 09:38:30',NULL),('A223','Radhika','1by24cs223','CSE',2,'dataset\\images\\A223_Radhika.jpg','2025-11-25 09:38:49',NULL),('A261','SHANKARGOUDA','1BY24CS261','CSE',2,'dataset\\images\\A261_SHANKARGOUDA.jpg','2025-11-25 09:38:53',NULL),('A265','Shaun john victor','1by24cs265','CSE',2,'dataset\\images\\A265_Shaun_john_victor.jpg','2025-11-25 09:40:18',NULL),('A272','Shrishailgouda Jalihal','1td24cs272','CSE',2,'dataset\\images\\A272_Shrishailgouda_Jalihal.jpg','2025-11-25 09:40:24',NULL),('A274','Shreyas N','1BY24CS274','CSE',2,'dataset\\images\\A274_Shreyas_N.jpg','2025-11-25 09:47:45',NULL),('A293','Sumanth','1bt24cs293','CSE',2,'dataset\\images\\A293_Sumanth.jpg','2025-11-25 09:47:53',NULL),('A301','Sunder Gandhi Ningappa','1TD24CS301','CSE',2,'dataset\\images\\A301_Sunder_Gandhi_Ningappa.jpg','2025-11-25 09:39:11',NULL),('A309','Tejas RK','1BY24CS309','CSE',2,'dataset\\images\\A309_Tejas_RK.jpg','2025-11-25 09:36:41',NULL),('A310','Vanapala Adithya Varma','1TE24CS310','CSE',2,'dataset\\images\\A310_Vanapala_Adithya_Varma.jpg','2025-11-25 09:38:07',NULL),('A311','Vandita jain','1TE24CS311','CSE',2,'dataset\\images\\A311_Vandita_jain.jpg','2025-11-25 09:36:35',NULL),('A320','Vishnu Raj','1TE24CS320','CSE',3,'dataset\\images\\A320_Vishnu_Raj.jpg','2025-11-25 09:39:26',NULL),('A327','Vaibhav.M','1TD24CS327','CSE',2,'dataset\\images\\A327_Vaibhav_M.jpg','2025-11-25 09:37:45',NULL),('A408-T','Akshaya kini s','25ug1bycs408-t','CSE',2,'dataset\\images\\A408-T_Akshaya_kini_s.jpg','2025-11-25 09:37:28',NULL),('A417','Abu Sufiyan','25UG1BYCS417-T','CSE',2,'dataset\\images\\A417_Abu_Sufiyan.jpg','2025-11-25 09:38:21',NULL),('Cs119','Mohammed kuram','1BY23CS119','CSE',4,'dataset\\images\\Cs119_Mohammed_kuram.jpg','2025-11-05 14:40:09',NULL),('s072','gagan','1by23cs072','cse',3,'dataset\\s072_gagan.jpg','2025-11-04 11:34:41',NULL);
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-06 15:59:44
