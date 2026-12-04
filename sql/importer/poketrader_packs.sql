CREATE DATABASE  IF NOT EXISTS `poketrader` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `poketrader`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: poketrader
-- ------------------------------------------------------
-- Server version	26.7.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '72d3b320-a296-11f1-8118-14ac60eadace:1-246,
886cc565-a65f-11f1-921a-00155d460e24:1-3732';

--
-- Table structure for table `packs`
--

DROP TABLE IF EXISTS `packs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `packs` (
  `packID` varchar(255) NOT NULL,
  `packName` varchar(255) NOT NULL DEFAULT 'UNDEFINED',
  `available` tinyint(1) NOT NULL DEFAULT '0',
  `setCode` int NOT NULL,
  `ruleSetID` int NOT NULL,
  PRIMARY KEY (`packID`),
  KEY `FK_Pack_From_Set` (`setCode`),
  CONSTRAINT `FK_Pack_From_Set` FOREIGN KEY (`setCode`) REFERENCES `sets` (`setCode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `packs`
--

LOCK TABLES `packs` WRITE;
/*!40000 ALTER TABLE `packs` DISABLE KEYS */;
INSERT INTO `packs` VALUES ('30C','30th Celebration',1,1,3),('30CC','30th Classic Collection',1,1,4),('A1-CHARIZARD','Genetic Apex — Charizard',1,12,26),('A1-MEWTWO','Genetic Apex — Mewtwo',1,12,26),('A1-PIKACHU','Genetic Apex — Pikachu',1,12,26),('A1A-MEW','Mythical Island — Mew',1,13,26),('A2-DIALGA','Space-Time Smackdown — Dialga',1,14,26),('A2-PALKIA','Space-Time Smackdown — Palkia',1,14,26),('A2A-ARCEUS','Triumphant Light — Arceus',1,15,26),('A2B-SHINING','Shining Revelry — Shining',1,16,27),('A3-LUNALA','Celestial Guardians — Lunala',1,17,27),('A3-SOLGALEO','Celestial Guardians — Solgaleo',1,17,27),('A3A-EXTRADIMENSIONAL','Extradimensional Crisis — Extradimensional',1,18,27),('A3B-EEVEE','Eevee Grove — Eevee',1,19,27),('A4-HO-OH','Wisdom of Sea and Sky — Ho-Oh',1,20,27),('A4-LUGIA','Wisdom of Sea and Sky — Lugia',1,20,27),('A4A-SECLUDED','Secluded Springs — Secluded',1,21,27),('AOR','Ancient Origins',1,6,16),('ARC','Arceus',1,2,2),('ASC','Ascended Heroes',1,1,1),('ASR','Astral Radiance',1,4,5),('ASR-TG','Astral Radiance Trainer Gallery',1,4,29),('B1-MEGA-ALTARIA','Mega Rising — Mega Altaria',1,22,28),('B1-MEGA-BLAZIKEN','Mega Rising — Mega Blaziken',1,22,28),('B1-MEGA-GYARADOS','Mega Rising — Mega Gyarados',1,22,28),('B1A-CRIMSON-BLAZE','Crimson Blaze — Crimson Blaze',1,23,28),('B2','Base Set 2',1,11,24),('B2-GARDEVOIR','Fantastical Parade — Gardevoir',1,24,28),('B2A-PALDEAN','Paldean Wonders — Paldean',1,25,28),('B2B-MEGA-SHINE','Mega Shine — Mega Shine',1,26,28),('B3-PULSING-AURA','Pulsing Aura — Pulsing Aura',1,27,28),('B3A-PARADOX-DRIVE','Paradox Drive — Paradox Drive',1,28,28),('B3B-EVERYDAY-WONDERS','Everyday Wonders — Everyday Wonders',1,29,28),('B4-RULER-OF-THE-SKIES','Ruler of the Skies — Ruler of the Skies',1,30,28),('B4A-TEAM-ROCKET','Team Rocket’s Ambition — Team Rocket',1,31,28),('BCR','Boundaries Crossed',1,7,19),('BKP','BREAKpoint',1,6,16),('BKT','BREAKthrough',1,6,16),('BLK','Black Bolt',1,3,14),('BLW','Black & White',1,7,19),('BRS','Brilliant Stars',1,4,5),('BRS-TG','Brilliant Stars Trainer Gallery',1,4,29),('BS','Base',1,11,24),('BST','Battle Styles',1,4,5),('BUS','Burning Shadows',1,5,15),('CEC','Cosmic Eclipse',1,5,15),('CEL','Celebrations',1,4,31),('CEL-CC','Celebrations: Classic Collection',1,4,7),('CES','Celestial Storm',1,5,15),('CG','Crystal Guardians',1,10,23),('CIN','Crimson Invasion',1,5,15),('CL','Call of Legends',1,8,21),('CPA','Champion\'s Path',1,4,5),('CRE','Chilling Reign',1,4,5),('CRI','Chaos Rising',1,1,1),('CRZ','Crown Zenith',1,4,9),('CRZ-GG','Crown Zenith Galarian Gallery',1,4,32),('DAA','Darkness Ablaze',1,4,5),('DCR','Double Crisis',1,6,17),('DET','Detective Pikachu',1,5,33),('DEX','Dark Explorers',1,7,19),('DF','Dragon Frontiers',1,10,23),('DP','Diamond & Pearl',1,9,22),('DR','Dragon',1,10,23),('DRI','Destined Rivals',1,3,10),('DRM','Dragon Majesty',1,5,15),('DRV','Dragon Vault',1,7,19),('DRX','Dragons Exalted',1,7,19),('DS','Delta Species',1,10,23),('DX','Deoxys',1,10,23),('EM','Emerald',1,10,23),('EPO','Emerging Powers',1,7,19),('EVO','Evolutions',1,6,16),('EVS','Evolving Skies',1,4,5),('FCO','Fates Collide',1,6,16),('FFI','Furious Fists',1,6,16),('FLF','Flashfire',1,6,16),('FLI','Forbidden Light',1,5,15),('FO','Fossil',1,11,24),('FST','Fusion Strike',1,4,5),('GE','Great Encounters',1,9,22),('GEN','Generations',1,6,18),('GRI','Guardians Rising',1,5,15),('HIF','Hidden Fates',1,5,15),('HIF-SV','Hidden Fates Shiny Vault',1,5,34),('HL','Hidden Legends',1,10,23),('HP','Holon Phantoms',1,10,23),('HS','HeartGold & SoulSilver',1,8,20),('JTG','Journey Together',1,3,10),('JU','Jungle',1,11,24),('LA','Legends Awakened',1,9,22),('LM','Legend Maker',1,10,23),('LOR','Lost Origin',1,4,5),('LOR-TG','Lost Origin Trainer Gallery',1,4,29),('LOT','Lost Thunder',1,5,15),('LTR','Legendary Treasures',1,7,19),('MA','Team Magma vs Team Aqua',1,10,23),('MD','Majestic Dawn',1,9,22),('MEG','Mega Evolution',1,1,1),('MEW','151',1,3,10),('MT','Mysterious Treasures',1,9,22),('NVI','Noble Victories',1,7,19),('NXD','Next Destinies',1,7,19),('OBF','Obsidian Flames',1,3,10),('PAF','Paldean Fates',1,3,11),('PAL','Paldea Evolved',1,3,10),('PAR','Paradox Rift',1,3,10),('PBL','Pitch Black',1,1,1),('PFL','Phantasmal Flames',1,1,1),('PGO','Pokémon GO',1,4,8),('PHF','Phantom Forces',1,6,16),('PK','Power Keepers',1,10,23),('PLB','Plasma Blast',1,7,19),('PLF','Plasma Freeze',1,7,19),('PLS','Plasma Storm',1,7,19),('PLT','Platinum',1,2,2),('POR','Perfect Order',1,1,1),('PRC','Primal Clash',1,6,16),('PRE','Prismatic Evolutions',1,3,13),('RCL','Rebel Clash',1,4,5),('RG','FireRed & LeafGreen',1,10,23),('ROS','Roaring Skies',1,6,16),('RRL','Rising Rivals',1,2,2),('RS','Ruby & Sapphire',1,10,23),('SCR','Stellar Crown',1,3,10),('SF','Stormfront',1,9,22),('SFA','Shrouded Fable',1,3,12),('SHF','Shining Fates',1,4,6),('SHF-SV','Shining Fates Shiny Vault',1,4,30),('SIT','Silver Tempest',1,4,5),('SIT-TG','Silver Tempest Trainer Gallery',1,4,29),('SLG','Shining Legends',1,5,15),('SS','Sandstorm',1,10,23),('SSH','Sword & Shield',1,4,5),('SSP','Surging Sparks',1,3,10),('STS','Steam Siege',1,6,16),('SUM','Sun & Moon',1,5,15),('SUV','Supreme Victors',1,2,2),('SVI','Scarlet & Violet',1,3,10),('SW','Secret Wonders',1,9,22),('TEF','Temporal Forces',1,3,10),('TEU','Team Up',1,5,15),('TM','HS—Triumphant',1,8,20),('TR','Team Rocket',1,11,25),('TRR','Team Rocket Returns',1,10,23),('TWM','Twilight Masquerade',1,3,10),('UD','HS—Undaunted',1,8,20),('UF','Unseen Forces',1,10,23),('UL','HS—Unleashed',1,8,20),('UNB','Unbroken Bonds',1,5,15),('UNM','Unified Minds',1,5,15),('UPR','Ultra Prism',1,5,15),('VIV','Vivid Voltage',1,4,5),('WHT','White Flare',1,3,14),('XY','XY',1,6,16);
/*!40000 ALTER TABLE `packs` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 16:28:28
