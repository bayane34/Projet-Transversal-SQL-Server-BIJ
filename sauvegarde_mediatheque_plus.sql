-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: mediatheque_plus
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
-- Table structure for table `adherent`
--

DROP TABLE IF EXISTS `adherent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `adherent` (
  `id_adherent` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `actif` tinyint(1) NOT NULL DEFAULT '1',
  `id_categorie_ad` int NOT NULL,
  PRIMARY KEY (`id_adherent`),
  UNIQUE KEY `email` (`email`),
  KEY `id_categorie_ad` (`id_categorie_ad`),
  CONSTRAINT `adherent_ibfk_1` FOREIGN KEY (`id_categorie_ad`) REFERENCES `categorie_adherent` (`id_categorie_ad`),
  CONSTRAINT `adherent_chk_1` CHECK ((`actif` in (0,1)))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `adherent`
--

LOCK TABLES `adherent` WRITE;
/*!40000 ALTER TABLE `adherent` DISABLE KEYS */;
INSERT INTO `adherent` VALUES (1,'Bernard','Lucas','lucas@example.com',1,1),(2,'Martin','Emma','emma@example.com',1,1),(3,'Diallo','Amine','amine@example.com',1,1),(4,'Robert','Sarah','sarah@example.com',1,2),(5,'Petit','Thomas','thomas@example.com',1,2),(6,'Richard','Lea','lea@example.com',0,2),(7,'Moreau','Hugo','hugo@example.com',1,3),(8,'Simon','Ines','ines@example.com',1,3);
/*!40000 ALTER TABLE `adherent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `agence`
--

DROP TABLE IF EXISTS `agence`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agence` (
  `id_agence` int NOT NULL AUTO_INCREMENT,
  `nom_agence` varchar(100) NOT NULL,
  `adresse` varchar(200) NOT NULL,
  PRIMARY KEY (`id_agence`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agence`
--

LOCK TABLES `agence` WRITE;
/*!40000 ALTER TABLE `agence` DISABLE KEYS */;
INSERT INTO `agence` VALUES (1,'Mediatheque Centrale','Montpellier Centre'),(2,'Mediatheque Port Marianne','Montpellier Port Marianne'),(3,'Mediatheque Jean Jaures','Castelnau-le-Lez');
/*!40000 ALTER TABLE `agence` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appartenir`
--

DROP TABLE IF EXISTS `appartenir`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appartenir` (
  `id_oeuvre` int NOT NULL,
  `id_categorie_oeuvre` int NOT NULL,
  PRIMARY KEY (`id_oeuvre`,`id_categorie_oeuvre`),
  KEY `id_categorie_oeuvre` (`id_categorie_oeuvre`),
  CONSTRAINT `appartenir_ibfk_1` FOREIGN KEY (`id_oeuvre`) REFERENCES `oeuvre` (`id_oeuvre`),
  CONSTRAINT `appartenir_ibfk_2` FOREIGN KEY (`id_categorie_oeuvre`) REFERENCES `categorie_oeuvre` (`id_categorie_oeuvre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appartenir`
--

LOCK TABLES `appartenir` WRITE;
/*!40000 ALTER TABLE `appartenir` DISABLE KEYS */;
INSERT INTO `appartenir` VALUES (2,1),(3,1),(5,1),(6,1),(1,2),(4,2),(4,3),(7,3),(3,4),(8,5),(1,6),(2,6),(6,6),(8,6);
/*!40000 ALTER TABLE `appartenir` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auteur`
--

DROP TABLE IF EXISTS `auteur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auteur` (
  `id_auteur` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id_auteur`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auteur`
--

LOCK TABLES `auteur` WRITE;
/*!40000 ALTER TABLE `auteur` DISABLE KEYS */;
INSERT INTO `auteur` VALUES (1,'Saint-Exupery','Antoine'),(2,'Hugo','Victor'),(3,'Orwell','George'),(4,'Rowling','J.K.'),(5,'Camus','Albert'),(6,'Zola','Emile'),(7,'Maupassant','Guy'),(8,'Baudelaire','Charles');
/*!40000 ALTER TABLE `auteur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorie_adherent`
--

DROP TABLE IF EXISTS `categorie_adherent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorie_adherent` (
  `id_categorie_ad` int NOT NULL AUTO_INCREMENT,
  `nom_categorie_ad` varchar(50) NOT NULL,
  `quota_emprunt` int NOT NULL,
  `duree_pret` int NOT NULL,
  `max_renouvellement` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_categorie_ad`),
  UNIQUE KEY `nom_categorie_ad` (`nom_categorie_ad`),
  CONSTRAINT `categorie_adherent_chk_1` CHECK ((`quota_emprunt` > 0)),
  CONSTRAINT `categorie_adherent_chk_2` CHECK ((`duree_pret` > 0)),
  CONSTRAINT `categorie_adherent_chk_3` CHECK ((`max_renouvellement` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorie_adherent`
--

LOCK TABLES `categorie_adherent` WRITE;
/*!40000 ALTER TABLE `categorie_adherent` DISABLE KEYS */;
INSERT INTO `categorie_adherent` VALUES (1,'Etudiant',5,21,2),(2,'Adulte',4,14,1),(3,'Jeunesse',3,14,1);
/*!40000 ALTER TABLE `categorie_adherent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorie_oeuvre`
--

DROP TABLE IF EXISTS `categorie_oeuvre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorie_oeuvre` (
  `id_categorie_oeuvre` int NOT NULL AUTO_INCREMENT,
  `nom_categorie` varchar(50) NOT NULL,
  PRIMARY KEY (`id_categorie_oeuvre`),
  UNIQUE KEY `nom_categorie` (`nom_categorie`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorie_oeuvre`
--

LOCK TABLES `categorie_oeuvre` WRITE;
/*!40000 ALTER TABLE `categorie_oeuvre` DISABLE KEYS */;
INSERT INTO `categorie_oeuvre` VALUES (6,'Classique'),(3,'Fantastique'),(2,'Jeunesse'),(5,'Poesie'),(1,'Roman'),(4,'Science-fiction');
/*!40000 ALTER TABLE `categorie_oeuvre` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ecrire`
--

DROP TABLE IF EXISTS `ecrire`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ecrire` (
  `id_oeuvre` int NOT NULL,
  `id_auteur` int NOT NULL,
  PRIMARY KEY (`id_oeuvre`,`id_auteur`),
  KEY `id_auteur` (`id_auteur`),
  CONSTRAINT `ecrire_ibfk_1` FOREIGN KEY (`id_oeuvre`) REFERENCES `oeuvre` (`id_oeuvre`),
  CONSTRAINT `ecrire_ibfk_2` FOREIGN KEY (`id_auteur`) REFERENCES `auteur` (`id_auteur`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ecrire`
--

LOCK TABLES `ecrire` WRITE;
/*!40000 ALTER TABLE `ecrire` DISABLE KEYS */;
INSERT INTO `ecrire` VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8);
/*!40000 ALTER TABLE `ecrire` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `edition`
--

DROP TABLE IF EXISTS `edition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `edition` (
  `id_edition` int NOT NULL AUTO_INCREMENT,
  `isbn` varchar(50) DEFAULT NULL,
  `annee_edition` int NOT NULL,
  `id_oeuvre` int NOT NULL,
  PRIMARY KEY (`id_edition`),
  KEY `id_oeuvre` (`id_oeuvre`),
  CONSTRAINT `edition_ibfk_1` FOREIGN KEY (`id_oeuvre`) REFERENCES `oeuvre` (`id_oeuvre`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `edition`
--

LOCK TABLES `edition` WRITE;
/*!40000 ALTER TABLE `edition` DISABLE KEYS */;
INSERT INTO `edition` VALUES (1,'9782070612758',2007,1),(2,'9782070409228',2000,2),(3,'9782070368228',1972,3),(4,'9782070643028',2011,4),(5,'9782070360024',1972,5),(6,'9782070360017',1971,6),(7,'9782070413119',2003,7),(8,'9782253006329',2010,1);
/*!40000 ALTER TABLE `edition` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employe`
--

DROP TABLE IF EXISTS `employe`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employe` (
  `id_employe` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `fonction` varchar(50) NOT NULL,
  `id_agence` int DEFAULT NULL,
  PRIMARY KEY (`id_employe`),
  KEY `id_agence` (`id_agence`),
  CONSTRAINT `employe_ibfk_1` FOREIGN KEY (`id_agence`) REFERENCES `agence` (`id_agence`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employe`
--

LOCK TABLES `employe` WRITE;
/*!40000 ALTER TABLE `employe` DISABLE KEYS */;
INSERT INTO `employe` VALUES (1,'Laurent','Julie','Responsable',1),(2,'Michel','Adam','Agent de pret',1),(3,'Garcia','Nadia','Agent de pret',2),(4,'David','Paul','Responsable',2),(5,'Roux','Sofia','Agent de pret',3),(6,'Fournier','Louis','Responsable',3);
/*!40000 ALTER TABLE `employe` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `emprunt`
--

DROP TABLE IF EXISTS `emprunt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emprunt` (
  `id_emprunt` int NOT NULL AUTO_INCREMENT,
  `date_emprunt` date NOT NULL,
  `date_echeance` date NOT NULL,
  `date_retour` date DEFAULT NULL,
  `id_employe` int NOT NULL,
  `id_adherent` int NOT NULL,
  `id_exemplaire` int NOT NULL,
  PRIMARY KEY (`id_emprunt`),
  KEY `id_employe` (`id_employe`),
  KEY `id_exemplaire` (`id_exemplaire`),
  KEY `idx_emprunt_date` (`date_emprunt`),
  KEY `idx_emprunt_retard` (`date_retour`,`date_echeance`),
  KEY `idx_emprunt_adherent` (`id_adherent`,`date_retour`),
  CONSTRAINT `emprunt_ibfk_1` FOREIGN KEY (`id_employe`) REFERENCES `employe` (`id_employe`),
  CONSTRAINT `emprunt_ibfk_2` FOREIGN KEY (`id_adherent`) REFERENCES `adherent` (`id_adherent`),
  CONSTRAINT `emprunt_ibfk_3` FOREIGN KEY (`id_exemplaire`) REFERENCES `exemplaire` (`id_exemplaire`),
  CONSTRAINT `emprunt_chk_1` CHECK ((`date_echeance` >= `date_emprunt`)),
  CONSTRAINT `emprunt_chk_2` CHECK (((`date_retour` is null) or (`date_retour` >= `date_emprunt`)))
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emprunt`
--

LOCK TABLES `emprunt` WRITE;
/*!40000 ALTER TABLE `emprunt` DISABLE KEYS */;
INSERT INTO `emprunt` VALUES (1,'2026-09-01','2026-09-22','2026-09-25',2,1,1),(2,'2026-09-05','2026-09-26','2026-09-20',3,2,3),(3,'2026-09-10','2026-09-24','2026-09-24',3,4,4),(4,'2026-10-01','2026-10-22','2026-10-26',2,1,2),(5,'2026-10-05','2026-10-19','2026-10-18',5,5,6),(6,'2026-10-10','2026-10-24','2026-10-28',5,7,10),(7,'2026-11-01','2026-11-22','2026-11-20',3,1,4),(8,'2026-11-02','2026-11-23','2026-11-18',2,3,12),(9,'2026-11-05','2026-11-19','2026-11-22',5,7,6),(10,'2026-11-06','2026-11-27',NULL,2,1,1),(11,'2026-11-26','2026-12-10',NULL,3,4,3),(12,'2026-11-13','2026-11-27','2026-12-01',5,5,7),(14,'2026-12-01','2026-12-22',NULL,2,2,2),(16,'2026-12-01','2026-12-22',NULL,2,2,2),(17,'2026-12-01','2026-12-22',NULL,2,2,2);
/*!40000 ALTER TABLE `emprunt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exemplaire`
--

DROP TABLE IF EXISTS `exemplaire`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exemplaire` (
  `id_exemplaire` int NOT NULL AUTO_INCREMENT,
  `code_barres` varchar(50) NOT NULL,
  `statut` varchar(50) NOT NULL DEFAULT 'disponible',
  `id_agence` int NOT NULL,
  `id_edition` int NOT NULL,
  PRIMARY KEY (`id_exemplaire`),
  UNIQUE KEY `code_barres` (`code_barres`),
  KEY `id_agence` (`id_agence`),
  KEY `id_edition` (`id_edition`),
  KEY `idx_exemplaire_statut` (`statut`),
  CONSTRAINT `exemplaire_ibfk_1` FOREIGN KEY (`id_agence`) REFERENCES `agence` (`id_agence`),
  CONSTRAINT `exemplaire_ibfk_2` FOREIGN KEY (`id_edition`) REFERENCES `edition` (`id_edition`),
  CONSTRAINT `exemplaire_chk_1` CHECK ((`statut` in (_utf8mb4'disponible',_utf8mb4'emprunte',_utf8mb4'maintenance',_utf8mb4'transfert')))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exemplaire`
--

LOCK TABLES `exemplaire` WRITE;
/*!40000 ALTER TABLE `exemplaire` DISABLE KEYS */;
INSERT INTO `exemplaire` VALUES (1,'EX001','emprunte',1,1),(2,'EX002','emprunte',1,1),(3,'EX003','emprunte',2,2),(4,'EX004','disponible',2,3),(5,'EX005','maintenance',1,4),(6,'EX006','disponible',3,5),(7,'EX007','disponible',3,6),(8,'EX008','disponible',2,7),(9,'EX009','transfert',1,3),(10,'EX010','disponible',3,4),(11,'EX011','disponible',2,8),(12,'EX012','disponible',1,2);
/*!40000 ALTER TABLE `exemplaire` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oeuvre`
--

DROP TABLE IF EXISTS `oeuvre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `oeuvre` (
  `id_oeuvre` int NOT NULL AUTO_INCREMENT,
  `titre` varchar(200) NOT NULL,
  `annee` int DEFAULT NULL,
  PRIMARY KEY (`id_oeuvre`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `oeuvre`
--

LOCK TABLES `oeuvre` WRITE;
/*!40000 ALTER TABLE `oeuvre` DISABLE KEYS */;
INSERT INTO `oeuvre` VALUES (1,'Le Petit Prince',1943),(2,'Les Miserables',1862),(3,'1984',1949),(4,'Harry Potter a l ecole des sorciers',1997),(5,'L Etranger',1942),(6,'Germinal',1885),(7,'Le Horla',1887),(8,'Les Fleurs du mal',1857);
/*!40000 ALTER TABLE `oeuvre` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `penalite`
--

DROP TABLE IF EXISTS `penalite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `penalite` (
  `id_penalite` int NOT NULL AUTO_INCREMENT,
  `montant` decimal(10,2) NOT NULL,
  `date_penalite` date NOT NULL,
  `statut` varchar(50) NOT NULL DEFAULT 'en_attente',
  `id_emprunt` int NOT NULL,
  PRIMARY KEY (`id_penalite`),
  UNIQUE KEY `id_emprunt` (`id_emprunt`),
  CONSTRAINT `penalite_ibfk_1` FOREIGN KEY (`id_emprunt`) REFERENCES `emprunt` (`id_emprunt`),
  CONSTRAINT `penalite_chk_1` CHECK ((`montant` >= 0)),
  CONSTRAINT `penalite_chk_2` CHECK ((`statut` in (_utf8mb4'en_attente',_utf8mb4'payee',_utf8mb4'annulee')))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penalite`
--

LOCK TABLES `penalite` WRITE;
/*!40000 ALTER TABLE `penalite` DISABLE KEYS */;
INSERT INTO `penalite` VALUES (1,1.50,'2026-09-25','payee',1),(2,2.00,'2026-10-26','en_attente',4),(3,2.00,'2026-10-28','payee',6),(4,1.50,'2026-11-22','en_attente',9),(5,2.00,'2026-12-01','en_attente',12);
/*!40000 ALTER TABLE `penalite` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservation`
--

DROP TABLE IF EXISTS `reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reservation` (
  `id_reservation` int NOT NULL AUTO_INCREMENT,
  `date_reservation` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `statut` varchar(50) NOT NULL DEFAULT 'en_attente',
  `id_adherent` int NOT NULL,
  `id_oeuvre` int NOT NULL,
  PRIMARY KEY (`id_reservation`),
  KEY `id_adherent` (`id_adherent`),
  KEY `idx_reservation_file` (`id_oeuvre`,`statut`,`date_reservation`),
  CONSTRAINT `reservation_ibfk_1` FOREIGN KEY (`id_adherent`) REFERENCES `adherent` (`id_adherent`),
  CONSTRAINT `reservation_ibfk_2` FOREIGN KEY (`id_oeuvre`) REFERENCES `oeuvre` (`id_oeuvre`),
  CONSTRAINT `reservation_chk_1` CHECK ((`statut` in (_utf8mb4'en_attente',_utf8mb4'satisfaite',_utf8mb4'annulee',_utf8mb4'expiree')))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservation`
--

LOCK TABLES `reservation` WRITE;
/*!40000 ALTER TABLE `reservation` DISABLE KEYS */;
INSERT INTO `reservation` VALUES (1,'2026-11-25 09:00:00','en_attente',2,1),(2,'2026-11-25 10:00:00','en_attente',3,1),(3,'2026-11-25 10:00:00','en_attente',4,1),(4,'2026-11-26 14:00:00','en_attente',5,2),(5,'2026-11-24 08:00:00','annulee',7,1),(6,'2026-11-10 11:00:00','expiree',8,2),(7,'2026-11-20 15:00:00','satisfaite',1,3);
/*!40000 ALTER TABLE `reservation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transfert`
--

DROP TABLE IF EXISTS `transfert`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transfert` (
  `id_transfert` int NOT NULL AUTO_INCREMENT,
  `date_depart` date DEFAULT NULL,
  `date_arrivee` date DEFAULT NULL,
  `statut` varchar(50) NOT NULL,
  `id_agence_source` int NOT NULL,
  `id_agence_destination` int NOT NULL,
  `id_exemplaire` int NOT NULL,
  PRIMARY KEY (`id_transfert`),
  KEY `id_agence_source` (`id_agence_source`),
  KEY `id_agence_destination` (`id_agence_destination`),
  KEY `id_exemplaire` (`id_exemplaire`),
  CONSTRAINT `transfert_ibfk_1` FOREIGN KEY (`id_agence_source`) REFERENCES `agence` (`id_agence`),
  CONSTRAINT `transfert_ibfk_2` FOREIGN KEY (`id_agence_destination`) REFERENCES `agence` (`id_agence`),
  CONSTRAINT `transfert_ibfk_3` FOREIGN KEY (`id_exemplaire`) REFERENCES `exemplaire` (`id_exemplaire`),
  CONSTRAINT `transfert_chk_1` CHECK ((`id_agence_source` <> `id_agence_destination`)),
  CONSTRAINT `transfert_chk_2` CHECK (((`date_arrivee` is null) or ((`date_depart` is not null) and (`date_arrivee` >= `date_depart`)))),
  CONSTRAINT `transfert_chk_3` CHECK ((`statut` in (_utf8mb4'en_attente',_utf8mb4'en_cours',_utf8mb4'termine',_utf8mb4'annule')))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transfert`
--

LOCK TABLES `transfert` WRITE;
/*!40000 ALTER TABLE `transfert` DISABLE KEYS */;
INSERT INTO `transfert` VALUES (1,'2026-11-28',NULL,'en_cours',1,2,9),(2,'2026-11-01','2026-11-03','termine',1,2,11);
/*!40000 ALTER TABLE `transfert` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_stats_analyste`
--

DROP TABLE IF EXISTS `v_stats_analyste`;
/*!50001 DROP VIEW IF EXISTS `v_stats_analyste`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_stats_analyste` AS SELECT 
 1 AS `id_agence`,
 1 AS `nom_agence`,
 1 AS `nb_exemplaires`,
 1 AS `nb_emprunts`,
 1 AS `total_penalites`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'mediatheque_plus'
--

--
-- Final view structure for view `v_stats_analyste`
--

/*!50001 DROP VIEW IF EXISTS `v_stats_analyste`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_stats_analyste` AS select `ag`.`id_agence` AS `id_agence`,`ag`.`nom_agence` AS `nom_agence`,count(distinct `ex`.`id_exemplaire`) AS `nb_exemplaires`,count(distinct `emp`.`id_emprunt`) AS `nb_emprunts`,coalesce(sum(`p`.`montant`),0.00) AS `total_penalites` from (((`agence` `ag` left join `exemplaire` `ex` on((`ag`.`id_agence` = `ex`.`id_agence`))) left join `emprunt` `emp` on((`ex`.`id_exemplaire` = `emp`.`id_exemplaire`))) left join `penalite` `p` on((`emp`.`id_emprunt` = `p`.`id_emprunt`))) group by `ag`.`id_agence`,`ag`.`nom_agence` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01 16:50:10
