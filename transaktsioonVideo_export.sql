-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: transaktsioonVideo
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
-- Current Database: `transaktsioonVideo`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `transaktsioonvideo` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `transaktsioonVideo`;

--
-- Table structure for table `tblarveldusarve`
--

DROP TABLE IF EXISTS `tblarveldusarve`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tblarveldusarve` (
  `KontoId` int(11) NOT NULL,
  `KliendiNr` int(11) DEFAULT NULL,
  `Omanik` varchar(30) DEFAULT NULL,
  `Saldo` decimal(10,2) DEFAULT NULL CHECK (`Saldo` >= 0),
  PRIMARY KEY (`KontoId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblarveldusarve`
--

LOCK TABLES `tblarveldusarve` WRITE;
/*!40000 ALTER TABLE `tblarveldusarve` DISABLE KEYS */;
INSERT INTO `tblarveldusarve` VALUES (1,201,'Mari Maasikas',250.00);
/*!40000 ALTER TABLE `tblarveldusarve` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblhoiusarve`
--

DROP TABLE IF EXISTS `tblhoiusarve`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tblhoiusarve` (
  `KontoId` int(11) NOT NULL,
  `KliendiNr` int(11) DEFAULT NULL,
  `Omanik` varchar(30) DEFAULT NULL,
  `Saldo` decimal(10,2) DEFAULT NULL CHECK (`Saldo` >= 0),
  PRIMARY KEY (`KontoId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblhoiusarve`
--

LOCK TABLES `tblhoiusarve` WRITE;
/*!40000 ALTER TABLE `tblhoiusarve` DISABLE KEYS */;
INSERT INTO `tblhoiusarve` VALUES (1,201,'Mari Maasikas',2250.00);
/*!40000 ALTER TABLE `tblhoiusarve` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblkohad`
--

DROP TABLE IF EXISTS `tblkohad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tblkohad` (
  `KohtId` int(11) NOT NULL,
  `Saal` varchar(20) DEFAULT NULL,
  `Rida` int(11) DEFAULT NULL,
  `KohaNr` int(11) DEFAULT NULL,
  `Staatus` varchar(12) DEFAULT NULL CHECK (`Staatus` in ('vaba','broneeritud')),
  PRIMARY KEY (`KohtId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblkohad`
--

LOCK TABLES `tblkohad` WRITE;
/*!40000 ALTER TABLE `tblkohad` DISABLE KEYS */;
INSERT INTO `tblkohad` VALUES (1,'Saal 1',5,1,'broneeritud'),(2,'Saal 1',5,2,'vaba'),(3,'Saal 1',5,3,'broneeritud'),(4,'Saal 1',5,4,'vaba'),(5,'Saal 1',6,1,'broneeritud'),(6,'Saal 1',6,2,'broneeritud');
/*!40000 ALTER TABLE `tblkohad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblmailingaddress`
--

DROP TABLE IF EXISTS `tblmailingaddress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tblmailingaddress` (
  `AddressId` int(11) NOT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL,
  `HouseNumber` varchar(50) DEFAULT NULL,
  `StreetAddress` varchar(50) DEFAULT NULL,
  `City` varchar(10) DEFAULT NULL,
  `PostalCode` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`AddressId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblmailingaddress`
--

LOCK TABLES `tblmailingaddress` WRITE;
/*!40000 ALTER TABLE `tblmailingaddress` DISABLE KEYS */;
INSERT INTO `tblmailingaddress` VALUES (1,101,'#10','King Street','LONDON12','CR27DW');
/*!40000 ALTER TABLE `tblmailingaddress` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblphysicaladdress`
--

DROP TABLE IF EXISTS `tblphysicaladdress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tblphysicaladdress` (
  `AddressId` int(11) NOT NULL,
  `EmployeeNumber` int(11) DEFAULT NULL,
  `HouseNumber` varchar(50) DEFAULT NULL,
  `StreetAddress` varchar(50) DEFAULT NULL,
  `City` varchar(10) DEFAULT NULL,
  `PostalCode` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`AddressId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblphysicaladdress`
--

LOCK TABLES `tblphysicaladdress` WRITE;
/*!40000 ALTER TABLE `tblphysicaladdress` DISABLE KEYS */;
INSERT INTO `tblphysicaladdress` VALUES (1,101,'#10','King Street','LONDON','CR27DW');
/*!40000 ALTER TABLE `tblphysicaladdress` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tblpiletid`
--

DROP TABLE IF EXISTS `tblpiletid`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tblpiletid` (
  `PiletId` int(11) NOT NULL,
  `KohtId` int(11) DEFAULT NULL,
  `Film` varchar(30) DEFAULT NULL,
  `Ostja` varchar(15) NOT NULL,
  `Hind` decimal(5,2) DEFAULT NULL CHECK (`Hind` > 0),
  PRIMARY KEY (`PiletId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tblpiletid`
--

LOCK TABLES `tblpiletid` WRITE;
/*!40000 ALTER TABLE `tblpiletid` DISABLE KEYS */;
INSERT INTO `tblpiletid` VALUES (101,3,'Dune','Mari Maasikas',9.50),(102,5,'Dune','Jaan Tamm',9.50),(103,6,'Dune','Kati Karu',7.00),(104,1,'Dune','Peeter Pakk',9.50);
/*!40000 ALTER TABLE `tblpiletid` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'transaktsioonVideo'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_ALL_TABLES' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spPiletiMuuk` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spPiletiMuuk`(
  IN p_KohtId int,
  IN p_PiletId int,
  IN p_Ostja varchar(50),
  IN p_Hind decimal(5,2))
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    GET DIAGNOSTICS CONDITION 1 @viga = MESSAGE_TEXT;
    ROLLBACK;
    SELECT CONCAT('Viga: ', @viga) AS Veateade;
  END;
  START TRANSACTION;
    UPDATE tblKohad SET Staatus = 'broneeritud'
    WHERE KohtId = p_KohtId;

    INSERT INTO tblPiletid VALUES (p_PiletId, p_KohtId, 'Dune', p_Ostja, p_Hind);
  COMMIT;
  SELECT 'Pilet müüdud, koht broneeritud.' AS Teade;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spUlekanne` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spUlekanne`(IN p_Summa decimal(10,2))
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
  END;
  START TRANSACTION;
    UPDATE tblHoiusarve SET Saldo = Saldo + p_Summa
    WHERE KontoId = 1 AND KliendiNr = 201;

    UPDATE tblArveldusarve SET Saldo = Saldo - p_Summa
    WHERE KontoId = 1 AND KliendiNr = 201;
  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_ALL_TABLES' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `spUpdateAddress` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `spUpdateAddress`()
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
  END;
  START TRANSACTION;
    UPDATE tblMailingAddress SET City = 'LONDON12'
    WHERE AddressId = 1 AND EmployeeNumber = 101;

    UPDATE tblPhysicalAddress SET City = 'LONDON LONDON'
    WHERE AddressId = 1 AND EmployeeNumber = 101;
  COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 18:50:15
