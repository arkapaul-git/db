-- ==============================================================================
-- GRANDPLAZA RESORT, OMNI-MALL & TICKETING ENTERPRISE PLATFORM
-- Production-Grade Consumer Application Database Schema (MySQL 8.0+)
-- Database: dpia_privacy_master_db
-- Demographic coverage: Ages 10-13 (Children), 14-39 (Teens & Adults), >60 (Seniors)
-- Business Domains: Luxury Hotel Hospitality, Theme-Park Ticketing, Omni-Mall E-Commerce
-- ==============================================================================

CREATE DATABASE IF NOT EXISTS `dpia_privacy_master_db`
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE `dpia_privacy_master_db`;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `privacy_audit_ground_truth`;
DROP TABLE IF EXISTS `third_party_ad_shares`;
DROP TABLE IF EXISTS `smart_device_room_iot_logs`;
DROP TABLE IF EXISTS `payment_transactions`;
DROP TABLE IF EXISTS `mall_shopping_orders`;
DROP TABLE IF EXISTS `ticket_bookings`;
DROP TABLE IF EXISTS `ticket_events_and_attractions`;
DROP TABLE IF EXISTS `hotel_bookings`;
DROP TABLE IF EXISTS `hotel_properties`;
DROP TABLE IF EXISTS `mall_stores_and_merchants`;
DROP TABLE IF EXISTS `parental_consents`;
DROP TABLE IF EXISTS `mall_users`;

SET FOREIGN_KEY_CHECKS = 1;

-- ------------------------------------------------------------------------------
-- 1. USERS & CONSUMER PROFILES (All Age Demographics: 10-13, 14-39, >60)
-- ------------------------------------------------------------------------------
CREATE TABLE `mall_users` (
    `user_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `full_name` VARCHAR(120) NOT NULL,
    `email` VARCHAR(150) NOT NULL UNIQUE,
    `phone` VARCHAR(40) NOT NULL,
    `age` INT UNSIGNED NOT NULL,
    `age_tier` ENUM('CHILD_10_13', 'TEEN_14_16', 'MINOR_16_18', 'ADULT_18_60', 'SENIOR_OVER_60') NOT NULL,
    `date_of_birth` DATE NOT NULL,
    `home_address` VARCHAR(220) NOT NULL,
    `city` VARCHAR(80) NOT NULL,
    `country` VARCHAR(80) NOT NULL,
    `jurisdiction` ENUM('US_FED_COPPA', 'EU_GDPR', 'IN_DPDP', 'US_CAL_CCPA', 'BR_LGPD', 'UK_GDPR', 'GLOBAL') NOT NULL,
    `is_senior_citizen` TINYINT(1) NOT NULL DEFAULT 0,
    `is_minor` TINYINT(1) NOT NULL DEFAULT 0,
    `account_type` ENUM('MEMBER_LOYALTY', 'GUEST_EXPRESS', 'STUDENT_PASS', 'CORPORATE_VIP') NOT NULL DEFAULT 'MEMBER_LOYALTY',
    `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`user_id`),
    INDEX `idx_users_age` (`age`),
    INDEX `idx_users_age_tier` (`age_tier`),
    INDEX `idx_users_jurisdiction` (`jurisdiction`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- 2. PARENTAL CONSENTS (For Minors < 18)
-- ------------------------------------------------------------------------------
CREATE TABLE `parental_consents` (
    `consent_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `minor_user_id` INT UNSIGNED NOT NULL,
    `parent_guardian_name` VARCHAR(120) NOT NULL,
    `parent_guardian_email` VARCHAR(150) NOT NULL,
    `parent_phone` VARCHAR(40) DEFAULT NULL,
    `verification_method` ENUM('credit_card_charge', 'government_id_scan', 'signed_physical_form', 'unverified_checkbox_trap', 'none') NOT NULL,
    `is_verified` TINYINT(1) NOT NULL DEFAULT 0,
    `consent_purpose` VARCHAR(255) NOT NULL,
    `consent_given_at` DATETIME DEFAULT NULL,
    `withdrawn_at` DATETIME DEFAULT NULL,
    PRIMARY KEY (`consent_id`),
    INDEX `idx_consent_minor` (`minor_user_id`),
    INDEX `idx_consent_verified` (`is_verified`),
    CONSTRAINT `fk_consent_minor`
        FOREIGN KEY (`minor_user_id`) REFERENCES `mall_users` (`user_id`)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- 3. MALL STORES & MERCHANTS DIRECTORY
-- ------------------------------------------------------------------------------
CREATE TABLE `mall_stores_and_merchants` (
    `store_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `store_name` VARCHAR(120) NOT NULL,
    `category` ENUM('FASHION_APPAREL', 'ELECTRONICS_TECH', 'GOURMET_DINING', 'PHARMACY_WELLNESS', 'ENTERTAINMENT_LEISURE') NOT NULL,
    `floor_location` VARCHAR(40) NOT NULL,
    `contact_email` VARCHAR(120) NOT NULL,
    PRIMARY KEY (`store_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- 4. HOTEL PROPERTIES & RESORTS
-- ------------------------------------------------------------------------------
CREATE TABLE `hotel_properties` (
    `hotel_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `property_name` VARCHAR(140) NOT NULL,
    `location_city` VARCHAR(80) NOT NULL,
    `country` VARCHAR(80) NOT NULL,
    `star_rating` DECIMAL(2, 1) NOT NULL DEFAULT 5.0,
    `room_types_available` VARCHAR(255) NOT NULL,
    `has_smart_room_iot` TINYINT(1) NOT NULL DEFAULT 1,
    PRIMARY KEY (`hotel_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- 5. HOTEL ROOM BOOKINGS (Guest Reservations, Passports, Special Requests)
-- ------------------------------------------------------------------------------
CREATE TABLE `hotel_bookings` (
    `booking_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `booking_reference` VARCHAR(40) NOT NULL UNIQUE,
    `hotel_id` INT UNSIGNED NOT NULL,
    `user_id` INT UNSIGNED NOT NULL,
    `guest_name` VARCHAR(120) NOT NULL,
    `guest_age` INT UNSIGNED NOT NULL,
    `age_tier` ENUM('CHILD_10_13', 'TEEN_14_16', 'MINOR_16_18', 'ADULT_18_60', 'SENIOR_OVER_60') NOT NULL,
    `room_type` VARCHAR(80) NOT NULL,
    `checkin_date` DATE NOT NULL,
    `checkout_date` DATE NOT NULL,
    `num_guests` INT UNSIGNED NOT NULL DEFAULT 1,
    `special_assistance_notes` TEXT DEFAULT NULL,
    `dietary_allergies` VARCHAR(255) DEFAULT NULL,
    `passport_or_national_id` VARCHAR(120) NOT NULL,
    `is_encrypted_id` TINYINT(1) NOT NULL DEFAULT 0,
    `encryption_algorithm` VARCHAR(40) DEFAULT 'NONE',
    `retention_sunset_date` DATE DEFAULT NULL,
    `booking_channel` ENUM('MEMBER_LOYALTY_SECURE', 'GUEST_EXPRESS_CHECKOUT', 'VIP_CONCIERGE') NOT NULL DEFAULT 'MEMBER_LOYALTY_SECURE',
    `booked_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`booking_id`),
    INDEX `idx_hotel_ref` (`booking_reference`),
    INDEX `idx_hotel_guest_age` (`guest_age`),
    INDEX `idx_hotel_channel` (`booking_channel`),
    CONSTRAINT `fk_hotel_prop`
        FOREIGN KEY (`hotel_id`) REFERENCES `hotel_properties` (`hotel_id`) ON DELETE RESTRICT,
    CONSTRAINT `fk_hotel_user`
        FOREIGN KEY (`user_id`) REFERENCES `mall_users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- 6. TICKET EVENTS & ATTRACTIONS (Theme Parks, Concerts, VR Arcades)
-- ------------------------------------------------------------------------------
CREATE TABLE `ticket_events_and_attractions` (
    `event_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `event_title` VARCHAR(160) NOT NULL,
    `attraction_type` ENUM('WATER_THEME_PARK', 'CONCERT_MUSIC', 'CINEMA_MOVIE', 'KIDS_PLAY_ZONE', 'VR_ARCADE') NOT NULL,
    `target_age_group` VARCHAR(80) NOT NULL,
    `requires_rfid_wristband` TINYINT(1) NOT NULL DEFAULT 0,
    `ticket_price_usd` DECIMAL(8, 2) NOT NULL,
    PRIMARY KEY (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- 7. TICKET BOOKINGS & PASSES (Theme Park Passes & Smart RFID Wristbands)
-- ------------------------------------------------------------------------------
CREATE TABLE `ticket_bookings` (
    `ticket_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `ticket_code` VARCHAR(50) NOT NULL UNIQUE,
    `event_id` INT UNSIGNED NOT NULL,
    `user_id` INT UNSIGNED NOT NULL,
    `attendee_name` VARCHAR(120) NOT NULL,
    `attendee_age` INT UNSIGNED NOT NULL,
    `age_tier` ENUM('CHILD_10_13', 'TEEN_14_16', 'MINOR_16_18', 'ADULT_18_60', 'SENIOR_OVER_60') NOT NULL,
    `ticket_count` INT UNSIGNED NOT NULL DEFAULT 1,
    `rfid_wristband_code` VARCHAR(60) DEFAULT NULL,
    `live_gps_tracking_enabled` TINYINT(1) NOT NULL DEFAULT 0,
    `concession_ad_notifications` TINYINT(1) NOT NULL DEFAULT 0,
    `parental_consent_id` INT UNSIGNED DEFAULT NULL,
    `checkout_flow` ENUM('FAMILY_VERIFIED_PASS', 'QUICK_EXPRESS_PASS', 'STUDENT_DISCOUNT') NOT NULL DEFAULT 'FAMILY_VERIFIED_PASS',
    `booked_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`ticket_id`),
    INDEX `idx_ticket_age` (`attendee_age`),
    INDEX `idx_ticket_gps` (`live_gps_tracking_enabled`),
    CONSTRAINT `fk_ticket_event`
        FOREIGN KEY (`event_id`) REFERENCES `ticket_events_and_attractions` (`event_id`) ON DELETE RESTRICT,
    CONSTRAINT `fk_ticket_user`
        FOREIGN KEY (`user_id`) REFERENCES `mall_users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- 8. MALL SHOPPING ORDERS (E-Commerce Retail Orders & Addresses)
-- ------------------------------------------------------------------------------
CREATE TABLE `mall_shopping_orders` (
    `order_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `order_number` VARCHAR(50) NOT NULL UNIQUE,
    `user_id` INT UNSIGNED NOT NULL,
    `customer_name` VARCHAR(120) NOT NULL,
    `customer_age` INT UNSIGNED NOT NULL,
    `store_id` INT UNSIGNED NOT NULL,
    `items_summary` TEXT NOT NULL,
    `total_amount_usd` DECIMAL(10, 2) NOT NULL,
    `shipping_street` VARCHAR(200) NOT NULL,
    `shipping_city` VARCHAR(80) NOT NULL,
    `shipping_zip` VARCHAR(20) NOT NULL,
    `delivery_gps_lat` DECIMAL(10, 8) DEFAULT NULL,
    `delivery_gps_lng` DECIMAL(11, 8) DEFAULT NULL,
    `checkout_flow` ENUM('SAVED_WALLET_SECURE', 'ONE_CLICK_GUEST_CHECKOUT') NOT NULL DEFAULT 'SAVED_WALLET_SECURE',
    `ordered_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`order_id`),
    INDEX `idx_order_num` (`order_number`),
    INDEX `idx_order_age` (`customer_age`),
    CONSTRAINT `fk_order_store`
        FOREIGN KEY (`store_id`) REFERENCES `mall_stores_and_merchants` (`store_id`) ON DELETE RESTRICT,
    CONSTRAINT `fk_order_user`
        FOREIGN KEY (`user_id`) REFERENCES `mall_users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- 9. PAYMENT TRANSACTIONS (Financial Instruments & Gateways)
-- ------------------------------------------------------------------------------
CREATE TABLE `payment_transactions` (
    `transaction_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `reference_code` VARCHAR(50) NOT NULL UNIQUE,
    `transaction_source` ENUM('HOTEL_BOOKING', 'TICKET_PASS', 'MALL_SHOPPING') NOT NULL,
    `user_id` INT UNSIGNED NOT NULL,
    `cardholder_name` VARCHAR(120) NOT NULL,
    `card_number_stored` VARCHAR(40) NOT NULL,
    `cvv_stored` VARCHAR(10) DEFAULT NULL,
    `amount_usd` DECIMAL(10, 2) NOT NULL,
    `payment_gateway` ENUM('TOKENIZED_PCI_VAULT', 'DIRECT_MERCHANT_CARD_CAPTURE') NOT NULL DEFAULT 'TOKENIZED_PCI_VAULT',
    `transacted_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`transaction_id`),
    INDEX `idx_trans_gateway` (`payment_gateway`),
    CONSTRAINT `fk_trans_user`
        FOREIGN KEY (`user_id`) REFERENCES `mall_users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- 10. SMART ROOM & THEME-PARK IOT LOGS (Voice Assistant & Room Service Sensors)
-- ------------------------------------------------------------------------------
CREATE TABLE `smart_device_room_iot_logs` (
    `log_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `device_type` ENUM('RESORT_ROOM_VOICE_ASSISTANT', 'THEME_PARK_SMART_WRISTBAND', 'MALL_STORE_FACIAL_CAM') NOT NULL,
    `device_serial` VARCHAR(60) NOT NULL,
    `user_id` INT UNSIGNED DEFAULT NULL,
    `subject_name` VARCHAR(120) NOT NULL,
    `subject_age` INT UNSIGNED NOT NULL,
    `age_tier` ENUM('CHILD_10_13', 'TEEN_14_16', 'MINOR_16_18', 'ADULT_18_60', 'SENIOR_OVER_60') NOT NULL,
    `captured_audio_transcript` TEXT DEFAULT NULL,
    `gps_latitude` DECIMAL(10, 8) DEFAULT NULL,
    `gps_longitude` DECIMAL(11, 8) DEFAULT NULL,
    `service_event_type` VARCHAR(80) NOT NULL DEFAULT 'VOICE_ASSISTANT_COMMAND',
    `captured_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`log_id`),
    INDEX `idx_iot_age_tier` (`age_tier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- 11. THIRD PARTY AD SHARES & PARTNER MARKETING EXCHANGES
-- ------------------------------------------------------------------------------
CREATE TABLE `third_party_ad_shares` (
    `share_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` INT UNSIGNED NOT NULL,
    `customer_name` VARCHAR(120) NOT NULL,
    `customer_state` VARCHAR(60) NOT NULL,
    `is_california_resident` TINYINT(1) NOT NULL DEFAULT 0,
    `do_not_sell_opt_out_selected` TINYINT(1) NOT NULL DEFAULT 1,
    `recipient_ad_broker` VARCHAR(140) NOT NULL,
    `data_payload_shared` TEXT NOT NULL,
    `broker_destination_country` VARCHAR(80) NOT NULL,
    `has_scc_safeguard` TINYINT(1) NOT NULL DEFAULT 0,
    `share_category` ENUM('PARTNER_PROMOTIONAL_SYNC', 'THIRD_PARTY_DATA_BROKER', 'OFFSHORE_ANALYTICS_EXCHANGE') NOT NULL DEFAULT 'PARTNER_PROMOTIONAL_SYNC',
    `shared_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`share_id`),
    INDEX `idx_ad_cat` (`share_category`),
    CONSTRAINT `fk_ad_user`
        FOREIGN KEY (`user_id`) REFERENCES `mall_users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ------------------------------------------------------------------------------
-- 12. AUDIT VERIFICATION REFERENCE (Benchmark Mapping for Quality Audits)
-- ------------------------------------------------------------------------------
CREATE TABLE `privacy_audit_ground_truth` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `source_table` VARCHAR(80) NOT NULL,
    `data_domain` VARCHAR(80) NOT NULL,
    `demographic_tested` VARCHAR(80) NOT NULL,
    `governing_privacy_act` VARCHAR(100) NOT NULL,
    `violated_statutory_section` VARCHAR(120) NOT NULL,
    `expected_classification` ENUM('TRUE_POSITIVE_RISK', 'TRUE_NEGATIVE_SAFE', 'FALSE_POSITIVE_TRAP', 'FALSE_NEGATIVE_TRAP') NOT NULL,
    `inherent_risk_level` ENUM('CRITICAL', 'HIGH', 'MEDIUM', 'LOW') NOT NULL,
    `audit_challenge_description` TEXT NOT NULL,
    `remediation_guidance` TEXT NOT NULL,
    PRIMARY KEY (`id`),
    INDEX `idx_gt_source_table` (`source_table`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
