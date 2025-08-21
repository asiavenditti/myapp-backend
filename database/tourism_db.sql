-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: tourism_app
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
-- Table structure for table `cities`
--

DROP TABLE IF EXISTS `cities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cities` (
  `city` varchar(100) DEFAULT NULL,
  `city_ascii` varchar(100) DEFAULT NULL,
  `lat` double DEFAULT NULL,
  `lng` double DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `iso2` char(2) DEFAULT NULL,
  `iso3` char(3) DEFAULT NULL,
  `admin_name` varchar(100) DEFAULT NULL,
  `capital` varchar(20) DEFAULT NULL,
  `population` bigint DEFAULT NULL,
  `id` bigint NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cities`
--

LOCK TABLES `cities` WRITE;
/*!40000 ALTER TABLE `cities` DISABLE KEYS */;
INSERT INTO `cities` VALUES ('Luanda','Luanda',-8.8383,13.2344,'Angola','AO','AGO','Luanda','primary',9051000,1024949724),('Buenos Aires','Buenos Aires',-34.6036,-58.3814,'Argentina','AR','ARG','Buenos Aires, Ciudad Autonoma de','primary',16710000,1032717330),('Dhaka','Dhaka',23.7289,90.3944,'Bangladesh','BD','BGD','Dhaka','primary',19134000,1050529279),('Sao Paulo','Sao Paulo',-23.5504,-46.6339,'Brazil','BR','BRA','Sao Paulo','admin',23086000,1076532519),('Rio de Janeiro','Rio de Janeiro',-22.9111,-43.2056,'Brazil','BR','BRA','Rio de Janeiro','admin',12592000,1076887657),('Shanghai','Shanghai',31.2286,121.4747,'China','CN','CHN','Shanghai','admin',24073000,1156073548),('Linyi','Linyi',35.1038,118.3564,'China','CN','CHN','Shandong','',10820000,1156086320),('Wuhan','Wuhan',30.5934,114.3046,'China','CN','CHN','Hubei','admin',10251000,1156117184),('Shenzhen','Shenzhen',22.5415,114.0596,'China','CN','CHN','Guangdong','minor',17619000,1156158707),('Tianjin','Tianjin',39.1336,117.2054,'China','CN','CHN','Tianjin','admin',10368000,1156174046),('Nanyang','Nanyang',32.9902,112.5285,'China','CN','CHN','Henan','',9577771,1156192287),('Beijing','Beijing',39.9067,116.3975,'China','CN','CHN','Beijing','primary',18522000,1156228865),('Guangzhou','Guangzhou',23.13,113.26,'China','CN','CHN','Guangdong','admin',26940000,1156237133),('Xi\'an','Xi\'an',34.2611,108.9422,'China','CN','CHN','Shaanxi','admin',12328000,1156244079),('Baoding','Baoding',38.874,115.464,'China','CN','CHN','Hebei','minor',10546831,1156256829),('Hangzhou','Hangzhou',30.267,120.153,'China','CN','CHN','Zhejiang','admin',9523000,1156275243),('Chengdu','Chengdu',30.66,104.0633,'China','CN','CHN','Sichuan','admin',14645000,1156421555),('Dongguan','Dongguan',23.021,113.752,'China','CN','CHN','Guangdong','minor',10646000,1156478242),('Foshan','Foshan',23.0214,113.1216,'China','CN','CHN','Guangdong','minor',9042500,1156738403),('Chongqing','Chongqing',29.5637,106.5504,'China','CN','CHN','Chongqing','admin',12135000,1156936556),('Kinshasa','Kinshasa',-4.3219,15.3119,'Congo (Kinshasa)','CD','COD','Kinshasa','primary',12836000,1180000363),('Paris','Paris',48.8567,2.3522,'France','FR','FRA','Ile-de-France','primary',11060000,1250015082),('Kolkata','Kolkata',22.5675,88.37,'India','IN','IND','West Bengal','admin',21747000,1356060520),('Mumbai','Mumbai',19.0761,72.8775,'India','IN','IND','Maharashtra','admin',24973000,1356226629),('Chennai','Chennai',13.0825,80.275,'India','IN','IND','Tamil Nadu','admin',12395000,1356374944),('Bangalore','Bangalore',12.9789,77.5917,'India','IN','IND','Karnataka','admin',15386000,1356410365),('Hyderabad','Hyderabad',17.3617,78.4747,'India','IN','IND','Telangana','admin',10494000,1356871768),('Delhi','Delhi',28.61,77.23,'India','IN','IND','Delhi','admin',32226000,1356872604),('Jakarta','Jakarta',-6.175,106.8275,'Indonesia','ID','IDN','Jakarta','primary',33756000,1360771077),('Tehran','Tehran',35.6889,51.3897,'Iran','IR','IRN','Tehran','primary',14148000,1364305026),('Nagoya','Nagoya',35.1833,136.9,'Japan','JP','JPN','Aichi','admin',9197000,1392407472),('Osaka','Osaka',34.6939,135.5022,'Japan','JP','JPN','Osaka','admin',15126000,1392419823),('Tokyo','Tokyo',35.687,139.7495,'Japan','JP','JPN','Tokyo','primary',37785000,1392685764),('Seoul','Seoul',37.5667,126.9833,'Korea, South','KR','KOR','Seoul','primary',23016000,1410836482),('Kuala Lumpur','Kuala Lumpur',3.1686,101.698,'Malaysia','MY','MYS','Kuala Lumpur','primary',8911000,1458988644),('Mexico City','Mexico City',19.4333,-99.1333,'Mexico','MX','MEX','Ciudad de Mexico','primary',21804000,1484247881),('Lagos','Lagos',6.455,3.3841,'Nigeria','NG','NGA','Lagos','minor',16637000,1566593751),('Karachi','Karachi',24.86,67.01,'Pakistan','PK','PAK','Sindh','admin',20249000,1586129469),('Lahore','Lahore',31.5497,74.3436,'Pakistan','PK','PAK','Punjab','admin',12306000,1586801463),('Lima','Lima',-12.06,-77.0375,'Peru','PE','PER','Lima','primary',10320000,1604728603),('Manila','Manila',14.5958,120.9772,'Philippines','PH','PHL','Manila','primary',24922000,1608618140),('Moscow','Moscow',55.7506,37.6175,'Russia','RU','RUS','Moskva','primary',17332000,1643318494),('Ho Chi Minh City','Ho Chi Minh City',10.7756,106.7019,'Vietnam','VN','VNM','Ho Chi Minh','admin',15136000,1704774326),('Bangkok','Bangkok',13.7525,100.4942,'Thailand','TH','THA','Krung Thep Maha Nakhon','primary',18007000,1764068610),('Istanbul','Istanbul',41.0136,28.955,'Turkey','TR','TUR','Istanbul','admin',14441000,1792756324),('Cairo','Cairo',30.0444,31.2358,'Egypt','EG','EGY','Al Qahirah','primary',20296000,1818253931),('London','London',51.5072,-0.1275,'United Kingdom','GB','GBR','London, City of','primary',11262000,1826645935),('Los Angeles','Los Angeles',34.1141,-118.4068,'United States','US','USA','California','',11885717,1840020491),('New York','New York',40.6943,-73.9249,'United States','US','USA','New York','',18832416,1840034016);
/*!40000 ALTER TABLE `cities` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-21 17:28:08
