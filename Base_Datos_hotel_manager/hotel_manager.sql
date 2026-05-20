-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: localhost    Database: hotel_manager
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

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
-- Table structure for table `factura`
--

DROP TABLE IF EXISTS `factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factura` (
  `numero` varchar(20) NOT NULL,
  `reserva_id` varchar(10) NOT NULL,
  `pago_total` decimal(10,2) NOT NULL,
  `fecha_emision` date NOT NULL,
  `metodo_pago` enum('efectivo','tarjeta','transferencia') DEFAULT NULL,
  PRIMARY KEY (`numero`),
  UNIQUE KEY `identificador_reserva_UNIQUE` (`reserva_id`),
  CONSTRAINT `factura_ibfk_1` FOREIGN KEY (`reserva_id`) REFERENCES `reserva` (`reserva_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factura`
--

LOCK TABLES `factura` WRITE;
/*!40000 ALTER TABLE `factura` DISABLE KEYS */;
INSERT INTO `factura` VALUES ('FAC-2026-0001','RES-001',302.00,'2026-05-01','tarjeta'),('FAC-2026-0002','RES-002',150.00,'2026-05-12','tarjeta');
/*!40000 ALTER TABLE `factura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `habitacion`
--

DROP TABLE IF EXISTS `habitacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `habitacion` (
  `numero_habitacion` varchar(10) NOT NULL,
  `tipo_id` int NOT NULL,
  `piso` int NOT NULL,
  `disponibilidad` enum('disponible','ocupada','mantenimiento','limpieza') DEFAULT 'disponible',
  PRIMARY KEY (`numero_habitacion`),
  KEY `habitacion_ibfk_1` (`tipo_id`),
  CONSTRAINT `habitacion_ibfk_1` FOREIGN KEY (`tipo_id`) REFERENCES `tipo_habitacion` (`tipo_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `habitacion`
--

LOCK TABLES `habitacion` WRITE;
/*!40000 ALTER TABLE `habitacion` DISABLE KEYS */;
INSERT INTO `habitacion` VALUES ('101',1,1,'disponible'),('102',1,1,'limpieza'),('103',1,1,'disponible'),('104',1,1,'disponible'),('201',2,2,'ocupada'),('203',2,2,'ocupada'),('204',2,2,'limpieza'),('301',3,3,'disponible'),('303',3,3,'disponible'),('304',3,3,'ocupada'),('401',4,4,'mantenimiento'),('402',4,4,'disponible');
/*!40000 ALTER TABLE `habitacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserva`
--

DROP TABLE IF EXISTS `reserva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva` (
  `reserva_id` varchar(10) NOT NULL,
  `cedula` varchar(15) NOT NULL,
  `fecha_reserva` date NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `estado` enum('confirmada','cancelada','finalizada','pendiente') DEFAULT 'pendiente',
  PRIMARY KEY (`reserva_id`),
  KEY `reserva_ibfk_1` (`cedula`),
  CONSTRAINT `reserva_ibfk_1` FOREIGN KEY (`cedula`) REFERENCES `usuario` (`cedula`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva`
--

LOCK TABLES `reserva` WRITE;
/*!40000 ALTER TABLE `reserva` DISABLE KEYS */;
INSERT INTO `reserva` VALUES ('RES-001','1105678901','2026-05-01','2026-05-15','2026-05-18','confirmada'),('RES-002','1105678901','2026-05-01','2026-05-10','2026-05-12','finalizada'),('RES-003','1722345678','2026-05-05','2026-05-12','2026-05-15','confirmada'),('RES-004','1108433221','2026-05-10','2026-05-20','2026-05-25','pendiente');
/*!40000 ALTER TABLE `reserva` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserva_habitacion`
--

DROP TABLE IF EXISTS `reserva_habitacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva_habitacion` (
  `reserva_id` varchar(10) NOT NULL,
  `numero_habitacion` varchar(10) NOT NULL,
  PRIMARY KEY (`reserva_id`,`numero_habitacion`),
  KEY `numero_habitacion` (`numero_habitacion`),
  CONSTRAINT `reserva_habitacion_ibfk_1` FOREIGN KEY (`reserva_id`) REFERENCES `reserva` (`reserva_id`),
  CONSTRAINT `reserva_habitacion_ibfk_2` FOREIGN KEY (`numero_habitacion`) REFERENCES `habitacion` (`numero_habitacion`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva_habitacion`
--

LOCK TABLES `reserva_habitacion` WRITE;
/*!40000 ALTER TABLE `reserva_habitacion` DISABLE KEYS */;
INSERT INTO `reserva_habitacion` VALUES ('RES-001','101'),('RES-003','201'),('RES-002','301'),('RES-004','401');
/*!40000 ALTER TABLE `reserva_habitacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `rol_id` int NOT NULL AUTO_INCREMENT,
  `nombre_rol` varchar(20) NOT NULL,
  PRIMARY KEY (`rol_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES (1,'ADMINISTRADOR'),(2,'RECEPCIONISTA'),(3,'CLIENTE');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol_usuario`
--

DROP TABLE IF EXISTS `rol_usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_usuario` (
  `rol_id` int NOT NULL,
  `cedula` varchar(15) NOT NULL,
  PRIMARY KEY (`rol_id`,`cedula`),
  KEY `rol_usuario_ibfk_2` (`cedula`),
  CONSTRAINT `rol_usuario_ibfk_1` FOREIGN KEY (`rol_id`) REFERENCES `rol` (`rol_id`),
  CONSTRAINT `rol_usuario_ibfk_2` FOREIGN KEY (`cedula`) REFERENCES `usuario` (`cedula`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_usuario`
--

LOCK TABLES `rol_usuario` WRITE;
/*!40000 ALTER TABLE `rol_usuario` DISABLE KEYS */;
INSERT INTO `rol_usuario` VALUES (2,'0912345678'),(1,'0912345778'),(3,'1105678901'),(3,'1105978901'),(3,'1108433221'),(1,'1712345678'),(3,'1722345678'),(2,'1809978776');
/*!40000 ALTER TABLE `rol_usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicio`
--

DROP TABLE IF EXISTS `servicio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicio` (
  `servicio_id` int NOT NULL AUTO_INCREMENT,
  `nombre_servicio` varchar(50) NOT NULL,
  `descripcion_servicio` text NOT NULL,
  PRIMARY KEY (`servicio_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicio`
--

LOCK TABLES `servicio` WRITE;
/*!40000 ALTER TABLE `servicio` DISABLE KEYS */;
INSERT INTO `servicio` VALUES (1,'WiFi Premium','Internet de alta velocidad incluido'),(2,'Desayuno Buffet','Desayuno completo de 7am a 10am'),(3,'Lavandería','Lavado y secado de hasta 5 prendas'),(4,'Jacuzzi','Acceso a tina de hidromasaje');
/*!40000 ALTER TABLE `servicio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_habitacion`
--

DROP TABLE IF EXISTS `tipo_habitacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_habitacion` (
  `tipo_id` int NOT NULL AUTO_INCREMENT,
  `nombre_tipo` varchar(20) NOT NULL,
  `precio` decimal(10,2) DEFAULT '0.00',
  `descripcion_tipo` text NOT NULL,
  `capacidad` int DEFAULT NULL,
  PRIMARY KEY (`tipo_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_habitacion`
--

LOCK TABLES `tipo_habitacion` WRITE;
/*!40000 ALTER TABLE `tipo_habitacion` DISABLE KEYS */;
INSERT INTO `tipo_habitacion` VALUES (1,'Simple',35.00,'Habitación con cama individual y escritorio',1),(2,'Doble',55.00,'Habitación con dos camas y vista a la ciudad',2),(3,'Suite',95.00,'Cama King Size, Jacuzzi y balcón privado',2),(4,'Matrimonial',75.00,'Cama King Size, aire acondicionado y vista a la ciudad.',2);
/*!40000 ALTER TABLE `tipo_habitacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_servicio`
--

DROP TABLE IF EXISTS `tipo_servicio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_servicio` (
  `servicio_id` int NOT NULL,
  `tipo_id` int NOT NULL,
  PRIMARY KEY (`tipo_id`,`servicio_id`),
  KEY `tipo_servicio_ibfk_2` (`servicio_id`),
  CONSTRAINT `tipo_servicio_ibfk_1` FOREIGN KEY (`tipo_id`) REFERENCES `tipo_habitacion` (`tipo_id`),
  CONSTRAINT `tipo_servicio_ibfk_2` FOREIGN KEY (`servicio_id`) REFERENCES `servicio` (`servicio_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_servicio`
--

LOCK TABLES `tipo_servicio` WRITE;
/*!40000 ALTER TABLE `tipo_servicio` DISABLE KEYS */;
INSERT INTO `tipo_servicio` VALUES (1,2),(1,3),(1,4),(2,3),(2,4),(3,3),(4,3),(4,4);
/*!40000 ALTER TABLE `tipo_servicio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `cedula` varchar(15) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `contrasena` varchar(100) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `correo` varchar(100) NOT NULL,
  PRIMARY KEY (`cedula`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES ('0912345678','Juan','Castro','recep_hash_789','0988776655','j.castro@hotel.com'),('0912345778','Carlos Alberto','Vaca','pbkdf2:sha256:250000$val3','0988776655','carlos.vaca@outlook.com'),('1105678901','Franz','Ludeña','hash_password_123','0987654321','franz.ludena@uide.edu.ec'),('1105978901','Franz','Ludeña','pbkdf2:sha256:250000$val1','0987654321','franz.@gmail.com'),('1108433221','Elena Marisol','Guaman','pbkdf2:sha256:250000$val4','0977665544','elena.g@yahoo.com'),('1712345678','Maria','Perez','admin_hash_456','0999888777','m.perez@hotel.com'),('1722345678','Ana Sofia','Mendoza','pbkdf2:sha256:250000$val2','0999888777','ana.mendoza@gmail.com'),('1809978776','Roberto Luis','Duran','pbkdf2:sha256:250000$val5','0966554433','r.duran@empresa.com');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-19 19:57:58
