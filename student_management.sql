-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: StudentManagementDB
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Current Database: `StudentManagementDB`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `StudentManagementDB` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `StudentManagementDB`;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `course_id` int NOT NULL AUTO_INCREMENT,
  `course_name` varchar(100) NOT NULL,
  `course_code` varchar(20) DEFAULT NULL,
  `credits` int NOT NULL,
  `department_id` int DEFAULT NULL,
  PRIMARY KEY (`course_id`),
  UNIQUE KEY `course_code` (`course_code`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (1,'Data Structures and Algorithms','CSE101',4,1),(2,'Database Management Systems','CSE102',4,1),(3,'Web Development','IT101',3,2),(4,'Computer Networks','IT102',4,2),(5,'Digital Electronics','ECE101',4,3),(6,'Communication Systems','ECE102',3,3),(7,'Thermodynamics','ME101',4,4),(8,'Engineering Mechanics','ME102',3,4),(9,'Structural Engineering','CE101',4,5),(10,'Surveying','CE102',3,5);
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(100) NOT NULL,
  `department_head` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'Computer Science Engineering','Dr. Rajesh Sharma'),(2,'Information Technology','Dr. Amit Verma'),(3,'Electronics and Communication','Dr. Neha Gupta'),(4,'Mechanical Engineering','Dr. Vikram Singh'),(5,'Civil Engineering','Dr. Pooja Mehta');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollments`
--

DROP TABLE IF EXISTS `enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollments` (
  `enrollment_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `course_id` int NOT NULL,
  `enrollment_date` date DEFAULT NULL,
  `marks` decimal(5,2) DEFAULT NULL,
  `grade` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`enrollment_id`),
  UNIQUE KEY `student_id` (`student_id`,`course_id`),
  KEY `course_id` (`course_id`),
  CONSTRAINT `enrollments_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  CONSTRAINT `enrollments_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollments`
--

LOCK TABLES `enrollments` WRITE;
/*!40000 ALTER TABLE `enrollments` DISABLE KEYS */;
INSERT INTO `enrollments` VALUES (1,1,1,'2023-08-05',92.00,'A+'),(2,1,2,'2023-08-05',85.00,'A'),(3,2,1,'2023-08-05',88.00,'A'),(4,2,2,'2023-08-05',95.00,'A+'),(5,3,1,'2023-08-05',76.00,'B'),(6,4,2,'2023-08-05',82.00,'A'),(7,5,3,'2023-08-05',89.00,'A'),(8,5,4,'2023-08-05',78.00,'B'),(9,6,3,'2023-08-05',94.00,'A+'),(10,6,4,'2023-08-05',91.00,'A+'),(11,7,3,'2023-08-05',67.00,'C'),(12,8,4,'2023-08-05',84.00,'A'),(13,9,5,'2023-08-05',81.00,'A'),(14,9,6,'2023-08-05',75.00,'B'),(15,10,5,'2023-08-05',96.00,'A+'),(16,10,6,'2023-08-05',87.00,'A'),(17,11,5,'2023-08-05',72.00,'B'),(18,12,6,'2023-08-05',65.00,'C'),(19,13,7,'2023-08-05',86.00,'A'),(20,13,8,'2023-08-05',79.00,'B'),(21,14,7,'2023-08-05',93.00,'A+'),(22,14,8,'2023-08-05',88.00,'A'),(23,15,7,'2023-08-05',58.00,'D'),(24,16,8,'2023-08-05',74.00,'B'),(25,17,9,'2023-08-05',83.00,'A'),(26,17,10,'2023-08-05',77.00,'B'),(27,18,9,'2023-08-05',97.00,'A+'),(28,18,10,'2023-08-05',92.00,'A+'),(29,19,9,'2023-08-05',45.00,'F'),(30,20,10,'2023-08-05',69.00,'C');
/*!40000 ALTER TABLE `enrollments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `student_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `admission_date` date DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  PRIMARY KEY (`student_id`),
  UNIQUE KEY `email` (`email`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `students_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (1,'Rahul','Sharma','rahul@example.com','9000000001','Male','2004-05-12','2023-08-01',1),(2,'Priya','Verma','priya@example.com','9000000002','Female','2004-07-18','2023-08-01',1),(3,'Aman','Gupta','aman@example.com','9000000003','Male','2005-01-22','2023-08-01',1),(4,'Sneha','Singh','sneha@example.com','9000000004','Female','2004-11-10','2023-08-01',1),(5,'Rohan','Mehta','rohan@example.com','9000000005','Male','2004-03-15','2023-08-01',2),(6,'Anjali','Kumar','anjali@example.com','9000000006','Female','2005-02-20','2023-08-01',2),(7,'Vikas','Yadav','vikas@example.com','9000000007','Male','2004-09-25','2023-08-01',2),(8,'Neha','Joshi','neha@example.com','9000000008','Female','2004-06-14','2023-08-01',2),(9,'Arjun','Patel','arjun@example.com','9000000009','Male','2005-04-17','2023-08-01',3),(10,'Simran','Kaur','simran@example.com','9000000010','Female','2004-12-05','2023-08-01',3),(11,'Karan','Malhotra','karan@example.com','9000000011','Male','2004-08-19','2023-08-01',3),(12,'Riya','Bansal','riya@example.com','9000000012','Female','2005-01-09','2023-08-01',3),(13,'Aditya','Rana','aditya@example.com','9000000013','Male','2004-02-11','2023-08-01',4),(14,'Pooja','Saini','pooja@example.com','9000000014','Female','2004-10-23','2023-08-01',4),(15,'Manish','Thakur','manish@example.com','9000000015','Male','2005-03-16','2023-08-01',4),(16,'Kavya','Chauhan','kavya@example.com','9000000016','Female','2004-07-30','2023-08-01',4),(17,'Naman','Agarwal','naman@example.com','9000000017','Male','2004-04-21','2023-08-01',5),(18,'Isha','Kapoor','isha@example.com','9000000018','Female','2005-05-13','2023-08-01',5),(19,'Varun','Goyal','varun@example.com','9000000019','Male','2004-06-28','2023-08-01',5),(20,'Muskan','Arora','muskan@example.com','9000000020','Female','2005-02-08','2023-08-01',5);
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

-- Dump completed on 2026-12-15  1:22:19
