-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: nui_tea_db
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `__efmigrationshistory`
--

DROP TABLE IF EXISTS `__efmigrationshistory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `__efmigrationshistory` (
  `MigrationId` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProductVersion` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`MigrationId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `__efmigrationshistory`
--

LOCK TABLES `__efmigrationshistory` WRITE;
/*!40000 ALTER TABLE `__efmigrationshistory` DISABLE KEYS */;
INSERT INTO `__efmigrationshistory` VALUES ('20250803023810_AddTotalImportedQuantityToMaterial','6.0.0');
/*!40000 ALTER TABLE `__efmigrationshistory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coupons`
--

DROP TABLE IF EXISTS `coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coupons` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Code` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `DiscountType` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `DiscountValue` double NOT NULL,
  `ExpiryDate` datetime(6) DEFAULT NULL,
  `IsActive` tinyint(1) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupons`
--

LOCK TABLES `coupons` WRITE;
/*!40000 ALTER TABLE `coupons` DISABLE KEYS */;
INSERT INTO `coupons` VALUES (1,'SUMMER10','Giảm 10% cho đơn từ 100K','percent',10,'2025-08-13 09:38:09.000000',1),(2,'MATCHA3','Mua 2 tặng 1 cho matcha','amount',20000,'2025-08-08 09:38:09.000000',1);
/*!40000 ALTER TABLE `coupons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Username` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Email` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `PasswordHash` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `FullName` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Phone` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Address` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `DateOfBirth` datetime(6) DEFAULT NULL,
  `IsActive` tinyint(1) NOT NULL,
  `Role` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'admin','admin@nuitea.com','$2a$11$YkHkXK0F9p6YpQn0v3R9EemrP4ZCkxzgv2Fne5DE5ZTCDxbFzNw2K','Admin NuiTea','0900000000','Hà Nội','1998-01-01 00:00:00.000000',1,'Admin','2026-03-13 23:04:13.000000','2026-03-13 23:04:13.000000'),(2,'linhpham','linh@example.com','123456','Linh Phạm','0912345678','Hà Nội','2002-05-10 00:00:00.000000',1,'Customer','2026-03-13 23:04:13.000000','2026-03-13 23:04:13.000000'),(3,'nguyenvanA','vana@gmail.com','123456','Nguyễn Văn A','0987654321','TP HCM','2000-09-20 00:00:00.000000',1,'Customer','2026-03-13 23:04:13.000000','2026-03-13 23:04:13.000000'),(4,'tranthib','thib@gmail.com','123456','Trần Thị B','0977001122','Đà Nẵng','2001-02-15 00:00:00.000000',1,'Customer','2026-03-13 23:04:13.000000','2026-03-13 23:04:13.000000'),(5,'linhpham2004xhxtnd','linhpham2004xhxtnd@gmail.com','$2a$11$QcbdeQ2zrHL5Hxhmdwga3edJgC0uNN8Ezjqktqx.fibstmbOVA1Ae','linhpham2004xhxtnd@gmail.com',NULL,NULL,NULL,1,'user','2026-03-13 23:23:37.798985','2026-03-13 23:23:37.799035');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expenses`
--

DROP TABLE IF EXISTS `expenses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expenses` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `MaterialId` int NOT NULL,
  `Amount` decimal(65,30) NOT NULL,
  `Quantity` int NOT NULL,
  `Unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Description` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Supplier` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ExpenseDate` datetime(6) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `Status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ReceiptNumber` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Expenses_MaterialId` (`MaterialId`),
  CONSTRAINT `FK_Expenses_Materials_MaterialId` FOREIGN KEY (`MaterialId`) REFERENCES `materials` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expenses`
--

LOCK TABLES `expenses` WRITE;
/*!40000 ALTER TABLE `expenses` DISABLE KEYS */;
/*!40000 ALTER TABLE `expenses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `financialreports`
--

DROP TABLE IF EXISTS `financialreports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `financialreports` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ReportDate` datetime(6) NOT NULL,
  `Period` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `TotalIncome` decimal(65,30) NOT NULL,
  `TotalExpense` decimal(65,30) NOT NULL,
  `NetProfit` decimal(65,30) NOT NULL,
  `TotalOrders` int NOT NULL,
  `CompletedOrders` int NOT NULL,
  `CancelledOrders` int NOT NULL,
  `AverageOrderValue` decimal(65,30) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `Notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `financialreports`
--

LOCK TABLES `financialreports` WRITE;
/*!40000 ALTER TABLE `financialreports` DISABLE KEYS */;
/*!40000 ALTER TABLE `financialreports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incomes`
--

DROP TABLE IF EXISTS `incomes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incomes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrderId` int NOT NULL,
  `Amount` decimal(65,30) NOT NULL,
  `Description` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  `Status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Incomes_OrderId` (`OrderId`),
  CONSTRAINT `FK_Incomes_Orders_OrderId` FOREIGN KEY (`OrderId`) REFERENCES `orders` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incomes`
--

LOCK TABLES `incomes` WRITE;
/*!40000 ALTER TABLE `incomes` DISABLE KEYS */;
/*!40000 ALTER TABLE `incomes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `materials`
--

DROP TABLE IF EXISTS `materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `materials` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Supplier` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Quantity` int NOT NULL,
  `TotalImportedQuantity` int NOT NULL,
  `Unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ImportPrice` decimal(65,30) NOT NULL,
  `ImportDate` datetime(6) NOT NULL,
  `ExpiryDate` datetime(6) DEFAULT NULL,
  `MinQuantity` int NOT NULL,
  `IsActive` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `materials`
--

LOCK TABLES `materials` WRITE;
/*!40000 ALTER TABLE `materials` DISABLE KEYS */;
INSERT INTO `materials` VALUES (1,'Trân châu đen','Topping','Công ty Nguyên Liệu A',20,50,'kg',80000.000000000000000000000000000000,'2026-03-10 00:00:00.000000','2026-06-10 00:00:00.000000',5,1,'2026-03-13 23:01:02.000000','2026-03-13 23:01:02.000000'),(2,'Trân châu trắng','Topping','Công ty Nguyên Liệu A',15,40,'kg',85000.000000000000000000000000000000,'2026-03-10 00:00:00.000000','2026-06-10 00:00:00.000000',5,1,'2026-03-13 23:01:02.000000','2026-03-13 23:01:02.000000'),(3,'Thạch trái cây','Topping','Công ty Nguyên Liệu B',12,30,'kg',90000.000000000000000000000000000000,'2026-03-09 00:00:00.000000','2026-05-30 00:00:00.000000',4,1,'2026-03-13 23:01:02.000000','2026-03-13 23:01:02.000000'),(4,'Sữa tươi','Nguyên liệu chính','Vinamilk',60,100,'lít',32000.000000000000000000000000000000,'2026-03-12 00:00:00.000000','2026-04-12 00:00:00.000000',10,1,'2026-03-13 23:01:02.000000','2026-03-13 23:01:02.000000'),(5,'Bột matcha','Bột trà','Matcha Nhật',8,20,'kg',450000.000000000000000000000000000000,'2026-03-11 00:00:00.000000','2027-03-11 00:00:00.000000',2,1,'2026-03-13 23:01:02.000000','2026-03-13 23:01:02.000000'),(6,'Cà phê hạt','Cà phê','Highlands Supplier',25,60,'kg',200000.000000000000000000000000000000,'2026-03-08 00:00:00.000000','2027-03-08 00:00:00.000000',5,1,'2026-03-13 23:01:02.000000','2026-03-13 23:01:02.000000'),(7,'Syrup dâu','Syrup','Monin',10,20,'chai',150000.000000000000000000000000000000,'2026-03-10 00:00:00.000000','2027-03-10 00:00:00.000000',3,1,'2026-03-13 23:01:02.000000','2026-03-13 23:01:02.000000'),(8,'Syrup đào','Syrup','Monin',10,20,'chai',150000.000000000000000000000000000000,'2026-03-10 00:00:00.000000','2027-03-10 00:00:00.000000',3,1,'2026-03-13 23:01:02.000000','2026-03-13 23:01:02.000000');
/*!40000 ALTER TABLE `materials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OrderNumber` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `CustomerName` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Phone` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Email` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Address` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Note` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `TotalAmount` decimal(65,30) NOT NULL,
  `PaymentMethod` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `PaymentStatusString` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `OrderStatusString` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `EstimatedDelivery` datetime(6) DEFAULT NULL,
  `CompletedAt` datetime(6) DEFAULT NULL,
  `CouponCode` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `DiscountAmount` decimal(65,30) DEFAULT NULL,
  `OrderItemsJson` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'ORD001','Linh Phạm','0912345678','linh@example.com','Hà Nội','Ít đá',70000.000000000000000000000000000000,'Cash','Paid','Completed','2026-03-13 23:04:27.000000','2026-03-13 23:04:27.000000','2026-03-13 23:04:27.000000',NULL,0.000000000000000000000000000000,'[{\"product\":\"Trà sữa trân châu\",\"qty\":2,\"price\":35000}]'),(2,'ORD002','Nguyễn Văn A','0987654321','vana@gmail.com','TP HCM','Thêm topping',85000.000000000000000000000000000000,'Cash','Paid','Completed','2026-03-13 23:04:27.000000','2026-03-13 23:04:27.000000','2026-03-13 23:04:27.000000',NULL,0.000000000000000000000000000000,'[{\"product\":\"Trà đào cam sả\",\"qty\":1,\"price\":45000},{\"product\":\"Trà vải\",\"qty\":1,\"price\":40000}]'),(3,'ORD003','Trần Thị B','0977001122','thib@gmail.com','Đà Nẵng','Không đường',30000.000000000000000000000000000000,'Cash','Paid','Completed','2026-03-13 23:04:27.000000','2026-03-13 23:04:27.000000','2026-03-13 23:04:27.000000',NULL,0.000000000000000000000000000000,'[{\"product\":\"Cà phê sữa đá\",\"qty\":1,\"price\":30000}]');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `PaymentId` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Method` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Amount` decimal(65,30) NOT NULL,
  `OrderInfo` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Status` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `CompletedAt` datetime(6) DEFAULT NULL,
  `TransactionId` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `QrCode` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `BankAccount` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `BankName` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `AccountHolder` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `Content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `OrderId` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Payments_OrderId` (`OrderId`),
  CONSTRAINT `FK_Payments_Orders_OrderId` FOREIGN KEY (`OrderId`) REFERENCES `orders` (`Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productcategory`
--

DROP TABLE IF EXISTS `productcategory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productcategory` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productcategory`
--

LOCK TABLES `productcategory` WRITE;
/*!40000 ALTER TABLE `productcategory` DISABLE KEYS */;
INSERT INTO `productcategory` VALUES (1,'Trà sữa','Các loại trà sữa'),(2,'Trà trái cây','Các loại trà trái cây'),(3,'Cà phê','Các loại cà phê'),(4,'Đá xay','Đồ uống đá xay');
/*!40000 ALTER TABLE `productcategory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Price` double NOT NULL,
  `Image` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `CategoryId` int NOT NULL,
  `Description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `IsActive` tinyint(1) NOT NULL,
  `IsSoldOut` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Products_CategoryId` (`CategoryId`),
  CONSTRAINT `FK_Products_ProductCategory_CategoryId` FOREIGN KEY (`CategoryId`) REFERENCES `productcategory` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Trà sữa trân châu',35000,'trasua.jpg',1,'Trà sữa truyền thống',1,0,'2026-03-13 22:58:42.000000'),(2,'Trà sữa matcha',40000,'matcha.jpg',1,'Trà sữa matcha Nhật Bản',1,0,'2026-03-13 22:58:42.000000'),(3,'Trà sữa socola',42000,'socola.jpg',1,'Trà sữa vị socola',1,0,'2026-03-13 22:58:42.000000'),(4,'Trà đào cam sả',45000,'dao.jpg',2,'Trà đào cam sả mát lạnh',1,0,'2026-03-13 22:58:42.000000'),(5,'Trà vải',42000,'vai.jpg',2,'Trà vải thơm ngon',1,0,'2026-03-13 22:58:42.000000'),(6,'Trà dâu',43000,'dau.jpg',2,'Trà dâu tươi',1,0,'2026-03-13 22:58:42.000000'),(7,'Cà phê sữa đá',30000,'caphe.jpg',3,'Cà phê sữa truyền thống',1,0,'2026-03-13 22:58:42.000000'),(8,'Bạc xỉu',32000,'bacxiu.jpg',3,'Cà phê sữa nhiều sữa',1,0,'2026-03-13 22:58:42.000000'),(9,'Cà phê đen đá',28000,'capheden.jpg',3,'Cà phê đen nguyên chất',1,0,'2026-03-13 22:58:42.000000'),(10,'Chocolate đá xay',45000,'choco.jpg',4,'Chocolate đá xay',1,0,'2026-03-13 22:58:42.000000'),(11,'Matcha đá xay',46000,'matchadaxay.jpg',4,'Matcha đá xay',1,0,'2026-03-13 22:58:42.000000');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-13 23:32:32
