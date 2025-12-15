-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 02, 2025 at 05:15 AM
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
  `status` varchar(50) NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cfag_members`
--

INSERT INTO `cfag_members` (`id`, `resident_id`, `status`) VALUES
(2, 3, 'active'),
(3, 2, 'active'),
(4, 1, 'active');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `event_id` int(11) NOT NULL,
  `event_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`event_id`, `event_name`) VALUES
(1, 'Symposium'),
(2, 'Kaadlawan Festival'),
(3, 'Araw ng Poblacion 3'),
(4, 'Linggo ng Kabataan');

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
(301, 2, 2, 3, '2025-05-19 09:49:52'),
(302, 2, 2, 5, '2025-05-19 09:49:55'),
(303, 1, 3, 6, '2025-05-19 12:17:35'),
(304, 210, 1, 15, '2025-05-19 12:55:02'),
(305, 210, 4, 11, '2025-05-19 12:55:24');

-- --------------------------------------------------------

--
-- Table structure for table `event_program`
--

CREATE TABLE `event_program` (
  `program_id` int(11) NOT NULL,
  `event_id` int(11) DEFAULT NULL,
  `program` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event_program`
--

INSERT INTO `event_program` (`program_id`, `event_id`, `program`) VALUES
(1, 2, 'Festival Dance'),
(2, 2, 'Sports Events'),
(3, 2, 'Mr. and Ms. Villa'),
(4, 2, 'Battle of the bands'),
(5, 2, 'Singing competitions'),
(6, 3, 'Community Clean-up'),
(7, 3, 'Sports Competitions'),
(8, 3, 'Esports Competitions'),
(9, 3, 'Mr. and Ms. Pob3'),
(10, 4, 'Mr. and Ms. LNK'),
(11, 4, 'Talent Show'),
(12, 4, 'Cheerdance'),
(13, 4, 'Esports Competitions'),
(14, 4, 'Sports Competitions'),
(15, 1, 'Health Awareness'),
(16, 1, 'Disaster Preparedness'),
(17, 1, 'Say No To Drugs Seminar'),
(18, 1, 'Teenage Pregnancy Awareness');

-- --------------------------------------------------------

--
-- Table structure for table `residents`
--

CREATE TABLE `residents` (
  `resident_id` int(11) NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `zone` varchar(255) DEFAULT NULL,
  `contact` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `residents`
--

INSERT INTO `residents` (`resident_id`, `first_name`, `last_name`, `age`, `gender`, `zone`, `contact`, `email`, `role_id`) VALUES
(1, 'REALLA ANN', 'BADILLA', 25, 'Female', 'Zone 6', '09277652688', 'badillareallaan@gmail.com', 1),
(2, 'REX AREN', 'BADILLA', 21, 'Male', 'Zone 6', '09277122988', 'badilla@gmail.com', 2),
(3, 'JONARD', 'DAGOMBOY', 18, 'Male', 'Purok 6, Barangay Po', '09053654413', 'jonard@gmail.com', 0),
(4, 'DIORENE', 'MAGARAO', 25, 'Female', 'Purok 6, Barangay Po', '09122123682', 'diorene@gmail.com', 0),
(5, 'JOCHEL JAMES', 'DESIERTO', 19, 'Male', 'Purok 6, Barangay Po', '09501234967', NULL, 0),
(6, 'JEHO JAMES', 'QLOTZ', 15, 'MALE', 'Poblacion 3, Villanu', '0935898207', NULL, 0),
(7, 'DARYL', 'MAGOZANG', 19, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(8, 'SHEILA MEA', 'BALAOD', 18, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(9, 'ARCHER', 'HAMRE', 28, 'MALE', 'Poblacion 3, Villanu', '09354748196', NULL, 0),
(10, 'JEMRIE', 'BACUS', 17, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(11, 'APRIL MAE', 'HERRERA', 20, 'Female', 'Poblacion 3', '09756298688', 'aprilmae.herrera30@gmail.com', 0),
(12, 'JHNIEL', 'TORRECAPA', 25, 'MALE', 'Poblacion 3, Villanu', '09531898866', 'jeancamba@yahoo.com', 0),
(13, 'JEWARI ANN', 'HERRERA', 30, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(14, 'CHRISTINE ROSE', 'HERRERA', 29, 'FEMALE', 'Poblacion 3, Villanu', '09317739666', 'herrera.christinerose@gmail.com', 0),
(15, 'RP JUN', 'DABLO', 20, 'MALE', 'Poblacion 3, Villanu', '09283343119', 'dablorpjun88@gmail.com', 0),
(16, 'CHRISTOPHER', 'HERRERA', 30, 'MALE', 'Poblacion 3, Villanu', NULL, 'herrerachristopher1983@gmail.com', 0),
(17, 'LEONEL AMA', 'BACUS', 17, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(18, 'GUINEFEL', 'BACUS', 24, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(19, 'KIM ANGELA', 'BACUS', 20, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(20, 'CHEZONY KLEINON', 'ALGONDRAS', 15, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(21, 'JAY LEIJO', 'AGPALISAN', 23, 'MALE', 'Poblacion 3, Villanu', NULL, 'agpalisanjay027@gmail.com', 0),
(22, 'APRIL ROSE', 'DABLO', 28, 'FEMALE', 'Poblacion 3, Villanu', '09351898339', 'dablooprrose@gmail.com', 0),
(23, 'HARA JAYLYN', 'QUEMADO', 16, 'FEMALE', 'Poblacion 3, Villanu', '09361135559', 'harajquemada@gmail.com', 0),
(24, 'MYSCHIEL MAE', 'DABLO', 16, 'FEMALE', 'Poblacion 3, Villanu', '09368986144', 'dablomysche@gmail.com', 0),
(25, 'JONNEL', 'SACASIAN', 15, 'MALE', 'Poblacion 3, Villanu', '09589612918', NULL, 2),
(26, 'JERALD HAZE', 'SOLVER', 18, 'MALE', 'Poblacion 3, Villanu', '09569821418', NULL, 0),
(27, 'CHELANN', 'BALAOD', 18, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(28, 'JUN PREYL', 'BALAOD', 19, 'MALE', 'Poblacion 3, Villanu', '09308072078', 'impreyl18@gmail.com', 0),
(29, 'JAMES ARMAND', 'SOLVER', 22, 'MALE', 'Poblacion 3, Villanu', '09569821418', 'semid1411@gmail.com', 0),
(30, 'JOAN', 'BALAOD', 20, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(31, 'MARIA ESTELLA', 'AMIT', 21, 'FEMALE', 'Poblacion 3, Villanu', '09318632721', 'amitmariaestella123@gmail.com', 0),
(32, 'JOJERT', 'HINAUTAN', 24, 'MALE', 'Poblacion 3, Villanu', '09278796878', NULL, 0),
(33, 'SWEARJEAN', 'AMIT', 17, 'FEMALE', 'Poblacion 3, Villanu', '09480189070', 'swearjeanamit123@gmail.com', 0),
(34, 'HONEYGLEN', 'URSAL', 18, 'FEMALE', 'Poblacion 3, Villanu', '09383474332', NULL, 0),
(35, 'JAMAICA', 'URSAL', 19, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(36, 'ELIZA JOY', 'NARCISO', 16, 'FEMALE', 'Poblacion 3, Villanu', '09510847482', NULL, 0),
(37, 'NATHAN JAMES', 'FLORES', 28, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(38, 'SEAN MICHAEL', 'HAMRE', 18, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(39, 'MEICHEL', 'LALUSA', 15, 'FEMALE', 'Poblacion 3, Villanu', '09129230455', NULL, 0),
(40, 'REY BENJARD', 'BADILLA', 16, 'MALE', 'Poblacion 3, Villanu', '09367982699', 'reybenjardbadilla@gmail.com', 0),
(41, 'CHRISTIAN MARK', 'ANTOQUENA', 19, 'MALE', 'Poblacion 3, Villanu', '09367218338', NULL, 0),
(42, 'ASHLEY', 'MACAPAGAL', 18, 'FEMALE', 'Poblacion 3, Villanu', '09358622681', NULL, 0),
(43, 'DANELCA JOY', 'ANTOQUENA', 20, 'FEMALE', 'Poblacion 3, Villanu', '09389276277', NULL, 0),
(44, 'ELEIGIO', 'ANTOQUENA', 22, 'MALE', 'Poblacion 3, Villanu', '09357916584', NULL, 0),
(45, 'KENT JHON', 'BEDRON', 25, 'MALE', 'Poblacion 3, Villanu', '09167100661', NULL, 0),
(46, 'JOHN MIKAEL', 'PADOR', 25, 'MALE', 'Poblacion 3, Villanu', '09975006641', 'JMSIKEPADOR112@GMAIL.COM', 0),
(47, 'MARIEANTETH', 'DICOY', 27, 'FEMALE', 'Poblacion 3, Villanu', '09265423766', NULL, 0),
(48, 'MARIBETH', 'DICOY', 24, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(49, 'DHO JAY', 'ENTERINA', 19, 'MALE', 'Poblacion 3, Villanu', '09078870415', NULL, 0),
(50, 'RENEBOY', 'SOLVER', 17, 'MALE', 'Poblacion 3, Villanu', '09358831106', NULL, 0),
(51, 'ROSE ANN', 'SOLVER', 18, 'FEMALE', 'Poblacion 3, Villanu', '09378831406', NULL, 0),
(52, 'RECHEL ROSE', 'ABOC', 22, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(53, 'RENZO', 'BADILLA', 23, 'MALE', 'Poblacion 3, Villanu', '09458318801', 'renzo.badilla@gmail.com', 0),
(54, 'ALBERTO JR.', 'ROMORICA', 26, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(55, 'RECA MAE', 'ABOC', 20, 'FEMALE', 'Poblacion 3, Villanu', '09379078013', NULL, 0),
(56, 'MARILON', 'BENTULAN', 18, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(57, 'MARVIN', 'BENTULAN', 20, 'MALE', 'Poblacion 3, Villanu', '09569897890', 'marvin.bentulan@plcedu.ph', 0),
(58, 'MARY MARGARETTE', 'BENTULAN', 17, 'FEMALE', 'Poblacion 3, Villanu', '09510466754', NULL, 0),
(59, 'MECHEL', 'LLAUSAS', 16, 'FEMALE', 'Poblacion 3, Villanu', '09125230435', 'bernaryreybadilla@gmail.com', 0),
(60, 'REY BERNARD', 'BADILLA HORCERADA', 16, 'MALE', 'Poblacion 3, Villanu', '09657935989', 'rogerhorcerada201@gmail.com', 0),
(61, 'ROGER JR', 'MEDALLO', 24, 'MALE', 'Poblacion 3, Villanu', '09269487690', 'meriamlood@gmail.com', 0),
(62, 'MERIAM', 'LOOD', 31, 'FEMALE', 'Poblacion 3, Villanu', '09161477612', 'flordelizlood@gmail.com', 0),
(63, 'FLORDELIZ', 'LOOD', 28, 'FEMALE', 'Poblacion 3, Villanu', '09361242401', NULL, 0),
(64, 'ARA BELLA GRACE', 'LABADAN', 21, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(65, 'MIKE ANGELO', 'CABANEZ', 21, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(66, 'RIGO ALBRIN', 'MAINIT', 27, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(67, 'CRESTY NICHOL', 'PACANA', 17, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(68, 'JOVEN', 'BURAY', 19, 'MALE', 'Poblacion 3, Villanu', '09067360163', 'jovendaguer7@gmail.com', 0),
(69, 'JASMIN', 'ABRUEGUENA', 25, 'FEMALE', 'Poblacion 3, Villanu', '09161760045', NULL, 0),
(70, 'ALEXA', 'BABICAN', 25, 'FEMALE', 'Poblacion 3, Villanu', '09853799995', NULL, 0),
(71, 'MARJUN JR.', 'AMIT', 19, 'MALE', 'Poblacion 3, Villanu', '09267957053', 'marjunami169@gmail.com', 0),
(72, 'ROMEL', 'TIMAYNON', 26, 'MALE', 'Poblacion 3, Villanu', '09354747920', NULL, 0),
(73, 'RHONA JANE', 'BASALAN', 23, 'FEMALE', 'Poblacion 3, Villanu', '09668967042', 'rhon basalan14@gmail.com', 0),
(74, 'JOHN CARLO', 'ZAYAS', 21, 'MALE', 'Poblacion 3, Villanu', '09361231931', NULL, 0),
(75, 'JEAN MIKAH', 'BACUS', 19, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(76, 'JOHNRICO', 'BACUS', 20, 'MALE', 'Poblacion 3, Villanu', '09069516015', 'johnrico.cagalitan1234@gmail.com', 0),
(77, 'WINNIE CA MAE', 'BACUS', 19, 'FEMALE', 'Poblacion 3, Villanu', '09550491153', 'winniecamae@gmail.com', 0),
(78, 'RENEBOY', 'FELECIANO', 16, 'MALE', 'Poblacion 3, Villanu', '09360876228', 'rocamoragreggy828@gmail.com', 0),
(79, NULL, 'FELECIANO', 27, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(80, 'KENT JAYBERD', 'BERDON', 16, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(81, 'KEN ROXENNE', 'BERDON', 19, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(82, 'KENT JUNBERD', 'GALAN', 16, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(83, 'JODIE ANN', 'VEGA', 17, 'FEMALE', 'Poblacion 3, Villanu', '09676143313', NULL, 0),
(84, 'JUDY ANN', 'BERDON', 17, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(85, NULL, 'LOMONGGO', 27, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(86, 'DESIREE', 'HORCERADA', 19, 'FEMALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(87, 'BABE LYCA', 'CADALIN', 26, 'FEMALE', 'Poblacion 3, Villanu', '09666373852', 'babebasalan@gmail.com', 0),
(88, 'APRIL ROSE', 'ALBARINA', 25, 'FEMALE', 'Poblacion 3, Villanu', '09166562217', 'aprilbasalan01@gmail.com', 0),
(89, 'REGINE', 'HAMBRE', 25, 'MALE', 'Poblacion 3, Villanu', '09264955440', 'zeuslaurete@gmail.com', 0),
(90, 'PAUL RICHARD', 'BASALAN', 30, 'MALE', 'Poblacion 3, Villanu', '09276617467', NULL, 0),
(91, 'ERICH SUZAINE', 'CADALIN', 20, 'FEMALE', 'Poblacion 3, Villanu', '09265735878', 'erichsuzaine.cadalin.7@gmail.com', 0),
(92, 'BRYAN', 'ATULAN', 28, 'MALE', 'Poblacion 3, Villanu', NULL, NULL, 0),
(93, 'TRESHA MAE', 'BASALAN', 24, 'FEMALE', 'Poblacion 3, Villanu', '09759074681', NULL, 0),
(94, 'ZEWELLOYD', 'REDONDO', 19, 'MALE', 'Poblacion 3, Villanu', '09351136480', 'Izewellovdaquiman@gmail.com', 0),
(95, 'Ruben', 'Navacilla', 29, 'Male', 'Poblacion 3, Villanu', '09658237813', 'N/A', 0),
(96, 'Jesie', 'Hallazgo', 15, 'Male', 'Poblacion 3, Villanu', '09979623496', 'N/A', 0),
(97, 'Je Izel', 'Emata', 23, 'Female', 'Poblacion 3, Villanu', '09558832130', 'N/A', 0),
(98, 'Jessa', 'Emata', 21, 'Female', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(99, 'Kharl Vincent', 'Salapang', 15, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(100, 'Earl Jhoana', 'Labrador', 16, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(101, 'Cyrus II', 'Valcueba', 20, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(102, 'John Harley', 'Moreno', 15, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(103, 'Eddie', 'Escatron', 17, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(104, 'Dexter', 'Lomopog', 17, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(105, 'Drexler', 'Dagasuhan', 17, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(106, 'Oliver III', 'Gomez', 17, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(107, 'Jem Francis', 'Valcueba', 14, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(108, 'Christian Jake', 'Labrador', 14, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(109, 'Oshyen Antonette', 'Hallazgo', 13, 'Female', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(110, 'Nova', 'Mendaño', 25, 'Female', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(111, 'Alyssa', 'Velarde', 18, 'Female', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(112, 'Nicole Kate', 'Acierno', 21, 'Female', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(113, 'Danmer Weng', 'Dagasuhan', 19, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(114, 'Rojen Levie', 'Alleto', 21, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(115, 'Eddie Boy', 'Rosell', 24, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(116, 'Eddie Carl', 'Rosell', 25, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(117, 'Huizo', 'Achas', 27, 'Male', 'Poblacion 3, Villanu', 'N/A', 'N/A', 0),
(118, 'CLINT MICHAEL CEDIE', 'BACARRO', 18, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(119, 'ZHINELYVIEBS', 'SAO SAO', 19, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(120, 'FERDY', 'PARADILLO', NULL, NULL, 'Misamis Orient Villa', NULL, NULL, 0),
(121, 'FAITH ROSE', 'BACARRO', 19, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(122, 'ESAN', 'MONTERDE', 15, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(123, 'ZHITZENILE', 'SAO SAO', 21, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(124, 'SHAYNE', 'GONZALES', 23, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(125, 'CHRISIL', 'MONTERDE', 24, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(126, 'JAY', 'GONZALES', 18, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(127, 'LEYAN JADE', 'MONTERDE', 20, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(128, 'JOHN BRYELL', 'LIBRES', 28, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(129, 'JEANCLAIRE JUMARIE', 'CANOY', 18, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(130, 'DARYL', 'PON', 24, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(131, 'JOHN SIMON', 'ABEJARON', 20, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(132, 'HARVEY IAN', 'ABEJARON', 20, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(133, 'DAVID CEASAR', 'ABEJARON', 18, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(134, 'GEINA MEE', 'ABEJARON', 24, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(135, 'JAY-ARE', 'CANOY', 26, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(136, 'VELMI SOR', 'MONTERDE', 22, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(137, 'IRIEZ', 'CANOY', 25, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(138, 'CRIS', 'SUGANOB', 16, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(139, 'JOHN RANDEL', 'GUMAPO', 20, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(140, 'RAIZA PAULENE', 'GUMAPO', 19, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(141, 'REYNALDO JR.', 'VALCURZA', 29, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(142, 'RUBY', 'SUGANOB', 19, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(143, 'NICOLE GEIN', 'ABEJARON', 21, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(144, 'CHRISTIAN REY', 'VALCURZA', 17, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(145, 'NINA GABRIELLE', 'ABEJARON', 20, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(146, 'KRIZZA JEAN', 'PAJOTA', 29, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(147, 'ANGELOU GABRIEL', 'PAJOTA', 24, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(148, 'KAYMARK', 'REYES', 28, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(149, 'ZOE ANN', 'GEROY', 17, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(150, 'ANNE ROSE GAVEN', 'BESINGA', 24, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(151, 'JASPER JAY', 'AUTENTICO', 17, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(152, 'RISHEL MAE', 'BESINGA', 28, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(153, 'SHIENNA DAWN', 'PAJOTA', 27, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(154, 'REYNABEL REYLAURENCE', 'ABEJARON', 22, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(155, 'RUBY', 'SUGANOB', 19, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(156, 'NICOLE GEIN', 'ABEJARON', 21, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(157, 'CHRISTIAN REY', 'VALCURZA', 17, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(158, 'NINA GABRIELLE', 'ABEJARON', 20, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(159, 'KRIZZA JEAN', 'PAJOTA', 29, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(160, 'ANGELOU GABRIEL', 'PAJOTA', 24, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(161, 'KAYMARK', 'REYES', 28, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(162, 'ZOE ANN', 'GEROY', 17, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(163, 'ANNE ROSE GAVEN', 'BESINGA', 24, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(164, 'JASPER JAY', 'AUTENTICO', 17, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(165, 'RISHEL MAE', 'BESINGA', 28, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(166, 'SHIENNA DAWN', 'PAJOTA', 27, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(167, 'REYNABEL REYLAURENCE', 'ABEJARON', 22, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(168, 'RALPH', 'ABEJARON', 16, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(169, 'DESERIE', 'ABEJARON', 20, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(170, 'NOVEY', 'GUNGOB', 23, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(171, 'CHRISALYN', 'GUNGOB', 22, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(172, 'MARVELUNA', 'GUNGOB', 19, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(173, 'JAKE', 'VELARDE', 19, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(174, 'JOHN CLINT', 'VELARDE', NULL, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(175, 'KIM PAUL', 'VELARDE', 27, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(176, 'JOHN BRYELL', 'LIBRES', 28, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(177, 'KENT PAUL', 'VELARDE', 27, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(178, 'SIEZMAN RHEILJOHN', 'VALCUEBA', 15, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(179, 'CHERLY', 'GERONDLO', 25, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(180, 'JOHN CHRISTIAN', 'SORILLA', 23, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(181, 'JEFFERSON JR.', 'UBAY', 17, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(182, 'JHON PAUL', 'QUIQUIÑO', 17, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(183, 'KINGLAWRENCE', 'PAGUIDOPON', 14, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(184, 'RALF DARREN', 'ELOPRE', 14, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(185, 'ROSEVILLA', 'ANGAN', 15, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(186, 'JADE', 'ANGAN', 13, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(187, 'MARK JHON GARTH', 'UBAY', 17, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(188, 'RHEA MAE', 'TAGALOG', 16, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(189, 'NIEL JUSTINE', 'BAGUIO', 23, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(190, 'SHAELA', 'MONTENEJO', 19, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(191, 'JYLMAS', 'GRANDE', 18, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(192, 'NATALYA GEM', 'MISO', 16, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(193, 'NATASHA JAMIEL', 'ROYO', NULL, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(194, 'RUEL CEASAR', 'ROYO', 16, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(195, 'YRA JANE', 'ROYO', 15, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(196, 'ARJAYMYR', 'ROYO', 20, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(197, 'JOHN PAUL', 'SANCHEZ', 29, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(198, 'JOHN KENNEDY', 'SANCHEZ', 23, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(199, 'JASON', 'TAMPUS', 23, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(200, 'KYLE SEBASTIAN', 'ORIGENES', 23, 'Male', 'Misamis Orient Villa', NULL, NULL, 0),
(201, 'TRISHA ANN', 'ABECIA', 23, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(202, 'KYLA', 'ZAYAS', 20, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(203, 'CEANDY ANN', 'JABIEN', 17, 'Female', 'Misamis Orient Villa', NULL, NULL, 0),
(204, 'PRINCESS', 'ABECIA', 18, 'Female', 'Misamis Orient Villa', NULL, NULL, 0);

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
-- Table structure for table `zone_leaders`
--

CREATE TABLE `zone_leaders` (
  `ZoneLeader_ID` int(11) NOT NULL,
  `Resident_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `zone_leaders`
--

INSERT INTO `zone_leaders` (`ZoneLeader_ID`, `Resident_ID`) VALUES
(5, 13),
(1, 16),
(2, 30),
(3, 62),
(4, 90),
(6, 146);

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
  ADD KEY `resident_id` (`resident_id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`event_id`);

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
  ADD KEY `Event_ID` (`event_id`);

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `event_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `event_participations`
--
ALTER TABLE `event_participations`
  MODIFY `event_participation_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=306;

--
-- AUTO_INCREMENT for table `event_program`
--
ALTER TABLE `event_program`
  MODIFY `program_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `residents`
--
ALTER TABLE `residents`
  MODIFY `resident_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=211;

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
-- AUTO_INCREMENT for table `zone_leaders`
--
ALTER TABLE `zone_leaders`
  MODIFY `ZoneLeader_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cfag_members`
--
ALTER TABLE `cfag_members`
  ADD CONSTRAINT `cfag_members_ibfk_1` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`resident_id`) ON DELETE CASCADE;

--
-- Constraints for table `event_program`
--
ALTER TABLE `event_program`
  ADD CONSTRAINT `event_program_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`Event_ID`);

--
-- Constraints for table `residents_roles`
--
ALTER TABLE `residents_roles`
  ADD CONSTRAINT `residents_roles_ibfk_1` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`resident_id`),
  ADD CONSTRAINT `residents_roles_ibfk_2` FOREIGN KEY (`roles_id`) REFERENCES `roles` (`role_id`);

--
-- Constraints for table `zone_leaders`
--
ALTER TABLE `zone_leaders`
  ADD CONSTRAINT `zone_leaders_ibfk_1` FOREIGN KEY (`Resident_ID`) REFERENCES `residents` (`resident_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
