-- =====================================================
-- QUICK UPDATE: Add event_date to events table
-- =====================================================
-- Copy and paste this into phpMyAdmin SQL tab or MySQL command line

-- Add the event_date column
ALTER TABLE `events` 
ADD COLUMN `event_date` DATE NULL AFTER `event_name`;

-- (Optional) Update existing events with sample dates
-- Modify the dates to match your actual event dates
UPDATE `events` SET `event_date` = '2024-10-05' WHERE `event_id` = 1; -- Symposium
UPDATE `events` SET `event_date` = '2024-06-15' WHERE `event_id` = 2; -- Kaadlawan Festival
UPDATE `events` SET `event_date` = '2024-09-28' WHERE `event_id` = 3; -- Araw ng Poblacion 3
UPDATE `events` SET `event_date` = '2024-08-12' WHERE `event_id` = 4; -- Linggo ng Kabataan

-- Verify the update
SELECT * FROM `events`;

