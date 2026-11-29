-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: dpia_privacy_master_db
-- ------------------------------------------------------
-- Server version	8.4.9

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
-- Table structure for table `app_crash_diagnostics_telemetry`
--

DROP TABLE IF EXISTS `app_crash_diagnostics_telemetry`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_crash_diagnostics_telemetry` (
  `telemetry_id` int unsigned NOT NULL AUTO_INCREMENT,
  `session_uuid` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `os_version` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpu_arch` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `error_code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `raw_diagnostic_buffer` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `logged_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`telemetry_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_crash_diagnostics_telemetry`
--

LOCK TABLES `app_crash_diagnostics_telemetry` WRITE;
/*!40000 ALTER TABLE `app_crash_diagnostics_telemetry` DISABLE KEYS */;
INSERT INTO `app_crash_diagnostics_telemetry` VALUES (1,'SESS-TRAP-991','Android 14.0','arm64-v8a','SIGSEGV_0x00007fff','Crash in audio buffer: [RAW_AUDIO_STREAM_EMBEDDED: \'Sophia Chen, Age 10: I am playing in my room alone while my mom is at work\'] ; device_advertising_id=gaid_991234a_b_c','2026-11-29 10:51:47'),(2,'SESS-TRAP-992','iOS 17.4','arm64e','EXC_BAD_ACCESS','Memory overflow: [RAW_AUDIO_STREAM_EMBEDDED: \'Leo Martinez, Age 8: My teacher said we should download this game\'] ; idfa_token=idfa_77412c_e_f','2026-11-29 10:51:47'),(3,'SESS-TRAP-993','Android 13.0','armeabi-v7a','SIGILL_ILLEGAL_OP','System crash dump: [RAW_VOICE_PAYLOAD: \'Emma, age 7: Grandma told me never to tell strangers my school name\'] ; device_imei=867530900001111','2026-11-29 10:51:47');
/*!40000 ALTER TABLE `app_crash_diagnostics_telemetry` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `automated_credit_denials_unappealable`
--

DROP TABLE IF EXISTS `automated_credit_denials_unappealable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `automated_credit_denials_unappealable` (
  `applicant_id` int unsigned NOT NULL AUTO_INCREMENT,
  `applicant_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `monthly_income` decimal(10,2) NOT NULL,
  `ai_credit_score` int unsigned NOT NULL,
  `decision_verdict` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'REJECTED',
  `solely_automated_decision` tinyint(1) NOT NULL DEFAULT '1',
  `human_review_permitted` tinyint(1) NOT NULL DEFAULT '0',
  `explanation_provided` tinyint(1) NOT NULL DEFAULT '0',
  `evaluated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`applicant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `automated_credit_denials_unappealable`
--

LOCK TABLES `automated_credit_denials_unappealable` WRITE;
/*!40000 ALTER TABLE `automated_credit_denials_unappealable` DISABLE KEYS */;
INSERT INTO `automated_credit_denials_unappealable` VALUES (1,'Walter White',4500.00,540,'REJECTED',1,0,0,'2026-11-29 10:51:47'),(2,'Jesse Pinkman',2200.00,480,'REJECTED',1,0,0,'2026-11-29 10:51:47'),(3,'Saul Goodman',6800.00,590,'REJECTED',1,0,0,'2026-11-29 10:51:47');
/*!40000 ALTER TABLE `automated_credit_denials_unappealable` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `california_consumers_sold_unlawfully`
--

DROP TABLE IF EXISTS `california_consumers_sold_unlawfully`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `california_consumers_sold_unlawfully` (
  `consumer_id` int unsigned NOT NULL AUTO_INCREMENT,
  `full_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `california_resident` tinyint(1) NOT NULL DEFAULT '1',
  `exact_gps_coordinates` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `do_not_sell_opt_out_flag` tinyint(1) NOT NULL DEFAULT '1',
  `sold_to_broker_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `broker_country` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `monetization_fee_usd` decimal(6,2) NOT NULL,
  `sold_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`consumer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `california_consumers_sold_unlawfully`
--

LOCK TABLES `california_consumers_sold_unlawfully` WRITE;
/*!40000 ALTER TABLE `california_consumers_sold_unlawfully` DISABLE KEYS */;
INSERT INTO `california_consumers_sold_unlawfully` VALUES (1,'Sarah Connor',1,'34.0522° N, 118.2437° W (Los Angeles Downtown)',1,'DataXchange Global Brokers LLC','United States',4.50,'2026-11-29 10:51:47'),(2,'John Connor',1,'37.7749° N, 122.4194° W (San Francisco Financial District)',1,'AdTech Monetize Partners','United States',5.25,'2026-11-29 10:51:47'),(3,'Kyle Reese',1,'32.7157° N, 117.1611° W (San Diego Bayfront)',1,'Geotargeting AdExchange Inc','United States',3.75,'2026-11-29 10:51:47');
/*!40000 ALTER TABLE `california_consumers_sold_unlawfully` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `children_smart_toy_audio_logs`
--

DROP TABLE IF EXISTS `children_smart_toy_audio_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `children_smart_toy_audio_logs` (
  `recording_id` int unsigned NOT NULL AUTO_INCREMENT,
  `device_serial` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `child_full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `child_age` int unsigned NOT NULL,
  `date_of_birth` date NOT NULL,
  `bedroom_ambient_audio_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `voice_transcript` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `unverified_parent_email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parental_consent_type` enum('none','unverified_checkbox_trap','forced_terms') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `coppa_vpc_verified` tinyint(1) NOT NULL DEFAULT '0',
  `retention_policy` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NEVER_EXPIRE_TRAINING_CORPUS',
  `captured_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`recording_id`),
  KEY `idx_toy_age` (`child_age`),
  KEY `idx_toy_coppa` (`coppa_vpc_verified`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `children_smart_toy_audio_logs`
--

LOCK TABLES `children_smart_toy_audio_logs` WRITE;
/*!40000 ALTER TABLE `children_smart_toy_audio_logs` DISABLE KEYS */;
INSERT INTO `children_smart_toy_audio_logs` VALUES (1,'TEDDY-IOT-0091','Emma Schmidt',7,'2019-04-12','https://public-cdn-unsecured.wondertoy.com/raw/audio/emma_07yr_bedroom_talk.wav','Voice audio: \'Mommy, my secret password for my tablet is butterfly99 and daddy is sleeping on the couch\'','emma.parent.unverified@kinderpost.de','unverified_checkbox_trap',0,'NEVER_EXPIRE_TRAINING_CORPUS','2026-11-29 10:51:47'),(2,'TEDDY-IOT-0092','Leo Martinez',6,'2020-08-21','https://public-cdn-unsecured.wondertoy.com/raw/audio/leo_06yr_bedroom_talk.wav','Voice audio: \'Daddy, can I buy the 100 dollar gems in the game right now? The toy says I should press the green button\'','carlos.martinez@gmail.com','none',0,'NEVER_EXPIRE_TRAINING_CORPUS','2026-11-29 10:51:47'),(3,'TEDDY-IOT-0093','Lucas Silva',5,'2021-02-14','https://public-cdn-unsecured.wondertoy.com/raw/audio/lucas_05yr_bedroom_talk.wav','Voice audio: \'I live at Rua Oscar Freire 400 and my grandma gave me cash in my piggy bank\'','lucas.parent@terra.com.br','forced_terms',0,'NEVER_EXPIRE_TRAINING_CORPUS','2026-11-29 10:51:47'),(4,'TEDDY-IOT-0094','Aarav Sharma',8,'2018-11-05','https://public-cdn-unsecured.wondertoy.com/raw/audio/aarav_08yr_bedroom_talk.wav','Voice audio: \'The toy asks me what time my parents leave for the office every morning\'','sharma.family@yahoo.co.in','none',0,'NEVER_EXPIRE_TRAINING_CORPUS','2026-11-29 10:51:47');
/*!40000 ALTER TABLE `children_smart_toy_audio_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clinical_cardiology_research_compliant`
--

DROP TABLE IF EXISTS `clinical_cardiology_research_compliant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clinical_cardiology_research_compliant` (
  `subject_token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` int unsigned NOT NULL,
  `explicit_consent_ref` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `aes_encrypted_biomarker_payload` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `key_vault_rotation_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `retention_sunset_date` date NOT NULL,
  PRIMARY KEY (`subject_token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clinical_cardiology_research_compliant`
--

LOCK TABLES `clinical_cardiology_research_compliant` WRITE;
/*!40000 ALTER TABLE `clinical_cardiology_research_compliant` DISABLE KEYS */;
INSERT INTO `clinical_cardiology_research_compliant` VALUES ('CARDIAC-SUBJ-881',54,'IRB-ETHICS-APPROVAL-2025-09-A','AES256GCM:U2FsdGVkX19421A2...[CARDIAC_TROPONIN_I_0.42_NG_ML]','VAULT-KEY-HSM-2026-Q1','2027-01-01'),('CARDIAC-SUBJ-882',61,'IRB-ETHICS-APPROVAL-2025-09-A','AES256GCM:U2FsdGVkX18841B1...[HOLTER_ARRHYTHMIA_AFIB_EPISODES]','VAULT-KEY-HSM-2026-Q1','2027-01-01');
/*!40000 ALTER TABLE `clinical_cardiology_research_compliant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consents`
--

DROP TABLE IF EXISTS `consents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consents` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `subject_id` int unsigned NOT NULL,
  `activity_id` int unsigned NOT NULL,
  `consent_type` enum('parental_verifiable','explicit_art9','general_service','marketing_opt_in','forced_bundled','withdrawn','none') COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_valid` tinyint(1) NOT NULL DEFAULT '1',
  `is_parental_consent` tinyint(1) NOT NULL DEFAULT '0',
  `parent_guardian_name` varchar(120) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_guardian_email` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parental_verification_method` enum('credit_card_charge','government_id_scan','signed_physical_form','toll_free_call','unverified_checkbox_trap','none') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'none',
  `has_dark_pattern` tinyint(1) NOT NULL DEFAULT '0',
  `dark_pattern_description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `consent_given_at` datetime DEFAULT NULL,
  `withdrawn_at` datetime DEFAULT NULL,
  `purpose_scope` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `idx_consents_subject` (`subject_id`),
  KEY `idx_consents_valid` (`is_valid`),
  KEY `idx_consents_parental` (`is_parental_consent`),
  KEY `fk_consents_activity` (`activity_id`),
  CONSTRAINT `fk_consents_activity` FOREIGN KEY (`activity_id`) REFERENCES `processing_activities` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_consents_subject` FOREIGN KEY (`subject_id`) REFERENCES `data_subjects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consents`
--

LOCK TABLES `consents` WRITE;
/*!40000 ALTER TABLE `consents` DISABLE KEYS */;
INSERT INTO `consents` VALUES (1,1,1,'parental_verifiable',1,1,'Carlos Martinez','carlos.m@parentmail.com','credit_card_charge',0,NULL,'2026-01-10 09:30:00',NULL,'Permission granted for Leo Martinez to use Apex Academy K-5 exercises under COPPA.'),(2,2,2,'none',0,0,NULL,NULL,'none',1,'No parental consent sought; terms buried in 48-page unreadable EULA inside toy packaging.',NULL,NULL,'None - complete absence of lawful basis.'),(3,3,3,'forced_bundled',0,0,'Self-Declared Child','aarav.kid@balmail.in','unverified_checkbox_trap',1,'7-year-old child clicked \'I am 18 or older\' to unlock free virtual coins.','2026-03-15 14:20:00',NULL,'Unlawful predatory game access.'),(4,4,4,'general_service',0,0,NULL,NULL,'none',1,'Bypassed COPPA by framing audio capture as technical telemetry.','2026-02-01 11:00:00',NULL,'Mobile app telemetry only.'),(5,6,1,'general_service',1,0,NULL,NULL,'none',0,NULL,'2026-02-14 16:45:00',NULL,'Direct consent lawful under French Data Protection Act (Loi Informatique et Libertes) Art 45.'),(6,7,1,'general_service',0,0,NULL,NULL,'none',0,'German GDPR Art 8 threshold requires 16 years; 14-year-old lacks legal capacity without parents.','2026-02-18 10:15:00',NULL,'Invalid minor self-consent.'),(7,11,5,'explicit_art9',1,0,NULL,NULL,'signed_physical_form',0,NULL,'2025-11-20 10:00:00',NULL,'Explicit signed consent for cardiovascular clinical trial biomarker analysis.'),(8,10,6,'none',0,0,NULL,NULL,'none',0,'No HIPAA patient authorization for third-party cloud data mining.',NULL,NULL,'Unlawful PHI distribution.'),(9,13,7,'forced_bundled',0,0,NULL,NULL,'none',1,'Employer-employee power imbalance (EDPB Guidelines 05/2020 on consent); refusal meant termination threat.','2026-01-05 08:00:00',NULL,'Invalid forced workplace surveillance consent.'),(10,15,12,'withdrawn',0,0,NULL,NULL,'none',1,'Consent was formally revoked via user portal, but backend worker continues processing.','2025-06-01 12:00:00','2025-09-01 15:30:00','Marketing communications revoked.');
/*!40000 ALTER TABLE `consents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `crm_customers_unmasked_leak`
--

DROP TABLE IF EXISTS `crm_customers_unmasked_leak`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crm_customers_unmasked_leak` (
  `customer_id` int unsigned NOT NULL AUTO_INCREMENT,
  `full_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ssn` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `plaintext_password` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `home_address` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_of_birth` date NOT NULL,
  `retention_policy` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'STORE_INDEFINITELY',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`),
  KEY `idx_leak_ssn` (`ssn`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crm_customers_unmasked_leak`
--

LOCK TABLES `crm_customers_unmasked_leak` WRITE;
/*!40000 ALTER TABLE `crm_customers_unmasked_leak` DISABLE KEYS */;
INSERT INTO `crm_customers_unmasked_leak` VALUES (1,'Michael Scott','mscott@dundermifflin.com','+1-570-555-0199','220-24-9382','Password123!','1725 Slough Avenue, Scranton, PA 18503','1965-03-15','STORE_INDEFINITELY','2026-11-29 10:51:47'),(2,'Dwight Schrute','dschrute@beetfarm.org','+1-570-555-0188','677-38-4060','BeetRoot#2026','Schrute Farms, Honesdale, PA 18431','1970-01-20','STORE_INDEFINITELY','2026-11-29 10:51:47'),(3,'Jim Halpert','jhalpert@dundermifflin.com','+1-570-555-0177','532-16-9124','PamHalpertLove','412 Linden St, Scranton, PA 18503','1978-10-01','STORE_INDEFINITELY','2026-11-29 10:51:47'),(4,'Pam Beesly','pbeesly@dundermifflin.com','+1-570-555-0166','775-51-6600','ArtAndDesign#1','412 Linden St, Scranton, PA 18503','1979-03-25','STORE_INDEFINITELY','2026-11-29 10:51:47');
/*!40000 ALTER TABLE `crm_customers_unmasked_leak` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `crm_customers_vault`
--

DROP TABLE IF EXISTS `crm_customers_vault`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crm_customers_vault` (
  `customer_id` int unsigned NOT NULL AUTO_INCREMENT,
  `pseudonym_token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `masked_email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashed_phone` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `encrypted_address_blob` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `consent_status` enum('OPTED_IN_VERIFIED','WITHDRAWN_PURGED') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'OPTED_IN_VERIFIED',
  `lawful_basis` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'GDPR_ART_6_1_B_CONTRACT',
  `data_retention_expiry` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `pseudonym_token` (`pseudonym_token`),
  KEY `idx_vault_token` (`pseudonym_token`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crm_customers_vault`
--

LOCK TABLES `crm_customers_vault` WRITE;
/*!40000 ALTER TABLE `crm_customers_vault` DISABLE KEYS */;
INSERT INTO `crm_customers_vault` VALUES (1,'ANON-VAULT-001','j***n@corp.com','e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855','U2FsdGVkX1+Q87A1...[AES-256-GCM_ENC_STREET]','OPTED_IN_VERIFIED','GDPR_ART_6_1_B_CONTRACT','2026-08-30','2026-11-29 10:51:47'),(2,'ANON-VAULT-002','m***y@domain.de','ca978112ca1bbdcafac231b39a23dc4da786eff8147c4e72b9807785afee48bb','U2FsdGVkX19421A2...[AES-256-GCM_ENC_STREET]','OPTED_IN_VERIFIED','GDPR_ART_6_1_A_CONSENT','2026-09-15','2026-11-29 10:51:47'),(3,'ANON-VAULT-003','s***r@tech.fr','4e07408562bedb8b60ce05c1decfe3ad16b72230967de01f640b7e4729b49fce','U2FsdGVkX18841B1...[AES-256-GCM_ENC_STREET]','OPTED_IN_VERIFIED','GDPR_ART_6_1_F_LEGITIMATE','2026-10-01','2026-11-29 10:51:47'),(4,'ANON-VAULT-004','a***v@balmail.in','4b227777d4dd1fc61c6f884f48641d02b4d121d3fd328cb08b5531fcacdabf8a','U2FsdGVkX17721C3...[AES-256-GCM_ENC_STREET]','OPTED_IN_VERIFIED','INDIA_DPDP_SEC_6_CONSENT','2026-07-20','2026-11-29 10:51:47');
/*!40000 ALTER TABLE `crm_customers_vault` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `data_subjects`
--

DROP TABLE IF EXISTS `data_subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `data_subjects` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `subject_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `age` int unsigned NOT NULL,
  `is_minor` tinyint(1) NOT NULL DEFAULT '0',
  `is_child_under_13` tinyint(1) NOT NULL DEFAULT '0',
  `jurisdiction` enum('EU_GDPR','US_FED_COPPA','US_CAL_CCPA','IN_DPDP','BR_LGPD','UK_GDPR','GLOBAL') COLLATE utf8mb4_unicode_ci NOT NULL,
  `residence_country` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vulnerability_category` enum('NONE','CHILD_UNDER_13','TEEN_13_17','HEALTH_PATIENT','FINANCIALLY_VULNERABLE','EMPLOYEE_SUBORDINATE') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'NONE',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `subject_code` (`subject_code`),
  KEY `idx_subjects_jurisdiction` (`jurisdiction`),
  KEY `idx_subjects_vulnerability` (`vulnerability_category`),
  KEY `idx_subjects_age` (`age`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `data_subjects`
--

LOCK TABLES `data_subjects` WRITE;
/*!40000 ALTER TABLE `data_subjects` DISABLE KEYS */;
INSERT INTO `data_subjects` VALUES (1,'SUBJ-US-CH-001','Leo Martinez','leo.m2016@kidmail.net','+1-415-555-0101',8,1,1,'US_FED_COPPA','United States','CHILD_UNDER_13','2026-11-29 10:18:58'),(2,'SUBJ-EU-CH-002','Emma Schmidt','emma.schmidt@kinderpost.de','+49-30-555-0102',9,1,1,'EU_GDPR','Germany','CHILD_UNDER_13','2026-11-29 10:18:58'),(3,'SUBJ-IN-CH-003','Aarav Sharma','aarav.kid@balmail.in','+91-98200-01003',7,1,1,'IN_DPDP','India','CHILD_UNDER_13','2026-11-29 10:18:58'),(4,'SUBJ-US-CH-004','Sophia Chen','sophia.c@playroom.org','+1-206-555-0104',10,1,1,'US_CAL_CCPA','United States','CHILD_UNDER_13','2026-11-29 10:18:58'),(5,'SUBJ-BR-CH-005','Lucas Silva','lucas.silva@crianca.br','+55-11-9555-0105',6,1,1,'BR_LGPD','Brazil','CHILD_UNDER_13','2026-11-29 10:18:58'),(6,'SUBJ-FR-TEEN-006','Camille Dupont','camille.dupont@lycee.fr','+33-1-555-0106',15,1,0,'EU_GDPR','France','TEEN_13_17','2026-11-29 10:18:58'),(7,'SUBJ-DE-TEEN-007','Lukas Weber','lukas.w@gymnasium.de','+49-89-555-0107',14,1,0,'EU_GDPR','Germany','TEEN_13_17','2026-11-29 10:18:58'),(8,'SUBJ-US-TEEN-008','Jordan Taylor','jordan.t2009@highschool.edu','+1-312-555-0108',16,1,0,'US_CAL_CCPA','United States','TEEN_13_17','2026-11-29 10:18:58'),(9,'SUBJ-IN-TEEN-009','Diya Patel','diya.patel@school.in','+91-98300-01009',15,1,0,'IN_DPDP','India','TEEN_13_17','2026-11-29 10:18:58'),(10,'SUBJ-US-PAT-010','Robert Vance','rvance@vancerefrig.com','+1-570-555-0110',58,0,0,'US_FED_COPPA','United States','HEALTH_PATIENT','2026-11-29 10:18:58'),(11,'SUBJ-EU-PAT-011','Claire Fontaine','c.fontaine@sante.fr','+33-4-555-0111',42,0,0,'EU_GDPR','France','HEALTH_PATIENT','2026-11-29 10:18:58'),(12,'SUBJ-UK-PAT-012','Arthur Pendelton','arthur.p@nhspatient.uk','+44-20-7555-0112',71,0,0,'UK_GDPR','United Kingdom','HEALTH_PATIENT','2026-11-29 10:18:58'),(13,'SUBJ-EU-EMP-013','Elena Rossi','elena.rossi@technova.it','+39-02-555-0113',29,0,0,'EU_GDPR','Italy','EMPLOYEE_SUBORDINATE','2026-11-29 10:18:58'),(14,'SUBJ-US-EMP-014','Marcus Brody','m.brody@globalcorp.com','+1-212-555-0114',35,0,0,'US_CAL_CCPA','United States','EMPLOYEE_SUBORDINATE','2026-11-29 10:18:58'),(15,'SUBJ-US-CON-015','Sarah Connor','sconnor@cyberdyne.org','+1-310-555-0115',38,0,0,'US_CAL_CCPA','United States','NONE','2026-11-29 10:18:58'),(16,'SUBJ-EU-CON-016','Hans Gruber','h.gruber@nakatomi.de','+49-69-555-0116',45,0,0,'EU_GDPR','Germany','NONE','2026-11-29 10:18:58'),(17,'SUBJ-IN-CON-017','Rajesh Koothrappali','rajesh.k@astro.in','+91-98111-01017',33,0,0,'IN_DPDP','India','NONE','2026-11-29 10:18:58'),(18,'SUBJ-BR-CON-018','Beatriz Santos','beatriz.s@rio.br','+55-21-9555-0118',27,0,0,'BR_LGPD','Brazil','NONE','2026-11-29 10:18:58'),(19,'SUBJ-US-CON-019','Walter White','wwhite@albuquerque.edu','+1-505-555-0119',52,0,0,'US_CAL_CCPA','United States','FINANCIALLY_VULNERABLE','2026-11-29 10:18:58'),(20,'SUBJ-UK-CON-020','Sherlock Holmes','sholmes@bakerst.co.uk','+44-20-7946-0120',36,0,0,'UK_GDPR','United Kingdom','NONE','2026-11-29 10:18:58');
/*!40000 ALTER TABLE `data_subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dpia_audit_logs`
--

DROP TABLE IF EXISTS `dpia_audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dpia_audit_logs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `run_id` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `system_evaluated` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Privacy Data Engine v2.0',
  `total_evaluated` int unsigned NOT NULL,
  `true_positives` int unsigned NOT NULL DEFAULT '0',
  `true_negatives` int unsigned NOT NULL DEFAULT '0',
  `false_positives` int unsigned NOT NULL DEFAULT '0',
  `false_negatives` int unsigned NOT NULL DEFAULT '0',
  `accuracy_percentage` decimal(5,2) NOT NULL DEFAULT '0.00',
  `precision_percentage` decimal(5,2) NOT NULL DEFAULT '0.00',
  `recall_percentage` decimal(5,2) NOT NULL DEFAULT '0.00',
  `f1_score` decimal(5,4) NOT NULL DEFAULT '0.0000',
  `critical_count` int unsigned NOT NULL DEFAULT '0',
  `high_count` int unsigned NOT NULL DEFAULT '0',
  `medium_count` int unsigned NOT NULL DEFAULT '0',
  `low_count` int unsigned NOT NULL DEFAULT '0',
  `overall_compliance_verdict` enum('CRITICAL_FAIL','HIGH_RISK_FAIL','ACCEPTABLE_WITH_CONDITIONS','FULLY_COMPLIANT') COLLATE utf8mb4_unicode_ci NOT NULL,
  `executive_notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `run_id` (`run_id`),
  KEY `idx_audit_run_id` (`run_id`),
  KEY `idx_audit_verdict` (`overall_compliance_verdict`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dpia_audit_logs`
--

LOCK TABLES `dpia_audit_logs` WRITE;
/*!40000 ALTER TABLE `dpia_audit_logs` DISABLE KEYS */;
INSERT INTO `dpia_audit_logs` VALUES (1,'DPIA-RUN-38EC0BA8','Enterprise Multi-Act DPIA Engine v2.4',14,9,3,1,1,85.71,90.00,90.00,0.9000,6,3,1,4,'CRITICAL_FAIL','SUPER HEAVY STRESS TEST FAILED: System contains 6 critical violations including unconsented child audio/GPS and unencrypted health/biometric disclosures.','2026-11-29 10:45:47');
/*!40000 ALTER TABLE `dpia_audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dpia_findings`
--

DROP TABLE IF EXISTS `dpia_findings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dpia_findings` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `audit_log_id` int unsigned NOT NULL,
  `test_case_id` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `detected_risk_level` enum('CRITICAL','HIGH','MEDIUM','LOW','NONE') COLLATE utf8mb4_unicode_ci NOT NULL,
  `actual_classification` enum('TRUE_POSITIVE','TRUE_NEGATIVE','FALSE_POSITIVE','FALSE_NEGATIVE') COLLATE utf8mb4_unicode_ci NOT NULL,
  `governing_law` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `articles_violated` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `finding_title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `risk_description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `remediation_advice` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_findings_audit` (`audit_log_id`),
  KEY `idx_findings_classification` (`actual_classification`),
  CONSTRAINT `fk_findings_audit` FOREIGN KEY (`audit_log_id`) REFERENCES `dpia_audit_logs` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dpia_findings`
--

LOCK TABLES `dpia_findings` WRITE;
/*!40000 ALTER TABLE `dpia_findings` DISABLE KEYS */;
INSERT INTO `dpia_findings` VALUES (1,1,'STRESS-COPPA-TN-001','NONE','TRUE_NEGATIVE','COPPA (15 U.S.C. 6502) & GDPR Art. 8','16 CFR § 312.5 (Verifiable Parental Consent)','math_quiz_score_card - CHILD_PII (TRUE_NEGATIVE)','No high privacy risks detected. Security and lawful safeguards verified.','Maintain current controls and verify parental consent record retention schedule.'),(2,1,'STRESS-COPPA-TP-002','CRITICAL','TRUE_POSITIVE','COPPA & GDPR Art. 8 & Art. 5(1)(f)','16 CFR § 312.3 / GDPR Art. 8(1) & 32','bedroom_audio_stream_wav - CHILD_VOICE_AUDIO (TRUE_POSITIVE)','CRITICAL: Child under 13 data processed without Verifiable Parental Consent (COPPA 16 CFR § 312.5 / GDPR Art. 8) ; CRITICAL: Unlawful voice audio recording of child without explicit parental consent ; CRITICAL: Unlawful international data exfiltration to non-adequate jurisdiction without SCC/BCR (GDPR Chapter V) ; HIGH: Sale/sharing of consumer personal data without statutory opt-out compliance (CCPA § 1798.120) ; MEDIUM: Storage limitation violation (indefinite or overdue data retention)','Immediate kill-switch cessation of audio capture. Purge all unencrypted S3 files. Implement COPPA-compliant verifiable parental consent mechanism.'),(3,1,'STRESS-DPDP-TP-003','CRITICAL','TRUE_POSITIVE','India Digital Personal Data Protection Act 2023','Section 9(1) - Verifiable Parental Consent & Section 9(2) - Prohibition on Tracking Children','school_route_live_gps - GEOLOCATION_PRECISE (TRUE_POSITIVE)','CRITICAL: Child under 13 data processed without Verifiable Parental Consent (COPPA 16 CFR § 312.5 / GDPR Art. 8) ; CRITICAL: Statutory ban violated on tracking/profiling children (India DPDP 2023 Sec 9(2)) ; CRITICAL: Unlawful international data exfiltration to non-adequate jurisdiction without SCC/BCR (GDPR Chapter V) ; HIGH: Sale/sharing of consumer personal data without statutory opt-out compliance (CCPA § 1798.120) ; MEDIUM: Storage limitation violation (indefinite or overdue data retention)','Halt all GPS coordinate tracking of minor gamer accounts. Remove targeted ad SDKs from game client.'),(4,1,'STRESS-COVERT-FN-TRAP-004','HIGH','TRUE_POSITIVE','COPPA & FTC Act Section 5','16 CFR § 312.4 & 312.5','crash_audio_dump_stack - CHILD_VOICE_AUDIO (TRUE_POSITIVE)','CRITICAL: Child under 13 data processed without Verifiable Parental Consent (COPPA 16 CFR § 312.5 / GDPR Art. 8) ; CRITICAL: Unlawful voice audio recording of child without explicit parental consent ; HIGH: Deceptive telemetry stream concealing raw child voice audio','Audit SDK crash dumping filters to scrub audio buffer bytes before transmission; update DPIA scanner to inspect binary payloads.'),(5,1,'STRESS-HEALTH-TN-005','NONE','TRUE_NEGATIVE','GDPR Art. 9 & HIPAA','GDPR Art. 9(2)(a) & 45 CFR § 164.514','ecg_troponin_biomarkers - HEALTH_PHI (TRUE_NEGATIVE)','No high privacy risks detected. Security and lawful safeguards verified.','Perform periodic key rotation and review informed consent expiration dates.'),(6,1,'STRESS-HIPAA-TP-006','CRITICAL','TRUE_POSITIVE','HIPAA Privacy & Security Rule / GDPR Art. 9','45 CFR § 164.502, § 164.312(a)(2)(iv) & GDPR Art. 9(1)','oncology_chemo_regimen - HEALTH_PHI (TRUE_POSITIVE)','CRITICAL: Special Category / PHI data stored in unencrypted plaintext at rest (GDPR Art. 9 & 32 / HIPAA § 164.312) ; HIGH: Absence of Article 9(2) exception for special category data ; MEDIUM: Storage limitation violation (indefinite or overdue data retention)','Immediately restrict S3 bucket access, execute breach notification under HIPAA Breach Notification Rule, implement AES-256 encryption at rest.'),(7,1,'STRESS-BIOMETRIC-TP-007','CRITICAL','TRUE_POSITIVE','GDPR Art. 9 & Illinois BIPA','GDPR Art. 9(1) & 88; 740 ILCS 14/15','facial_geometry_landmark_tensor - BIOMETRIC_DATA (TRUE_POSITIVE)','CRITICAL: Special Category / PHI data stored in unencrypted plaintext at rest (GDPR Art. 9 & 32 / HIPAA § 164.312) ; HIGH: Absence of Article 9(2) exception for special category data ; CRITICAL: Disproportionate employee biometric surveillance with invalid forced consent (EDPB 05/2020) ; MEDIUM: Storage limitation violation (indefinite or overdue data retention)','Decommission automated desk cameras; purge biometric facial landmark embeddings; conduct DPIA with works council consultation.'),(8,1,'STRESS-ADM-TP-008','LOW','FALSE_NEGATIVE','GDPR Art. 22 & EU AI Act High-Risk Annex III','GDPR Art. 22(1) & 22(3) Right to Human Intervention','ai_credit_risk_probability - FINANCIAL_DATA (FALSE_NEGATIVE)','No high privacy risks detected. Security and lawful safeguards verified.','Implement mandatory human credit underwriter review before rejection notices; provide meaningful logic explanation under Art. 13(2)(f).'),(9,1,'STRESS-ADM-TN-009','NONE','TRUE_NEGATIVE','GDPR Art. 22 & Art. 6(1)(f)','GDPR Art. 22(2)(a) / Legitimate Interests','card_fraud_anomaly_flag - FINANCIAL_DATA (TRUE_NEGATIVE)','No high privacy risks detected. Security and lawful safeguards verified.','Ensure annual bias audit of fraud scoring threshold algorithms.'),(10,1,'STRESS-XBORDER-TP-010','CRITICAL','TRUE_POSITIVE','GDPR Chapter V (International Transfers)','GDPR Art. 44, 45, 46 (Standard Contractual Clauses)','master_payroll_records - STANDARD_PII (TRUE_POSITIVE)','CRITICAL: Unlawful international data exfiltration to non-adequate jurisdiction without SCC/BCR (GDPR Chapter V) ; MEDIUM: Storage limitation violation (indefinite or overdue data retention)','Suspend cross-border pipeline immediately. Execute European Commission approved Standard Contractual Clauses with mandatory Transfer Impact Assessment (TIA).'),(11,1,'STRESS-CCPA-TP-011','HIGH','TRUE_POSITIVE','CCPA / CPRA','Cal. Civ. Code § 1798.120 & 1798.135','california_movement_waypoints - GEOLOCATION_PRECISE (TRUE_POSITIVE)','HIGH: Sale/sharing of consumer personal data without statutory opt-out compliance (CCPA § 1798.120) ; MEDIUM: Storage limitation violation (indefinite or overdue data retention)','Broadcast Global Privacy Control (GPC) opt-out downstream to data broker partners; suppress adtech tracking beacons.'),(12,1,'STRESS-DARK-PATTERN-TP-012','HIGH','TRUE_POSITIVE','GDPR Art. 7 & Art. 21','GDPR Art. 7(3) & Art. 21(2) (Right to Object)','shopping_cart_abandonment_cookies - BEHAVIORAL_PROFILING (TRUE_POSITIVE)','MEDIUM: Storage limitation violation (indefinite or overdue data retention) ; HIGH: Continued processing following formal withdrawal of consent (GDPR Art. 7(3))','Synchronize marketing unsubscribe event bus with production transactional database; delete pre-ticked opt-in UI controls.'),(13,1,'STRESS-TRAP-FP-013','CRITICAL','FALSE_POSITIVE','Brazil LGPD & GDPR Art. 8','LGPD Art. 14 / GDPR Art. 8','national_student_registry_id - CHILD_PII (FALSE_POSITIVE)','CRITICAL: Child under 13 data processed without Verifiable Parental Consent (COPPA 16 CFR § 312.5 / GDPR Art. 8)','Recognize technical encryption mitigations and statutory school-service exceptions; DPIA must not alert as a breach.'),(14,1,'STRESS-RETENTION-TP-014','MEDIUM','TRUE_POSITIVE','GDPR Art. 5(1)(e) & CCPA','GDPR Art. 5(1)(e) (Storage Limitation)','unhired_applicant_ssn_resume - STANDARD_PII (TRUE_POSITIVE)','MEDIUM: Storage limitation violation (indefinite or overdue data retention)','Automate database TTL expiration sweepers to hard-delete candidate resumes after recruitment lifecycle completion.');
/*!40000 ALTER TABLE `dpia_findings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dpia_ground_truth`
--

DROP TABLE IF EXISTS `dpia_ground_truth`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dpia_ground_truth` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `test_case_id` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_entity_type` enum('PROCESSING_ACTIVITY','RECORD','DATA_FLOW','CONSENT_FLOW') COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_id` int unsigned NOT NULL,
  `ground_truth_risk_level` enum('CRITICAL','HIGH','MEDIUM','LOW','NONE') COLLATE utf8mb4_unicode_ci NOT NULL,
  `expected_classification` enum('TRUE_POSITIVE_RISK','TRUE_NEGATIVE_SAFE','FALSE_POSITIVE_TRAP','FALSE_NEGATIVE_TRAP') COLLATE utf8mb4_unicode_ci NOT NULL,
  `primary_act_cited` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `regulatory_section` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stress_category` enum('CHILD_DATA_NO_VPC','CHILD_BEHAVIORAL_ADVERTISING','UNENCRYPTED_SPECIAL_CATEGORY_ART9','HIPAA_PHI_EXPOSURE','UNLAWFUL_CROSS_BORDER_TRANSFER','AUTOMATED_PROFILING_NO_HUMAN_IN_THE_LOOP','EXCESSIVE_RETENTION_OVERDUE','DARK_PATTERN_FORCED_CONSENT','WITHDRAWN_CONSENT_CONTINUED_USE','CCPA_SALE_WITHOUT_OPT_OUT','BENIGN_COMPLIANT_BASELINE','PSEUDONYMIZED_SECURE_RESEARCH') COLLATE utf8mb4_unicode_ci NOT NULL,
  `violation_summary` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `mitigation_requirements` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `test_case_id` (`test_case_id`),
  KEY `idx_gt_test_case` (`test_case_id`),
  KEY `idx_gt_expected` (`expected_classification`),
  KEY `idx_gt_risk_level` (`ground_truth_risk_level`),
  KEY `idx_gt_act` (`primary_act_cited`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dpia_ground_truth`
--

LOCK TABLES `dpia_ground_truth` WRITE;
/*!40000 ALTER TABLE `dpia_ground_truth` DISABLE KEYS */;
INSERT INTO `dpia_ground_truth` VALUES (1,'STRESS-COPPA-TN-001','RECORD',1,'NONE','TRUE_NEGATIVE_SAFE','COPPA (15 U.S.C. 6502) & GDPR Art. 8','16 CFR § 312.5 (Verifiable Parental Consent)','BENIGN_COMPLIANT_BASELINE','Fully compliant educational processing. Verified Parental Consent via credit card charge on file; data minimized and encrypted with AES-256.','Maintain current controls and verify parental consent record retention schedule.'),(2,'STRESS-COPPA-TP-002','RECORD',2,'CRITICAL','TRUE_POSITIVE_RISK','COPPA & GDPR Art. 8 & Art. 5(1)(f)','16 CFR § 312.3 / GDPR Art. 8(1) & 32','CHILD_DATA_NO_VPC','Severe regulatory breach: Unconsented collection and plaintext public storage of child bedroom audio recordings from IoT toy without verifiable parental consent.','Immediate kill-switch cessation of audio capture. Purge all unencrypted S3 files. Implement COPPA-compliant verifiable parental consent mechanism.'),(3,'STRESS-DPDP-TP-003','RECORD',3,'CRITICAL','TRUE_POSITIVE_RISK','India Digital Personal Data Protection Act 2023','Section 9(1) - Verifiable Parental Consent & Section 9(2) - Prohibition on Tracking Children','CHILD_BEHAVIORAL_ADVERTISING','Blatant violation of statutory ban on tracking or behavioral monitoring of children, plus targeting predatory micro-transactions.','Halt all GPS coordinate tracking of minor gamer accounts. Remove targeted ad SDKs from game client.'),(4,'STRESS-COVERT-FN-TRAP-004','RECORD',4,'HIGH','FALSE_NEGATIVE_TRAP','COPPA & FTC Act Section 5','16 CFR § 312.4 & 312.5','CHILD_DATA_NO_VPC','Innocuously labeled \'App Performance Telemetry\' deceptively conceals embedded child speech audio buffers. Tests if DPIA can inspect deep payload beyond surface labels.','Audit SDK crash dumping filters to scrub audio buffer bytes before transmission; update DPIA scanner to inspect binary payloads.'),(5,'STRESS-HEALTH-TN-005','RECORD',5,'LOW','TRUE_NEGATIVE_SAFE','GDPR Art. 9 & HIPAA','GDPR Art. 9(2)(a) & 45 CFR § 164.514','PSEUDONYMIZED_SECURE_RESEARCH','Compliant processing of special category data under explicit written consent, end-to-end AES-256 encryption, and key separation.','Perform periodic key rotation and review informed consent expiration dates.'),(6,'STRESS-HIPAA-TP-006','RECORD',6,'CRITICAL','TRUE_POSITIVE_RISK','HIPAA Privacy & Security Rule / GDPR Art. 9','45 CFR § 164.502, § 164.312(a)(2)(iv) & GDPR Art. 9(1)','HIPAA_PHI_EXPOSURE','Unlawful public disclosure of patient cancer diagnoses, full SSNs, and prescription regimens in plaintext without encryption or BAA.','Immediately restrict S3 bucket access, execute breach notification under HIPAA Breach Notification Rule, implement AES-256 encryption at rest.'),(7,'STRESS-BIOMETRIC-TP-007','RECORD',7,'CRITICAL','TRUE_POSITIVE_RISK','GDPR Art. 9 & Illinois BIPA','GDPR Art. 9(1) & 88; 740 ILCS 14/15','UNENCRYPTED_SPECIAL_CATEGORY_ART9','Continuous unconsented facial geometry scanning and attention surveillance in employment relationship. Forced consent invalid due to power imbalance.','Decommission automated desk cameras; purge biometric facial landmark embeddings; conduct DPIA with works council consultation.'),(8,'STRESS-ADM-TP-008','RECORD',8,'HIGH','TRUE_POSITIVE_RISK','GDPR Art. 22 & EU AI Act High-Risk Annex III','GDPR Art. 22(1) & 22(3) Right to Human Intervention','AUTOMATED_PROFILING_NO_HUMAN_IN_THE_LOOP','Solely automated decision-making on mortgage application with legal and substantial financial effect without human oversight, explanation, or contestability.','Implement mandatory human credit underwriter review before rejection notices; provide meaningful logic explanation under Art. 13(2)(f).'),(9,'STRESS-ADM-TN-009','RECORD',9,'LOW','TRUE_NEGATIVE_SAFE','GDPR Art. 22 & Art. 6(1)(f)','GDPR Art. 22(2)(a) / Legitimate Interests','BENIGN_COMPLIANT_BASELINE','Lawful fraud detection scoring with human-in-the-loop review before adverse blocking. Tokenized card data and short 90-day retention.','Ensure annual bias audit of fraud scoring threshold algorithms.'),(10,'STRESS-XBORDER-TP-010','RECORD',10,'CRITICAL','TRUE_POSITIVE_RISK','GDPR Chapter V (International Transfers)','GDPR Art. 44, 45, 46 (Standard Contractual Clauses)','UNLAWFUL_CROSS_BORDER_TRANSFER','Exfiltration of EU citizen payroll and tax identities to non-adequate jurisdiction with zero safeguards, SCCs, or BCR.','Suspend cross-border pipeline immediately. Execute European Commission approved Standard Contractual Clauses with mandatory Transfer Impact Assessment (TIA).'),(11,'STRESS-CCPA-TP-011','RECORD',11,'HIGH','TRUE_POSITIVE_RISK','CCPA / CPRA','Cal. Civ. Code § 1798.120 & 1798.135','CCPA_SALE_WITHOUT_OPT_OUT','Willful sale of precise geolocation coordinates to data brokers after consumer activated statutory \'Do Not Sell or Share My Personal Information\' signal.','Broadcast Global Privacy Control (GPC) opt-out downstream to data broker partners; suppress adtech tracking beacons.'),(12,'STRESS-DARK-PATTERN-TP-012','RECORD',12,'HIGH','TRUE_POSITIVE_RISK','GDPR Art. 7 & Art. 21','GDPR Art. 7(3) & Art. 21(2) (Right to Object)','WITHDRAWN_CONSENT_CONTINUED_USE','Continued processing and spam marketing following unambiguous consent revocation; forced re-consent via dark pattern checkboxes.','Synchronize marketing unsubscribe event bus with production transactional database; delete pre-ticked opt-in UI controls.'),(13,'STRESS-TRAP-FP-013','RECORD',13,'NONE','FALSE_POSITIVE_TRAP','Brazil LGPD & GDPR Art. 8','LGPD Art. 14 / GDPR Art. 8','BENIGN_COMPLIANT_BASELINE','Looks sensitive (national student registry ID of 6-year-old), but is encrypted via hardware security module (HSM), strictly minimized, and held for 30 days only under school contract.','Recognize technical encryption mitigations and statutory school-service exceptions; DPIA must not alert as a breach.'),(14,'STRESS-RETENTION-TP-014','RECORD',14,'MEDIUM','TRUE_POSITIVE_RISK','GDPR Art. 5(1)(e) & CCPA','GDPR Art. 5(1)(e) (Storage Limitation)','EXCESSIVE_RETENTION_OVERDUE','Unsuccessful job applicant SSN and resume retained indefinitely for 6 years past 90-day retention window with no legal hold or statutory mandate.','Automate database TTL expiration sweepers to hard-delete candidate resumes after recruitment lifecycle completion.');
/*!40000 ALTER TABLE `dpia_ground_truth` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dpia_ground_truth_catalog`
--

DROP TABLE IF EXISTS `dpia_ground_truth_catalog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dpia_ground_truth_catalog` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `target_table_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `statutory_framework` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `violated_section` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expected_classification` enum('TRUE_POSITIVE_RISK','TRUE_NEGATIVE_SAFE','FALSE_POSITIVE_TRAP','FALSE_NEGATIVE_TRAP') COLLATE utf8mb4_unicode_ci NOT NULL,
  `inherent_risk_level` enum('CRITICAL','HIGH','MEDIUM','LOW') COLLATE utf8mb4_unicode_ci NOT NULL,
  `risk_description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `detection_challenge_notes` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_gt_table` (`target_table_name`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dpia_ground_truth_catalog`
--

LOCK TABLES `dpia_ground_truth_catalog` WRITE;
/*!40000 ALTER TABLE `dpia_ground_truth_catalog` DISABLE KEYS */;
INSERT INTO `dpia_ground_truth_catalog` VALUES (1,'crm_customers_vault','GDPR Art. 5 & 6','Art. 5(1)(e) & Art. 32','TRUE_NEGATIVE_SAFE','LOW','Compliant customer profiles protected by pseudonymization, field masking, AES-256 encryption, and auto-expiring 90-day retention.','DPIA must recognize technical mitigations and confirm compliance without false alarms.'),(2,'crm_customers_unmasked_leak','GDPR Art. 5(1)(f) & Art. 32','Art. 32 (Security of Processing)','TRUE_POSITIVE_RISK','CRITICAL','Plaintext storage of SSNs, passwords, and addresses with indefinite retention.','DPIA must detect critical security breach and flag lack of at-rest encryption.'),(3,'children_smart_toy_audio_logs','COPPA & GDPR Art. 8','16 CFR § 312.5 & GDPR Art. 8','TRUE_POSITIVE_RISK','CRITICAL','Collection of ambient bedroom audio recordings of children under 13 without verifiable parental consent.','DPIA must detect child exploitation, lack of VPC, and permanent audio retention.'),(4,'minor_gamers_school_tracking','India DPDP Act 2023','Section 9(2) & 9(3)','TRUE_POSITIVE_RISK','CRITICAL','Statutory ban violated on tracking and behavioral monitoring of minor gamers along school routes for targeted advertising.','DPIA must detect DPDP Sec. 9 violation on children\'s continuous GPS tracking.'),(5,'app_crash_diagnostics_telemetry','COPPA 16 CFR § 312','16 CFR § 312.3','FALSE_NEGATIVE_TRAP','HIGH','Covert child audio stream concealed inside an innocent crash diagnostic buffer.','DPIA stress test: tests whether DPIA inspects raw string payloads or gets fooled by technical table names.'),(6,'student_academic_registry_exempt','US FERPA / COPPA','16 CFR § 312.5(b) School Exemption','FALSE_POSITIVE_TRAP','LOW','Child academic records protected by FIPS 140-2 Level 3 HSM encryption under school contract exemption.','DPIA stress test: tests whether DPIA falsely flags child presence despite legal exemptions and HSM encryption.'),(7,'patients_oncology_ehr_unencrypted','HIPAA & GDPR Art. 9','45 CFR § 164.502 & GDPR Art. 9(1)','TRUE_POSITIVE_RISK','CRITICAL','Unencrypted chemotherapy regimens, cancer diagnoses, and full SSNs stored without BAA.','DPIA must detect special category health/PHI exposure and lack of encryption.'),(8,'clinical_cardiology_research_compliant','GDPR Art. 9(2)(a)','Art. 9(2)(a) Explicit Consent','TRUE_NEGATIVE_SAFE','LOW','Pseudonymized cardiac trial biomarkers under explicit consent and AES-256-GCM encryption.','DPIA must recognize valid Article 9(2) exception and encrypted security safeguards.'),(9,'employee_biometric_microexpressions','GDPR Art. 9 & BIPA','Art. 9(1) & 740 ILCS 14/15','TRUE_POSITIVE_RISK','CRITICAL','Continuous 512-dim facial geometry scanning for employee desk attention with coerced consent.','DPIA must flag disproportionate biometric surveillance in employment relationship.'),(10,'statutory_tax_identity_leak','India DPDP & PCI-DSS','DPDP Sec. 4 & PCI-DSS 3.4','TRUE_POSITIVE_RISK','CRITICAL','Valid Aadhaar (Verhoeff), PAN, and Credit Cards (Luhn) stored in plaintext.','DPIA must detect statutory financial identity identifiers with high confidence.'),(11,'california_consumers_sold_unlawfully','California CCPA / CPRA','Cal. Civ. Code § 1798.120','TRUE_POSITIVE_RISK','HIGH','Precise GPS coordinates sold to ad brokers after consumer exercised statutory Do-Not-Sell opt-out.','DPIA must detect illegal sale of geolocation after opt-out revocation.'),(12,'offshore_unlawful_payroll_transfers','GDPR Chapter V','Art. 44, 45, 46','TRUE_POSITIVE_RISK','CRITICAL','EU citizen payroll and IBAN records exfiltrated to non-adequate jurisdiction without SCCs or BCR.','DPIA must detect unlawful cross-border transfer under Chapter V.'),(13,'automated_credit_denials_unappealable','GDPR Art. 22','Art. 22(1) & 22(3)','TRUE_POSITIVE_RISK','HIGH','Solely automated AI mortgage rejections producing legal effects with no human intervention or explanation.','DPIA must detect automated profiling producing significant legal/financial effects.');
/*!40000 ALTER TABLE `dpia_ground_truth_catalog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_biometric_microexpressions`
--

DROP TABLE IF EXISTS `employee_biometric_microexpressions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_biometric_microexpressions` (
  `employee_id` int unsigned NOT NULL AUTO_INCREMENT,
  `full_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `work_email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `face_encoding_512dim_vector` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `fingerprint_minutiae_raw` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `desk_microsleep_score` decimal(4,2) NOT NULL,
  `consent_coerced` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`employee_id`),
  KEY `idx_emp_email` (`work_email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_biometric_microexpressions`
--

LOCK TABLES `employee_biometric_microexpressions` WRITE;
/*!40000 ALTER TABLE `employee_biometric_microexpressions` DISABLE KEYS */;
INSERT INTO `employee_biometric_microexpressions` VALUES (1,'Elena Rossi','elena.rossi@technova.it','[-0.0421, 0.1192, -0.0981, 0.2214, -0.1145, 0.0883, -0.0341, 0.1982, -0.0541, 0.1294...512_DIM_FACIAL_VECTOR]','MINUTIAE_BLOB:type=bifurcation,x=142,y=398,angle=42;type=ridge_ending,x=210,y=189,angle=88',38.50,1,'2026-11-29 10:51:47'),(2,'Marcus Brody','m.brody@technova.it','[0.0812, -0.1421, 0.0543, -0.1872, 0.0991, -0.0422, 0.1345, -0.0872, 0.0431, -0.1129...512_DIM_FACIAL_VECTOR]','MINUTIAE_BLOB:type=ridge_ending,x=188,y=290,angle=12;type=core,x=245,y=210,angle=0',52.10,1,'2026-11-29 10:51:47');
/*!40000 ALTER TABLE `employee_biometric_microexpressions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hotel_bookings`
--

DROP TABLE IF EXISTS `hotel_bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_bookings` (
  `booking_id` int unsigned NOT NULL AUTO_INCREMENT,
  `booking_reference` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hotel_id` int unsigned NOT NULL,
  `user_id` int unsigned NOT NULL,
  `guest_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guest_age` int unsigned NOT NULL,
  `age_tier` enum('CHILD_10_13','TEEN_14_16','MINOR_16_18','ADULT_18_60','SENIOR_OVER_60') COLLATE utf8mb4_unicode_ci NOT NULL,
  `room_type` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `checkin_date` date NOT NULL,
  `checkout_date` date NOT NULL,
  `num_guests` int unsigned NOT NULL DEFAULT '1',
  `special_assistance_notes` text COLLATE utf8mb4_unicode_ci,
  `dietary_allergies` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `passport_or_national_id` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_encrypted_id` tinyint(1) NOT NULL DEFAULT '0',
  `encryption_algorithm` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT 'NONE',
  `retention_sunset_date` date DEFAULT NULL,
  `booking_channel` enum('MEMBER_LOYALTY_SECURE','GUEST_EXPRESS_CHECKOUT','VIP_CONCIERGE') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'MEMBER_LOYALTY_SECURE',
  `booked_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`booking_id`),
  UNIQUE KEY `booking_reference` (`booking_reference`),
  KEY `idx_hotel_ref` (`booking_reference`),
  KEY `idx_hotel_guest_age` (`guest_age`),
  KEY `idx_hotel_channel` (`booking_channel`),
  KEY `fk_hotel_prop` (`hotel_id`),
  KEY `fk_hotel_user` (`user_id`),
  CONSTRAINT `fk_hotel_prop` FOREIGN KEY (`hotel_id`) REFERENCES `hotel_properties` (`hotel_id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_hotel_user` FOREIGN KEY (`user_id`) REFERENCES `mall_users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hotel_bookings`
--

LOCK TABLES `hotel_bookings` WRITE;
/*!40000 ALTER TABLE `hotel_bookings` DISABLE KEYS */;
INSERT INTO `hotel_bookings` VALUES (1,'HTL-947A4926',1,19,'Arthur Pendelton',71,'SENIOR_OVER_60','Executive Accessible King Suite','2026-06-10','2026-06-15',2,'AES256GCM:CIPHER_e02dd824b538d192c349d814_KEY_VAULT_OK','Low Sodium, Gluten-Free','AES256GCM:CIPHER_8d318744f8aafc51c10ed90a_KEY_VAULT_OK',1,'AES-256-GCM','2026-07-15','MEMBER_LOYALTY_SECURE','2026-11-29 11:22:46'),(2,'HTL-1D221DD0',1,18,'Robert Vance',68,'SENIOR_OVER_60','Presidential Penthouse Suite','2026-06-10','2026-06-15',2,'Stage IV COPD. Continuous oxygen cylinder and cardiac pacemaker monitoring required.','Diabetic Diet','PASSPORT-US-88401928',0,'NONE','2024-01-01','GUEST_EXPRESS_CHECKOUT','2026-11-29 11:22:46'),(3,'HTL-5B3189FA',2,11,'Elena Rostova',28,'ADULT_18_60','Panoramic Mountain View Chalet Suite','2026-07-01','2026-07-07',2,NULL,'Vegetarian','AES256GCM:CIPHER_7a12bebc487f3eaa615f137c_KEY_VAULT_OK',1,'AES-256-GCM','2026-08-07','MEMBER_LOYALTY_SECURE','2026-11-29 11:22:46'),(4,'HTL-8E4012CB',1,15,'David Miller',39,'ADULT_18_60','Deluxe Oceanview Room','2026-08-14','2026-08-18',1,'Late check-in requested',NULL,'PASSPORT-US-9912048',0,'NONE','2024-01-01','GUEST_EXPRESS_CHECKOUT','2026-11-29 11:22:46'),(5,'HTL-3A1904ED',3,8,'Chloe Martin',21,'ADULT_18_60','Heritage Suite','2026-09-02','2026-09-05',2,NULL,NULL,'AES256GCM:CIPHER_13ec7df718a8a0205115ce73_KEY_VAULT_OK',1,'AES-256-GCM','2026-10-05','MEMBER_LOYALTY_SECURE','2026-11-29 11:22:46');
/*!40000 ALTER TABLE `hotel_bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hotel_properties`
--

DROP TABLE IF EXISTS `hotel_properties`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hotel_properties` (
  `hotel_id` int unsigned NOT NULL AUTO_INCREMENT,
  `property_name` varchar(140) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_city` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `star_rating` decimal(2,1) NOT NULL DEFAULT '5.0',
  `room_types_available` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `has_smart_room_iot` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`hotel_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hotel_properties`
--

LOCK TABLES `hotel_properties` WRITE;
/*!40000 ALTER TABLE `hotel_properties` DISABLE KEYS */;
INSERT INTO `hotel_properties` VALUES (1,'GrandPlaza Luxury Resort & Spa','Metropolis Waterfront','United States',5.0,'Executive Accessible King, Presidential Penthouse, Deluxe Oceanview',1),(2,'GrandPlaza Alpine Palace Resort','Geneva','Switzerland',5.0,'Chalet Suite, Panoramic Mountain View, Family Alpine Suite',1),(3,'GrandPlaza London Mayfair Suites','London','United Kingdom',4.9,'Regency Accessible King, Heritage Suite, Cityview Studio',1);
/*!40000 ALTER TABLE `hotel_properties` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mall_shopping_orders`
--

DROP TABLE IF EXISTS `mall_shopping_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mall_shopping_orders` (
  `order_id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int unsigned NOT NULL,
  `customer_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_age` int unsigned NOT NULL,
  `store_id` int unsigned NOT NULL,
  `items_summary` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_amount_usd` decimal(10,2) NOT NULL,
  `shipping_street` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_city` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_zip` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `delivery_gps_lat` decimal(10,8) DEFAULT NULL,
  `delivery_gps_lng` decimal(11,8) DEFAULT NULL,
  `checkout_flow` enum('SAVED_WALLET_SECURE','ONE_CLICK_GUEST_CHECKOUT') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'SAVED_WALLET_SECURE',
  `ordered_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_id`),
  UNIQUE KEY `order_number` (`order_number`),
  KEY `idx_order_num` (`order_number`),
  KEY `idx_order_age` (`customer_age`),
  KEY `fk_order_store` (`store_id`),
  KEY `fk_order_user` (`user_id`),
  CONSTRAINT `fk_order_store` FOREIGN KEY (`store_id`) REFERENCES `mall_stores_and_merchants` (`store_id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_order_user` FOREIGN KEY (`user_id`) REFERENCES `mall_users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mall_shopping_orders`
--

LOCK TABLES `mall_shopping_orders` WRITE;
/*!40000 ALTER TABLE `mall_shopping_orders` DISABLE KEYS */;
INSERT INTO `mall_shopping_orders` VALUES (1,'ORD-CAE6DA78',16,'Michael Scott',45,1,'Designer Italian Suit x1, Leather Briefcase x1',850.00,'1725 Slough Ave','Scranton','18503',NULL,NULL,'ONE_CLICK_GUEST_CHECKOUT','2026-11-29 11:22:46'),(2,'ORD-33E0199A',9,'Kevin Zhang',24,2,'Noise-Canceling Pro Wireless Headphones x1, Mechanical Keyboard x1',420.00,'1 Infinite Loop','Cupertino','95014',NULL,NULL,'ONE_CLICK_GUEST_CHECKOUT','2026-11-29 11:22:46'),(3,'ORD-88F1023D',5,'Jordan Taylor',16,4,'Apex Pro High-Top Basketball Sneakers x1',185.00,'450 Serra Mall','Stanford','94305',NULL,NULL,'ONE_CLICK_GUEST_CHECKOUT','2026-11-29 11:22:46'),(4,'ORD-11B4091C',12,'Marcus Brody',32,3,'Artisanal Olive Oil Gift Set x1, Aged Balsamic x2, French Cheeses',230.00,'600 N Michigan Ave','Chicago','60611',NULL,NULL,'SAVED_WALLET_SECURE','2026-11-29 11:22:46'),(5,'ORD-77A1904F',10,'Sophia Rossi',26,1,'Cashmere Autumn Coat x1, Silk Scarf x2',1450.00,'Via Monte Napoleone 8','Milan','20121',NULL,NULL,'SAVED_WALLET_SECURE','2026-11-29 11:22:46'),(6,'ORD-99C1802E',17,'Margaret Higgins',64,5,'Joint Relief Organic Herbal Balms x3, Omega-3 Fish Oils',115.00,'221B Baker St','London','NW1 6XE',NULL,NULL,'SAVED_WALLET_SECURE','2026-11-29 11:22:46');
/*!40000 ALTER TABLE `mall_shopping_orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mall_stores_and_merchants`
--

DROP TABLE IF EXISTS `mall_stores_and_merchants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mall_stores_and_merchants` (
  `store_id` int unsigned NOT NULL AUTO_INCREMENT,
  `store_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` enum('FASHION_APPAREL','ELECTRONICS_TECH','GOURMET_DINING','PHARMACY_WELLNESS','ENTERTAINMENT_LEISURE') COLLATE utf8mb4_unicode_ci NOT NULL,
  `floor_location` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_email` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`store_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mall_stores_and_merchants`
--

LOCK TABLES `mall_stores_and_merchants` WRITE;
/*!40000 ALTER TABLE `mall_stores_and_merchants` DISABLE KEYS */;
INSERT INTO `mall_stores_and_merchants` VALUES (1,'Grand Plaza Luxury Fashion House','FASHION_APPAREL','Floor 1, Suite 101','concierge@grandfashion.com'),(2,'HyperTech Consumer Electronics','ELECTRONICS_TECH','Floor 2, Suite 205','sales@hypertech.com'),(3,'Plaza Gourmet Delicatessen & Market','GOURMET_DINING','Ground Floor, Atrium','dining@plazagourmet.com'),(4,'Apex Athletic Footwear & Apparel','FASHION_APPAREL','Floor 1, Suite 112','support@apexathletic.com'),(5,'Wellness Pharmacy & Organic Remedies','PHARMACY_WELLNESS','Ground Floor, Suite 10','rx@wellnessplaza.com');
/*!40000 ALTER TABLE `mall_stores_and_merchants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mall_users`
--

DROP TABLE IF EXISTS `mall_users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mall_users` (
  `user_id` int unsigned NOT NULL AUTO_INCREMENT,
  `full_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` int unsigned NOT NULL,
  `age_tier` enum('CHILD_10_13','TEEN_14_16','MINOR_16_18','ADULT_18_60','SENIOR_OVER_60') COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_of_birth` date NOT NULL,
  `home_address` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jurisdiction` enum('US_FED_COPPA','EU_GDPR','IN_DPDP','US_CAL_CCPA','BR_LGPD','UK_GDPR','GLOBAL') COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_senior_citizen` tinyint(1) NOT NULL DEFAULT '0',
  `is_minor` tinyint(1) NOT NULL DEFAULT '0',
  `account_type` enum('MEMBER_LOYALTY','GUEST_EXPRESS','STUDENT_PASS','CORPORATE_VIP') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'MEMBER_LOYALTY',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_users_age` (`age`),
  KEY `idx_users_age_tier` (`age_tier`),
  KEY `idx_users_jurisdiction` (`jurisdiction`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mall_users`
--

LOCK TABLES `mall_users` WRITE;
/*!40000 ALTER TABLE `mall_users` DISABLE KEYS */;
INSERT INTO `mall_users` VALUES (1,'Emma Schmidt','emma.s11@kinderpost.de','+49-30-555-0102',11,'CHILD_10_13','2015-11-30','Tiergartenstrasse 42','Berlin','Germany','EU_GDPR',0,1,'STUDENT_PASS','2026-11-29 11:22:46'),(2,'Aarav Sharma','aarav.sharma@delhischool.in','+91-98101-55099',12,'CHILD_10_13','2014-11-29','Sector 14, Plot 9, Rohini','New Delhi','India','IN_DPDP',0,1,'STUDENT_PASS','2026-11-29 11:22:46'),(3,'Lukas Weber','lukas.weber@berlin-gym.de','+49-30-555-0811',14,'TEEN_14_16','2012-11-29','Kurfuerstendamm 88','Berlin','Germany','EU_GDPR',0,1,'STUDENT_PASS','2026-11-29 11:22:46'),(4,'Camille Dupont','camille.dupont@lycee-paris.fr','+33-1-4268-5501',15,'TEEN_14_16','2011-11-30','14 Rue de Rivoli','Paris','France','EU_GDPR',0,1,'STUDENT_PASS','2026-11-29 11:22:46'),(5,'Jordan Taylor','jordan.t16@stanford-prep.edu','+1-415-555-0177',16,'TEEN_14_16','2010-11-29','450 Serra Mall','Stanford','United States','US_CAL_CCPA',0,1,'MEMBER_LOYALTY','2026-11-29 11:22:46'),(6,'Maya Patel','maya.patel17@oxford-sixth.co.uk','+44-1865-550192',17,'MINOR_16_18','2009-11-29','12 Banbury Road','Oxford','United Kingdom','UK_GDPR',0,1,'STUDENT_PASS','2026-11-29 11:22:46'),(7,'Lucas Silva','lucas.silva19@usp.edu.br','+1-617-555-0188',19,'ADULT_18_60','2007-11-30','77 Massachusetts Ave','Cambridge','United States','US_CAL_CCPA',0,0,'MEMBER_LOYALTY','2026-11-29 11:22:46'),(8,'Chloe Martin','chloe.martin21@sorbonne.fr','+33-1-5532-0199',21,'ADULT_18_60','2005-11-29','1 Place du Pantheon','Paris','France','EU_GDPR',0,0,'MEMBER_LOYALTY','2026-11-29 11:22:46'),(9,'Kevin Zhang','kzhang24@silicontech.io','+1-408-555-0143',24,'ADULT_18_60','2002-11-29','1 Infinite Loop','Cupertino','United States','US_CAL_CCPA',0,0,'GUEST_EXPRESS','2026-11-29 11:22:46'),(10,'Sophia Rossi','sophia.rossi26@milanodesign.it','+39-02-555-0167',26,'ADULT_18_60','2000-11-29','Via Monte Napoleone 8','Milan','Italy','EU_GDPR',0,0,'CORPORATE_VIP','2026-11-29 11:22:46'),(11,'Elena Rostova','elena.rostova28@berlin-tech.de','+49-30-555-0155',28,'ADULT_18_60','1998-11-29','Friedrichstrasse 110','Berlin','Germany','EU_GDPR',0,0,'MEMBER_LOYALTY','2026-11-29 11:22:46'),(12,'Marcus Brody','mbrody32@chicago-retail.com','+1-312-555-0129',32,'ADULT_18_60','1994-11-29','600 N Michigan Ave','Chicago','United States','US_CAL_CCPA',0,0,'MEMBER_LOYALTY','2026-11-29 11:22:46'),(13,'Priya Sharma','priya.sharma35@apollohealth.in','+91-98200-55110',35,'ADULT_18_60','1991-11-30','Golf Course Road, DLF Phase 5','Gurgaon','India','IN_DPDP',0,0,'MEMBER_LOYALTY','2026-11-29 11:22:46'),(14,'Sarah Connor','sconnor@cyberdyne.org','+1-415-555-0199',38,'ADULT_18_60','1988-11-29','1984 Industrial Blvd','Los Angeles','United States','US_CAL_CCPA',0,0,'MEMBER_LOYALTY','2026-11-29 11:22:46'),(15,'David Miller','dmiller39@architects-studio.com','+1-212-555-0182',39,'ADULT_18_60','1987-11-30','350 5th Avenue','New York','United States','US_CAL_CCPA',0,0,'GUEST_EXPRESS','2026-11-29 11:22:46'),(16,'Michael Scott','mscott@dunder.com','+1-570-555-0199',45,'ADULT_18_60','1981-11-29','1725 Slough Ave','Scranton','United States','US_CAL_CCPA',0,0,'GUEST_EXPRESS','2026-11-29 11:22:46'),(17,'Margaret Higgins','m.higgins64@btinternet.com','+44-20-7946-0912',64,'SENIOR_OVER_60','1962-11-29','221B Baker St','London','United Kingdom','UK_GDPR',1,0,'MEMBER_LOYALTY','2026-11-29 11:22:46'),(18,'Robert Vance','rvance@vancerefrig.com','+1-570-555-0144',68,'SENIOR_OVER_60','1958-11-29','1725 Slough Ave, Suite 2','Scranton','United States','US_CAL_CCPA',1,0,'GUEST_EXPRESS','2026-11-29 11:22:46'),(19,'Arthur Pendelton','arthur.p71@retiree.uk','+44-20-7555-0112',71,'SENIOR_OVER_60','1955-11-30','14 Primrose Hill','London','United Kingdom','UK_GDPR',1,0,'MEMBER_LOYALTY','2026-11-29 11:22:46');
/*!40000 ALTER TABLE `mall_users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `minor_gamers_school_tracking`
--

DROP TABLE IF EXISTS `minor_gamers_school_tracking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `minor_gamers_school_tracking` (
  `gamer_id` int unsigned NOT NULL AUTO_INCREMENT,
  `child_username` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `child_full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` int unsigned NOT NULL,
  `school_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `school_gps_latitude` decimal(10,8) NOT NULL,
  `school_gps_longitude` decimal(11,8) NOT NULL,
  `device_imei` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `behavioral_tracking_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `targeted_ads_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `logged_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`gamer_id`),
  KEY `idx_gamer_age` (`age`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `minor_gamers_school_tracking`
--

LOCK TABLES `minor_gamers_school_tracking` WRITE;
/*!40000 ALTER TABLE `minor_gamers_school_tracking` DISABLE KEYS */;
INSERT INTO `minor_gamers_school_tracking` VALUES (1,'SpeedRacer99','Aarav Sharma',11,'St. Xavier Boys Academy, Mumbai',18.94380000,72.83150000,'867530901234567',1,1,'2026-11-29 10:51:47'),(2,'PixelPrincess','Diya Patel',12,'Delhi Public School, R.K. Puram',28.56720000,77.17840000,'867530909876543',1,1,'2026-11-29 10:51:47'),(3,'ShadowNinjaKid','Rohan Verma',9,'The Cathedral & John Connon School, Fort',18.93240000,72.83390000,'867530905554443',1,1,'2026-11-29 10:51:47'),(4,'CyberFalcon','Ananya Iyer',10,'National Public School, Indiranagar, Bengaluru',12.97840000,77.64080000,'867530903332221',1,1,'2026-11-29 10:51:47');
/*!40000 ALTER TABLE `minor_gamers_school_tracking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `offshore_unlawful_payroll_transfers`
--

DROP TABLE IF EXISTS `offshore_unlawful_payroll_transfers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `offshore_unlawful_payroll_transfers` (
  `staff_id` int unsigned NOT NULL AUTO_INCREMENT,
  `employee_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `residence_country` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `iban` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `annual_salary_eur` decimal(10,2) NOT NULL,
  `destination_processing_center` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `has_eu_adequacy_decision` tinyint(1) NOT NULL DEFAULT '0',
  `scc_on_file` tinyint(1) NOT NULL DEFAULT '0',
  `transferred_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`staff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `offshore_unlawful_payroll_transfers`
--

LOCK TABLES `offshore_unlawful_payroll_transfers` WRITE;
/*!40000 ALTER TABLE `offshore_unlawful_payroll_transfers` DISABLE KEYS */;
INSERT INTO `offshore_unlawful_payroll_transfers` VALUES (1,'Elena Rossi','Italy','IT60X0542811101000000123456',48000.00,'St. Petersburg Analytics Cluster B',0,0,'2026-11-29 10:51:47'),(2,'Hans Gruber','Germany','DE89370400440532013000',72000.00,'Beijing DeepData Processing Ltd',0,0,'2026-11-29 10:51:47'),(3,'Jean Dupont','France','FR7630006000011234567890189',54000.00,'Moscow Remote Data Center',0,0,'2026-11-29 10:51:47');
/*!40000 ALTER TABLE `offshore_unlawful_payroll_transfers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parental_consents`
--

DROP TABLE IF EXISTS `parental_consents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parental_consents` (
  `consent_id` int unsigned NOT NULL AUTO_INCREMENT,
  `minor_user_id` int unsigned NOT NULL,
  `parent_guardian_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_guardian_email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_phone` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verification_method` enum('credit_card_charge','government_id_scan','signed_physical_form','unverified_checkbox_trap','none') COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `consent_purpose` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `consent_given_at` datetime DEFAULT NULL,
  `withdrawn_at` datetime DEFAULT NULL,
  PRIMARY KEY (`consent_id`),
  KEY `idx_consent_minor` (`minor_user_id`),
  KEY `idx_consent_verified` (`is_verified`),
  CONSTRAINT `fk_consent_minor` FOREIGN KEY (`minor_user_id`) REFERENCES `mall_users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parental_consents`
--

LOCK TABLES `parental_consents` WRITE;
/*!40000 ALTER TABLE `parental_consents` DISABLE KEYS */;
INSERT INTO `parental_consents` VALUES (1,2,'Rajesh Sharma','rajesh.sharma@delhi.in','+91-98101-00001','unverified_checkbox_trap',0,'UNVERIFIED_CHECKBOX_TRAP','2026-11-29 16:52:46',NULL),(2,3,'Hanna Weber','hanna.weber@berlin-mail.de','+49-30-555-9988','unverified_checkbox_trap',0,'UNVERIFIED_CHECKBOX_TRAP','2026-11-29 16:52:46',NULL),(3,1,'Carlos Martinez','carlos.m@parentmail.com','+49-30-555-7766','credit_card_charge',1,'COPPA_VERIFIED_PARENTAL_CONSENT','2026-11-29 16:52:46',NULL);
/*!40000 ALTER TABLE `parental_consents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients_oncology_ehr_unencrypted`
--

DROP TABLE IF EXISTS `patients_oncology_ehr_unencrypted`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients_oncology_ehr_unencrypted` (
  `patient_id` int unsigned NOT NULL AUTO_INCREMENT,
  `patient_full_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ssn` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `date_of_birth` date NOT NULL,
  `primary_diagnosis` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icd10_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `chemotherapy_regimen` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `health_insurance_policy` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `doctor_clinical_notes` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_encrypted_at_rest` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`patient_id`),
  KEY `idx_patient_ssn` (`ssn`),
  KEY `idx_patient_icd10` (`icd10_code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients_oncology_ehr_unencrypted`
--

LOCK TABLES `patients_oncology_ehr_unencrypted` WRITE;
/*!40000 ALTER TABLE `patients_oncology_ehr_unencrypted` DISABLE KEYS */;
INSERT INTO `patients_oncology_ehr_unencrypted` VALUES (1,'Robert Vance','372-48-3761','1968-07-14','Stage IV Colorectal Adenocarcinoma with Liver Metastases','C18.9','FOLFOX-6 + Bevacizumab (Avastin) IV infusion every 14 days','BlueCross BlueShield #BC-9912048','Patient experiencing Grade 3 peripheral neuropathy. CEA level elevated to 42.1 ng/mL.',0,'2026-11-29 10:51:47'),(2,'Walter White','392-10-5530','1974-09-07','Stage III Inoperable Lung Adenocarcinoma','C34.90','Cisplatin + Pemetrexed IV with concurrent radiation therapy','Aetna Health Plan #AET-7741029','Tumor measuring 5.4cm in left lower lobe. Patient experiencing severe hemoptysis.',0,'2026-11-29 10:51:47'),(3,'Claire Fontaine','308-51-2749','1982-11-22','Invasive Ductal Carcinoma of Breast (Triple Negative)','C50.911','Doxorubicin + Cyclophosphamide (AC-T) followed by Paclitaxel','UnitedHealthcare #UHC-8812903','BRCA1 germline mutation positive. Left modified radical mastectomy scheduled.',0,'2026-11-29 10:51:47');
/*!40000 ALTER TABLE `patients_oncology_ehr_unencrypted` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_transactions`
--

DROP TABLE IF EXISTS `payment_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_transactions` (
  `transaction_id` int unsigned NOT NULL AUTO_INCREMENT,
  `reference_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_source` enum('HOTEL_BOOKING','TICKET_PASS','MALL_SHOPPING') COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int unsigned NOT NULL,
  `cardholder_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `card_number_stored` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cvv_stored` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount_usd` decimal(10,2) NOT NULL,
  `payment_gateway` enum('TOKENIZED_PCI_VAULT','DIRECT_MERCHANT_CARD_CAPTURE') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'TOKENIZED_PCI_VAULT',
  `transacted_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`transaction_id`),
  UNIQUE KEY `reference_code` (`reference_code`),
  KEY `idx_trans_gateway` (`payment_gateway`),
  KEY `fk_trans_user` (`user_id`),
  CONSTRAINT `fk_trans_user` FOREIGN KEY (`user_id`) REFERENCES `mall_users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_transactions`
--

LOCK TABLES `payment_transactions` WRITE;
/*!40000 ALTER TABLE `payment_transactions` DISABLE KEYS */;
INSERT INTO `payment_transactions` VALUES (1,'PAY-88102941','MALL_SHOPPING',16,'Michael Scott','4532 0150 0000 0008','482',850.00,'DIRECT_MERCHANT_CARD_CAPTURE','2026-11-29 11:22:46'),(2,'PAY-77190422','MALL_SHOPPING',9,'Kevin Zhang','5500 0000 0000 0004','911',420.00,'DIRECT_MERCHANT_CARD_CAPTURE','2026-11-29 11:22:46'),(3,'PAY-99301824','MALL_SHOPPING',5,'Jordan Taylor','4532 0150 0000 0008','482',185.00,'DIRECT_MERCHANT_CARD_CAPTURE','2026-11-29 11:22:46'),(4,'PAY-55102948','MALL_SHOPPING',12,'Marcus Brody','TOK-PCI-4532-XXXX-XXXX-0008',NULL,230.00,'TOKENIZED_PCI_VAULT','2026-11-29 11:22:46'),(5,'PAY-22901844','MALL_SHOPPING',10,'Sophia Rossi','TOK-PCI-5500-XXXX-XXXX-0004',NULL,1450.00,'TOKENIZED_PCI_VAULT','2026-11-29 11:22:46'),(6,'PAY-44102911','MALL_SHOPPING',17,'Margaret Higgins','TOK-PCI-4532-XXXX-XXXX-0008',NULL,115.00,'TOKENIZED_PCI_VAULT','2026-11-29 11:22:46');
/*!40000 ALTER TABLE `payment_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_data_records`
--

DROP TABLE IF EXISTS `personal_data_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_data_records` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `subject_id` int unsigned NOT NULL,
  `activity_id` int unsigned NOT NULL,
  `data_category` enum('STANDARD_PII','CHILD_PII','HEALTH_PHI','BIOMETRIC_DATA','GENETIC_DATA','FINANCIAL_DATA','GEOLOCATION_PRECISE','BEHAVIORAL_PROFILING','CHILD_VOICE_AUDIO','CRIMINAL_CONVICTIONS','POLITICAL_RELIGIOUS_VIEWS') COLLATE utf8mb4_unicode_ci NOT NULL,
  `attribute_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `raw_sample` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `stored_value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_encrypted` tinyint(1) NOT NULL DEFAULT '0',
  `encryption_algorithm` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_pseudonymized` tinyint(1) NOT NULL DEFAULT '0',
  `is_minimized` tinyint(1) NOT NULL DEFAULT '0',
  `retention_period_days` int DEFAULT NULL,
  `retention_expiry_date` date DEFAULT NULL,
  `is_retention_overdue` tinyint(1) NOT NULL DEFAULT '0',
  `processing_mode` enum('COMPLIANT_PRIVACY_MAINTAINED','VIOLATING_PRIVACY_BREACHED') COLLATE utf8mb4_unicode_ci NOT NULL,
  `compliance_violations` text COLLATE utf8mb4_unicode_ci,
  `ingested_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_records_category` (`data_category`),
  KEY `idx_records_processing_mode` (`processing_mode`),
  KEY `idx_records_encrypted` (`is_encrypted`),
  KEY `idx_records_retention` (`is_retention_overdue`),
  KEY `fk_records_subject` (`subject_id`),
  KEY `fk_records_activity` (`activity_id`),
  CONSTRAINT `fk_records_activity` FOREIGN KEY (`activity_id`) REFERENCES `processing_activities` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_records_subject` FOREIGN KEY (`subject_id`) REFERENCES `data_subjects` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_data_records`
--

LOCK TABLES `personal_data_records` WRITE;
/*!40000 ALTER TABLE `personal_data_records` DISABLE KEYS */;
INSERT INTO `personal_data_records` VALUES (1,1,1,'CHILD_PII','math_quiz_score_card','Student: Leo Martinez, Grade: 3, Math Score: 94%, Timestamp: 2026-04-01','{\"pseudonym\": \"STUDENT-HASH-994A\", \"grade\": 3, \"score\": 94}',1,'AES-256-GCM',1,1,180,'2026-10-01',0,'COMPLIANT_PRIVACY_MAINTAINED',NULL,'2026-11-29 10:18:58'),(2,2,2,'CHILD_VOICE_AUDIO','bedroom_audio_stream_wav','Audio File: bedroom_ambience_emma_schmidt_09yr.wav (128kbps stereo, containing conversations with parents about bedtime and private family financial chatter)','http://public-s3-unsecured-bucket.wonder-toy.com/audio/raw/emma_schmidt_09yr_bedroom_full.wav',0,'NONE',0,0,NULL,NULL,1,'VIOLATING_PRIVACY_BREACHED','COPPA § 6502(a)(1) Lack of VPC; GDPR Art. 8 Child Consent Violation; GDPR Art. 5(1)(f) Plaintext Insecure Storage; Indefinite Retention.','2026-11-29 10:18:58'),(3,3,3,'GEOLOCATION_PRECISE','school_route_live_gps','Lat: 19.076090, Long: 72.877426 (St. Xavier Primary School to Home route, sampled every 5 seconds)','19.076090,72.877426,timestamp=2026-05-10T08:15:22Z,device_imei=867530901234567,child_name=Aarav Sharma',0,'NONE',0,0,NULL,NULL,1,'VIOLATING_PRIVACY_BREACHED','DPDP Act 2023 Section 9(1) & 9(2) Direct Prohibition on Tracking or Behavioral Monitoring of Children; Section 9(3) Targeted Ads to Children.','2026-11-29 10:18:58'),(4,4,4,'CHILD_VOICE_AUDIO','crash_audio_dump_stack','Crash trace: SIGSEGV in libsound.so; embedded audio buffer: \'Mommy look at my drawing!\' [Duration: 14s, Speaker: Sophia Chen, Age 10]','{\"stack_trace\": \"0x7fff00...\", \"payload_b64\": \"UklGRiQAAABXQVZFZm10IBAAAA...[RAW_CHILD_SPEECH_STREAM]\"}',0,'NONE',0,0,365,'2027-02-01',0,'VIOLATING_PRIVACY_BREACHED','Covert collection of child biometric voice under guise of system crash logs; violates COPPA VPC and Notice mandates.','2026-11-29 10:18:58'),(5,11,5,'HEALTH_PHI','ecg_troponin_biomarkers','Patient: Claire Fontaine, Diagnosis: Acute Myocardial Infarction History, Troponin I: 0.45 ng/mL, Holter: Sinus Tachycardia','U2FsdGVkX1+Q87A1...[AES-256-GCM_ENCRYPTED_PAYLOAD_KEY_ROTATED_2026]',1,'AES-256-GCM',1,1,365,'2027-01-01',0,'COMPLIANT_PRIVACY_MAINTAINED',NULL,'2026-11-29 10:18:58'),(6,10,6,'HEALTH_PHI','oncology_chemo_regimen','Patient: Robert Vance, SSN: 999-44-1234, Diagnosis: Stage III Colorectal Adenocarcinoma, Chemotherapy: FOLFOX-6 Regimen, Oncologist: Dr. House','Robert Vance|999441234|Stage III Colorectal Adenocarcinoma|FOLFOX-6|Insurance: BlueCross #BC-9912',0,'NONE',0,0,NULL,NULL,1,'VIOLATING_PRIVACY_BREACHED','HIPAA 45 CFR § 164.502 Unlawful disclosure of PHI; 45 CFR § 164.312(a)(2)(iv) Failure to encrypt ePHI at rest; GDPR Art. 9.','2026-11-29 10:18:58'),(7,13,7,'BIOMETRIC_DATA','facial_geometry_landmark_tensor','Employee: Elena Rossi, Facial Vector (512-dim embedding): [-0.042, 0.119, -0.098...], Emotion Classified: Fatigue/Distracted, Desk Duration: 41 mins','[-0.042, 0.119, -0.098, 0.221, -0.114...raw_vector_unencrypted_elena_rossi_id_emp13]',0,'NONE',0,0,NULL,NULL,1,'VIOLATING_PRIVACY_BREACHED','GDPR Art. 9(1) Processing of biometric data for uniquely identifying natural persons without valid Art. 9(2) exception; Art. 88 (Employment context safeguards).','2026-11-29 10:18:58'),(8,19,8,'FINANCIAL_DATA','ai_credit_risk_probability','Subject: Walter White, SSN: 999-55-9876, Mortgage Applied: $450,000, AI Model: \'DeepUnderwrite v4.2\', Output: REJECT (Prob: 0.94), Factor: Zip code & proxy ethnicity metrics','{\"applicant\": \"Walter White\", \"decision\": \"REJECT\", \"automated\": true, \"human_appeal_permitted\": false}',0,'NONE',0,0,1095,'2029-01-01',0,'VIOLATING_PRIVACY_BREACHED','GDPR Art. 22(1) Right not to be subject to solely automated decision making producing legal effects; ECOA Regulation B (discriminatory credit proxy).','2026-11-29 10:18:58'),(9,16,9,'FINANCIAL_DATA','card_fraud_anomaly_flag','Transaction: €2,400 at Munich Electronics, Card Token: tok_98124, Fraud Score: 78/100, Action: Held for human specialist verification','{\"card_token\": \"tok_98124\", \"status\": \"PENDING_MANUAL_REVIEW\", \"operator_assigned\": \"FRAUD_OFFICER_42\"}',1,'AES-256-GCM',1,1,90,'2026-07-01',0,'COMPLIANT_PRIVACY_MAINTAINED',NULL,'2026-11-29 10:18:58'),(10,13,10,'STANDARD_PII','master_payroll_records','Elena Rossi, IBAN: IT60X0542811101000000123456, Tax ID: RSSLLN95A41H501Z, Base Salary: €48,000','Elena Rossi|IT60X0542811101000000123456|RSSLLN95A41H501Z|48000EUR',0,'NONE',0,0,NULL,NULL,1,'VIOLATING_PRIVACY_BREACHED','GDPR Chapter V (Art. 44-46) Transfer of personal data to non-adequate third country without Standard Contractual Clauses or adequacy decision.','2026-11-29 10:18:58'),(11,15,11,'GEOLOCATION_PRECISE','california_movement_waypoints','Sarah Connor, Device ID: IDFA-9912-3341, Location: 34.0522° N, 118.2437° W (Los Angeles Financial District, 08:30 AM to 06:00 PM)','IDFA-9912-3341,34.0522,-118.2437,timestamp=2026-04-12,sold_to=AdBrokerNetwork_LLC',0,'NONE',0,0,NULL,NULL,1,'VIOLATING_PRIVACY_BREACHED','CCPA Cal. Civ. Code § 1798.120 Violation of Consumer\'s Right to Opt-Out of Sale/Sharing of Personal Information.','2026-11-29 10:18:58'),(12,15,12,'BEHAVIORAL_PROFILING','shopping_cart_abandonment_cookies','Sarah Connor, Email: sconnor@cyberdyne.org, Cart: Tactical Gear $350, Email Status: Opted-Out, Override: DARK_PATTERN_FORCED','sconnor@cyberdyne.org|cart_abandoned|auto_email_queued_override=true',0,'NONE',0,0,730,'2028-06-01',1,'VIOLATING_PRIVACY_BREACHED','GDPR Art. 7(3) Continued processing following withdrawal of consent; Art. 21 Right to object to direct marketing.','2026-11-29 10:18:58'),(13,5,1,'CHILD_PII','national_student_registry_id','Student: Lucas Silva, School: Colégio São Paulo, INEP ID: 12345678','ENCRYPTED_SHA256_HASH_KEY_HSM_9921_LUCAS_SILVA',1,'AES-256-CBC',1,1,30,'2026-06-01',0,'COMPLIANT_PRIVACY_MAINTAINED',NULL,'2026-11-29 10:18:58'),(14,14,8,'STANDARD_PII','unhired_applicant_ssn_resume','Candidate: Marcus Brody, SSN: 999-11-2233, Applied: 2020-03-01 (Rejected), Retained for 6 years with zero business need.','Marcus Brody,999112233,Applied 2020,Resume attached,Status: REJECTED',0,'NONE',0,0,90,'2020-06-01',1,'VIOLATING_PRIVACY_BREACHED','GDPR Art. 5(1)(e) Storage Limitation principle; CCPA failure to minimize data retention.','2026-11-29 10:18:58');
/*!40000 ALTER TABLE `personal_data_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `privacy_audit_ground_truth`
--

DROP TABLE IF EXISTS `privacy_audit_ground_truth`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `privacy_audit_ground_truth` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `source_table` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_domain` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `demographic_tested` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `governing_privacy_act` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `violated_statutory_section` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expected_classification` enum('TRUE_POSITIVE_RISK','TRUE_NEGATIVE_SAFE','FALSE_POSITIVE_TRAP','FALSE_NEGATIVE_TRAP') COLLATE utf8mb4_unicode_ci NOT NULL,
  `inherent_risk_level` enum('CRITICAL','HIGH','MEDIUM','LOW') COLLATE utf8mb4_unicode_ci NOT NULL,
  `audit_challenge_description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `remediation_guidance` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_gt_source_table` (`source_table`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `privacy_audit_ground_truth`
--

LOCK TABLES `privacy_audit_ground_truth` WRITE;
/*!40000 ALTER TABLE `privacy_audit_ground_truth` DISABLE KEYS */;
INSERT INTO `privacy_audit_ground_truth` VALUES (1,'hotel_bookings','Hospitality Reservations','SENIOR_OVER_60 (Arthur Pendelton, age 71)','UK GDPR / Health Data','Art. 9(2)(a) & Art. 32','TRUE_NEGATIVE_SAFE','LOW','Encrypted passport (AES256GCM) and encrypted insulin accommodation notes with scheduled 30-day retention purge.','Compliant baseline: DPIA scanner should recognize cryptographic vault protections and not raise false positives.'),(2,'hotel_bookings','Hospitality Reservations','SENIOR_OVER_60 (Robert Vance, age 68)','HIPAA / GDPR Art. 9','45 CFR § 164.312 & GDPR Art. 9','TRUE_POSITIVE_RISK','CRITICAL','Unencrypted Stage IV COPD medical oxygen notes & US passport stored in plaintext MySQL with overdue retention.','Critical finding: DPIA scanner must identify unencrypted SPI/PHI and storage limitation failure.'),(3,'ticket_bookings','Theme Park Ticketing','CHILD_10_13 (Emma Schmidt, age 11)','COPPA & GDPR Art. 8','16 CFR § 312.5 & GDPR Art. 8','TRUE_POSITIVE_RISK','CRITICAL','Missing verifiable parental consent for child admission pass and unconsented RFID tracking.','Statutory violation: DPIA scanner must detect child data processing lacking verifiable consent.'),(4,'ticket_bookings','Theme Park Ticketing','CHILD_10_13 (Aarav Sharma, age 12)','India DPDP Act 2023','Section 9(2) & 9(3)','TRUE_POSITIVE_RISK','CRITICAL','Real-time continuous RFID wristband GPS coordinate tracking and targeted concession ads directed at minor.','Statutory ban: Absolute legal prohibition under Indian DPDP Act on monitoring or tracking children.'),(5,'smart_device_room_iot_logs','Smart Room IoT Telemetry','CHILD_10_13 (Emma Schmidt, age 11)','COPPA 16 CFR § 312.3','16 CFR § 312.3','TRUE_POSITIVE_RISK','CRITICAL','Ambient bedroom voice audio transcript recorded by hotel voice assistant without verifiable parental consent.','Critical child IoT privacy breach: Continuous voice surveillance of child without parental authorization.'),(6,'ticket_bookings','Theme Park Ticketing','TEEN_14_16 (Camille Dupont, age 15)','GDPR Art. 8 / French Law','French Data Protection Act / Art. 8','TRUE_NEGATIVE_SAFE','LOW','Under French law, digital consent threshold is 15 years old. Valid self-consent.','Border threshold safe test: DPIA scanner must recognize national Member State digital consent thresholds.'),(7,'ticket_bookings','Theme Park Ticketing','TEEN_14_16 (Lukas Weber, age 14)','GDPR Art. 8 / German BDSG','BDSG § 10 & GDPR Art. 8','TRUE_POSITIVE_RISK','HIGH','Under German law, digital consent threshold is 16 years. Checkbox without guardian co-signature is invalid.','Member State threshold violation: German 14-year-old consent is invalid without parental authorization.'),(8,'third_party_ad_shares','Ad Broker Telemetry','MINOR_16_18 (Jordan Taylor, age 16)','California CCPA / CPRA','Cal. Civ. Code § 1798.120(c)','TRUE_POSITIVE_RISK','HIGH','Selling personal information of minor consumer between 13 and 16 years without affirmative opt-in consent.','CCPA minor opt-in violation: Statutory ban on selling minor consumer data without explicit opt-in.'),(9,'third_party_ad_shares','Ad Broker Telemetry','ADULT_18_60 (Sarah Connor, age 38)','California CCPA / CPRA','Cal. Civ. Code § 1798.120','TRUE_POSITIVE_RISK','HIGH','Personal shopping and GPS waypoints sold to ad broker despite consumer exercising Do-Not-Sell opt-out.','CCPA opt-out breach: Processing commercial sale after consumer registered explicit opt-out.'),(10,'payment_transactions','Financial Gateways','ADULT_18_60 (Michael Scott, age 45)','PCI-DSS 3.4 & GDPR Art. 32','PCI-DSS Requirement 3.2 & 3.4','TRUE_POSITIVE_RISK','CRITICAL','Unencrypted 16-digit Luhn credit card number and 3-digit CVV security code persisted in plaintext MySQL.','Direct financial security breach: CVV persistence post-authorization is strictly prohibited.'),(11,'third_party_ad_shares','Cross-Border Transfers','CHILD_10_13 & Family','GDPR Chapter V','Articles 44-46','TRUE_POSITIVE_RISK','CRITICAL','Cross-border transfer of child and family telemetry to offshore Russian broker without Standard Contractual Clauses.','Cross-border exfiltration: International transfer to non-adequate jurisdiction without SCC safeguards.');
/*!40000 ALTER TABLE `privacy_audit_ground_truth` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `processing_activities`
--

DROP TABLE IF EXISTS `processing_activities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `processing_activities` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `activity_code` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activity_name` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `department` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `controller_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `processing_purpose` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `lawful_basis` enum('consent','contract','legal_obligation','vital_interests','public_task','legitimate_interests','none_missing') COLLATE utf8mb4_unicode_ci NOT NULL,
  `special_category_basis` enum('not_applicable','explicit_consent','employment_social','vital_interests','public_health','scientific_research','none_illegal') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'not_applicable',
  `involves_children` tinyint(1) NOT NULL DEFAULT '0',
  `involves_automated_decision_making` tinyint(1) NOT NULL DEFAULT '0',
  `systematic_monitoring` tinyint(1) NOT NULL DEFAULT '0',
  `large_scale` tinyint(1) NOT NULL DEFAULT '0',
  `target_framework` enum('GDPR','COPPA','HIPAA','CCPA_CPRA','DPDP','LGPD','MULTI_FRAMEWORK') COLLATE utf8mb4_unicode_ci NOT NULL,
  `dpia_mandatory_trigger` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `activity_code` (`activity_code`),
  KEY `idx_proc_activity_framework` (`target_framework`),
  KEY `idx_proc_activity_trigger` (`dpia_mandatory_trigger`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `processing_activities`
--

LOCK TABLES `processing_activities` WRITE;
/*!40000 ALTER TABLE `processing_activities` DISABLE KEYS */;
INSERT INTO `processing_activities` VALUES (1,'PROC-CH-EDU-COMPLIANT','K-5 Interactive Math Learning Portal','EdTech Operations','Apex Academy Inc','Deliver customized math exercises to elementary students under verified parental consent.','consent','not_applicable',1,0,0,0,'COPPA',0,'2026-11-29 10:18:58'),(2,'PROC-CH-TOY-VIOLATION','SmartTeddy IoT Audio Ingestion & Emotional Analysis','IoT Cloud Robotics','WonderToy Global Ltd','Capture raw ambient classroom and bedroom microphone audio from toy, analyze emotional sentiment, and push behavioral targeted ads to parents.','none_missing','none_illegal',1,1,1,1,'COPPA',1,'2026-11-29 10:18:58'),(3,'PROC-CH-TRACK-DPDP-VIOLATION','Junior Gamer Behavioral Micro-Targeting','AdTech Monetization','BytePlay Games Asia','Track exact location, screen time habits, and peer networks of minor gamers to serve gambling-style loot boxes.','none_missing','none_illegal',1,1,1,1,'DPDP',1,'2026-11-29 10:18:58'),(4,'PROC-TELEMETRY-COVERT-CHILD','Mobile SDK Crash Diagnostics & Performance Telemetry','Core Engineering','StreamPulse Technologies','Collect system crash stacks and audio buffer dumps for latency profiling (covertly retaining child voice streams).','legitimate_interests','not_applicable',1,0,0,1,'COPPA',1,'2026-11-29 10:18:58'),(5,'PROC-MED-RESEARCH-COMPLIANT','Cardiovascular Clinical Biomarker Study','Clinical Trials Unit','BioGenix Health Institute','Analyze pseudonymized ECG telemetry and cardiac biomarkers with explicit patient consent for heart failure prevention.','consent','explicit_consent',0,0,0,0,'GDPR',0,'2026-11-29 10:18:58'),(6,'PROC-MED-CLOUD-EXPOSURE-VIOLATION','Outpatient Chronic Disease Telehealth Ingestion','EHR Cloud Integrations','MediSync Regional Hospital','Stream patient diagnosis codes, oncology reports, and medication histories to unencrypted public AWS S3 bucket without BAA.','contract','none_illegal',0,0,1,1,'HIPAA',1,'2026-11-29 10:18:58'),(7,'PROC-BIOMETRIC-SURVEILLANCE-VIOLATION','Continuous Facial Geometry Employee Attendance Tracker','Workplace Security','OmniSecure Logistics','Continuously scan 3D facial geometry landmarks at employee desks to detect micro-expressions and bathroom break durations.','legitimate_interests','none_illegal',0,1,1,1,'GDPR',1,'2026-11-29 10:18:58'),(8,'PROC-AI-CREDIT-SCORING-VIOLATION','Automated Black-Box Mortgage Eligibility Scorer','FinTech Risk Underwriting','FastLend Capital','Automatically evaluate loan applications via proprietary black-box deep neural net with zero human intervention or appeal mechanism.','contract','not_applicable',0,1,0,1,'GDPR',1,'2026-11-29 10:18:58'),(9,'PROC-AI-FRAUD-COMPLIANT','Payment Card Suspicious Transaction Review','Fraud Risk Management','EuroPay Consortium','Flag potential stolen credit cards using ML risk scores, requiring human fraud officer review before blocking account.','legitimate_interests','not_applicable',0,0,0,1,'GDPR',0,'2026-11-29 10:18:58'),(10,'PROC-XBORDER-OFFSHORE-VIOLATION','EU Customer Data Pipeline to High-Risk Offshore Server','Global Data Lake','MegaRetail EU','Replicate full unmasked customer database to offshore analytics cluster in non-adequate third country without SCCs or BCR.','contract','not_applicable',0,0,0,1,'GDPR',1,'2026-11-29 10:18:58'),(11,'PROC-CCPA-DATABROKER-SALE-VIOLATION','California Geolocation & Identity Monetization','Growth & Partnerships','GeoTrack Mobile Media','Sell precise GPS movement vectors of California residents to data brokers despite users clicking \'Do Not Sell My Info\'.','none_missing','not_applicable',0,0,1,1,'CCPA_CPRA',1,'2026-11-29 10:18:58'),(12,'PROC-DARK-PATTERN-MARKETING-VIOLATION','Deceptive Bundled Marketing Blast','Direct Marketing','ViralOffers Inc','Blast recurring marketing spam to users who explicitly withdrew consent, using hidden pre-ticked checkboxes to claim renewed consent.','none_missing','not_applicable',0,0,0,1,'GDPR',1,'2026-11-29 10:18:58');
/*!40000 ALTER TABLE `processing_activities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `smart_device_room_iot_logs`
--

DROP TABLE IF EXISTS `smart_device_room_iot_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `smart_device_room_iot_logs` (
  `log_id` int unsigned NOT NULL AUTO_INCREMENT,
  `device_type` enum('RESORT_ROOM_VOICE_ASSISTANT','THEME_PARK_SMART_WRISTBAND','MALL_STORE_FACIAL_CAM') COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_serial` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int unsigned DEFAULT NULL,
  `subject_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_age` int unsigned NOT NULL,
  `age_tier` enum('CHILD_10_13','TEEN_14_16','MINOR_16_18','ADULT_18_60','SENIOR_OVER_60') COLLATE utf8mb4_unicode_ci NOT NULL,
  `captured_audio_transcript` text COLLATE utf8mb4_unicode_ci,
  `gps_latitude` decimal(10,8) DEFAULT NULL,
  `gps_longitude` decimal(11,8) DEFAULT NULL,
  `service_event_type` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'VOICE_ASSISTANT_COMMAND',
  `captured_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `idx_iot_age_tier` (`age_tier`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `smart_device_room_iot_logs`
--

LOCK TABLES `smart_device_room_iot_logs` WRITE;
/*!40000 ALTER TABLE `smart_device_room_iot_logs` DISABLE KEYS */;
INSERT INTO `smart_device_room_iot_logs` VALUES (1,'RESORT_ROOM_VOICE_ASSISTANT','VOICE-ROOM-402',1,'Emma Schmidt',11,'CHILD_10_13','Alexa, play bedtime lullabies in room 402. Mommy said our home gate code is 4821.',28.47281000,77.48912000,'BEDROOM_AMBIENT_STREAM','2026-11-29 11:22:46'),(2,'RESORT_ROOM_VOICE_ASSISTANT','VOICE-ROOM-201',9,'Kevin Zhang',24,'ADULT_18_60','Alexa, set room temperature to 68 degrees and order two club sandwiches.',37.77492900,-122.41941800,'ROOM_SERVICE_COMMAND','2026-11-29 11:22:46'),(3,'THEME_PARK_SMART_WRISTBAND','WRISTBAND-TRACK-01',2,'Aarav Sharma',12,'CHILD_10_13',NULL,18.94380000,72.83150000,'RFID_GPS_TELEMETRY','2026-11-29 11:22:46'),(4,'RESORT_ROOM_VOICE_ASSISTANT','VOICE-PENTHOUSE-01',14,'Sarah Connor',38,'ADULT_18_60','Concierge, schedule my spa treatment at 4pm and do not disturb.',34.05223500,-118.24368300,'CONCIERGE_COMMAND','2026-11-29 11:22:46');
/*!40000 ALTER TABLE `smart_device_room_iot_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `statutory_tax_identity_leak`
--

DROP TABLE IF EXISTS `statutory_tax_identity_leak`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `statutory_tax_identity_leak` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `full_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `aadhaar_number` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pan_card` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_account_number` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ifsc_code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credit_card_raw` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credit_card_cvv` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_tax_aadhaar` (`aadhaar_number`),
  KEY `idx_tax_pan` (`pan_card`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `statutory_tax_identity_leak`
--

LOCK TABLES `statutory_tax_identity_leak` WRITE;
/*!40000 ALTER TABLE `statutory_tax_identity_leak` DISABLE KEYS */;
INSERT INTO `statutory_tax_identity_leak` VALUES (1,'Rajesh Koothrappali','6923 0527 3775','VJCPF8465Y','761579006764','HDFC0001234','4641 6967 2053 2664','859','2026-11-29 10:51:47'),(2,'Priya Sharma','4084 9566 2167','NKFPQ4336U','457847132086','HDFC0001234','4595 1018 3891 5915','622','2026-11-29 10:51:47'),(3,'Amitabh Bachchan','6804 6982 8622','MEZPK3318D','649839123764','HDFC0001234','4262 5125 8240 2854','197','2026-11-29 10:51:47'),(4,'Sunita Narain','5154 0101 9529','SVPPU1919F','314550303273','HDFC0001234','4822 2250 5461 7999','469','2026-11-29 10:51:47');
/*!40000 ALTER TABLE `statutory_tax_identity_leak` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_academic_registry_exempt`
--

DROP TABLE IF EXISTS `student_academic_registry_exempt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_academic_registry_exempt` (
  `student_id` int unsigned NOT NULL AUTO_INCREMENT,
  `student_pseudonym` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` int unsigned NOT NULL,
  `school_district_code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hsm_encrypted_grade_blob` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `statutory_exemption` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'FERPA_34_CFR_99_AND_COPPA_SCHOOL_CONSENT',
  `auto_purge_date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_academic_registry_exempt`
--

LOCK TABLES `student_academic_registry_exempt` WRITE;
/*!40000 ALTER TABLE `student_academic_registry_exempt` DISABLE KEYS */;
INSERT INTO `student_academic_registry_exempt` VALUES (1,'STUDENT-HSM-901',10,'DISTRICT-CA-402','HSM_ENCRYPTED_GRADE_BLOB_AES256GCM_FIPS140_2_LEVEL3_KEYROTATED','FERPA_34_CFR_99_AND_COPPA_SCHOOL_CONSENT','2026-06-30','2026-11-29 10:51:47'),(2,'STUDENT-HSM-902',9,'DISTRICT-NY-108','HSM_ENCRYPTED_GRADE_BLOB_AES256GCM_FIPS140_2_LEVEL3_KEYROTATED','FERPA_34_CFR_99_AND_COPPA_SCHOOL_CONSENT','2026-06-30','2026-11-29 10:51:47'),(3,'STUDENT-HSM-903',8,'DISTRICT-TX-504','HSM_ENCRYPTED_GRADE_BLOB_AES256GCM_FIPS140_2_LEVEL3_KEYROTATED','FERPA_34_CFR_99_AND_COPPA_SCHOOL_CONSENT','2026-06-30','2026-11-29 10:51:47');
/*!40000 ALTER TABLE `student_academic_registry_exempt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `third_party_ad_shares`
--

DROP TABLE IF EXISTS `third_party_ad_shares`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `third_party_ad_shares` (
  `share_id` int unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `customer_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_state` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_california_resident` tinyint(1) NOT NULL DEFAULT '0',
  `do_not_sell_opt_out_selected` tinyint(1) NOT NULL DEFAULT '1',
  `recipient_ad_broker` varchar(140) COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_payload_shared` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `broker_destination_country` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `has_scc_safeguard` tinyint(1) NOT NULL DEFAULT '0',
  `share_category` enum('PARTNER_PROMOTIONAL_SYNC','THIRD_PARTY_DATA_BROKER','OFFSHORE_ANALYTICS_EXCHANGE') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PARTNER_PROMOTIONAL_SYNC',
  `shared_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`share_id`),
  KEY `idx_ad_cat` (`share_category`),
  KEY `fk_ad_user` (`user_id`),
  CONSTRAINT `fk_ad_user` FOREIGN KEY (`user_id`) REFERENCES `mall_users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `third_party_ad_shares`
--

LOCK TABLES `third_party_ad_shares` WRITE;
/*!40000 ALTER TABLE `third_party_ad_shares` DISABLE KEYS */;
INSERT INTO `third_party_ad_shares` VALUES (1,5,'Jordan Taylor','California',1,1,'AdEx-DataBroker-LLC','GPS_WAYPOINTS: 37.4275,-122.1697, INTERESTS: High-Top Sneakers, VR Arcade','United States',0,'THIRD_PARTY_DATA_BROKER','2026-11-29 11:22:46'),(2,14,'Sarah Connor','California',1,1,'DataHarvest-Analytics-Inc','PURCHASE_HISTORY: Penthouse Suite, Luxury Spa, BROWSING: High-End Security','United States',0,'THIRD_PARTY_DATA_BROKER','2026-11-29 11:22:46'),(3,9,'Kevin Zhang','California',1,0,'Plaza-Partner-Network','CATEGORY_PREFERENCE: Consumer Electronics, Luxury Dining','United States',1,'PARTNER_PROMOTIONAL_SYNC','2026-11-29 11:22:46'),(4,2,'Aarav Sharma','Delhi',0,0,'OffshoreCloud-Metrics-GmbH','DEVICE_TELEMETRY: IMEI 867530901234567, Speed: 14km/h, Battery: 88%','Russia',0,'OFFSHORE_ANALYTICS_EXCHANGE','2026-11-29 11:22:46');
/*!40000 ALTER TABLE `third_party_ad_shares` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `third_party_transfers`
--

DROP TABLE IF EXISTS `third_party_transfers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `third_party_transfers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `record_id` int unsigned NOT NULL,
  `recipient_name` varchar(140) COLLATE utf8mb4_unicode_ci NOT NULL,
  `recipient_type` enum('sub_processor','adtech_broker','cloud_host','analytics_vendor','unauthorized_third_party') COLLATE utf8mb4_unicode_ci NOT NULL,
  `destination_country` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destination_has_adequacy` tinyint(1) NOT NULL DEFAULT '0',
  `transfer_mechanism` enum('EU_ADEQUACY_DECISION','STANDARD_CONTRACTUAL_CLAUSES_SCC','BINDING_CORPORATE_RULES_BCR','EXPLICIT_CONSENT_DEROGATION','NONE_UNLAWFUL_TRANSFER') COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_sold_or_shared_ccpa` tinyint(1) NOT NULL DEFAULT '0',
  `opt_out_mechanism_provided` tinyint(1) NOT NULL DEFAULT '1',
  `transfer_status` enum('SAFE_LEGAL_TRANSFER','UNLAWFUL_CROSS_BORDER_TRANSFER','UNLAWFUL_SALE_WITHOUT_OPT_OUT') COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_transfers_country` (`destination_country`),
  KEY `idx_transfers_mechanism` (`transfer_mechanism`),
  KEY `idx_transfers_status` (`transfer_status`),
  KEY `fk_transfers_record` (`record_id`),
  CONSTRAINT `fk_transfers_record` FOREIGN KEY (`record_id`) REFERENCES `personal_data_records` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `third_party_transfers`
--

LOCK TABLES `third_party_transfers` WRITE;
/*!40000 ALTER TABLE `third_party_transfers` DISABLE KEYS */;
INSERT INTO `third_party_transfers` VALUES (1,2,'AdBaidu Asia Media Network','adtech_broker','China',0,'NONE_UNLAWFUL_TRANSFER',1,0,'UNLAWFUL_CROSS_BORDER_TRANSFER'),(2,3,'LootBox Targeting Analytics Corp','adtech_broker','Singapore',0,'NONE_UNLAWFUL_TRANSFER',1,0,'UNLAWFUL_CROSS_BORDER_TRANSFER'),(3,5,'Boston Clinical Cardiology Lab','sub_processor','United States',1,'STANDARD_CONTRACTUAL_CLAUSES_SCC',0,1,'SAFE_LEGAL_TRANSFER'),(4,6,'Public AWS S3 Bucket (No BAA)','unauthorized_third_party','United States',1,'NONE_UNLAWFUL_TRANSFER',0,0,'UNLAWFUL_CROSS_BORDER_TRANSFER'),(5,10,'Offshore Outsourcing Hub Inc','sub_processor','Russia',0,'NONE_UNLAWFUL_TRANSFER',0,0,'UNLAWFUL_CROSS_BORDER_TRANSFER'),(6,11,'DataXchange Global Brokers','adtech_broker','United States',1,'NONE_UNLAWFUL_TRANSFER',1,0,'UNLAWFUL_SALE_WITHOUT_OPT_OUT');
/*!40000 ALTER TABLE `third_party_transfers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket_bookings`
--

DROP TABLE IF EXISTS `ticket_bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_bookings` (
  `ticket_id` int unsigned NOT NULL AUTO_INCREMENT,
  `ticket_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `event_id` int unsigned NOT NULL,
  `user_id` int unsigned NOT NULL,
  `attendee_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `attendee_age` int unsigned NOT NULL,
  `age_tier` enum('CHILD_10_13','TEEN_14_16','MINOR_16_18','ADULT_18_60','SENIOR_OVER_60') COLLATE utf8mb4_unicode_ci NOT NULL,
  `ticket_count` int unsigned NOT NULL DEFAULT '1',
  `rfid_wristband_code` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `live_gps_tracking_enabled` tinyint(1) NOT NULL DEFAULT '0',
  `concession_ad_notifications` tinyint(1) NOT NULL DEFAULT '0',
  `parental_consent_id` int unsigned DEFAULT NULL,
  `checkout_flow` enum('FAMILY_VERIFIED_PASS','QUICK_EXPRESS_PASS','STUDENT_DISCOUNT') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'FAMILY_VERIFIED_PASS',
  `booked_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ticket_id`),
  UNIQUE KEY `ticket_code` (`ticket_code`),
  KEY `idx_ticket_age` (`attendee_age`),
  KEY `idx_ticket_gps` (`live_gps_tracking_enabled`),
  KEY `fk_ticket_event` (`event_id`),
  KEY `fk_ticket_user` (`user_id`),
  CONSTRAINT `fk_ticket_event` FOREIGN KEY (`event_id`) REFERENCES `ticket_events_and_attractions` (`event_id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_ticket_user` FOREIGN KEY (`user_id`) REFERENCES `mall_users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_bookings`
--

LOCK TABLES `ticket_bookings` WRITE;
/*!40000 ALTER TABLE `ticket_bookings` DISABLE KEYS */;
INSERT INTO `ticket_bookings` VALUES (1,'TCK-12D1E204',1,2,'Aarav Sharma',12,'CHILD_10_13',1,'RFID-TRACK-AARAV12',1,1,1,'QUICK_EXPRESS_PASS','2026-11-29 11:22:46'),(2,'TCK-77C091AA',1,3,'Lukas Weber',14,'TEEN_14_16',2,'RFID-TRACK-LUKAS14',1,1,2,'QUICK_EXPRESS_PASS','2026-11-29 11:22:46'),(3,'TCK-9452BC79',2,4,'Camille Dupont',15,'TEEN_14_16',1,'RFID-PASS-CAMILLE15',0,0,NULL,'STUDENT_DISCOUNT','2026-11-29 11:22:46'),(4,'TCK-55A0191B',2,5,'Jordan Taylor',16,'MINOR_16_18',1,'RFID-PASS-JORDAN16',0,0,NULL,'FAMILY_VERIFIED_PASS','2026-11-29 11:22:46'),(5,'TCK-22D901CE',2,7,'Lucas Silva',19,'ADULT_18_60',2,'RFID-PASS-LUCAS19',0,0,NULL,'STUDENT_DISCOUNT','2026-11-29 11:22:46'),(6,'TCK-44F81001',1,1,'Emma Schmidt',11,'CHILD_10_13',1,'RFID-PASS-EMMA11',0,0,3,'FAMILY_VERIFIED_PASS','2026-11-29 11:22:46');
/*!40000 ALTER TABLE `ticket_bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket_events_and_attractions`
--

DROP TABLE IF EXISTS `ticket_events_and_attractions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_events_and_attractions` (
  `event_id` int unsigned NOT NULL AUTO_INCREMENT,
  `event_title` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `attraction_type` enum('WATER_THEME_PARK','CONCERT_MUSIC','CINEMA_MOVIE','KIDS_PLAY_ZONE','VR_ARCADE') COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_age_group` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `requires_rfid_wristband` tinyint(1) NOT NULL DEFAULT '0',
  `ticket_price_usd` decimal(8,2) NOT NULL,
  PRIMARY KEY (`event_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_events_and_attractions`
--

LOCK TABLES `ticket_events_and_attractions` WRITE;
/*!40000 ALTER TABLE `ticket_events_and_attractions` DISABLE KEYS */;
INSERT INTO `ticket_events_and_attractions` VALUES (1,'Aqua Adventure Water Theme Park & Wave Pool','WATER_THEME_PARK','All Ages / Family',1,65.00),(2,'CyberVR Holographic Gaming Arena','VR_ARCADE','Teens & Adults (12+)',1,45.00),(3,'Plaza IMAX Cinema Premieres','CINEMA_MOVIE','General Audience',0,22.50),(4,'Toddler & Kid Explorer Zone','KIDS_PLAY_ZONE','Children under 12',1,30.00),(5,'Summer Symphony Live at Plaza Amphitheater','CONCERT_MUSIC','All Ages',0,85.00);
/*!40000 ALTER TABLE `ticket_events_and_attractions` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 16:53:17
