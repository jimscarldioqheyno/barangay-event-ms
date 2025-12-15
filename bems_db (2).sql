-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 14, 2025 at 03:57 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bems_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `cfag`
--

CREATE TABLE `cfag` (
  `cfag_id` int(11) NOT NULL,
  `status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cfag_members`
--

CREATE TABLE `cfag_members` (
  `id` int(11) NOT NULL,
  `resident_id` int(11) DEFAULT NULL,
  `position` varchar(100) DEFAULT NULL,
  `skills` text DEFAULT NULL,
  `certifications` text DEFAULT NULL,
  `availability` text DEFAULT NULL,
  `emergency_contact` varchar(20) DEFAULT NULL,
  `blood_type` varchar(10) DEFAULT NULL,
  `medical_conditions` text DEFAULT NULL,
  `date_joined` date DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` varchar(50) NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cfag_members`
--

INSERT INTO `cfag_members` (`id`, `resident_id`, `position`, `skills`, `certifications`, `availability`, `emergency_contact`, `blood_type`, `medical_conditions`, `date_joined`, `notes`, `created_at`, `updated_at`, `status`) VALUES
(2, 3, 'Communications Officer', NULL, NULL, NULL, '0977213256', 'A+', 'Diabetes type 2', '2025-08-04', NULL, '2025-12-11 04:34:17', '2025-12-11 05:05:17', 'active'),
(3, 2, 'Firefighter', '[\"Urban Search & Rescue\", \"Radio Communication\"]', '[\"Hazardous Materials Awareness\"]', NULL, '0984948491', 'AB+', 'Diabetes type 2', '2025-11-11', 'Completed advanced training in 2023', '2025-12-11 04:34:17', '2025-12-11 07:24:22', 'inactive'),
(4, 1, 'First Aid Responder', '[\"First Aid\", \"Radio Communication\"]', '[\"Water Rescue Technician\"]', '[\"24/7\"]', '0936031367', 'O-', 'Diabetes type 2', '2023-09-07', NULL, '2025-12-11 04:34:17', '2025-12-11 05:05:17', 'active'),
(6, 19, 'Team Leader', '[\"CPR\"]', '[\"EMT-Basic\"]', '[\"Evenings\",\"Weekends\"]', '0948492853', 'B-', '', '2025-05-27', '', '2025-12-11 04:34:17', '2025-12-13 17:42:13', 'active'),
(7, 213, 'First Aid Responder', '[\"First Aid\",\"Disaster Management\"]', '[\"First Aid Certified\"]', '[\"Weekdays\"]', '092132435465', 'B+', '', '2025-12-11', '', '2025-12-11 07:23:53', '2025-12-11 07:24:10', 'active'),
(8, 130, 'Volunteer', '[\"Water Rescue\"]', '[\"Water Rescue Technician\"]', '[\"On-Call\"]', '09123434414', 'A-', '', '2025-12-10', '', '2025-12-11 07:25:16', '2025-12-11 07:58:31', 'active'),
(9, 214, 'Team Leader', '[\"First Aid\"]', '[\"First Aid Certified\"]', '[\"Weekdays\"]', '09897978975', 'B-', '', '2025-12-10', '', '2025-12-11 07:27:48', '2025-12-11 07:58:26', 'active'),
(10, 215, 'Logistics Officer', '[\"Radio Communication\"]', '[\"Hazardous Materials Awareness\"]', '[\"Weekdays\"]', '09484654875', 'AB+', '', '2025-12-10', '', '2025-12-11 07:28:50', '2025-12-13 17:41:59', 'active');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `event_id` int(11) NOT NULL,
  `event_name` varchar(100) DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `venue_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`event_id`, `event_name`, `event_date`, `venue_id`) VALUES
(1, 'Symposium', '2024-10-05', 6),
(2, 'Kaadlawan Festival', '2024-06-15', 2),
(3, 'Araw ng Poblacion 3', '2024-09-28', 4),
(4, 'Linggo ng Kabataan', '2024-08-12', 1);

-- --------------------------------------------------------

--
-- Table structure for table `event_participations`
--

CREATE TABLE `event_participations` (
  `event_participation_id` bigint(20) UNSIGNED NOT NULL,
  `resident_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `program_id` int(11) NOT NULL,
  `date_participated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event_participations`
--

INSERT INTO `event_participations` (`event_participation_id`, `resident_id`, `event_id`, `program_id`, `date_participated`) VALUES
(201, 1, 1, 15, '2025-05-19 09:45:05'),
(202, 23, 2, 2, '2025-05-19 09:52:12'),
(203, 3, 3, 7, '2025-05-19 09:47:11'),
(204, 4, 4, 12, '2025-05-19 09:38:01'),
(205, 5, 1, 16, '2025-05-19 09:45:09'),
(206, 6, 2, 2, '2025-05-18 20:39:40'),
(207, 7, 3, 7, '2025-05-19 09:47:09'),
(208, 8, 4, 11, '2025-05-19 09:42:54'),
(209, 9, 1, 15, '2025-05-19 09:45:15'),
(210, 10, 2, 1, '2025-05-18 20:39:40'),
(211, 11, 3, 9, '2025-05-19 09:51:02'),
(212, 12, 4, 11, '2025-05-19 09:43:05'),
(213, 13, 1, 16, '2025-05-19 09:45:18'),
(214, 14, 2, 3, '2025-05-18 20:39:40'),
(215, 15, 3, 8, '2025-05-19 09:47:14'),
(216, 16, 4, 13, '2025-05-19 09:43:11'),
(217, 17, 1, 17, '2025-05-19 09:45:22'),
(218, 18, 2, 4, '2025-05-18 20:39:40'),
(219, 19, 3, 8, '2025-05-19 09:47:26'),
(220, 20, 4, 10, '2025-05-19 09:50:12'),
(221, 21, 1, 18, '2025-05-19 09:45:25'),
(222, 22, 2, 1, '2025-05-18 20:39:40'),
(223, 23, 3, 8, '2025-05-19 09:47:21'),
(224, 24, 4, 12, '2025-05-19 09:43:15'),
(225, 25, 1, 18, '2025-05-19 09:45:29'),
(226, 26, 2, 4, '2025-05-19 09:48:52'),
(227, 27, 3, 9, '2025-05-18 20:41:52'),
(228, 28, 4, 13, '2025-05-19 09:43:30'),
(229, 29, 1, 17, '2025-05-19 09:45:32'),
(230, 30, 2, 4, '2025-05-19 09:48:56'),
(231, 31, 3, 9, '2025-05-18 20:41:52'),
(232, 32, 4, 14, '2025-05-19 09:43:34'),
(233, 33, 1, 18, '2025-05-19 09:45:35'),
(234, 34, 2, 3, '2025-05-19 09:49:01'),
(235, 35, 3, 9, '2025-05-19 09:47:38'),
(236, 36, 4, 13, '2025-05-19 09:43:37'),
(237, 37, 1, 18, '2025-05-19 09:45:38'),
(238, 38, 2, 3, '2025-05-19 09:49:04'),
(239, 39, 3, 8, '2025-05-19 09:47:41'),
(240, 40, 4, 14, '2025-05-19 09:43:42'),
(241, 41, 1, 16, '2025-05-19 09:45:42'),
(242, 42, 2, 5, '2025-05-18 20:41:52'),
(243, 43, 3, 8, '2025-05-19 09:47:45'),
(244, 44, 4, 12, '2025-05-19 09:43:48'),
(245, 45, 1, 18, '2025-05-19 09:45:45'),
(246, 46, 2, 3, '2025-05-19 09:49:09'),
(247, 47, 3, 6, '2025-05-18 20:41:52'),
(248, 48, 4, 12, '2025-05-19 09:50:28'),
(249, 49, 1, 18, '2025-05-19 09:45:49'),
(250, 50, 2, 4, '2025-05-19 09:49:12'),
(251, 51, 3, 6, '2025-05-18 20:43:21'),
(252, 52, 4, 13, '2025-05-19 09:43:52'),
(253, 53, 1, 16, '2025-05-19 09:45:51'),
(254, 54, 2, 5, '2025-05-19 09:49:16'),
(255, 55, 3, 7, '2025-05-18 20:43:21'),
(256, 56, 4, 14, '2025-05-19 09:43:56'),
(257, 57, 1, 17, '2025-05-19 09:45:54'),
(258, 58, 2, 5, '2025-05-19 09:49:19'),
(259, 59, 3, 7, '2025-05-18 20:43:21'),
(260, 60, 4, 14, '2025-05-19 09:44:02'),
(261, 61, 1, 16, '2025-05-19 09:45:58'),
(262, 62, 2, 1, '2025-05-19 09:49:23'),
(263, 63, 3, 7, '2025-05-18 20:43:21'),
(264, 64, 4, 14, '2025-05-19 09:44:30'),
(265, 65, 1, 16, '2025-05-19 09:46:01'),
(266, 66, 2, 1, '2025-05-19 09:49:25'),
(267, 67, 3, 7, '2025-05-18 20:43:21'),
(268, 68, 4, 14, '2025-05-19 09:44:33'),
(269, 69, 1, 16, '2025-05-19 09:46:03'),
(270, 70, 2, 1, '2025-05-19 09:49:28'),
(271, 71, 3, 8, '2025-05-18 20:43:21'),
(272, 72, 4, 14, '2025-05-19 09:44:37'),
(273, 73, 1, 17, '2025-05-19 09:46:07'),
(274, 74, 2, 1, '2025-05-19 09:49:31'),
(275, 75, 3, 8, '2025-05-18 20:43:21'),
(276, 76, 4, 13, '2025-05-19 09:44:40'),
(277, 77, 1, 17, '2025-05-19 09:46:10'),
(278, 78, 2, 3, '2025-05-19 09:49:33'),
(279, 79, 3, 8, '2025-05-19 09:48:12'),
(280, 80, 4, 11, '2025-05-18 20:45:22'),
(281, 81, 1, 17, '2025-05-19 09:46:46'),
(282, 82, 2, 2, '2025-05-19 09:49:38'),
(283, 83, 3, 6, '2025-05-19 09:48:17'),
(284, 84, 4, 11, '2025-05-18 20:45:23'),
(285, 85, 1, 17, '2025-05-19 09:46:49'),
(286, 86, 2, 2, '2025-05-19 09:49:41'),
(287, 87, 3, 8, '2025-05-19 09:48:19'),
(288, 88, 4, 11, '2025-05-18 20:45:23'),
(289, 89, 1, 16, '2025-05-19 09:46:52'),
(290, 90, 2, 3, '2025-05-19 09:49:44'),
(291, 91, 3, 8, '2025-05-19 09:48:22'),
(292, 92, 4, 11, '2025-05-18 20:45:23'),
(293, 93, 1, 18, '2025-05-19 09:46:55'),
(294, 94, 2, 4, '2025-05-19 09:49:47'),
(295, 95, 3, 7, '2025-05-19 09:48:28'),
(296, 96, 4, 13, '2025-05-19 09:44:53'),
(297, 97, 1, 17, '2025-05-19 09:46:58'),
(298, 98, 2, 3, '2025-05-19 09:49:49'),
(299, 99, 3, 8, '2025-05-19 09:48:25'),
(303, 1, 3, 6, '2025-05-19 12:17:35'),
(304, 210, 1, 15, '2025-05-19 12:55:02'),
(305, 210, 4, 11, '2025-05-19 12:55:24'),
(310, 216, 7, 25, '2025-12-12 20:21:23');

-- --------------------------------------------------------

--
-- Table structure for table `event_program`
--

CREATE TABLE `event_program` (
  `program_id` int(11) NOT NULL,
  `event_id` int(11) DEFAULT NULL,
  `program` varchar(255) DEFAULT NULL,
  `venue_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event_program`
--

INSERT INTO `event_program` (`program_id`, `event_id`, `program`, `venue_id`) VALUES
(1, 2, 'Festival Dance', 2),
(2, 2, 'Sports Events', 2),
(3, 2, 'Mr. and Ms. Villa', 2),
(4, 2, 'Battle of the bands', 2),
(5, 2, 'Singing competitions', 2),
(6, 3, 'Community Clean-up', 4),
(7, 3, 'Sports Competitions', 4),
(8, 3, 'Esports Competitions', 4),
(9, 3, 'Mr. and Ms. Pob3', 4),
(10, 4, 'Mr. and Ms. LNK', 1),
(11, 4, 'Talent Show', 1),
(12, 4, 'Cheerdance', 1),
(13, 4, 'Esports Competitions', 1),
(14, 4, 'Sports Competitions', 1),
(15, 1, 'Health Awareness', 6),
(16, 1, 'Disaster Preparedness', 6),
(17, 1, 'Say No To Drugs Seminar', 6),
(18, 1, 'Teenage Pregnancy Awareness', 6);

-- --------------------------------------------------------

--
-- Table structure for table `residents`
--

CREATE TABLE `residents` (
  `resident_id` int(11) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `birthdate` date DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `zone` varchar(255) DEFAULT NULL,
  `contact` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role_id` int(11) DEFAULT NULL,
  `is_pwd` tinyint(1) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `pwd_category` varchar(100) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `events_joined` text DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `residents`
--

INSERT INTO `residents` (`resident_id`, `first_name`, `last_name`, `age`, `birthdate`, `gender`, `zone`, `contact`, `email`, `role_id`, `is_pwd`, `is_active`, `pwd_category`, `remarks`, `events_joined`) VALUES
(1, 'REALLA ANN', 'BADILLA', 25, '2000-03-13', 'Female', 'Zone 6', '09827452390', 'realla ann.badilla35@gmail.com', 1, 0, 1, NULL, NULL, ''),
(2, 'REX AREN', 'BADILLA', 21, '2004-08-22', 'Male', 'Zone 6', '09167851870', 'rex aren.badilla670@gmail.com', 2, 0, 1, NULL, NULL, ''),
(3, 'JONARD', 'DAGOMBOY', 18, '2007-01-20', 'Male', 'Zone 6', '09956902209', 'jonard.dagomboy246@gmail.com', 0, 0, 1, NULL, NULL, ''),
(4, 'DIORENE', 'MAGARAO', 25, '2000-07-12', 'Female', 'Zone 6', '09580955461', 'diorene.magarao222@gmail.com', 0, 0, 1, NULL, NULL, ''),
(5, 'JOCHEL JAMES', 'DESIERTO', 19, '2006-08-22', 'Male', 'Zone 6', '09834070708', 'jochel james.desierto371@gmail.com', 0, 0, 1, NULL, NULL, ''),
(6, 'JEHO JAMES', 'QLOTZ', 15, '2010-01-01', 'MALE', 'Zone 3', '09527487186', 'jeho james.qlotz191@gmail.com', 0, 0, 1, NULL, NULL, ''),
(7, 'DARYL', 'MAGOZANG', 19, '2006-12-15', 'MALE', 'Zone 3', '09935223834', 'daryl.magozang841@gmail.com', 0, 0, 1, NULL, NULL, ''),
(8, 'SHEILA MEA', 'BALAOD', 18, '2007-10-17', 'FEMALE', 'Zone 3', '09293657638', 'sheila mea.balaod632@gmail.com', 0, 0, 1, NULL, NULL, ''),
(9, 'ARCHER', 'HAMRE', 28, '1997-07-21', 'MALE', 'Zone 3', '09362616717', 'archer.hamre639@gmail.com', 0, 0, 1, NULL, NULL, ''),
(10, 'JEMRIE', 'BACUS', 17, '2008-02-13', 'MALE', 'Zone 3', '09832110700', 'jemrie.bacus300@gmail.com', 0, 0, 1, NULL, NULL, ''),
(11, 'APRIL MAE', 'HERRERA', 20, '2005-10-18', 'Female', 'Zone 3', '09272703377', 'april mae.herrera582@gmail.com', 0, 0, 1, NULL, NULL, ''),
(12, 'JHNIEL', 'TORRECAPA', 25, '2000-10-27', 'MALE', 'Zone 3', '09567184813', 'jhniel.torrecapa12@gmail.com', 0, 0, 1, NULL, NULL, ''),
(13, 'JEWARI ANN', 'HERRERA', 30, '1995-05-08', 'FEMALE', 'Zone 3', '09117813964', 'jewari ann.herrera316@gmail.com', 2, 0, 1, NULL, NULL, ''),
(14, 'CHRISTINE ROSE', 'HERRERA', 29, '1996-01-09', 'FEMALE', 'Zone 3', '09587515406', 'christine rose.herrera541@gmail.com', 0, 0, 1, NULL, NULL, ''),
(15, 'RP JUN', 'DABLO', 20, '2005-06-14', 'MALE', 'Zone 3', '09684135168', 'rp jun.dablo760@gmail.com', 0, 0, 1, NULL, NULL, ''),
(16, 'CHRISTOPHER', 'HERRERA', 30, '1995-01-18', 'MALE', 'Zone 3', '09658129651', 'christopher.herrera175@gmail.com', 2, 0, 1, NULL, NULL, ''),
(17, 'LEONEL AMA', 'BACUS', 17, '2008-02-22', 'MALE', 'Zone 3', '09238242776', 'leonel ama.bacus596@gmail.com', 0, 0, 1, NULL, NULL, ''),
(18, 'GUINEFEL', 'BACUS', 24, '2001-05-16', 'FEMALE', 'Zone 3', '09916824959', 'guinefel.bacus454@gmail.com', 0, 0, 1, NULL, NULL, ''),
(19, 'KIM ANGELA', 'BACUS', 20, '2005-09-25', 'Female', 'Zone 3', '09169396492', 'kim angela.bacus486@gmail.com', 0, 0, 1, '', '', ''),
(20, 'CHEZONY KLEINON', 'ALGONDRAS', 15, '2010-03-17', 'FEMALE', 'Zone 3', '09696507611', 'chezony kleinon.algondras67@gmail.com', 0, 0, 1, NULL, NULL, ''),
(21, 'JAY LEIJO', 'AGPALISAN', 23, '2002-04-17', 'MALE', 'Zone 3', '09174348607', 'jay leijo.agpalisan877@gmail.com', 0, 0, 1, NULL, NULL, ''),
(22, 'APRIL ROSE', 'DABLO', 28, '1997-01-17', 'FEMALE', 'Zone 3', '09482220232', 'april rose.dablo186@gmail.com', 0, 0, 1, NULL, NULL, ''),
(23, 'HARA JAYLYN', 'QUEMADO', 16, '2009-10-03', 'FEMALE', 'Zone 3', '09888055366', 'hara jaylyn.quemado300@gmail.com', 0, 0, 1, NULL, NULL, ''),
(24, 'MYSCHIEL MAE', 'DABLO', 16, '2009-03-17', 'FEMALE', 'Zone 3', '09193616162', 'myschiel mae.dablo941@gmail.com', 0, 0, 1, NULL, NULL, ''),
(25, 'JONNEL', 'SACASIAN', 15, '2010-06-14', 'MALE', 'Zone 3', '09903914740', 'jonnel.sacasian805@gmail.com', 2, 0, 1, NULL, NULL, ''),
(26, 'JERALD HAZE', 'SOLVER', 18, '2007-01-22', 'MALE', 'Zone 3', '09238725241', 'jerald haze.solver202@gmail.com', 0, 0, 1, NULL, NULL, ''),
(27, 'CHELANN', 'BALAOD', 18, '2007-09-07', 'FEMALE', 'Zone 3', '09181882015', 'chelann.balaod595@gmail.com', 0, 0, 1, NULL, NULL, ''),
(28, 'JUN PREYL', 'BALAOD', 19, '2006-01-13', 'MALE', 'Zone 3', '09993234381', 'jun preyl.balaod369@gmail.com', 0, 0, 1, NULL, NULL, ''),
(29, 'JAMES ARMAND', 'SOLVER', 22, '2003-03-18', 'MALE', 'Zone 3', '09720525888', 'james armand.solver63@gmail.com', 0, 0, 1, NULL, NULL, ''),
(30, 'JOAN', 'BALAOD', 20, '2005-06-15', 'FEMALE', 'Zone 3', '09522926325', 'joan.balaod207@gmail.com', 2, 0, 1, NULL, NULL, ''),
(31, 'MARIA ESTELLA', 'AMIT', 21, '2004-02-07', 'FEMALE', 'Zone 3', '09353053990', 'maria estella.amit848@gmail.com', 0, 0, 1, NULL, NULL, ''),
(32, 'JOJERT', 'HINAUTAN', 24, '2001-09-28', 'MALE', 'Zone 3', '09996491002', 'jojert.hinautan621@gmail.com', 0, 0, 1, NULL, NULL, ''),
(33, 'SWEARJEAN', 'AMIT', 17, '2008-08-05', 'FEMALE', 'Zone 3', '09223293069', 'swearjean.amit558@gmail.com', 0, 0, 1, NULL, NULL, ''),
(34, 'HONEYGLEN', 'URSAL', 18, '2007-12-08', 'FEMALE', 'Zone 3', '09726992366', 'honeyglen.ursal928@gmail.com', 0, 0, 1, NULL, NULL, ''),
(35, 'JAMAICA', 'URSAL', 19, '2006-06-18', 'FEMALE', 'Zone 3', '09165082650', 'jamaica.ursal968@gmail.com', 0, 0, 1, NULL, NULL, ''),
(36, 'ELIZA JOY', 'NARCISO', 16, '2009-08-08', 'FEMALE', 'Zone 3', '09344436180', 'eliza joy.narciso57@gmail.com', 0, 0, 1, NULL, NULL, ''),
(37, 'NATHAN JAMES', 'FLORES', 28, '1997-06-13', 'MALE', 'Zone 3', '09226932978', 'nathan james.flores380@gmail.com', 0, 0, 1, NULL, NULL, ''),
(38, 'SEAN MICHAEL', 'HAMRE', 18, '2007-11-05', 'MALE', 'Zone 3', '09901356379', 'sean michael.hamre728@gmail.com', 0, 0, 1, NULL, NULL, ''),
(39, 'MEICHEL', 'LALUSA', 15, '2010-01-26', 'FEMALE', 'Zone 3', '09125982990', 'meichel.lalusa501@gmail.com', 0, 0, 1, NULL, NULL, ''),
(40, 'REY BENJARD', 'BADILLA', 16, '2009-05-28', 'MALE', 'Zone 3', '09525845840', 'rey benjard.badilla324@gmail.com', 0, 0, 1, NULL, NULL, ''),
(41, 'CHRISTIAN MARK', 'ANTOQUENA', 19, '2006-12-21', 'MALE', 'Zone 3', '09351280259', 'christian mark.antoquena116@gmail.com', 0, 0, 1, NULL, NULL, ''),
(42, 'ASHLEY', 'MACAPAGAL', 18, '2007-10-24', 'FEMALE', 'Zone 3', '09978863804', 'ashley.macapagal610@gmail.com', 0, 0, 1, NULL, NULL, ''),
(43, 'DANELCA JOY', 'ANTOQUENA', 20, '2005-09-07', 'FEMALE', 'Zone 3', '09140478272', 'danelca joy.antoquena703@gmail.com', 0, 0, 1, NULL, NULL, ''),
(44, 'ELEIGIO', 'ANTOQUENA', 22, '2003-12-04', 'MALE', 'Zone 3', '09365799975', 'eleigio.antoquena683@gmail.com', 0, 0, 1, NULL, NULL, ''),
(45, 'KENT JHON', 'BEDRON', 25, '2000-10-12', 'MALE', 'Zone 3', '09407565085', 'kent jhon.bedron307@gmail.com', 0, 0, 1, NULL, NULL, ''),
(46, 'JOHN MIKAEL', 'PADOR', 25, '2000-09-08', 'MALE', 'Zone 3', '09840425531', 'john mikael.pador486@gmail.com', 0, 0, 1, NULL, NULL, ''),
(47, 'MARIEANTETH', 'DICOY', 27, '1998-04-17', 'FEMALE', 'Zone 3', '09179432428', 'marieanteth.dicoy511@gmail.com', 0, 0, 1, NULL, NULL, ''),
(48, 'MARIBETH', 'DICOY', 24, '2001-01-17', 'FEMALE', 'Zone 3', '09975885577', 'maribeth.dicoy96@gmail.com', 0, 0, 1, NULL, NULL, ''),
(49, 'DHO JAY', 'ENTERINA', 19, '2006-10-07', 'MALE', 'Zone 3', '09641130626', 'dho jay.enterina947@gmail.com', 0, 0, 1, NULL, NULL, ''),
(50, 'RENEBOY', 'SOLVER', 17, '2008-09-23', 'MALE', 'Zone 3', '09177996429', 'reneboy.solver450@gmail.com', 0, 0, 1, NULL, NULL, ''),
(51, 'ROSE ANN', 'SOLVER', 18, '2007-11-05', 'FEMALE', 'Zone 3', '09666590295', 'rose ann.solver407@gmail.com', 0, 0, 1, NULL, NULL, ''),
(52, 'RECHEL ROSE', 'ABOC', 22, '2003-02-05', 'FEMALE', 'Zone 3', '09898962216', 'rechel rose.aboc687@gmail.com', 0, 0, 1, NULL, NULL, ''),
(53, 'RENZO', 'BADILLA', 23, '2002-06-23', 'MALE', 'Zone 3', '09595040223', 'renzo.badilla215@gmail.com', 0, 0, 1, NULL, NULL, ''),
(54, 'ALBERTO JR.', 'ROMORICA', 26, '1999-07-11', 'MALE', 'Zone 3', '09178314495', 'alberto jr..romorica13@gmail.com', 0, 0, 1, NULL, NULL, ''),
(55, 'RECA MAE', 'ABOC', 20, '2005-03-22', 'FEMALE', 'Zone 3', '09806451833', 'reca mae.aboc419@gmail.com', 0, 0, 1, NULL, NULL, ''),
(56, 'MARILON', 'BENTULAN', 18, '2007-04-09', 'MALE', 'Zone 3', '09697315708', 'marilon.bentulan60@gmail.com', 0, 0, 1, NULL, NULL, ''),
(57, 'MARVIN', 'BENTULAN', 20, '2005-07-25', 'MALE', 'Zone 3', '09967223072', 'marvin.bentulan42@gmail.com', 0, 0, 1, NULL, NULL, ''),
(58, 'MARY MARGARETTE', 'BENTULAN', 17, '2008-09-24', 'FEMALE', 'Zone 3', '09844168261', 'mary margarette.bentulan32@gmail.com', 0, 0, 1, NULL, NULL, ''),
(59, 'MECHEL', 'LLAUSAS', 16, '2009-02-06', 'FEMALE', 'Zone 3', '09319172120', 'mechel.llausas33@gmail.com', 0, 0, 1, NULL, NULL, ''),
(60, 'REY BERNARD', 'BADILLA HORCERADA', 16, '2009-07-08', 'MALE', 'Zone 3', '09763355845', 'rey bernard.badilla horcerada69@gmail.com', 0, 0, 1, NULL, NULL, ''),
(61, 'ROGER JR', 'MEDALLO', 24, '2001-07-03', 'MALE', 'Zone 3', '09959262893', 'roger jr.medallo246@gmail.com', 0, 0, 1, NULL, NULL, ''),
(62, 'MERIAM', 'LOOD', 31, '1994-09-10', 'FEMALE', 'Zone 3', '09606246958', 'meriam.lood23@gmail.com', 2, 0, 1, NULL, NULL, ''),
(63, 'FLORDELIZ', 'LOOD', 28, '1997-07-20', 'FEMALE', 'Zone 3', '09953446140', 'flordeliz.lood378@gmail.com', 0, 0, 1, NULL, NULL, ''),
(64, 'ARA BELLA GRACE', 'LABADAN', 21, '2004-11-08', 'FEMALE', 'Zone 3', '09148489853', 'ara bella grace.labadan820@gmail.com', 0, 0, 1, NULL, NULL, ''),
(65, 'MIKE ANGELO', 'CABANEZ', 21, '2004-09-16', 'MALE', 'Zone 3', '09482110872', 'mike angelo.cabanez970@gmail.com', 0, 0, 1, NULL, NULL, ''),
(66, 'RIGO ALBRIN', 'MAINIT', 27, '1998-10-13', 'MALE', 'Zone 3', '09965084828', 'rigo albrin.mainit387@gmail.com', 0, 0, 1, NULL, NULL, ''),
(67, 'CRESTY NICHOL', 'PACANA', 17, '2008-10-14', 'FEMALE', 'Zone 3', '09579091554', 'cresty nichol.pacana28@gmail.com', 0, 0, 1, NULL, NULL, ''),
(68, 'JOVEN', 'BURAY', 19, '2006-02-02', 'MALE', 'Zone 3', '09800203314', 'joven.buray980@gmail.com', 0, 0, 1, NULL, NULL, ''),
(69, 'JASMIN', 'ABRUEGUENA', 25, '2000-12-21', 'FEMALE', 'Zone 3', '09363741937', 'jasmin.abrueguena815@gmail.com', 0, 0, 1, NULL, NULL, ''),
(70, 'ALEXA', 'BABICAN', 25, '2000-08-03', 'FEMALE', 'Zone 3', '09218099772', 'alexa.babican135@gmail.com', 0, 0, 1, NULL, NULL, ''),
(71, 'MARJUN JR.', 'AMIT', 19, '2006-07-09', 'MALE', 'Zone 3', '09799273077', 'marjun jr..amit232@gmail.com', 0, 0, 1, NULL, NULL, ''),
(72, 'ROMEL', 'TIMAYNON', 26, '1999-11-18', 'MALE', 'Zone 3', '09542066098', 'romel.timaynon757@gmail.com', 0, 0, 1, NULL, NULL, ''),
(73, 'RHONA JANE', 'BASALAN', 23, '2002-05-06', 'FEMALE', 'Zone 3', '09212511285', 'rhona jane.basalan88@gmail.com', 0, 0, 1, NULL, NULL, ''),
(74, 'JOHN CARLO', 'ZAYAS', 21, '2004-09-02', 'MALE', 'Zone 3', '09236358160', 'john carlo.zayas169@gmail.com', 0, 0, 1, NULL, NULL, ''),
(75, 'JEAN MIKAH', 'BACUS', 19, '2006-01-07', 'FEMALE', 'Zone 3', '09444256973', 'jean mikah.bacus583@gmail.com', 0, 0, 1, NULL, NULL, ''),
(76, 'JOHNRICO', 'BACUS', 20, '2005-12-05', 'MALE', 'Zone 3', '09512210413', 'johnrico.bacus409@gmail.com', 0, 0, 1, NULL, NULL, ''),
(77, 'WINNIE CA MAE', 'BACUS', 19, '2006-11-26', 'FEMALE', 'Zone 3', '09228281175', 'winnie ca mae.bacus296@gmail.com', 0, 0, 1, NULL, NULL, ''),
(78, 'RENEBOY', 'FELECIANO', 16, '2009-11-23', 'MALE', 'Zone 3', '09404774665', 'reneboy.feleciano252@gmail.com', 0, 0, 1, NULL, NULL, ''),
(79, NULL, 'FELECIANO', 27, '1998-05-10', 'MALE', 'Zone 3', '09339029828', NULL, 0, 0, 1, NULL, NULL, ''),
(80, 'KENT JAYBERD', 'BERDON', 16, '2009-09-12', 'MALE', 'Zone 3', '09380825172', 'kent jayberd.berdon373@gmail.com', 0, 0, 1, NULL, NULL, ''),
(81, 'KEN ROXENNE', 'BERDON', 19, '2006-12-15', 'FEMALE', 'Zone 3', '09787036406', 'ken roxenne.berdon109@gmail.com', 0, 0, 1, NULL, NULL, ''),
(82, 'KENT JUNBERD', 'GALAN', 16, '2009-09-05', 'MALE', 'Zone 3', '09892706539', 'kent junberd.galan427@gmail.com', 0, 0, 1, NULL, NULL, ''),
(83, 'JODIE ANN', 'VEGA', 17, '2008-08-19', 'FEMALE', 'Zone 3', '09202423508', 'jodie ann.vega807@gmail.com', 0, 0, 1, NULL, NULL, ''),
(84, 'JUDY ANN', 'BERDON', 17, '2008-06-05', 'FEMALE', 'Zone 3', '09933997949', 'judy ann.berdon755@gmail.com', 0, 0, 1, NULL, NULL, ''),
(85, NULL, 'LOMONGGO', 27, '1998-06-26', 'FEMALE', 'Zone 3', '09362719251', NULL, 0, 0, 1, NULL, NULL, ''),
(86, 'DESIREE', 'HORCERADA', 19, '2006-02-21', 'FEMALE', 'Zone 3', '09711602437', 'desiree.horcerada356@gmail.com', 0, 0, 1, NULL, NULL, ''),
(87, 'BABE LYCA', 'CADALIN', 26, '1999-06-28', 'FEMALE', 'Zone 3', '09569854459', 'babe lyca.cadalin515@gmail.com', 0, 0, 1, NULL, NULL, ''),
(88, 'APRIL ROSE', 'ALBARINA', 25, '2000-07-25', 'FEMALE', 'Zone 3', '09614465011', 'april rose.albarina509@gmail.com', 0, 0, 1, NULL, NULL, ''),
(89, 'REGINE', 'HAMBRE', 25, '2000-10-05', 'MALE', 'Zone 3', '09362761707', 'regine.hambre0@gmail.com', 0, 0, 1, NULL, NULL, ''),
(90, 'PAUL RICHARD', 'BASALAN', 30, '1995-07-05', 'MALE', 'Zone 3', '09770413532', 'paul richard.basalan474@gmail.com', 2, 0, 1, NULL, NULL, ''),
(91, 'ERICH SUZAINE', 'CADALIN', 20, '2005-03-14', 'FEMALE', 'Zone 3', '09863782564', 'erich suzaine.cadalin369@gmail.com', 0, 0, 1, NULL, NULL, ''),
(92, 'BRYAN', 'ATULAN', 28, '1997-10-15', 'MALE', 'Zone 3', '09107672256', 'bryan.atulan423@gmail.com', 0, 0, 1, NULL, NULL, ''),
(93, 'TRESHA MAE', 'BASALAN', 24, '2001-04-27', 'FEMALE', 'Zone 3', '09547013612', 'tresha mae.basalan11@gmail.com', 0, 0, 1, NULL, NULL, ''),
(94, 'ZEWELLOYD', 'REDONDO', 19, '2006-10-28', 'MALE', 'Zone 3', '09512051324', 'zewelloyd.redondo786@gmail.com', 0, 0, 1, NULL, NULL, ''),
(95, 'Ruben', 'Navacilla', 29, '1996-08-02', 'Male', 'Zone 3', '09819215810', 'ruben.navacilla897@gmail.com', 0, 0, 1, NULL, NULL, ''),
(96, 'Jesie', 'Hallazgo', 15, '2010-06-05', 'Male', 'Zone 3', '09659925107', 'jesie.hallazgo128@gmail.com', 0, 0, 1, NULL, NULL, ''),
(97, 'Je Izel', 'Emata', 23, '2002-06-24', 'Female', 'Zone 3', '09741978133', 'je izel.emata948@gmail.com', 0, 0, 1, NULL, NULL, ''),
(98, 'Jessa', 'Emata', 21, '2004-11-19', 'Female', 'Zone 3', '09730115372', 'jessa.emata357@gmail.com', 0, 0, 1, NULL, NULL, ''),
(99, 'Kharl Vincent', 'Salapang', 15, '2010-09-17', 'Male', 'Zone 3', '09424642490', 'kharl vincent.salapang943@gmail.com', 0, 0, 1, NULL, NULL, ''),
(100, 'Earl Jhoana', 'Labrador', 16, '2009-10-10', 'Male', 'Zone 3', '09732866361', 'earl jhoana.labrador644@gmail.com', 0, 0, 1, NULL, NULL, ''),
(101, 'Cyrus II', 'Valcueba', 20, '2005-04-07', 'Male', 'Zone 3', '09490404362', 'cyrus ii.valcueba391@gmail.com', 0, 0, 1, NULL, NULL, ''),
(102, 'John Harley', 'Moreno', 15, '2010-06-13', 'Male', 'Zone 3', '09153422754', 'john harley.moreno25@gmail.com', 0, 0, 1, NULL, NULL, ''),
(103, 'Eddie', 'Escatron', 17, '2008-12-12', 'Male', 'Zone 3', '09995900715', 'eddie.escatron951@gmail.com', 0, 0, 1, NULL, NULL, ''),
(104, 'Dexter', 'Lomopog', 17, '2008-03-20', 'Male', 'Zone 3', '09819235340', 'dexter.lomopog681@gmail.com', 0, 0, 1, NULL, NULL, ''),
(105, 'Drexler', 'Dagasuhan', 17, '2008-12-23', 'Male', 'Zone 3', '09108474583', 'drexler.dagasuhan554@gmail.com', 0, 0, 1, NULL, NULL, ''),
(106, 'Oliver III', 'Gomez', 17, '2008-01-21', 'Male', 'Zone 3', '09684666924', 'oliver iii.gomez725@gmail.com', 0, 0, 1, NULL, NULL, ''),
(107, 'Jem Francis', 'Valcueba', 14, '2011-08-01', 'Male', 'Zone 3', '09297910897', 'jem francis.valcueba963@gmail.com', 0, 0, 1, NULL, NULL, ''),
(108, 'Christian Jake', 'Labrador', 14, '2011-02-19', 'Male', 'Zone 3', '09235553744', 'christian jake.labrador641@gmail.com', 0, 0, 1, NULL, NULL, ''),
(109, 'Oshyen Antonette', 'Hallazgo', 13, '2012-12-17', 'Female', 'Zone 3', '09184036055', 'oshyen antonette.hallazgo317@gmail.com', 0, 0, 1, NULL, NULL, ''),
(110, 'Nova', 'Mendaño', 25, '2000-02-28', 'Female', 'Zone 3', '09113519071', 'nova.mendaño660@gmail.com', 0, 0, 1, NULL, NULL, ''),
(111, 'Alyssa', 'Velarde', 18, '2007-07-16', 'Female', 'Zone 3', '09815487217', 'alyssa.velarde352@gmail.com', 0, 0, 1, NULL, NULL, ''),
(112, 'Nicole Kate', 'Acierno', 21, '2004-04-26', 'Female', 'Zone 3', '09936878901', 'nicole kate.acierno781@gmail.com', 0, 0, 1, NULL, NULL, ''),
(113, 'Danmer Weng', 'Dagasuhan', 19, '2006-07-27', 'Male', 'Zone 3', '09337932882', 'danmer weng.dagasuhan850@gmail.com', 0, 0, 1, NULL, NULL, ''),
(114, 'Rojen Levie', 'Alleto', 21, '2004-03-07', 'Male', 'Zone 3', '09579027733', 'rojen levie.alleto907@gmail.com', 0, 0, 1, NULL, NULL, ''),
(115, 'Eddie Boy', 'Rosell', 24, '2001-06-19', 'Male', 'Zone 3', '09881340051', 'eddie boy.rosell985@gmail.com', 0, 0, 1, NULL, NULL, ''),
(116, 'Eddie Carl', 'Rosell', 25, '2000-12-23', 'Male', 'Zone 3', '09769617082', 'eddie carl.rosell203@gmail.com', 0, 0, 1, NULL, NULL, ''),
(117, 'Huizo', 'Achas', 27, '1998-01-01', 'Male', 'Zone 3', '09204065284', 'huizo.achas61@gmail.com', 0, 0, 1, NULL, NULL, ''),
(118, 'CLINT MICHAEL CEDIE', 'BACARRO', 18, '2007-11-08', 'Male', 'Zone 1', '09411475202', 'clint michael cedie.bacarro695@gmail.com', 0, 0, 1, NULL, NULL, ''),
(119, 'ZHINELYVIEBS', 'SAO SAO', 19, '2006-09-19', 'Female', 'Zone 1', '09445180188', 'zhinelyviebs.sao sao295@gmail.com', 0, 0, 1, NULL, NULL, ''),
(120, 'FERDY', 'PARADILLO', NULL, NULL, NULL, 'Zone 1', '09891475360', 'ferdy.paradillo389@gmail.com', 0, 0, 1, NULL, NULL, ''),
(121, 'FAITH ROSE', 'BACARRO', 19, '2006-04-15', 'Male', 'Zone 1', '09321836265', 'faith rose.bacarro60@gmail.com', 0, 0, 1, NULL, NULL, ''),
(122, 'ESAN', 'MONTERDE', 15, '2010-09-02', 'Female', 'Zone 1', '09634755275', 'esan.monterde135@gmail.com', 0, 0, 1, NULL, NULL, ''),
(123, 'ZHITZENILE', 'SAO SAO', 21, '2004-01-26', 'Female', 'Zone 1', '09308267608', 'zhitzenile.sao sao496@gmail.com', 0, 0, 1, NULL, NULL, ''),
(124, 'SHAYNE', 'GONZALES', 23, '2002-08-05', 'Female', 'Zone 1', '09437072242', 'shayne.gonzales73@gmail.com', 0, 0, 1, NULL, NULL, ''),
(125, 'CHRISIL', 'MONTERDE', 24, '2001-02-28', 'Female', 'Zone 1', '09260558414', 'chrisil.monterde880@gmail.com', 0, 0, 1, NULL, NULL, ''),
(126, 'JAY', 'GONZALES', 18, '2007-07-24', 'Male', 'Zone 1', '09791575374', 'jay.gonzales180@gmail.com', 0, 0, 1, NULL, NULL, ''),
(127, 'LEYAN JADE', 'MONTERDE', 20, '2005-08-15', 'Female', 'Zone 1', '09376201654', 'leyan jade.monterde261@gmail.com', 0, 0, 1, NULL, NULL, ''),
(128, 'JOHN BRYELL', 'LIBRES', 28, '1997-09-24', 'Male', 'Zone 1', '09306282177', 'john bryell.libres764@gmail.com', 0, 0, 1, NULL, NULL, ''),
(129, 'JEANCLAIRE JUMARIE', 'CANOY', 18, '2007-03-17', 'Female', 'Zone 1', '09302805952', 'jeanclaire jumarie.canoy38@gmail.com', 0, 0, 1, NULL, NULL, ''),
(130, 'DARYL', 'PON', 24, '2001-04-18', 'Male', 'Zone 1', '09495183258', 'daryl.pon900@gmail.com', 0, 0, 1, '', '', ''),
(131, 'JOHN SIMON', 'ABEJARON', 20, '2005-05-25', 'Male', 'Zone 1', '09567498459', 'john simon.abejaron386@gmail.com', 0, 0, 1, NULL, NULL, ''),
(132, 'HARVEY IAN', 'ABEJARON', 20, '2005-03-17', 'Male', 'Zone 1', '09351942551', 'harvey ian.abejaron231@gmail.com', 0, 0, 1, NULL, NULL, ''),
(133, 'DAVID CEASAR', 'ABEJARON', 18, '2007-03-04', 'Male', 'Zone 1', '09857217407', 'david ceasar.abejaron999@gmail.com', 0, 0, 1, NULL, NULL, ''),
(134, 'GEINA MEE', 'ABEJARON', 24, '2001-02-08', 'Female', 'Zone 1', '09430259409', 'geina mee.abejaron301@gmail.com', 0, 0, 1, NULL, NULL, ''),
(135, 'JAY-ARE', 'CANOY', 26, '1999-11-19', 'Male', 'Zone 1', '09379644854', 'jay-are.canoy507@gmail.com', 0, 0, 1, NULL, NULL, ''),
(136, 'VELMI SOR', 'MONTERDE', 22, '2003-09-12', 'Male', 'Zone 1', '09507446068', 'velmi sor.monterde633@gmail.com', 0, 0, 1, NULL, NULL, ''),
(137, 'IRIEZ', 'CANOY', 25, '2000-01-25', 'Female', 'Zone 1', '09398295809', 'iriez.canoy645@gmail.com', 0, 0, 1, NULL, NULL, ''),
(138, 'CRIS', 'SUGANOB', 16, '2009-04-28', 'Male', 'Zone 1', '09369140866', 'cris.suganob326@gmail.com', 0, 0, 1, NULL, NULL, ''),
(139, 'JOHN RANDEL', 'GUMAPO', 20, '2005-11-16', 'Male', 'Zone 1', '09550816934', 'john randel.gumapo697@gmail.com', 0, 0, 1, NULL, NULL, ''),
(140, 'RAIZA PAULENE', 'GUMAPO', 19, '2006-02-24', 'Female', 'Zone 1', '09646662098', 'raiza paulene.gumapo505@gmail.com', 0, 0, 1, NULL, NULL, ''),
(141, 'REYNALDO JR.', 'VALCURZA', 29, '1996-11-23', 'Male', 'Zone 1', '09580859717', 'reynaldo jr..valcurza434@gmail.com', 0, 0, 1, NULL, NULL, ''),
(142, 'RUBY', 'SUGANOB', 19, '2006-06-01', 'Female', 'Zone 1', '09864312321', 'ruby.suganob658@gmail.com', 0, 0, 1, NULL, NULL, ''),
(143, 'NICOLE GEIN', 'ABEJARON', 21, '2004-08-05', 'Female', 'Zone 1', '09678982480', 'nicole gein.abejaron989@gmail.com', 0, 0, 1, NULL, NULL, ''),
(144, 'CHRISTIAN REY', 'VALCURZA', 17, '2008-10-15', 'Male', 'Zone 1', '09701975467', 'christian rey.valcurza972@gmail.com', 0, 0, 1, NULL, NULL, ''),
(145, 'NINA GABRIELLE', 'ABEJARON', 20, '2005-02-08', 'Female', 'Zone 1', '09472929924', 'nina gabrielle.abejaron891@gmail.com', 0, 0, 1, NULL, NULL, ''),
(146, 'KRIZZA JEAN', 'PAJOTA', 29, '1996-11-15', 'Female', 'Zone 1', '09158723246', 'krizza jean.pajota539@gmail.com', 2, 0, 1, NULL, NULL, ''),
(147, 'ANGELOU GABRIEL', 'PAJOTA', 24, '2001-01-17', 'Male', 'Zone 1', '09174826486', 'angelou gabriel.pajota24@gmail.com', 0, 0, 1, NULL, NULL, ''),
(148, 'KAYMARK', 'REYES', 28, '1997-10-12', 'Male', 'Zone 1', '09297962722', 'kaymark.reyes504@gmail.com', 0, 0, 1, NULL, NULL, ''),
(149, 'ZOE ANN', 'GEROY', 17, '2008-06-06', 'Female', 'Zone 1', '09865334178', 'zoe ann.geroy447@gmail.com', 0, 0, 1, NULL, NULL, ''),
(150, 'ANNE ROSE GAVEN', 'BESINGA', 24, '2001-08-13', 'Female', 'Zone 1', '09632782753', 'anne rose gaven.besinga724@gmail.com', 0, 0, 1, NULL, NULL, ''),
(151, 'JASPER JAY', 'AUTENTICO', 17, '2008-05-13', 'Male', 'Zone 1', '09467911258', 'jasper jay.autentico279@gmail.com', 0, 0, 1, NULL, NULL, ''),
(152, 'RISHEL MAE', 'BESINGA', 28, '1997-03-17', 'Female', 'Zone 1', '09341208059', 'rishel mae.besinga222@gmail.com', 0, 0, 1, NULL, NULL, ''),
(153, 'SHIENNA DAWN', 'PAJOTA', 27, '1998-06-13', 'Female', 'Zone 1', '09202306550', 'shienna dawn.pajota275@gmail.com', 0, 0, 1, NULL, NULL, ''),
(154, 'REYNABEL REYLAURENCE', 'ABEJARON', 22, '2003-12-09', 'Female', 'Zone 1', '09787908601', 'reynabel reylaurence.abejaron707@gmail.com', 0, 0, 1, NULL, NULL, ''),
(155, 'RUBY', 'SUGANOB', 19, '2006-10-25', 'Female', 'Zone 1', '09532623384', 'ruby.suganob713@gmail.com', 0, 0, 1, NULL, NULL, ''),
(156, 'NICOLE GEIN', 'ABEJARON', 21, '2004-01-16', 'Female', 'Zone 1', '09199391146', 'nicole gein.abejaron446@gmail.com', 0, 0, 1, NULL, NULL, ''),
(157, 'CHRISTIAN REY', 'VALCURZA', 17, '2008-08-15', 'Male', 'Zone 1', '09199085603', 'christian rey.valcurza89@gmail.com', 0, 0, 1, NULL, NULL, ''),
(158, 'NINA GABRIELLE', 'ABEJARON', 20, '2005-10-05', 'Female', 'Zone 1', '09297254609', 'nina gabrielle.abejaron107@gmail.com', 0, 0, 1, NULL, NULL, ''),
(159, 'KRIZZA JEAN', 'PAJOTA', 29, '1996-08-15', 'Female', 'Zone 1', '09789016261', 'krizza jean.pajota271@gmail.com', 0, 0, 1, NULL, NULL, ''),
(160, 'ANGELOU GABRIEL', 'PAJOTA', 24, '2001-10-11', 'Male', 'Zone 1', '09253317505', 'angelou gabriel.pajota34@gmail.com', 0, 0, 1, NULL, NULL, ''),
(161, 'KAYMARK', 'REYES', 28, '1997-07-20', 'Male', 'Zone 1', '09599538773', 'kaymark.reyes358@gmail.com', 0, 0, 1, NULL, NULL, ''),
(162, 'ZOE ANN', 'GEROY', 17, '2008-09-15', 'Female', 'Zone 1', '09337741376', 'zoe ann.geroy687@gmail.com', 0, 0, 1, NULL, NULL, ''),
(163, 'ANNE ROSE GAVEN', 'BESINGA', 24, '2001-06-21', 'Female', 'Zone 1', '09690090590', 'anne rose gaven.besinga361@gmail.com', 0, 0, 1, NULL, NULL, ''),
(164, 'JASPER JAY', 'AUTENTICO', 17, '2008-04-09', 'Male', 'Zone 1', '09537228850', 'jasper jay.autentico744@gmail.com', 0, 0, 1, NULL, NULL, ''),
(165, 'RISHEL MAE', 'BESINGA', 28, '1997-07-25', 'Female', 'Zone 1', '09515872509', 'rishel mae.besinga637@gmail.com', 0, 0, 1, NULL, NULL, ''),
(166, 'SHIENNA DAWN', 'PAJOTA', 27, '1998-10-09', 'Female', 'Zone 1', '09867676025', 'shienna dawn.pajota954@gmail.com', 0, 0, 1, NULL, NULL, ''),
(167, 'REYNABEL REYLAURENCE', 'ABEJARON', 22, '2003-02-20', 'Female', 'Zone 1', '09890762623', 'reynabel reylaurence.abejaron859@gmail.com', 0, 0, 1, NULL, NULL, ''),
(168, 'RALPH', 'ABEJARON', 16, '2009-01-10', 'Male', 'Zone 1', '09850785071', 'ralph.abejaron435@gmail.com', 0, 0, 1, NULL, NULL, ''),
(169, 'DESERIE', 'ABEJARON', 20, '2005-06-11', 'Female', 'Zone 1', '09581637512', 'deserie.abejaron600@gmail.com', 0, 0, 1, NULL, NULL, ''),
(170, 'NOVEY', 'GUNGOB', 23, '2002-06-02', 'Female', 'Zone 1', '09255832375', 'novey.gungob694@gmail.com', 0, 0, 1, NULL, NULL, ''),
(171, 'CHRISALYN', 'GUNGOB', 22, '2003-12-18', 'Female', 'Zone 1', '09334249370', 'chrisalyn.gungob669@gmail.com', 0, 0, 1, NULL, NULL, ''),
(172, 'MARVELUNA', 'GUNGOB', 19, '2006-03-04', 'Female', 'Zone 1', '09803749749', 'marveluna.gungob265@gmail.com', 0, 0, 1, NULL, NULL, ''),
(173, 'JAKE', 'VELARDE', 19, '2006-12-19', 'Male', 'Zone 1', '09216000667', 'jake.velarde320@gmail.com', 0, 0, 1, NULL, NULL, ''),
(174, 'JOHN CLINT', 'VELARDE', NULL, NULL, 'Male', 'Zone 1', '09368754115', 'john clint.velarde804@gmail.com', 0, 0, 1, NULL, NULL, ''),
(175, 'KIM PAUL', 'VELARDE', 27, '1998-04-14', 'Male', 'Zone 1', '09195768603', 'kim paul.velarde61@gmail.com', 0, 0, 1, NULL, NULL, ''),
(176, 'JOHN BRYELL', 'LIBRES', 28, '1997-08-15', 'Male', 'Zone 1', '09672580696', 'john bryell.libres895@gmail.com', 0, 0, 1, NULL, NULL, ''),
(177, 'KENT PAUL', 'VELARDE', 27, '1998-11-18', 'Male', 'Zone 1', '09875597701', 'kent paul.velarde290@gmail.com', 0, 0, 1, NULL, NULL, ''),
(178, 'SIEZMAN RHEILJOHN', 'VALCUEBA', 15, '2010-08-03', 'Male', 'Zone 1', '09460246445', 'siezman rheiljohn.valcueba765@gmail.com', 0, 0, 1, NULL, NULL, ''),
(179, 'CHERLY', 'GERONDLO', 25, '2000-08-01', 'Female', 'Zone 1', '09474439149', 'cherly.gerondlo955@gmail.com', 0, 0, 1, NULL, NULL, ''),
(180, 'JOHN CHRISTIAN', 'SORILLA', 23, '2002-02-20', 'Male', 'Zone 1', '09891456440', 'john christian.sorilla482@gmail.com', 0, 0, 1, NULL, NULL, ''),
(181, 'JEFFERSON JR.', 'UBAY', 17, '2008-01-04', 'Male', 'Zone 1', '09233964782', 'jefferson jr..ubay543@gmail.com', 0, 0, 1, NULL, NULL, ''),
(182, 'JHON PAUL', 'QUIQUIÑO', 17, '2008-06-22', 'Male', 'Zone 1', '09195454617', 'jhon paul.quiquiño272@gmail.com', 0, 0, 1, NULL, NULL, ''),
(183, 'KINGLAWRENCE', 'PAGUIDOPON', 14, '2011-07-13', 'Male', 'Zone 1', '09175378769', 'kinglawrence.paguidopon733@gmail.com', 0, 0, 1, NULL, NULL, ''),
(184, 'RALF DARREN', 'ELOPRE', 14, '2011-07-12', 'Male', 'Zone 1', '09190530021', 'ralf darren.elopre846@gmail.com', 0, 0, 1, NULL, NULL, ''),
(185, 'ROSEVILLA', 'ANGAN', 15, '2010-06-26', 'Female', 'Zone 1', '09326513828', 'rosevilla.angan32@gmail.com', 0, 0, 1, NULL, NULL, ''),
(186, 'JADE', 'ANGAN', 13, '2012-04-18', 'Male', 'Zone 1', '09960979102', 'jade.angan624@gmail.com', 0, 0, 1, NULL, NULL, ''),
(187, 'MARK JHON GARTH', 'UBAY', 17, '2008-05-27', 'Male', 'Zone 1', '09125354055', 'mark jhon garth.ubay25@gmail.com', 1, 0, 1, NULL, NULL, ''),
(188, 'RHEA MAE', 'TAGALOG', 16, '2009-09-14', 'Female', 'Zone 1', '09343833000', 'rhea mae.tagalog255@gmail.com', 0, 0, 1, NULL, NULL, ''),
(189, 'NIEL JUSTINE', 'BAGUIO', 23, '2002-06-19', 'Male', 'Zone 1', '09343102860', 'niel justine.baguio198@gmail.com', 0, 0, 1, NULL, NULL, ''),
(190, 'SHAELA', 'MONTENEJO', 65, '1960-02-12', 'Female', 'Zone 1', '09584015327', 'shaela.montenejo227@gmail.com', 0, 1, 0, 'Physical Disability', '', ''),
(191, 'JYLMAS', 'GRANDE', 18, '2007-10-26', 'Male', 'Zone 1', '09890768085', 'jylmas.grande542@gmail.com', 0, 0, 1, NULL, NULL, ''),
(192, 'NATALYA GEM', 'MISO', 16, '2009-12-07', 'Female', 'Zone 1', '09801794472', 'natalya gem.miso29@gmail.com', 0, 0, 1, NULL, NULL, ''),
(193, 'NATASHA JAMIEL', 'ROYO', NULL, NULL, 'Female', 'Zone 1', '09336668133', 'natasha jamiel.royo521@gmail.com', 0, 0, 1, NULL, NULL, ''),
(194, 'RUEL CEASAR', 'ROYO', 16, '2009-03-15', 'Male', 'Zone 1', '09977957276', 'ruel ceasar.royo517@gmail.com', 0, 0, 1, NULL, NULL, ''),
(195, 'YRA JANE', 'ROYO', 15, '2010-10-15', 'Female', 'Zone 1', '09179782012', 'yra jane.royo23@gmail.com', 0, 0, 1, NULL, NULL, ''),
(196, 'ARJAYMYR', 'ROYO', 20, '2005-03-16', 'Male', 'Zone 1', '09565038257', 'arjaymyr.royo563@gmail.com', 0, 0, 1, NULL, NULL, ''),
(197, 'JOHN PAUL', 'SANCHEZ', 29, '1996-02-25', 'Male', 'Zone 1', '09385845280', 'john paul.sanchez747@gmail.com', 0, 0, 1, NULL, NULL, ''),
(198, 'JOHN KENNEDY', 'SANCHEZ', 23, '2002-12-10', 'Male', 'Zone 1', '09134111657', 'john kennedy.sanchez47@gmail.com', 0, 0, 1, NULL, NULL, ''),
(199, 'JASON', 'TAMPUS', 23, '2002-09-12', 'Male', 'Zone 1', '09313022470', 'jason.tampus995@gmail.com', 0, 0, 0, '', '', ''),
(200, 'KYLE SEBASTIAN', 'ORIGENES', 23, '2002-12-18', 'Male', 'Zone 1', '09162777411', 'kyle sebastian.origenes834@gmail.com', 0, 0, 1, NULL, NULL, ''),
(201, 'TRISHA ANN', 'ABECIA', 23, '2002-04-13', 'Female', 'Zone 1', '09674819671', 'trisha ann.abecia186@gmail.com', 0, 0, 1, NULL, NULL, ''),
(202, 'KYLA', 'ZAYAS', 20, '2005-06-03', 'Female', 'Zone 1', '09985766151', 'kyla.zayas430@gmail.com', 0, 0, 1, NULL, NULL, ''),
(203, 'CEANDY ANN', 'JABIEN', 17, '2008-01-22', 'Female', 'Zone 1', '09104371769', 'ceandy ann.jabien590@gmail.com', 0, 0, 1, NULL, NULL, ''),
(204, 'PRINCESS', 'ABECIA', 18, '2007-10-16', 'Female', 'Zone 1', '09164560420', 'princess.abecia662@gmail.com', 0, 1, 1, '', '', ''),
(213, 'Christian', 'Valmoria', 22, '2003-06-15', 'Male', 'Zone 4', '09409686823', 'christian.valmoria540@gmail.com', NULL, 0, 1, '', '', ''),
(214, 'Harry', 'Amahoy', 99, '1926-05-04', 'Male', 'Zone 5', '09554752880', 'harry.amahoy713@gmail.com', NULL, 1, 1, 'Physical Disability', '', ''),
(215, 'Jims Carl', 'Pagtalunan', 15, '2010-08-25', 'Male', 'Zone 2', '09544703961', 'jims carl.pagtalunan945@gmail.com', 2, 1, 1, 'Multiple Disabilities', '', ''),
(216, 'Christian Paul', 'Igbalic', 20, '2004-12-16', 'Male', 'Zone 4', '09959261195', 'christian paul.igbalic588@gmail.com', NULL, 0, 1, '', '', ''),
(217, 'Mary', 'Uy', 65, '1960-03-22', 'Female', 'Zone 1', '09362194118', 'mary.uy105@gmail.com', 2, 0, 1, '', '', 'Symposium: Health Awareness'),
(220, 'Harry John', 'Rule', 20, '2005-03-14', 'Male', 'Zone 2', '9639388766', 'ejemharryjohn@gmail.com', NULL, 0, 1, '', '', 'Kaadlawan Festival: Sports Events'),
(221, 'Chrisa', 'Sambaan', 21, '2004-02-28', 'Female', 'Zone 4', '9516506225', 'ejemharryjohn@gmail.com', NULL, 0, 1, '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `residents_backup`
--

CREATE TABLE `residents_backup` (
  `resident_id` int(11) NOT NULL DEFAULT 0,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `zone` varchar(255) DEFAULT NULL,
  `contact` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role_id` int(11) DEFAULT NULL,
  `is_pwd` tinyint(1) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `pwd_category` varchar(100) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `events_joined` text DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `residents_backup`
--

INSERT INTO `residents_backup` (`resident_id`, `first_name`, `last_name`, `age`, `gender`, `zone`, `contact`, `email`, `role_id`, `is_pwd`, `is_active`, `pwd_category`, `remarks`, `events_joined`) VALUES
(1, 'REALLA ANN', 'BADILLA', 25, 'Female', 'Zone 6', '09277652688', 'badillareallaan@gmail.com', 1, 0, 1, NULL, NULL, ''),
(2, 'REX AREN', 'BADILLA', 21, 'Male', 'Zone 6', '09277122988', 'badilla@gmail.com', 2, 0, 1, NULL, NULL, ''),
(3, 'JONARD', 'DAGOMBOY', 18, 'Male', 'Zone 6', '09053654413', 'jonard@gmail.com', 0, 0, 1, NULL, NULL, ''),
(4, 'DIORENE', 'MAGARAO', 25, 'Female', 'Zone 6', '09122123682', 'diorene@gmail.com', 0, 0, 1, NULL, NULL, ''),
(5, 'JOCHEL JAMES', 'DESIERTO', 19, 'Male', 'Zone 6', '09501234967', NULL, 0, 0, 1, NULL, NULL, ''),
(6, 'JEHO JAMES', 'QLOTZ', 15, 'MALE', 'Zone 3', '0935898207', NULL, 0, 0, 1, NULL, NULL, ''),
(7, 'DARYL', 'MAGOZANG', 19, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(8, 'SHEILA MEA', 'BALAOD', 18, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(9, 'ARCHER', 'HAMRE', 28, 'MALE', 'Zone 3', '09354748196', NULL, 0, 0, 1, NULL, NULL, ''),
(10, 'JEMRIE', 'BACUS', 17, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(11, 'APRIL MAE', 'HERRERA', 20, 'Female', 'Zone 3', '09756298688', 'aprilmae.herrera30@gmail.com', 0, 0, 1, NULL, NULL, ''),
(12, 'JHNIEL', 'TORRECAPA', 25, 'MALE', 'Zone 3', '09531898866', 'jeancamba@yahoo.com', 0, 0, 1, NULL, NULL, ''),
(13, 'JEWARI ANN', 'HERRERA', 30, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(14, 'CHRISTINE ROSE', 'HERRERA', 29, 'FEMALE', 'Zone 3', '09317739666', 'herrera.christinerose@gmail.com', 0, 0, 1, NULL, NULL, ''),
(15, 'RP JUN', 'DABLO', 20, 'MALE', 'Zone 3', '09283343119', 'dablorpjun88@gmail.com', 0, 0, 1, NULL, NULL, ''),
(16, 'CHRISTOPHER', 'HERRERA', 30, 'MALE', 'Zone 3', NULL, 'herrerachristopher1983@gmail.com', 0, 0, 1, NULL, NULL, ''),
(17, 'LEONEL AMA', 'BACUS', 17, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(18, 'GUINEFEL', 'BACUS', 24, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(19, 'KIM ANGELA', 'BACUS', 20, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(20, 'CHEZONY KLEINON', 'ALGONDRAS', 15, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(21, 'JAY LEIJO', 'AGPALISAN', 23, 'MALE', 'Zone 3', NULL, 'agpalisanjay027@gmail.com', 0, 0, 1, NULL, NULL, ''),
(22, 'APRIL ROSE', 'DABLO', 28, 'FEMALE', 'Zone 3', '09351898339', 'dablooprrose@gmail.com', 0, 0, 1, NULL, NULL, ''),
(23, 'HARA JAYLYN', 'QUEMADO', 16, 'FEMALE', 'Zone 3', '09361135559', 'harajquemada@gmail.com', 0, 0, 1, NULL, NULL, ''),
(24, 'MYSCHIEL MAE', 'DABLO', 16, 'FEMALE', 'Zone 3', '09368986144', 'dablomysche@gmail.com', 0, 0, 1, NULL, NULL, ''),
(25, 'JONNEL', 'SACASIAN', 15, 'MALE', 'Zone 3', '09589612918', NULL, 2, 0, 1, NULL, NULL, ''),
(26, 'JERALD HAZE', 'SOLVER', 18, 'MALE', 'Zone 3', '09569821418', NULL, 0, 0, 1, NULL, NULL, ''),
(27, 'CHELANN', 'BALAOD', 18, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(28, 'JUN PREYL', 'BALAOD', 19, 'MALE', 'Zone 3', '09308072078', 'impreyl18@gmail.com', 0, 0, 1, NULL, NULL, ''),
(29, 'JAMES ARMAND', 'SOLVER', 22, 'MALE', 'Zone 3', '09569821418', 'semid1411@gmail.com', 0, 0, 1, NULL, NULL, ''),
(30, 'JOAN', 'BALAOD', 20, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(31, 'MARIA ESTELLA', 'AMIT', 21, 'FEMALE', 'Zone 3', '09318632721', 'amitmariaestella123@gmail.com', 0, 0, 1, NULL, NULL, ''),
(32, 'JOJERT', 'HINAUTAN', 24, 'MALE', 'Zone 3', '09278796878', NULL, 0, 0, 1, NULL, NULL, ''),
(33, 'SWEARJEAN', 'AMIT', 17, 'FEMALE', 'Zone 3', '09480189070', 'swearjeanamit123@gmail.com', 0, 0, 1, NULL, NULL, ''),
(34, 'HONEYGLEN', 'URSAL', 18, 'FEMALE', 'Zone 3', '09383474332', NULL, 0, 0, 1, NULL, NULL, ''),
(35, 'JAMAICA', 'URSAL', 19, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(36, 'ELIZA JOY', 'NARCISO', 16, 'FEMALE', 'Zone 3', '09510847482', NULL, 0, 0, 1, NULL, NULL, ''),
(37, 'NATHAN JAMES', 'FLORES', 28, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(38, 'SEAN MICHAEL', 'HAMRE', 18, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(39, 'MEICHEL', 'LALUSA', 15, 'FEMALE', 'Zone 3', '09129230455', NULL, 0, 0, 1, NULL, NULL, ''),
(40, 'REY BENJARD', 'BADILLA', 16, 'MALE', 'Zone 3', '09367982699', 'reybenjardbadilla@gmail.com', 0, 0, 1, NULL, NULL, ''),
(41, 'CHRISTIAN MARK', 'ANTOQUENA', 19, 'MALE', 'Zone 3', '09367218338', NULL, 0, 0, 1, NULL, NULL, ''),
(42, 'ASHLEY', 'MACAPAGAL', 18, 'FEMALE', 'Zone 3', '09358622681', NULL, 0, 0, 1, NULL, NULL, ''),
(43, 'DANELCA JOY', 'ANTOQUENA', 20, 'FEMALE', 'Zone 3', '09389276277', NULL, 0, 0, 1, NULL, NULL, ''),
(44, 'ELEIGIO', 'ANTOQUENA', 22, 'MALE', 'Zone 3', '09357916584', NULL, 0, 0, 1, NULL, NULL, ''),
(45, 'KENT JHON', 'BEDRON', 25, 'MALE', 'Zone 3', '09167100661', NULL, 0, 0, 1, NULL, NULL, ''),
(46, 'JOHN MIKAEL', 'PADOR', 25, 'MALE', 'Zone 3', '09975006641', 'JMSIKEPADOR112@GMAIL.COM', 0, 0, 1, NULL, NULL, ''),
(47, 'MARIEANTETH', 'DICOY', 27, 'FEMALE', 'Zone 3', '09265423766', NULL, 0, 0, 1, NULL, NULL, ''),
(48, 'MARIBETH', 'DICOY', 24, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(49, 'DHO JAY', 'ENTERINA', 19, 'MALE', 'Zone 3', '09078870415', NULL, 0, 0, 1, NULL, NULL, ''),
(50, 'RENEBOY', 'SOLVER', 17, 'MALE', 'Zone 3', '09358831106', NULL, 0, 0, 1, NULL, NULL, ''),
(51, 'ROSE ANN', 'SOLVER', 18, 'FEMALE', 'Zone 3', '09378831406', NULL, 0, 0, 1, NULL, NULL, ''),
(52, 'RECHEL ROSE', 'ABOC', 22, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(53, 'RENZO', 'BADILLA', 23, 'MALE', 'Zone 3', '09458318801', 'renzo.badilla@gmail.com', 0, 0, 1, NULL, NULL, ''),
(54, 'ALBERTO JR.', 'ROMORICA', 26, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(55, 'RECA MAE', 'ABOC', 20, 'FEMALE', 'Zone 3', '09379078013', NULL, 0, 0, 1, NULL, NULL, ''),
(56, 'MARILON', 'BENTULAN', 18, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(57, 'MARVIN', 'BENTULAN', 20, 'MALE', 'Zone 3', '09569897890', 'marvin.bentulan@plcedu.ph', 0, 0, 1, NULL, NULL, ''),
(58, 'MARY MARGARETTE', 'BENTULAN', 17, 'FEMALE', 'Zone 3', '09510466754', NULL, 0, 0, 1, NULL, NULL, ''),
(59, 'MECHEL', 'LLAUSAS', 16, 'FEMALE', 'Zone 3', '09125230435', 'bernaryreybadilla@gmail.com', 0, 0, 1, NULL, NULL, ''),
(60, 'REY BERNARD', 'BADILLA HORCERADA', 16, 'MALE', 'Zone 3', '09657935989', 'rogerhorcerada201@gmail.com', 0, 0, 1, NULL, NULL, ''),
(61, 'ROGER JR', 'MEDALLO', 24, 'MALE', 'Zone 3', '09269487690', 'meriamlood@gmail.com', 0, 0, 1, NULL, NULL, ''),
(62, 'MERIAM', 'LOOD', 31, 'FEMALE', 'Zone 3', '09161477612', 'flordelizlood@gmail.com', 0, 0, 1, NULL, NULL, ''),
(63, 'FLORDELIZ', 'LOOD', 28, 'FEMALE', 'Zone 3', '09361242401', NULL, 0, 0, 1, NULL, NULL, ''),
(64, 'ARA BELLA GRACE', 'LABADAN', 21, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(65, 'MIKE ANGELO', 'CABANEZ', 21, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(66, 'RIGO ALBRIN', 'MAINIT', 27, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(67, 'CRESTY NICHOL', 'PACANA', 17, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(68, 'JOVEN', 'BURAY', 19, 'MALE', 'Zone 3', '09067360163', 'jovendaguer7@gmail.com', 0, 0, 1, NULL, NULL, ''),
(69, 'JASMIN', 'ABRUEGUENA', 25, 'FEMALE', 'Zone 3', '09161760045', NULL, 0, 0, 1, NULL, NULL, ''),
(70, 'ALEXA', 'BABICAN', 25, 'FEMALE', 'Zone 3', '09853799995', NULL, 0, 0, 1, NULL, NULL, ''),
(71, 'MARJUN JR.', 'AMIT', 19, 'MALE', 'Zone 3', '09267957053', 'marjunami169@gmail.com', 0, 0, 1, NULL, NULL, ''),
(72, 'ROMEL', 'TIMAYNON', 26, 'MALE', 'Zone 3', '09354747920', NULL, 0, 0, 1, NULL, NULL, ''),
(73, 'RHONA JANE', 'BASALAN', 23, 'FEMALE', 'Zone 3', '09668967042', 'rhon basalan14@gmail.com', 0, 0, 1, NULL, NULL, ''),
(74, 'JOHN CARLO', 'ZAYAS', 21, 'MALE', 'Zone 3', '09361231931', NULL, 0, 0, 1, NULL, NULL, ''),
(75, 'JEAN MIKAH', 'BACUS', 19, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(76, 'JOHNRICO', 'BACUS', 20, 'MALE', 'Zone 3', '09069516015', 'johnrico.cagalitan1234@gmail.com', 0, 0, 1, NULL, NULL, ''),
(77, 'WINNIE CA MAE', 'BACUS', 19, 'FEMALE', 'Zone 3', '09550491153', 'winniecamae@gmail.com', 0, 0, 1, NULL, NULL, ''),
(78, 'RENEBOY', 'FELECIANO', 16, 'MALE', 'Zone 3', '09360876228', 'rocamoragreggy828@gmail.com', 0, 0, 1, NULL, NULL, ''),
(79, NULL, 'FELECIANO', 27, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(80, 'KENT JAYBERD', 'BERDON', 16, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(81, 'KEN ROXENNE', 'BERDON', 19, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(82, 'KENT JUNBERD', 'GALAN', 16, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(83, 'JODIE ANN', 'VEGA', 17, 'FEMALE', 'Zone 3', '09676143313', NULL, 0, 0, 1, NULL, NULL, ''),
(84, 'JUDY ANN', 'BERDON', 17, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(85, NULL, 'LOMONGGO', 27, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(86, 'DESIREE', 'HORCERADA', 19, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(87, 'BABE LYCA', 'CADALIN', 26, 'FEMALE', 'Zone 3', '09666373852', 'babebasalan@gmail.com', 0, 0, 1, NULL, NULL, ''),
(88, 'APRIL ROSE', 'ALBARINA', 25, 'FEMALE', 'Zone 3', '09166562217', 'aprilbasalan01@gmail.com', 0, 0, 1, NULL, NULL, ''),
(89, 'REGINE', 'HAMBRE', 25, 'MALE', 'Zone 3', '09264955440', 'zeuslaurete@gmail.com', 0, 0, 1, NULL, NULL, ''),
(90, 'PAUL RICHARD', 'BASALAN', 30, 'MALE', 'Zone 3', '09276617467', NULL, 0, 0, 1, NULL, NULL, ''),
(91, 'ERICH SUZAINE', 'CADALIN', 20, 'FEMALE', 'Zone 3', '09265735878', 'erichsuzaine.cadalin.7@gmail.com', 0, 0, 1, NULL, NULL, ''),
(92, 'BRYAN', 'ATULAN', 28, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(93, 'TRESHA MAE', 'BASALAN', 24, 'FEMALE', 'Zone 3', '09759074681', NULL, 0, 0, 1, NULL, NULL, ''),
(94, 'ZEWELLOYD', 'REDONDO', 19, 'MALE', 'Zone 3', '09351136480', 'Izewellovdaquiman@gmail.com', 0, 0, 1, NULL, NULL, ''),
(95, 'Ruben', 'Navacilla', 29, 'Male', 'Zone 3', '09658237813', 'N/A', 0, 0, 1, NULL, NULL, ''),
(96, 'Jesie', 'Hallazgo', 15, 'Male', 'Zone 3', '09979623496', 'N/A', 0, 0, 1, NULL, NULL, ''),
(97, 'Je Izel', 'Emata', 23, 'Female', 'Zone 3', '09558832130', 'N/A', 0, 0, 1, NULL, NULL, ''),
(98, 'Jessa', 'Emata', 21, 'Female', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(99, 'Kharl Vincent', 'Salapang', 15, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(100, 'Earl Jhoana', 'Labrador', 16, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(101, 'Cyrus II', 'Valcueba', 20, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(102, 'John Harley', 'Moreno', 15, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(103, 'Eddie', 'Escatron', 17, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(104, 'Dexter', 'Lomopog', 17, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(105, 'Drexler', 'Dagasuhan', 17, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(106, 'Oliver III', 'Gomez', 17, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(107, 'Jem Francis', 'Valcueba', 14, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(108, 'Christian Jake', 'Labrador', 14, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(109, 'Oshyen Antonette', 'Hallazgo', 13, 'Female', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(110, 'Nova', 'Mendaño', 25, 'Female', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(111, 'Alyssa', 'Velarde', 18, 'Female', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(112, 'Nicole Kate', 'Acierno', 21, 'Female', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(113, 'Danmer Weng', 'Dagasuhan', 19, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(114, 'Rojen Levie', 'Alleto', 21, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(115, 'Eddie Boy', 'Rosell', 24, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(116, 'Eddie Carl', 'Rosell', 25, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(117, 'Huizo', 'Achas', 27, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(118, 'CLINT MICHAEL CEDIE', 'BACARRO', 18, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(119, 'ZHINELYVIEBS', 'SAO SAO', 19, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(120, 'FERDY', 'PARADILLO', NULL, NULL, 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(121, 'FAITH ROSE', 'BACARRO', 19, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(122, 'ESAN', 'MONTERDE', 15, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(123, 'ZHITZENILE', 'SAO SAO', 21, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(124, 'SHAYNE', 'GONZALES', 23, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(125, 'CHRISIL', 'MONTERDE', 24, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(126, 'JAY', 'GONZALES', 18, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(127, 'LEYAN JADE', 'MONTERDE', 20, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(128, 'JOHN BRYELL', 'LIBRES', 28, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(129, 'JEANCLAIRE JUMARIE', 'CANOY', 18, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(130, 'DARYL', 'PON', 24, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(131, 'JOHN SIMON', 'ABEJARON', 20, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(132, 'HARVEY IAN', 'ABEJARON', 20, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(133, 'DAVID CEASAR', 'ABEJARON', 18, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(134, 'GEINA MEE', 'ABEJARON', 24, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(135, 'JAY-ARE', 'CANOY', 26, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(136, 'VELMI SOR', 'MONTERDE', 22, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(137, 'IRIEZ', 'CANOY', 25, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(138, 'CRIS', 'SUGANOB', 16, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(139, 'JOHN RANDEL', 'GUMAPO', 20, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(140, 'RAIZA PAULENE', 'GUMAPO', 19, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(141, 'REYNALDO JR.', 'VALCURZA', 29, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(142, 'RUBY', 'SUGANOB', 19, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(143, 'NICOLE GEIN', 'ABEJARON', 21, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(144, 'CHRISTIAN REY', 'VALCURZA', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(145, 'NINA GABRIELLE', 'ABEJARON', 20, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(146, 'KRIZZA JEAN', 'PAJOTA', 29, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(147, 'ANGELOU GABRIEL', 'PAJOTA', 24, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(148, 'KAYMARK', 'REYES', 28, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(149, 'ZOE ANN', 'GEROY', 17, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(150, 'ANNE ROSE GAVEN', 'BESINGA', 24, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(151, 'JASPER JAY', 'AUTENTICO', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(152, 'RISHEL MAE', 'BESINGA', 28, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(153, 'SHIENNA DAWN', 'PAJOTA', 27, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(154, 'REYNABEL REYLAURENCE', 'ABEJARON', 22, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(155, 'RUBY', 'SUGANOB', 19, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(156, 'NICOLE GEIN', 'ABEJARON', 21, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(157, 'CHRISTIAN REY', 'VALCURZA', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(158, 'NINA GABRIELLE', 'ABEJARON', 20, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(159, 'KRIZZA JEAN', 'PAJOTA', 29, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(160, 'ANGELOU GABRIEL', 'PAJOTA', 24, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(161, 'KAYMARK', 'REYES', 28, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(162, 'ZOE ANN', 'GEROY', 17, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(163, 'ANNE ROSE GAVEN', 'BESINGA', 24, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(164, 'JASPER JAY', 'AUTENTICO', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(165, 'RISHEL MAE', 'BESINGA', 28, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(166, 'SHIENNA DAWN', 'PAJOTA', 27, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(167, 'REYNABEL REYLAURENCE', 'ABEJARON', 22, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(168, 'RALPH', 'ABEJARON', 16, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(169, 'DESERIE', 'ABEJARON', 20, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(170, 'NOVEY', 'GUNGOB', 23, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(171, 'CHRISALYN', 'GUNGOB', 22, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(172, 'MARVELUNA', 'GUNGOB', 19, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(173, 'JAKE', 'VELARDE', 19, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(174, 'JOHN CLINT', 'VELARDE', NULL, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(175, 'KIM PAUL', 'VELARDE', 27, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(176, 'JOHN BRYELL', 'LIBRES', 28, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(177, 'KENT PAUL', 'VELARDE', 27, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(178, 'SIEZMAN RHEILJOHN', 'VALCUEBA', 15, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(179, 'CHERLY', 'GERONDLO', 25, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(180, 'JOHN CHRISTIAN', 'SORILLA', 23, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(181, 'JEFFERSON JR.', 'UBAY', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(182, 'JHON PAUL', 'QUIQUIÑO', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(183, 'KINGLAWRENCE', 'PAGUIDOPON', 14, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(184, 'RALF DARREN', 'ELOPRE', 14, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(185, 'ROSEVILLA', 'ANGAN', 15, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(186, 'JADE', 'ANGAN', 13, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(187, 'MARK JHON GARTH', 'UBAY', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(188, 'RHEA MAE', 'TAGALOG', 16, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(189, 'NIEL JUSTINE', 'BAGUIO', 23, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(190, 'SHAELA', 'MONTENEJO', 65, 'Female', 'Zone 1', '09546545646', 'shae@gmail.com', 0, 1, 0, 'Physical Disability', '', ''),
(191, 'JYLMAS', 'GRANDE', 18, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(192, 'NATALYA GEM', 'MISO', 16, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(193, 'NATASHA JAMIEL', 'ROYO', NULL, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(194, 'RUEL CEASAR', 'ROYO', 16, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(195, 'YRA JANE', 'ROYO', 15, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(196, 'ARJAYMYR', 'ROYO', 20, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(197, 'JOHN PAUL', 'SANCHEZ', 29, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(198, 'JOHN KENNEDY', 'SANCHEZ', 23, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(199, 'JASON', 'TAMPUS', 23, 'Male', 'Zone 1', '09132132132', 'jase12@gmail.com', 0, 0, 0, '', '', ''),
(200, 'KYLE SEBASTIAN', 'ORIGENES', 23, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(201, 'TRISHA ANN', 'ABECIA', 23, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(202, 'KYLA', 'ZAYAS', 20, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(203, 'CEANDY ANN', 'JABIEN', 17, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(204, 'PRINCESS', 'ABECIA', 18, 'Female', 'Zone 1', '09234234324', 'princess123l@gmail.com', 0, 1, 1, '', '', ''),
(213, 'Christian', 'Valmoria', 22, 'Male', 'Zone 4', '09542132132', 'cvalmoria@gmail.com', NULL, 0, 1, '', '', ''),
(214, 'Harry', 'Amahoy', 99, 'Male', 'Zone 5', '09897978975', 'HARl@gmail.com', NULL, 1, 1, 'Physical Disability', '', ''),
(215, 'Jims Carl', 'Pagtalunan', 99, 'Male', 'Zone 2', '09484654875', 'jmpagtalunan@gmail.com', NULL, 1, 1, 'Multiple Disabilities', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `residents_backup_2024`
--

CREATE TABLE `residents_backup_2024` (
  `resident_id` int(11) NOT NULL DEFAULT 0,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `zone` varchar(255) DEFAULT NULL,
  `contact` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role_id` int(11) DEFAULT NULL,
  `is_pwd` tinyint(1) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `pwd_category` varchar(100) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `events_joined` text DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `residents_backup_2024`
--

INSERT INTO `residents_backup_2024` (`resident_id`, `first_name`, `last_name`, `age`, `gender`, `zone`, `contact`, `email`, `role_id`, `is_pwd`, `is_active`, `pwd_category`, `remarks`, `events_joined`) VALUES
(1, 'REALLA ANN', 'BADILLA', 25, 'Female', 'Zone 6', '09277652688', 'badillareallaan@gmail.com', 1, 0, 1, NULL, NULL, ''),
(2, 'REX AREN', 'BADILLA', 21, 'Male', 'Zone 6', '09277122988', 'badilla@gmail.com', 2, 0, 1, NULL, NULL, ''),
(3, 'JONARD', 'DAGOMBOY', 18, 'Male', 'Zone 6', '09053654413', 'jonard@gmail.com', 0, 0, 1, NULL, NULL, ''),
(4, 'DIORENE', 'MAGARAO', 25, 'Female', 'Zone 6', '09122123682', 'diorene@gmail.com', 0, 0, 1, NULL, NULL, ''),
(5, 'JOCHEL JAMES', 'DESIERTO', 19, 'Male', 'Zone 6', '09501234967', NULL, 0, 0, 1, NULL, NULL, ''),
(6, 'JEHO JAMES', 'QLOTZ', 15, 'MALE', 'Zone 3', '0935898207', NULL, 0, 0, 1, NULL, NULL, ''),
(7, 'DARYL', 'MAGOZANG', 19, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(8, 'SHEILA MEA', 'BALAOD', 18, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(9, 'ARCHER', 'HAMRE', 28, 'MALE', 'Zone 3', '09354748196', NULL, 0, 0, 1, NULL, NULL, ''),
(10, 'JEMRIE', 'BACUS', 17, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(11, 'APRIL MAE', 'HERRERA', 20, 'Female', 'Zone 3', '09756298688', 'aprilmae.herrera30@gmail.com', 0, 0, 1, NULL, NULL, ''),
(12, 'JHNIEL', 'TORRECAPA', 25, 'MALE', 'Zone 3', '09531898866', 'jeancamba@yahoo.com', 0, 0, 1, NULL, NULL, ''),
(13, 'JEWARI ANN', 'HERRERA', 30, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(14, 'CHRISTINE ROSE', 'HERRERA', 29, 'FEMALE', 'Zone 3', '09317739666', 'herrera.christinerose@gmail.com', 0, 0, 1, NULL, NULL, ''),
(15, 'RP JUN', 'DABLO', 20, 'MALE', 'Zone 3', '09283343119', 'dablorpjun88@gmail.com', 0, 0, 1, NULL, NULL, ''),
(16, 'CHRISTOPHER', 'HERRERA', 30, 'MALE', 'Zone 3', NULL, 'herrerachristopher1983@gmail.com', 0, 0, 1, NULL, NULL, ''),
(17, 'LEONEL AMA', 'BACUS', 17, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(18, 'GUINEFEL', 'BACUS', 24, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(19, 'KIM ANGELA', 'BACUS', 20, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(20, 'CHEZONY KLEINON', 'ALGONDRAS', 15, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(21, 'JAY LEIJO', 'AGPALISAN', 23, 'MALE', 'Zone 3', NULL, 'agpalisanjay027@gmail.com', 0, 0, 1, NULL, NULL, ''),
(22, 'APRIL ROSE', 'DABLO', 28, 'FEMALE', 'Zone 3', '09351898339', 'dablooprrose@gmail.com', 0, 0, 1, NULL, NULL, ''),
(23, 'HARA JAYLYN', 'QUEMADO', 16, 'FEMALE', 'Zone 3', '09361135559', 'harajquemada@gmail.com', 0, 0, 1, NULL, NULL, ''),
(24, 'MYSCHIEL MAE', 'DABLO', 16, 'FEMALE', 'Zone 3', '09368986144', 'dablomysche@gmail.com', 0, 0, 1, NULL, NULL, ''),
(25, 'JONNEL', 'SACASIAN', 15, 'MALE', 'Zone 3', '09589612918', NULL, 2, 0, 1, NULL, NULL, ''),
(26, 'JERALD HAZE', 'SOLVER', 18, 'MALE', 'Zone 3', '09569821418', NULL, 0, 0, 1, NULL, NULL, ''),
(27, 'CHELANN', 'BALAOD', 18, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(28, 'JUN PREYL', 'BALAOD', 19, 'MALE', 'Zone 3', '09308072078', 'impreyl18@gmail.com', 0, 0, 1, NULL, NULL, ''),
(29, 'JAMES ARMAND', 'SOLVER', 22, 'MALE', 'Zone 3', '09569821418', 'semid1411@gmail.com', 0, 0, 1, NULL, NULL, ''),
(30, 'JOAN', 'BALAOD', 20, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(31, 'MARIA ESTELLA', 'AMIT', 21, 'FEMALE', 'Zone 3', '09318632721', 'amitmariaestella123@gmail.com', 0, 0, 1, NULL, NULL, ''),
(32, 'JOJERT', 'HINAUTAN', 24, 'MALE', 'Zone 3', '09278796878', NULL, 0, 0, 1, NULL, NULL, ''),
(33, 'SWEARJEAN', 'AMIT', 17, 'FEMALE', 'Zone 3', '09480189070', 'swearjeanamit123@gmail.com', 0, 0, 1, NULL, NULL, ''),
(34, 'HONEYGLEN', 'URSAL', 18, 'FEMALE', 'Zone 3', '09383474332', NULL, 0, 0, 1, NULL, NULL, ''),
(35, 'JAMAICA', 'URSAL', 19, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(36, 'ELIZA JOY', 'NARCISO', 16, 'FEMALE', 'Zone 3', '09510847482', NULL, 0, 0, 1, NULL, NULL, ''),
(37, 'NATHAN JAMES', 'FLORES', 28, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(38, 'SEAN MICHAEL', 'HAMRE', 18, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(39, 'MEICHEL', 'LALUSA', 15, 'FEMALE', 'Zone 3', '09129230455', NULL, 0, 0, 1, NULL, NULL, ''),
(40, 'REY BENJARD', 'BADILLA', 16, 'MALE', 'Zone 3', '09367982699', 'reybenjardbadilla@gmail.com', 0, 0, 1, NULL, NULL, ''),
(41, 'CHRISTIAN MARK', 'ANTOQUENA', 19, 'MALE', 'Zone 3', '09367218338', NULL, 0, 0, 1, NULL, NULL, ''),
(42, 'ASHLEY', 'MACAPAGAL', 18, 'FEMALE', 'Zone 3', '09358622681', NULL, 0, 0, 1, NULL, NULL, ''),
(43, 'DANELCA JOY', 'ANTOQUENA', 20, 'FEMALE', 'Zone 3', '09389276277', NULL, 0, 0, 1, NULL, NULL, ''),
(44, 'ELEIGIO', 'ANTOQUENA', 22, 'MALE', 'Zone 3', '09357916584', NULL, 0, 0, 1, NULL, NULL, ''),
(45, 'KENT JHON', 'BEDRON', 25, 'MALE', 'Zone 3', '09167100661', NULL, 0, 0, 1, NULL, NULL, ''),
(46, 'JOHN MIKAEL', 'PADOR', 25, 'MALE', 'Zone 3', '09975006641', 'JMSIKEPADOR112@GMAIL.COM', 0, 0, 1, NULL, NULL, ''),
(47, 'MARIEANTETH', 'DICOY', 27, 'FEMALE', 'Zone 3', '09265423766', NULL, 0, 0, 1, NULL, NULL, ''),
(48, 'MARIBETH', 'DICOY', 24, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(49, 'DHO JAY', 'ENTERINA', 19, 'MALE', 'Zone 3', '09078870415', NULL, 0, 0, 1, NULL, NULL, ''),
(50, 'RENEBOY', 'SOLVER', 17, 'MALE', 'Zone 3', '09358831106', NULL, 0, 0, 1, NULL, NULL, ''),
(51, 'ROSE ANN', 'SOLVER', 18, 'FEMALE', 'Zone 3', '09378831406', NULL, 0, 0, 1, NULL, NULL, ''),
(52, 'RECHEL ROSE', 'ABOC', 22, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(53, 'RENZO', 'BADILLA', 23, 'MALE', 'Zone 3', '09458318801', 'renzo.badilla@gmail.com', 0, 0, 1, NULL, NULL, ''),
(54, 'ALBERTO JR.', 'ROMORICA', 26, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(55, 'RECA MAE', 'ABOC', 20, 'FEMALE', 'Zone 3', '09379078013', NULL, 0, 0, 1, NULL, NULL, ''),
(56, 'MARILON', 'BENTULAN', 18, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(57, 'MARVIN', 'BENTULAN', 20, 'MALE', 'Zone 3', '09569897890', 'marvin.bentulan@plcedu.ph', 0, 0, 1, NULL, NULL, ''),
(58, 'MARY MARGARETTE', 'BENTULAN', 17, 'FEMALE', 'Zone 3', '09510466754', NULL, 0, 0, 1, NULL, NULL, ''),
(59, 'MECHEL', 'LLAUSAS', 16, 'FEMALE', 'Zone 3', '09125230435', 'bernaryreybadilla@gmail.com', 0, 0, 1, NULL, NULL, ''),
(60, 'REY BERNARD', 'BADILLA HORCERADA', 16, 'MALE', 'Zone 3', '09657935989', 'rogerhorcerada201@gmail.com', 0, 0, 1, NULL, NULL, ''),
(61, 'ROGER JR', 'MEDALLO', 24, 'MALE', 'Zone 3', '09269487690', 'meriamlood@gmail.com', 0, 0, 1, NULL, NULL, ''),
(62, 'MERIAM', 'LOOD', 31, 'FEMALE', 'Zone 3', '09161477612', 'flordelizlood@gmail.com', 0, 0, 1, NULL, NULL, ''),
(63, 'FLORDELIZ', 'LOOD', 28, 'FEMALE', 'Zone 3', '09361242401', NULL, 0, 0, 1, NULL, NULL, ''),
(64, 'ARA BELLA GRACE', 'LABADAN', 21, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(65, 'MIKE ANGELO', 'CABANEZ', 21, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(66, 'RIGO ALBRIN', 'MAINIT', 27, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(67, 'CRESTY NICHOL', 'PACANA', 17, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(68, 'JOVEN', 'BURAY', 19, 'MALE', 'Zone 3', '09067360163', 'jovendaguer7@gmail.com', 0, 0, 1, NULL, NULL, ''),
(69, 'JASMIN', 'ABRUEGUENA', 25, 'FEMALE', 'Zone 3', '09161760045', NULL, 0, 0, 1, NULL, NULL, ''),
(70, 'ALEXA', 'BABICAN', 25, 'FEMALE', 'Zone 3', '09853799995', NULL, 0, 0, 1, NULL, NULL, ''),
(71, 'MARJUN JR.', 'AMIT', 19, 'MALE', 'Zone 3', '09267957053', 'marjunami169@gmail.com', 0, 0, 1, NULL, NULL, ''),
(72, 'ROMEL', 'TIMAYNON', 26, 'MALE', 'Zone 3', '09354747920', NULL, 0, 0, 1, NULL, NULL, ''),
(73, 'RHONA JANE', 'BASALAN', 23, 'FEMALE', 'Zone 3', '09668967042', 'rhon basalan14@gmail.com', 0, 0, 1, NULL, NULL, ''),
(74, 'JOHN CARLO', 'ZAYAS', 21, 'MALE', 'Zone 3', '09361231931', NULL, 0, 0, 1, NULL, NULL, ''),
(75, 'JEAN MIKAH', 'BACUS', 19, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(76, 'JOHNRICO', 'BACUS', 20, 'MALE', 'Zone 3', '09069516015', 'johnrico.cagalitan1234@gmail.com', 0, 0, 1, NULL, NULL, ''),
(77, 'WINNIE CA MAE', 'BACUS', 19, 'FEMALE', 'Zone 3', '09550491153', 'winniecamae@gmail.com', 0, 0, 1, NULL, NULL, ''),
(78, 'RENEBOY', 'FELECIANO', 16, 'MALE', 'Zone 3', '09360876228', 'rocamoragreggy828@gmail.com', 0, 0, 1, NULL, NULL, ''),
(79, NULL, 'FELECIANO', 27, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(80, 'KENT JAYBERD', 'BERDON', 16, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(81, 'KEN ROXENNE', 'BERDON', 19, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(82, 'KENT JUNBERD', 'GALAN', 16, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(83, 'JODIE ANN', 'VEGA', 17, 'FEMALE', 'Zone 3', '09676143313', NULL, 0, 0, 1, NULL, NULL, ''),
(84, 'JUDY ANN', 'BERDON', 17, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(85, NULL, 'LOMONGGO', 27, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(86, 'DESIREE', 'HORCERADA', 19, 'FEMALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(87, 'BABE LYCA', 'CADALIN', 26, 'FEMALE', 'Zone 3', '09666373852', 'babebasalan@gmail.com', 0, 0, 1, NULL, NULL, ''),
(88, 'APRIL ROSE', 'ALBARINA', 25, 'FEMALE', 'Zone 3', '09166562217', 'aprilbasalan01@gmail.com', 0, 0, 1, NULL, NULL, ''),
(89, 'REGINE', 'HAMBRE', 25, 'MALE', 'Zone 3', '09264955440', 'zeuslaurete@gmail.com', 0, 0, 1, NULL, NULL, ''),
(90, 'PAUL RICHARD', 'BASALAN', 30, 'MALE', 'Zone 3', '09276617467', NULL, 0, 0, 1, NULL, NULL, ''),
(91, 'ERICH SUZAINE', 'CADALIN', 20, 'FEMALE', 'Zone 3', '09265735878', 'erichsuzaine.cadalin.7@gmail.com', 0, 0, 1, NULL, NULL, ''),
(92, 'BRYAN', 'ATULAN', 28, 'MALE', 'Zone 3', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(93, 'TRESHA MAE', 'BASALAN', 24, 'FEMALE', 'Zone 3', '09759074681', NULL, 0, 0, 1, NULL, NULL, ''),
(94, 'ZEWELLOYD', 'REDONDO', 19, 'MALE', 'Zone 3', '09351136480', 'Izewellovdaquiman@gmail.com', 0, 0, 1, NULL, NULL, ''),
(95, 'Ruben', 'Navacilla', 29, 'Male', 'Zone 3', '09658237813', 'N/A', 0, 0, 1, NULL, NULL, ''),
(96, 'Jesie', 'Hallazgo', 15, 'Male', 'Zone 3', '09979623496', 'N/A', 0, 0, 1, NULL, NULL, ''),
(97, 'Je Izel', 'Emata', 23, 'Female', 'Zone 3', '09558832130', 'N/A', 0, 0, 1, NULL, NULL, ''),
(98, 'Jessa', 'Emata', 21, 'Female', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(99, 'Kharl Vincent', 'Salapang', 15, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(100, 'Earl Jhoana', 'Labrador', 16, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(101, 'Cyrus II', 'Valcueba', 20, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(102, 'John Harley', 'Moreno', 15, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(103, 'Eddie', 'Escatron', 17, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(104, 'Dexter', 'Lomopog', 17, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(105, 'Drexler', 'Dagasuhan', 17, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(106, 'Oliver III', 'Gomez', 17, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(107, 'Jem Francis', 'Valcueba', 14, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(108, 'Christian Jake', 'Labrador', 14, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(109, 'Oshyen Antonette', 'Hallazgo', 13, 'Female', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(110, 'Nova', 'Mendaño', 25, 'Female', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(111, 'Alyssa', 'Velarde', 18, 'Female', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(112, 'Nicole Kate', 'Acierno', 21, 'Female', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(113, 'Danmer Weng', 'Dagasuhan', 19, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(114, 'Rojen Levie', 'Alleto', 21, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(115, 'Eddie Boy', 'Rosell', 24, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(116, 'Eddie Carl', 'Rosell', 25, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(117, 'Huizo', 'Achas', 27, 'Male', 'Zone 3', 'N/A', 'N/A', 0, 0, 1, NULL, NULL, ''),
(118, 'CLINT MICHAEL CEDIE', 'BACARRO', 18, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(119, 'ZHINELYVIEBS', 'SAO SAO', 19, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(120, 'FERDY', 'PARADILLO', NULL, NULL, 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(121, 'FAITH ROSE', 'BACARRO', 19, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(122, 'ESAN', 'MONTERDE', 15, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(123, 'ZHITZENILE', 'SAO SAO', 21, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(124, 'SHAYNE', 'GONZALES', 23, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(125, 'CHRISIL', 'MONTERDE', 24, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(126, 'JAY', 'GONZALES', 18, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(127, 'LEYAN JADE', 'MONTERDE', 20, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(128, 'JOHN BRYELL', 'LIBRES', 28, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(129, 'JEANCLAIRE JUMARIE', 'CANOY', 18, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(130, 'DARYL', 'PON', 24, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(131, 'JOHN SIMON', 'ABEJARON', 20, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(132, 'HARVEY IAN', 'ABEJARON', 20, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(133, 'DAVID CEASAR', 'ABEJARON', 18, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(134, 'GEINA MEE', 'ABEJARON', 24, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(135, 'JAY-ARE', 'CANOY', 26, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(136, 'VELMI SOR', 'MONTERDE', 22, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(137, 'IRIEZ', 'CANOY', 25, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(138, 'CRIS', 'SUGANOB', 16, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(139, 'JOHN RANDEL', 'GUMAPO', 20, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(140, 'RAIZA PAULENE', 'GUMAPO', 19, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(141, 'REYNALDO JR.', 'VALCURZA', 29, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(142, 'RUBY', 'SUGANOB', 19, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(143, 'NICOLE GEIN', 'ABEJARON', 21, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(144, 'CHRISTIAN REY', 'VALCURZA', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(145, 'NINA GABRIELLE', 'ABEJARON', 20, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(146, 'KRIZZA JEAN', 'PAJOTA', 29, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(147, 'ANGELOU GABRIEL', 'PAJOTA', 24, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(148, 'KAYMARK', 'REYES', 28, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(149, 'ZOE ANN', 'GEROY', 17, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(150, 'ANNE ROSE GAVEN', 'BESINGA', 24, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(151, 'JASPER JAY', 'AUTENTICO', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(152, 'RISHEL MAE', 'BESINGA', 28, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(153, 'SHIENNA DAWN', 'PAJOTA', 27, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(154, 'REYNABEL REYLAURENCE', 'ABEJARON', 22, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(155, 'RUBY', 'SUGANOB', 19, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(156, 'NICOLE GEIN', 'ABEJARON', 21, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(157, 'CHRISTIAN REY', 'VALCURZA', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(158, 'NINA GABRIELLE', 'ABEJARON', 20, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(159, 'KRIZZA JEAN', 'PAJOTA', 29, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(160, 'ANGELOU GABRIEL', 'PAJOTA', 24, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(161, 'KAYMARK', 'REYES', 28, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(162, 'ZOE ANN', 'GEROY', 17, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(163, 'ANNE ROSE GAVEN', 'BESINGA', 24, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(164, 'JASPER JAY', 'AUTENTICO', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(165, 'RISHEL MAE', 'BESINGA', 28, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(166, 'SHIENNA DAWN', 'PAJOTA', 27, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(167, 'REYNABEL REYLAURENCE', 'ABEJARON', 22, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(168, 'RALPH', 'ABEJARON', 16, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(169, 'DESERIE', 'ABEJARON', 20, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(170, 'NOVEY', 'GUNGOB', 23, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(171, 'CHRISALYN', 'GUNGOB', 22, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(172, 'MARVELUNA', 'GUNGOB', 19, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(173, 'JAKE', 'VELARDE', 19, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(174, 'JOHN CLINT', 'VELARDE', NULL, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(175, 'KIM PAUL', 'VELARDE', 27, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(176, 'JOHN BRYELL', 'LIBRES', 28, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(177, 'KENT PAUL', 'VELARDE', 27, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(178, 'SIEZMAN RHEILJOHN', 'VALCUEBA', 15, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(179, 'CHERLY', 'GERONDLO', 25, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(180, 'JOHN CHRISTIAN', 'SORILLA', 23, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(181, 'JEFFERSON JR.', 'UBAY', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(182, 'JHON PAUL', 'QUIQUIÑO', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(183, 'KINGLAWRENCE', 'PAGUIDOPON', 14, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(184, 'RALF DARREN', 'ELOPRE', 14, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(185, 'ROSEVILLA', 'ANGAN', 15, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(186, 'JADE', 'ANGAN', 13, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(187, 'MARK JHON GARTH', 'UBAY', 17, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(188, 'RHEA MAE', 'TAGALOG', 16, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(189, 'NIEL JUSTINE', 'BAGUIO', 23, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(190, 'SHAELA', 'MONTENEJO', 65, 'Female', 'Zone 1', '09546545646', 'shae@gmail.com', 0, 1, 0, 'Physical Disability', '', ''),
(191, 'JYLMAS', 'GRANDE', 18, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(192, 'NATALYA GEM', 'MISO', 16, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(193, 'NATASHA JAMIEL', 'ROYO', NULL, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(194, 'RUEL CEASAR', 'ROYO', 16, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(195, 'YRA JANE', 'ROYO', 15, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(196, 'ARJAYMYR', 'ROYO', 20, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(197, 'JOHN PAUL', 'SANCHEZ', 29, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(198, 'JOHN KENNEDY', 'SANCHEZ', 23, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(199, 'JASON', 'TAMPUS', 23, 'Male', 'Zone 1', '09132132132', 'jase12@gmail.com', 0, 0, 0, '', '', ''),
(200, 'KYLE SEBASTIAN', 'ORIGENES', 23, 'Male', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(201, 'TRISHA ANN', 'ABECIA', 23, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(202, 'KYLA', 'ZAYAS', 20, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(203, 'CEANDY ANN', 'JABIEN', 17, 'Female', 'Zone 1', NULL, NULL, 0, 0, 1, NULL, NULL, ''),
(204, 'PRINCESS', 'ABECIA', 18, 'Female', 'Zone 1', '09234234324', 'princess123l@gmail.com', 0, 1, 1, '', '', ''),
(213, 'Christian', 'Valmoria', 22, 'Male', 'Zone 4', '09542132132', 'cvalmoria@gmail.com', NULL, 0, 1, '', '', ''),
(214, 'Harry', 'Amahoy', 99, 'Male', 'Zone 5', '09897978975', 'HARl@gmail.com', NULL, 1, 1, 'Physical Disability', '', ''),
(215, 'Jims Carl', 'Pagtalunan', 99, 'Male', 'Zone 2', '09484654875', 'jmpagtalunan@gmail.com', NULL, 1, 1, 'Multiple Disabilities', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `residents_roles`
--

CREATE TABLE `residents_roles` (
  `Resroles_ID` int(11) NOT NULL,
  `resident_id` int(11) NOT NULL,
  `roles_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role`) VALUES
(1, 'leader'),
(2, 'resident');

-- --------------------------------------------------------

--
-- Table structure for table `venues`
--

CREATE TABLE `venues` (
  `venue_id` int(11) NOT NULL,
  `venue_name` varchar(150) NOT NULL,
  `venue_address` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `venues`
--

INSERT INTO `venues` (`venue_id`, `venue_name`, `venue_address`) VALUES
(1, 'Villanueva Municipal Gymnasium', 'Poblacion, Villanueva, Misamis Oriental'),
(2, 'Villanueva Town Plaza', 'Poblacion, Villanueva, Misamis Oriental'),
(3, 'Villanueva Sports Complex', 'Balacanas, Villanueva, Misamis Oriental'),
(4, 'Poblacion 3 Covered Court', 'Poblacion 3, Villanueva, Misamis Oriental'),
(5, 'Barangay LNK Covered Court', 'LNK, Villanueva, Misamis Oriental'),
(6, 'Municipal Hall Grounds', 'Municipal Hall, Villanueva, Misamis Oriental');

-- --------------------------------------------------------

--
-- Table structure for table `zoneleader_events`
--

CREATE TABLE `zoneleader_events` (
  `id` int(11) NOT NULL,
  `zoneleader_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `attendance_status` enum('attended','excused','absent') DEFAULT 'attended',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `zone_events`
--

CREATE TABLE `zone_events` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `zone` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `location` varchar(255) NOT NULL,
  `organizer_name` varchar(255) DEFAULT NULL,
  `status` enum('upcoming','ongoing','completed') DEFAULT 'upcoming',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `zone_events`
--

INSERT INTO `zone_events` (`id`, `title`, `description`, `zone`, `date`, `time`, `location`, `organizer_name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Clean Up Drive', 'Cleaning of all the drainage in barangay', 'All Zones', '2025-12-11', '09:00:00', 'All barangay', '', 'upcoming', '2025-12-11 16:35:22', '2025-12-11 16:35:22'),
(2, 'Evening with God', 'A sing and dance to praise him', 'Zone 1', '2025-12-12', '22:58:00', 'All barangay', '', 'upcoming', '2025-12-12 14:50:35', '2025-12-12 14:50:35');

-- --------------------------------------------------------

--
-- Table structure for table `zone_leaders`
--

CREATE TABLE `zone_leaders` (
  `ZoneLeader_ID` int(11) NOT NULL,
  `Resident_ID` int(11) NOT NULL,
  `Status` varchar(20) DEFAULT 'active',
  `Date_Assigned` date DEFAULT curdate(),
  `Emergency_Contact` varchar(20) DEFAULT NULL,
  `Blood_Type` varchar(10) DEFAULT NULL,
  `Medical_Notes` text DEFAULT NULL,
  `Zone` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `zone_leaders`
--

INSERT INTO `zone_leaders` (`ZoneLeader_ID`, `Resident_ID`, `Status`, `Date_Assigned`, `Emergency_Contact`, `Blood_Type`, `Medical_Notes`, `Zone`) VALUES
(10, 217, 'active', '2025-12-11', '09123212321', '', '', 'Zone 2'),
(12, 146, 'active', '2025-12-11', '', '', '', 'Zone 3'),
(15, 90, 'active', '2025-12-11', '', '', '', 'Zone 5'),
(17, 13, 'active', '2025-12-11', '', '', '', 'Zone 4'),
(18, 16, 'active', '2025-12-11', '', '', '', 'Zone 6'),
(20, 187, 'active', '2025-12-12', '09125354055', 'A+', '', 'Zone 1');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cfag`
--
ALTER TABLE `cfag`
  ADD PRIMARY KEY (`cfag_id`);

--
-- Indexes for table `cfag_members`
--
ALTER TABLE `cfag_members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `resident_id_2` (`resident_id`),
  ADD UNIQUE KEY `unique_resident` (`resident_id`),
  ADD KEY `resident_id` (`resident_id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`event_id`),
  ADD KEY `fk_event_venue` (`venue_id`);

--
-- Indexes for table `event_participations`
--
ALTER TABLE `event_participations`
  ADD PRIMARY KEY (`event_participation_id`),
  ADD KEY `Resident_ID` (`resident_id`),
  ADD KEY `Event_ID` (`event_id`);

--
-- Indexes for table `event_program`
--
ALTER TABLE `event_program`
  ADD PRIMARY KEY (`program_id`),
  ADD KEY `Event_ID` (`event_id`),
  ADD KEY `fk_program_venue` (`venue_id`);

--
-- Indexes for table `residents`
--
ALTER TABLE `residents`
  ADD PRIMARY KEY (`resident_id`);

--
-- Indexes for table `residents_roles`
--
ALTER TABLE `residents_roles`
  ADD PRIMARY KEY (`Resroles_ID`),
  ADD KEY `resident_id` (`resident_id`),
  ADD KEY `roles_id` (`roles_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`role_id`);

--
-- Indexes for table `venues`
--
ALTER TABLE `venues`
  ADD PRIMARY KEY (`venue_id`);

--
-- Indexes for table `zoneleader_events`
--
ALTER TABLE `zoneleader_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `zoneleader_id` (`zoneleader_id`),
  ADD KEY `event_id` (`event_id`);

--
-- Indexes for table `zone_events`
--
ALTER TABLE `zone_events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `zone_leaders`
--
ALTER TABLE `zone_leaders`
  ADD PRIMARY KEY (`ZoneLeader_ID`),
  ADD KEY `Resident_ID` (`Resident_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cfag`
--
ALTER TABLE `cfag`
  MODIFY `cfag_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cfag_members`
--
ALTER TABLE `cfag_members`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `event_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `event_participations`
--
ALTER TABLE `event_participations`
  MODIFY `event_participation_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=315;

--
-- AUTO_INCREMENT for table `event_program`
--
ALTER TABLE `event_program`
  MODIFY `program_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `residents`
--
ALTER TABLE `residents`
  MODIFY `resident_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=222;

--
-- AUTO_INCREMENT for table `residents_roles`
--
ALTER TABLE `residents_roles`
  MODIFY `Resroles_ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `venues`
--
ALTER TABLE `venues`
  MODIFY `venue_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `zoneleader_events`
--
ALTER TABLE `zoneleader_events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `zone_events`
--
ALTER TABLE `zone_events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `zone_leaders`
--
ALTER TABLE `zone_leaders`
  MODIFY `ZoneLeader_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cfag_members`
--
ALTER TABLE `cfag_members`
  ADD CONSTRAINT `cfag_members_ibfk_1` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`resident_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cfag_members_ibfk_2` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`resident_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cfag_members_ibfk_3` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`resident_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cfag_members_ibfk_4` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`resident_id`) ON DELETE CASCADE;

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `fk_event_venue` FOREIGN KEY (`venue_id`) REFERENCES `venues` (`venue_id`);

--
-- Constraints for table `event_program`
--
ALTER TABLE `event_program`
  ADD CONSTRAINT `event_program_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`event_id`),
  ADD CONSTRAINT `fk_program_venue` FOREIGN KEY (`venue_id`) REFERENCES `venues` (`venue_id`);

--
-- Constraints for table `residents_roles`
--
ALTER TABLE `residents_roles`
  ADD CONSTRAINT `residents_roles_ibfk_1` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`resident_id`),
  ADD CONSTRAINT `residents_roles_ibfk_2` FOREIGN KEY (`roles_id`) REFERENCES `roles` (`role_id`);

--
-- Constraints for table `zoneleader_events`
--
ALTER TABLE `zoneleader_events`
  ADD CONSTRAINT `zoneleader_events_ibfk_1` FOREIGN KEY (`zoneleader_id`) REFERENCES `zone_leaders` (`ZoneLeader_ID`),
  ADD CONSTRAINT `zoneleader_events_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `zone_events` (`id`);

--
-- Constraints for table `zone_leaders`
--
ALTER TABLE `zone_leaders`
  ADD CONSTRAINT `zone_leaders_ibfk_1` FOREIGN KEY (`Resident_ID`) REFERENCES `residents` (`resident_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
