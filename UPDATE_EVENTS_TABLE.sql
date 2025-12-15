-- =====================================================
-- UPDATE EVENTS TABLE STRUCTURE
-- =====================================================
-- This script adds the event_date column to the events table
-- Run this in your MySQL/MariaDB database (phpMyAdmin SQL tab)

-- Step 1: Add the event_date column to existing events table
ALTER TABLE `events` 
ADD COLUMN `event_date` DATE NULL AFTER `event_name`;

-- Step 2: (Optional) Update existing events with dates
-- Uncomment and modify the dates below to match your actual event dates
UPDATE `events` SET `event_date` = '2024-10-05' WHERE `event_id` = 1; -- Symposium
UPDATE `events` SET `event_date` = '2024-06-15' WHERE `event_id` = 2; -- Kaadlawan Festival
UPDATE `events` SET `event_date` = '2024-09-28' WHERE `event_id` = 3; -- Araw ng Poblacion 3
UPDATE `events` SET `event_date` = '2024-08-12' WHERE `event_id` = 4; -- Linggo ng Kabataan

-- =====================================================
-- COMPLETE EVENTS TABLE STRUCTURE
-- =====================================================
-- After running the ALTER TABLE, your events table will have:

/*
CREATE TABLE `events` (
  `event_id` int(11) NOT NULL AUTO_INCREMENT,
  `event_name` varchar(100) DEFAULT NULL,
  `event_date` DATE NULL,
  PRIMARY KEY (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
*/

-- =====================================================
-- EVENTS TABLE ATTRIBUTES/COLUMNS
-- =====================================================
/*
Column Name      | Data Type        | Null | Default | Description
-----------------|------------------|------|---------|------------------
event_id         | int(11)          | NO   | AUTO    | Primary key, auto-increment
event_name       | varchar(100)     | YES  | NULL    | Name of the event
event_date       | DATE             | YES  | NULL    | Date when the event happens
*/

-- =====================================================
-- RELATED TABLES
-- =====================================================

-- event_program table (for event programs)
/*
CREATE TABLE `event_program` (
  `program_id` int(11) NOT NULL AUTO_INCREMENT,
  `event_id` int(11) DEFAULT NULL,
  `program` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`program_id`),
  KEY `Event_ID` (`event_id`),
  CONSTRAINT `event_program_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
*/

-- event_participations table (for participants)
/*
CREATE TABLE `event_participations` (
  `event_participation_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `resident_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `program_id` int(11) NOT NULL,
  `date_participated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`event_participation_id`),
  KEY `Resident_ID` (`resident_id`),
  KEY `Event_ID` (`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
*/

-- =====================================================
-- VERIFICATION QUERY
-- =====================================================
-- Run this to verify the table structure after update:
-- DESCRIBE events;

-- Or to see all columns:
-- SHOW COLUMNS FROM events;

