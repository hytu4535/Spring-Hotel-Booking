-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: hotel_booking_db
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `chi_tiet_dat_phong`
--

DROP TABLE IF EXISTS `chi_tiet_dat_phong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chi_tiet_dat_phong` (
  `ma_ctdp` int NOT NULL AUTO_INCREMENT,
  `ma_dp` int NOT NULL,
  `ma_phong` int NOT NULL,
  `gia_phong` decimal(12,2) NOT NULL,
  `so_dem` int NOT NULL,
  `thanh_tien` decimal(12,2) NOT NULL,
  PRIMARY KEY (`ma_ctdp`),
  KEY `ma_dp` (`ma_dp`),
  KEY `ma_phong` (`ma_phong`),
  CONSTRAINT `chi_tiet_dat_phong_ibfk_1` FOREIGN KEY (`ma_dp`) REFERENCES `dat_phong` (`ma_dp`) ON DELETE CASCADE,
  CONSTRAINT `chi_tiet_dat_phong_ibfk_2` FOREIGN KEY (`ma_phong`) REFERENCES `phong` (`ma_phong`)
) ENGINE=InnoDB AUTO_INCREMENT=49 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chi_tiet_dat_phong`
--

LOCK TABLES `chi_tiet_dat_phong` WRITE;
/*!40000 ALTER TABLE `chi_tiet_dat_phong` DISABLE KEYS */;
INSERT INTO `chi_tiet_dat_phong` VALUES (1,1,5,800000.00,2,1600000.00),(2,2,6,500000.00,3,1500000.00),(3,3,1,500000.00,21,10500000.00),(4,3,2,500000.00,21,10500000.00),(5,4,4,800000.00,11,8800000.00),(6,5,3,500000.00,3,1500000.00),(7,5,4,800000.00,3,2400000.00),(8,6,5,800000.00,1,800000.00),(9,7,3,500000.00,14,7000000.00),(11,24,2,500000.00,2,1000000.00),(12,25,9,500000.00,6,3000000.00),(13,26,4,800000.00,14,11200000.00),(14,27,4,800000.00,20,16000000.00),(15,28,5,800000.00,19,15200000.00),(16,29,3,500000.00,1,500000.00),(17,30,9,500000.00,8,4000000.00),(18,31,10,800000.00,5,4000000.00),(19,39,10,800000.00,6,4800000.00),(20,40,10,800000.00,4,3200000.00),(21,41,10,800000.00,2,1600000.00),(22,42,10,800000.00,5,4000000.00),(23,43,7,1500000.00,1,1500000.00),(24,44,10,800000.00,6,4800000.00),(25,45,10,800000.00,2,1600000.00),(26,46,10,800000.00,8,6400000.00),(27,47,4,800000.00,1,800000.00),(28,48,5,800000.00,2,1600000.00),(29,49,4,800000.00,2,1600000.00),(30,50,5,800000.00,6,4800000.00),(31,51,4,800000.00,1,800000.00),(32,52,10,800000.00,1,800000.00),(33,53,4,800000.00,1,800000.00),(34,54,4,800000.00,2,1600000.00),(35,55,10,800000.00,2,1600000.00),(36,56,10,800000.00,2,1600000.00),(37,57,10,800000.00,1,800000.00),(38,58,10,800000.00,1,800000.00),(39,59,10,800000.00,1,800000.00),(40,60,10,800000.00,2,1600000.00),(41,61,10,800000.00,8,6400000.00),(42,62,10,800000.00,3,2400000.00),(43,63,10,800000.00,2,1600000.00),(44,64,10,800000.00,3,2400000.00),(45,65,10,800000.00,2,1600000.00),(46,66,10,800000.00,9,7200000.00),(47,67,10,800000.00,2,1600000.00),(48,68,10,800000.00,1,800000.00);
/*!40000 ALTER TABLE `chi_tiet_dat_phong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `danh_gia`
--

DROP TABLE IF EXISTS `danh_gia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `danh_gia` (
  `ma_dg` int NOT NULL AUTO_INCREMENT,
  `ngay_danh_gia` datetime(6) DEFAULT NULL,
  `noi_dung` text COLLATE utf8mb4_unicode_ci,
  `so_sao` int NOT NULL,
  `ma_dp` int NOT NULL,
  `ma_kh` int NOT NULL,
  PRIMARY KEY (`ma_dg`),
  KEY `FKeby9b7fnnjemi5wvtrwua9dji` (`ma_dp`),
  KEY `FKgqv1f63kw3jovhbqubxt1s9ly` (`ma_kh`),
  CONSTRAINT `FKeby9b7fnnjemi5wvtrwua9dji` FOREIGN KEY (`ma_dp`) REFERENCES `dat_phong` (`ma_dp`),
  CONSTRAINT `FKgqv1f63kw3jovhbqubxt1s9ly` FOREIGN KEY (`ma_kh`) REFERENCES `khach_hang` (`ma_kh`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `danh_gia`
--

LOCK TABLES `danh_gia` WRITE;
/*!40000 ALTER TABLE `danh_gia` DISABLE KEYS */;
/*!40000 ALTER TABLE `danh_gia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dat_dich_vu`
--

DROP TABLE IF EXISTS `dat_dich_vu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dat_dich_vu` (
  `ma_ddv` int NOT NULL AUTO_INCREMENT,
  `ma_dp` int NOT NULL,
  `ma_dv` int NOT NULL,
  `so_luong` int NOT NULL DEFAULT '1',
  `don_gia` decimal(12,2) NOT NULL,
  `ngay_su_dung` date DEFAULT NULL,
  `thanh_tien` decimal(12,2) NOT NULL,
  `ma_nv_ghi_nhan` int DEFAULT NULL,
  PRIMARY KEY (`ma_ddv`),
  KEY `ma_dp` (`ma_dp`),
  KEY `ma_dv` (`ma_dv`),
  KEY `ma_nv_ghi_nhan` (`ma_nv_ghi_nhan`),
  CONSTRAINT `dat_dich_vu_ibfk_1` FOREIGN KEY (`ma_dp`) REFERENCES `dat_phong` (`ma_dp`) ON DELETE CASCADE,
  CONSTRAINT `dat_dich_vu_ibfk_2` FOREIGN KEY (`ma_dv`) REFERENCES `dich_vu` (`ma_dv`),
  CONSTRAINT `dat_dich_vu_ibfk_3` FOREIGN KEY (`ma_nv_ghi_nhan`) REFERENCES `tai_khoan` (`ma_tk`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dat_dich_vu`
--

LOCK TABLES `dat_dich_vu` WRITE;
/*!40000 ALTER TABLE `dat_dich_vu` DISABLE KEYS */;
INSERT INTO `dat_dich_vu` VALUES (1,1,2,2,150000.00,'2026-10-02',300000.00,2),(2,54,4,1,400000.00,'2026-11-24',400000.00,NULL),(3,54,1,1,300000.00,'2026-11-24',300000.00,2),(4,66,2,1,150000.00,'2026-12-05',150000.00,NULL),(5,66,4,1,400000.00,'2026-12-05',400000.00,NULL);
/*!40000 ALTER TABLE `dat_dich_vu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dat_phong`
--

DROP TABLE IF EXISTS `dat_phong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dat_phong` (
  `ma_dp` int NOT NULL AUTO_INCREMENT,
  `ma_tra_cuu` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ma_kh` int NOT NULL,
  `ma_nv_xu_ly` int DEFAULT NULL,
  `ngay_dat` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `ngay_nhan_phong` date NOT NULL,
  `ngay_tra_phong` date NOT NULL,
  `trang_thai` enum('CHO_XAC_NHAN','DA_XAC_NHAN','DA_NHAN_PHONG','DA_TRA_PHONG','DA_HUY') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CHO_XAC_NHAN',
  `tien_phong` decimal(12,2) NOT NULL DEFAULT '0.00',
  `tien_dich_vu` decimal(12,2) NOT NULL DEFAULT '0.00',
  `tong_tien` decimal(12,2) NOT NULL DEFAULT '0.00',
  `ghi_chu` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ma_dp`),
  UNIQUE KEY `ma_tra_cuu` (`ma_tra_cuu`),
  KEY `ma_kh` (`ma_kh`),
  KEY `ma_nv_xu_ly` (`ma_nv_xu_ly`),
  KEY `idx_dp_ngay` (`ngay_nhan_phong`,`ngay_tra_phong`),
  KEY `idx_dp_trangthai` (`trang_thai`),
  KEY `idx_dp_tracuu` (`ma_tra_cuu`),
  CONSTRAINT `dat_phong_ibfk_1` FOREIGN KEY (`ma_kh`) REFERENCES `khach_hang` (`ma_kh`),
  CONSTRAINT `dat_phong_ibfk_2` FOREIGN KEY (`ma_nv_xu_ly`) REFERENCES `tai_khoan` (`ma_tk`),
  CONSTRAINT `dat_phong_chk_1` CHECK ((`ngay_tra_phong` > `ngay_nhan_phong`))
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dat_phong`
--

LOCK TABLES `dat_phong` WRITE;
/*!40000 ALTER TABLE `dat_phong` DISABLE KEYS */;
INSERT INTO `dat_phong` VALUES (1,'HTL2610A7X2',1,2,'2026-09-18 11:22:29','2026-10-01','2026-10-03','DA_XAC_NHAN',1600000.00,300000.00,1900000.00,NULL),(2,'HTL2609B3K9',2,2,'2026-09-18 11:22:29','2026-09-15','2026-09-18','DA_NHAN_PHONG',1500000.00,0.00,1500000.00,NULL),(3,'HTL8D3EU9X0',3,1,'2026-10-16 13:31:33','2026-10-01','2026-10-22','DA_XAC_NHAN',21000000.00,0.00,0.00,NULL),(4,'HTLTMLSTVMY',4,NULL,'2026-10-16 13:34:28','2026-10-10','2026-10-21','DA_HUY',8800000.00,0.00,0.00,NULL),(5,'HTLUFGWVNTE',4,1,'2026-10-16 13:35:48','2026-10-03','2026-10-06','DA_HUY',3900000.00,0.00,0.00,NULL),(6,'HTLWT0J7EGP',5,1,'2026-10-17 01:20:21','2026-10-03','2026-10-04','DA_HUY',800000.00,0.00,0.00,NULL),(7,'HTL7IE04OQ3',7,1,'2026-10-21 12:17:55','2026-10-09','2026-10-23','DA_XAC_NHAN',7000000.00,0.00,0.00,NULL),(24,'HTLT3VPTISX',10,NULL,'2026-10-24 02:39:27','2026-12-01','2026-12-03','CHO_XAC_NHAN',1000000.00,0.00,1000000.00,NULL),(25,'HTLJTJ13R3O',11,1,'2026-10-24 02:47:42','2026-10-08','2026-10-14','DA_XAC_NHAN',3000000.00,0.00,3000000.00,NULL),(26,'HTLPPOTFWA7',6,NULL,'2026-10-24 02:51:17','2026-10-09','2026-10-23','DA_HUY',11200000.00,0.00,11200000.00,NULL),(27,'HTLHCFEDJIN',6,NULL,'2026-10-24 03:53:58','2026-10-09','2026-10-29','CHO_XAC_NHAN',16000000.00,0.00,16000000.00,NULL),(28,'HTLELECL021',6,NULL,'2026-10-24 04:07:25','2026-10-03','2026-10-22','CHO_XAC_NHAN',15200000.00,0.00,15200000.00,NULL),(29,'HTL29IDZFWT',6,1,'2026-10-24 11:28:15','2026-10-07','2026-10-08','DA_XAC_NHAN',500000.00,0.00,500000.00,NULL),(30,'HTL6WNHA0UB',6,1,'2026-10-25 03:58:25','2026-10-14','2026-10-22','DA_XAC_NHAN',4000000.00,0.00,4000000.00,NULL),(31,'HTL1VBNBL1M',4,1,'2026-11-21 22:14:32','2026-11-17','2026-11-22','DA_TRA_PHONG',4000000.00,0.00,4000000.00,NULL),(39,'HTL5908TJHI',3,1,'2026-11-21 22:32:26','2026-11-14','2026-11-20','DA_TRA_PHONG',4800000.00,0.00,4800000.00,'a'),(40,'HTL5NYGO060',6,2,'2026-11-21 22:40:25','2026-11-13','2026-11-17','DA_TRA_PHONG',3200000.00,0.00,3200000.00,'fsdsf'),(41,'HTLQF8EJI92',6,2,'2026-11-21 22:41:18','2026-11-19','2026-11-21','DA_HUY',1600000.00,0.00,1600000.00,'fsfs'),(42,'HTLBBDAX8TY',6,1,'2026-11-21 22:41:40','2026-11-14','2026-11-19','DA_HUY',4000000.00,0.00,4000000.00,'ooooooooo'),(43,'HTL3Q5N5JRZ',6,1,'2026-11-21 23:16:05','2026-11-06','2026-11-07','DA_HUY',1500000.00,0.00,1500000.00,''),(44,'HTLXAFMFSWY',6,NULL,'2026-11-21 23:35:30','2026-11-06','2026-11-12','DA_HUY',4800000.00,0.00,4800000.00,''),(45,'HTLBQFNMY95',6,1,'2026-11-21 23:44:11','2026-11-11','2026-11-13','DA_HUY',1600000.00,0.00,1600000.00,''),(46,'HTLB6GCHRSU',6,1,'2026-11-22 00:16:32','2026-11-13','2026-11-21','DA_TRA_PHONG',6400000.00,0.00,6400000.00,''),(47,'HTL5D6MIVEN',6,NULL,'2026-11-22 00:54:45','2026-11-23','2026-11-24','CHO_XAC_NHAN',800000.00,0.00,800000.00,''),(48,'HTLVOSW2DMW',6,NULL,'2026-11-22 01:22:29','2026-11-23','2026-11-25','CHO_XAC_NHAN',1600000.00,0.00,1600000.00,''),(49,'HTL6220F7I7',6,NULL,'2026-11-22 01:26:51','2026-11-28','2026-11-30','CHO_XAC_NHAN',1600000.00,0.00,1600000.00,''),(50,'HTLZ6GXTT7U',6,1,'2026-11-22 01:35:20','2026-11-25','2026-12-01','DA_HUY',4800000.00,0.00,4800000.00,''),(51,'HTL996J2DVQ',6,2,'2026-11-22 01:43:40','2026-11-30','2026-12-01','DA_TRA_PHONG',800000.00,0.00,800000.00,''),(52,'HTLR6JQ1BR8',6,2,'2026-11-22 01:47:43','2026-11-04','2026-11-05','DA_TRA_PHONG',800000.00,0.00,800000.00,''),(53,'HTLWQSMGCLJ',6,NULL,'2026-11-22 01:54:52','2026-11-22','2026-11-23','DA_XAC_NHAN',800000.00,0.00,800000.00,''),(54,'HTL5OAHW62D',6,1,'2026-11-22 02:29:33','2026-11-24','2026-11-26','DA_NHAN_PHONG',2000000.00,700000.00,2700000.00,''),(55,'HTL8VVPV720',6,1,'2026-11-25 10:41:24','2026-11-27','2026-11-29','DA_TRA_PHONG',1600000.00,0.00,1600000.00,''),(56,'HTL2XBI1D8V',6,NULL,'2026-11-25 10:42:29','2026-11-19','2026-11-21','DA_HUY',1600000.00,0.00,1600000.00,''),(57,'HTL3Y3A20GM',6,1,'2026-11-25 10:45:43','2026-11-12','2026-11-13','DA_HUY',800000.00,0.00,800000.00,''),(58,'HTLNAVCMOJZ',6,2,'2026-11-25 10:48:21','2026-11-13','2026-11-14','DA_TRA_PHONG',800000.00,0.00,800000.00,''),(59,'HTLER9RHTWL',6,1,'2026-11-25 10:55:46','2026-11-14','2026-11-15','DA_TRA_PHONG',800000.00,0.00,800000.00,''),(60,'HTLZV8TQ76N',6,1,'2026-11-25 11:06:36','2026-11-27','2026-11-29','DA_HUY',1600000.00,0.00,1600000.00,''),(61,'HTLS3XR0NO2',6,1,'2026-11-25 11:07:26','2026-12-04','2026-12-12','DA_HUY',6400000.00,0.00,6400000.00,''),(62,'HTLOMHA4DU0',6,1,'2026-11-25 11:08:55','2026-12-01','2026-12-04','DA_TRA_PHONG',2400000.00,0.00,2400000.00,''),(63,'HTLNJXLLBU8',6,1,'2026-11-25 11:09:39','2026-11-26','2026-11-28','DA_HUY',1600000.00,0.00,1600000.00,''),(64,'HTLYCJIZV62',13,1,'2026-11-25 11:21:09','2026-11-27','2026-11-30','DA_HUY',2400000.00,0.00,2400000.00,''),(65,'HTLSF17V1CU',17,1,'2026-11-25 13:43:15','2026-11-27','2026-11-29','DA_TRA_PHONG',1600000.00,0.00,1600000.00,''),(66,'HTL6VXD2VAH',6,1,'2026-11-27 02:57:35','2026-12-05','2026-12-14','DA_HUY',7750000.00,550000.00,8300000.00,''),(67,'HTLEES4JBWK',6,1,'2026-11-27 02:59:18','2026-11-27','2026-11-29','DA_TRA_PHONG',1600000.00,0.00,1600000.00,''),(68,'HTL10EWFX2J',6,2,'2026-11-27 03:54:05','2026-11-27','2026-11-28','DA_TRA_PHONG',800000.00,0.00,800000.00,'');
/*!40000 ALTER TABLE `dat_phong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dich_vu`
--

DROP TABLE IF EXISTS `dich_vu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dich_vu` (
  `ma_dv` int NOT NULL AUTO_INCREMENT,
  `ten_dv` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `don_gia` decimal(12,2) NOT NULL,
  `don_vi_tinh` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT 'lan',
  `mo_ta` text COLLATE utf8mb4_unicode_ci,
  `trang_thai` tinyint(1) NOT NULL DEFAULT '1',
  `da_xoa` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`ma_dv`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dich_vu`
--

LOCK TABLES `dich_vu` WRITE;
/*!40000 ALTER TABLE `dich_vu` DISABLE KEYS */;
INSERT INTO `dich_vu` VALUES (1,'Dua don san bay',300000.00,'lan','Xe dua don san bay - khach san',1),(2,'An sang buffet',150000.00,'suat','Buffet sang cho 1 nguoi',1),(3,'Giat ui',50000.00,'kg','Giat ui quan ao',1),(4,'Massage - Spa',400000.00,'lan','Massage thu gian 60 phut',1),(5,'11',32.00,'','ddd',1);
/*!40000 ALTER TABLE `dich_vu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `he_thong_quyen`
--

DROP TABLE IF EXISTS `he_thong_quyen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `he_thong_quyen` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ma_quyen` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mo_ta` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ten_hien_thi` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mau_url` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_41adhueq6dvu5m9e5n9arrcnq` (`ma_quyen`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `he_thong_quyen`
--

LOCK TABLES `he_thong_quyen` WRITE;
/*!40000 ALTER TABLE `he_thong_quyen` DISABLE KEYS */;
INSERT INTO `he_thong_quyen` VALUES (28,'DASHBOARD_VIEW','Xem','Dashboard','DASHBOARD_VIEW'),(29,'DASHBOARD_ADD','Thêm','Dashboard','DASHBOARD_ADD'),(30,'DASHBOARD_EDIT','Sửa','Dashboard','DASHBOARD_EDIT'),(31,'DASHBOARD_DELETE','Xóa','Dashboard','DASHBOARD_DELETE'),(32,'ACCOUNT_MANAGE_VIEW','Xem','Quản lý Tài khoản','ACCOUNT_MANAGE_VIEW'),(33,'ACCOUNT_MANAGE_ADD','Thêm','Quản lý Tài khoản','ACCOUNT_MANAGE_ADD'),(34,'ACCOUNT_MANAGE_EDIT','Sửa','Quản lý Tài khoản','ACCOUNT_MANAGE_EDIT'),(35,'ACCOUNT_MANAGE_DELETE','Xóa','Quản lý Tài khoản','ACCOUNT_MANAGE_DELETE'),(36,'ROLE_MANAGE_VIEW','Xem','Quản lý Vai trò','ROLE_MANAGE_VIEW'),(37,'ROLE_MANAGE_ADD','Thêm','Quản lý Vai trò','ROLE_MANAGE_ADD'),(38,'ROLE_MANAGE_EDIT','Sửa','Quản lý Vai trò','ROLE_MANAGE_EDIT'),(39,'ROLE_MANAGE_DELETE','Xóa','Quản lý Vai trò','ROLE_MANAGE_DELETE'),(40,'CUSTOMER_MANAGE_VIEW','Xem','Quản lý Khách hàng','CUSTOMER_MANAGE_VIEW'),(41,'CUSTOMER_MANAGE_ADD','Thêm','Quản lý Khách hàng','CUSTOMER_MANAGE_ADD'),(42,'CUSTOMER_MANAGE_EDIT','Sửa','Quản lý Khách hàng','CUSTOMER_MANAGE_EDIT'),(43,'CUSTOMER_MANAGE_DELETE','Xóa','Quản lý Khách hàng','CUSTOMER_MANAGE_DELETE'),(44,'ROOM_TYPE_MANAGE_VIEW','Xem','Quản lý Loại phòng','ROOM_TYPE_MANAGE_VIEW'),(45,'ROOM_TYPE_MANAGE_ADD','Thêm','Quản lý Loại phòng','ROOM_TYPE_MANAGE_ADD'),(46,'ROOM_TYPE_MANAGE_EDIT','Sửa','Quản lý Loại phòng','ROOM_TYPE_MANAGE_EDIT'),(47,'ROOM_TYPE_MANAGE_DELETE','Xóa','Quản lý Loại phòng','ROOM_TYPE_MANAGE_DELETE'),(48,'ROOM_MANAGE_VIEW','Xem','Quản lý Phòng','ROOM_MANAGE_VIEW'),(49,'ROOM_MANAGE_ADD','Thêm','Quản lý Phòng','ROOM_MANAGE_ADD'),(50,'ROOM_MANAGE_EDIT','Sửa','Quản lý Phòng','ROOM_MANAGE_EDIT'),(51,'ROOM_MANAGE_DELETE','Xóa','Quản lý Phòng','ROOM_MANAGE_DELETE'),(52,'SERVICE_MANAGE_VIEW','Xem','Quản lý Dịch vụ','SERVICE_MANAGE_VIEW'),(53,'SERVICE_MANAGE_ADD','Thêm','Quản lý Dịch vụ','SERVICE_MANAGE_ADD'),(54,'SERVICE_MANAGE_EDIT','Sửa','Quản lý Dịch vụ','SERVICE_MANAGE_EDIT'),(55,'SERVICE_MANAGE_DELETE','Xóa','Quản lý Dịch vụ','SERVICE_MANAGE_DELETE'),(56,'BOOKING_MANAGE_VIEW','Xem','Quản lý Đặt phòng','BOOKING_MANAGE_VIEW'),(57,'BOOKING_MANAGE_ADD','Thêm','Quản lý Đặt phòng','BOOKING_MANAGE_ADD'),(58,'BOOKING_MANAGE_EDIT','Sửa','Quản lý Đặt phòng','BOOKING_MANAGE_EDIT'),(59,'BOOKING_MANAGE_DELETE','Xóa','Quản lý Đặt phòng','BOOKING_MANAGE_DELETE'),(60,'CHECKIN_OUT_VIEW','Xem','Nhận / trả phòng','CHECKIN_OUT_VIEW'),(61,'CHECKIN_OUT_ADD','Thêm','Nhận / trả phòng','CHECKIN_OUT_ADD'),(62,'CHECKIN_OUT_EDIT','Sửa','Nhận / trả phòng','CHECKIN_OUT_EDIT'),(63,'CHECKIN_OUT_DELETE','Xóa','Nhận / trả phòng','CHECKIN_OUT_DELETE');
/*!40000 ALTER TABLE `he_thong_quyen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `he_thong_vai_tro`
--

DROP TABLE IF EXISTS `he_thong_vai_tro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `he_thong_vai_tro` (
  `id` int NOT NULL AUTO_INCREMENT,
  `trang_thai` bit(1) NOT NULL,
  `ma_vai_tro` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mo_ta` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ten_hien_thi` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_ljrc5vj1vu8855glyrh5g1ag0` (`ma_vai_tro`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `he_thong_vai_tro`
--

LOCK TABLES `he_thong_vai_tro` WRITE;
/*!40000 ALTER TABLE `he_thong_vai_tro` DISABLE KEYS */;
INSERT INTO `he_thong_vai_tro` VALUES (1,_binary '','ADMIN','Toàn quyền quản trị hệ thống','Quản trị viên'),(2,_binary '','NHANVIEN','Vận hành nghiệp vụ khách sạn','Nhân viên'),(3,_binary '','CUSTOMER','Đặt phòng và quản lý thông tin cá nhân','Khách hàng');
/*!40000 ALTER TABLE `he_thong_vai_tro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `khach_hang`
--

DROP TABLE IF EXISTS `khach_hang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `khach_hang` (
  `ma_kh` int NOT NULL AUTO_INCREMENT,
  `ma_tk` int DEFAULT NULL,
  `ho_ten` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `so_dien_thoai` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cccd` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dia_chi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ngay_tao` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ma_kh`),
  UNIQUE KEY `uk_khach_hang_ma_tk` (`ma_tk`),
  UNIQUE KEY `uk_khach_hang_so_dien_thoai` (`so_dien_thoai`),
  UNIQUE KEY `uk_khach_hang_cccd` (`cccd`),
  KEY `idx_kh_email` (`email`),
  CONSTRAINT `fk_kh_tk` FOREIGN KEY (`ma_tk`) REFERENCES `tai_khoan` (`ma_tk`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `khach_hang`
--

LOCK TABLES `khach_hang` WRITE;
/*!40000 ALTER TABLE `khach_hang` DISABLE KEYS */;
INSERT INTO `khach_hang` VALUES (1,NULL,'Tran Van Nam','nam@gmail.com','0912345678','079201001234','Quan 1, TP.HCM','2026-09-18 11:22:29'),(2,NULL,'Le Thi Hoa','hoa@gmail.com','0987654321','079201005678','Quan 7, TP.HCM','2026-09-18 11:22:29'),(3,NULL,'aaa','aaaa@gmail.com','2132',NULL,NULL,'2026-10-16 13:31:33'),(4,NULL,'aa','nguyenanhtu4537@gmail.com','a',NULL,NULL,'2026-10-16 13:34:28'),(5,NULL,'ss','ss@g','s','q23',NULL,'2026-10-17 01:20:21'),(6,6,'Minh Thành','nguyenanhtu4539@gmail.com','0786026878','123456789','aaa','2026-10-20 15:44:17'),(7,NULL,'aaa','aa@gmail.com','afas','','','2026-10-21 12:17:55'),(10,NULL,'Test Guest 2','test-guest-2@example.com','0900000001',NULL,NULL,'2026-10-24 02:39:27'),(11,NULL,'Minh Thành','aaaaaaa@gmail.com','23',NULL,NULL,'2026-10-24 02:47:42'),(13,7,'test1','test1@gmail.com','0786026879',NULL,NULL,'2026-11-25 11:20:33'),(17,11,'test2','nguyenanhtu4535@gmail.com','0786026872',NULL,NULL,'2026-11-25 13:42:06');
/*!40000 ALTER TABLE `khach_hang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loai_phong`
--

DROP TABLE IF EXISTS `loai_phong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loai_phong` (
  `ma_loai` int NOT NULL AUTO_INCREMENT,
  `ten_loai` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mo_ta` text COLLATE utf8mb4_unicode_ci,
  `gia_mac_dinh` decimal(12,2) NOT NULL,
  `suc_chua` int NOT NULL DEFAULT '2',
  `dien_tich` decimal(6,2) DEFAULT NULL,
  `hinh_anh` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `da_xoa` bit(1) NOT NULL,
  PRIMARY KEY (`ma_loai`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loai_phong`
--

LOCK TABLES `loai_phong` WRITE;
/*!40000 ALTER TABLE `loai_phong` DISABLE KEYS */;
INSERT INTO `loai_phong` VALUES (1,'Standardf','Phong tieu chuan, 1 giuong doi, may lanh, TV',500000.00,2,20.00,'/images/rooms/BlossomSuite/Room_6%20%287%29a_6129022bde6a6.jpeg',_binary '\0'),(2,'Deluxe','Phong cao cap, view thanh pho, minibar',800000.00,2,28.00,'/images/rooms/SignatureSuites/Room_3%20%285%29a_6129005564f1a.jpeg',_binary '\0'),(3,'Suite','Phong hang sang, co phong khach rieng',1500000.00,4,45.00,'/images/rooms/SkyCornerSuites/Room_1%20%2814%29a_612901bc99234.jpeg',_binary '\0');
/*!40000 ALTER TABLE `loai_phong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_token`
--

DROP TABLE IF EXISTS `password_reset_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_token` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `ma_tk` int NOT NULL,
  `token_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_password_reset_token_hash` (`token_hash`),
  KEY `idx_password_reset_token_account` (`ma_tk`),
  KEY `idx_password_reset_token_expiry` (`expires_at`),
  CONSTRAINT `fk_password_reset_token_account` FOREIGN KEY (`ma_tk`) REFERENCES `tai_khoan` (`ma_tk`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_token`
--

LOCK TABLES `password_reset_token` WRITE;
/*!40000 ALTER TABLE `password_reset_token` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phong`
--

DROP TABLE IF EXISTS `phong`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `phong` (
  `ma_phong` int NOT NULL AUTO_INCREMENT,
  `so_phong` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ma_loai` int NOT NULL,
  `tang` int DEFAULT NULL,
  `ghi_chu` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `da_xoa` bit(1) NOT NULL,
  PRIMARY KEY (`ma_phong`),
  UNIQUE KEY `so_phong` (`so_phong`),
  KEY `ma_loai` (`ma_loai`),
  KEY `idx_phong_trangthai` (`trang_thai`),
  CONSTRAINT `phong_ibfk_1` FOREIGN KEY (`ma_loai`) REFERENCES `loai_phong` (`ma_loai`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phong`
--

LOCK TABLES `phong` WRITE;
/*!40000 ALTER TABLE `phong` DISABLE KEYS */;
INSERT INTO `phong` VALUES (1,'101',1,1,'DA_DAT',NULL,_binary '\0'),(2,'102',1,1,'DA_DAT',NULL,_binary '\0'),(3,'103',1,1,'DA_DAT',NULL,_binary '\0'),(4,'201',2,2,'DANG_O',NULL,_binary '\0'),(5,'202',2,2,'TRONG',NULL,_binary '\0'),(6,'203',2,2,'DANG_O',NULL,_binary '\0'),(7,'301',3,3,'TRONG',NULL,_binary '\0'),(8,'302',3,3,'BAO_TRI',NULL,_binary '\0'),(9,'11',1,11,'DA_DAT','11',_binary ''),(10,'104',2,1,'TRONG','sss',_binary '\0');
/*!40000 ALTER TABLE `phong` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tai_khoan`
--

DROP TABLE IF EXISTS `tai_khoan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tai_khoan` (
  `ma_tk` int NOT NULL AUTO_INCREMENT,
  `ten_dang_nhap` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mat_khau` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ho_ten` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `so_dien_thoai` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `anh_dai_dien` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vai_tro` enum('CUSTOMER','NHANVIEN','ADMIN') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'CUSTOMER',
  `provider` enum('LOCAL','GOOGLE','FACEBOOK') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'LOCAL',
  `provider_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified` tinyint(1) DEFAULT '0',
  `ngay_tao` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `trang_thai` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`ma_tk`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `ten_dang_nhap` (`ten_dang_nhap`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tai_khoan`
--

LOCK TABLES `tai_khoan` WRITE;
/*!40000 ALTER TABLE `tai_khoan` DISABLE KEYS */;
INSERT INTO `tai_khoan` VALUES (1,'admin','$2a$12$zjGZRc5um33sOwb6ln9pQ./Ad.kS6ZEzPH97VKV9XspzzrXzbDdQG','Nguyen Tuong Huyzz','hytu4535@gmail.com','0786026878',NULL,'ADMIN','LOCAL',NULL,0,'2026-09-18 11:22:29',1,0),(2,'nv_lan','$2a$12$5ZGI0jXY.hMaSKNjx9.N7OSWZ.ffJ3XHVsUX9yHcfjBDINHhPUTZW','Nguyen Thi Lan','lan@hotel.com','0900000002',NULL,'NHANVIEN','LOCAL',NULL,0,'2026-09-18 11:22:29',1,0),(3,'nv_tuan','123456','Pham Anh Tuan','tuan@hotel.com','0900000003',NULL,'NHANVIEN','LOCAL',NULL,0,'2026-09-18 11:22:29',1,0),(4,'d','$2a$12$b8J/P6hxbiKqLA.DlR1qY.h9EHHqPgKPxcShx4oNc/JnSnRUcYTO6','d','d@gmail.com','',NULL,'NHANVIEN','LOCAL',NULL,0,'2026-10-04 06:19:21',1,0),(5,'google_117831562585358196557','$2a$12$/RBCv/63t1eOBPkxtDc.BuGvWuVJYqV9.A4yFCemSuYEPgvBmqhfe','HyTu','nguyenanhtu4537@gmail.com',NULL,'https://lh3.googleusercontent.com/a/ACg8ocJpD_KDUBA-TnI6lmygu11pMlCjgzT6guaZtMs3SOckzEYDVRr0=s96-c','CUSTOMER','GOOGLE','117831562585358196557',0,'2026-10-20 14:57:30',1,0),(6,'facebook_1111948838262778','$2a$12$K2nqX4TxXai8iycKoYveLOgxf.Opn8GtINyaFqsBfeHgPAnhrDSWy','Minh Thành','nguyenanhtu4539@gmail.com','0786026878',NULL,'CUSTOMER','FACEBOOK','1111948838262778',0,'2026-10-20 15:43:54',1,0),(7,'test1','$2a$12$rLbmRajfguHXNRu.1AC8nO7HD7eI0MonIHFDHT7AryEzhl5A3CfZm','test1','test1@gmail.com','0786026879',NULL,'CUSTOMER','LOCAL',NULL,0,'2026-11-25 11:20:33',1,0),(11,'test2','$2a$12$qZASSK741yDuivlmadfUMOGe952xcOY/so.UY0XAP8bjNzKIdGaPK','test2','nguyenanhtu4535@gmail.com','0786026872',NULL,'CUSTOMER','LOCAL',NULL,0,'2026-11-25 13:42:06',1,0);
/*!40000 ALTER TABLE `tai_khoan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `thanh_toan`
--

DROP TABLE IF EXISTS `thanh_toan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `thanh_toan` (
  `ma_tt` int NOT NULL AUTO_INCREMENT,
  `ma_dp` int NOT NULL,
  `so_tien` decimal(12,2) NOT NULL,
  `ngay_thanh_toan` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `phuong_thuc` enum('TIEN_MAT','CHUYEN_KHOAN','VNPAY','MOMO') COLLATE utf8mb4_unicode_ci NOT NULL,
  `ma_giao_dich` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `loai_thanh_toan` enum('DAT_COC','THANH_TOAN_DU','HOAN_TIEN') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'THANH_TOAN_DU',
  `ma_nv_thu` int DEFAULT NULL,
  `ghi_chu` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`ma_tt`),
  KEY `ma_dp` (`ma_dp`),
  KEY `ma_nv_thu` (`ma_nv_thu`),
  CONSTRAINT `thanh_toan_ibfk_1` FOREIGN KEY (`ma_dp`) REFERENCES `dat_phong` (`ma_dp`) ON DELETE CASCADE,
  CONSTRAINT `thanh_toan_ibfk_2` FOREIGN KEY (`ma_nv_thu`) REFERENCES `tai_khoan` (`ma_tk`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `thanh_toan`
--

LOCK TABLES `thanh_toan` WRITE;
/*!40000 ALTER TABLE `thanh_toan` DISABLE KEYS */;
INSERT INTO `thanh_toan` VALUES (1,1,500000.00,'2026-09-18 11:22:29','CHUYEN_KHOAN',NULL,'DAT_COC',2,'Coc giu phong'),(2,51,240000.00,'2026-11-22 01:44:15','VNPAY','15745284','DAT_COC',NULL,'Thanh toan dat coc qua VNPay Sandbox'),(3,52,240000.00,'2026-11-22 01:48:22','VNPAY','15745286','DAT_COC',NULL,'Thanh toan dat coc qua VNPay Sandbox'),(4,53,240000.00,'2026-11-22 01:57:20','VNPAY','15745296','DAT_COC',NULL,'Thanh toan dat coc qua VNPay Sandbox'),(5,54,2700000.00,'2026-11-22 03:12:46','TIEN_MAT','MANUAL_1795342366418','THANH_TOAN_DU',1,'df'),(6,54,1000000.00,'2026-11-22 03:13:58','TIEN_MAT','MANUAL_1795342437646','HOAN_TIEN',1,'bhmbn'),(7,54,500000.00,'2026-11-22 03:14:50','TIEN_MAT','MANUAL_1795342489980','DAT_COC',1,'Thu tiền thủ công tại quầy'),(8,54,500000.00,'2026-11-22 03:17:09','TIEN_MAT','MANUAL_1795342628725','THANH_TOAN_DU',1,'Thu tiền thủ công tại quầy');
/*!40000 ALTER TABLE `thanh_toan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vai_tro_quyen`
--

DROP TABLE IF EXISTS `vai_tro_quyen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vai_tro_quyen` (
  `id` int NOT NULL AUTO_INCREMENT,
  `quyen_id` int NOT NULL,
  `vai_tro_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKb452c0kqydiuwym6gp67myv8e` (`vai_tro_id`,`quyen_id`),
  KEY `FKbdjtt2a1rnqmm14oc9341aa7e` (`quyen_id`),
  CONSTRAINT `FKbdjtt2a1rnqmm14oc9341aa7e` FOREIGN KEY (`quyen_id`) REFERENCES `he_thong_quyen` (`id`),
  CONSTRAINT `FKmxynhmftghkyt8n3rpfraiygv` FOREIGN KEY (`vai_tro_id`) REFERENCES `he_thong_vai_tro` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=548 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vai_tro_quyen`
--

LOCK TABLES `vai_tro_quyen` WRITE;
/*!40000 ALTER TABLE `vai_tro_quyen` DISABLE KEYS */;
INSERT INTO `vai_tro_quyen` VALUES (104,28,1),(105,29,1),(106,30,1),(107,31,1),(108,32,1),(109,33,1),(110,34,1),(111,35,1),(112,36,1),(113,37,1),(114,38,1),(115,39,1),(116,40,1),(117,41,1),(118,42,1),(119,43,1),(120,44,1),(121,45,1),(122,46,1),(123,47,1),(124,48,1),(125,49,1),(126,50,1),(127,51,1),(128,52,1),(129,53,1),(130,54,1),(131,55,1),(132,56,1),(133,57,1),(134,58,1),(135,59,1),(136,60,1),(137,61,1),(138,62,1),(139,63,1),(523,28,2),(524,40,2),(525,41,2),(526,42,2),(527,43,2),(528,44,2),(529,45,2),(530,46,2),(531,47,2),(532,48,2),(533,49,2),(534,50,2),(535,51,2),(536,52,2),(537,53,2),(538,54,2),(539,55,2),(540,56,2),(541,57,2),(542,58,2),(543,59,2),(544,60,2),(545,61,2),(546,62,2),(547,63,2);
/*!40000 ALTER TABLE `vai_tro_quyen` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-27 17:57:30
