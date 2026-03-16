-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 13, 2026 at 12:27 PM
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
-- Database: `sample`
--

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `title`, `message`, `image`, `created_at`) VALUES
(22, 'System Maintenance Notice', 'The PWD Record Management System will be offline for a security update on Friday, May 24, 2026, from 8:00 AM to 12:00 PM PST. This is a crucial update to enhance the protection of user data privacy. We apologize for any inconvenience.', '1772773327_Gemini_Generated_Image_lqygqplqygqplqyg.png', '2026-03-06 05:02:07'),
(23, 'Annual PWD Livelihood Seminar', 'We are excited to announce our upcoming seminar: \"Developing Skills for the Future.\" This event is open to all registered PWDs in Iloilo City. It will be held at the City Hall Auditorium on June 15, 2026, starting at 9:00 AM. Refreshments will be provided. Please bring your PWD ID.', '1772773452_Gemini_Generated_Image_nk1gtvnk1gtvnk1g.png', '2026-03-06 05:04:12'),
(33, 'General Meeting', 'We will have a Meeting about our organization and election of officers. March 13, 2026 at E. B. Magalona Covered Court', '1773189190_images (8).jpg', '2026-03-11 00:33:10'),
(34, 'Christmas Party 2025', 'Good Day Everyone!! We will be having our year end party on Dec 20, 202t at Motorpool!!', '1773190434_vector-christmas-party-poster-design-template-christmas-related-ornaments-H97YR7.jpg', '2026-03-11 00:53:54');

-- --------------------------------------------------------

--
-- Table structure for table `announcement_archive`
--

CREATE TABLE `announcement_archive` (
  `id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `original_created_at` datetime DEFAULT NULL,
  `archived_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcement_archive`
--

INSERT INTO `announcement_archive` (`id`, `title`, `message`, `image`, `original_created_at`, `archived_at`) VALUES
(35, 'dd', 'ddd', '', '2026-03-13 09:48:56', '2026-03-13 07:24:01'),
(36, 'xx', 'xx', '', '2026-03-13 09:59:29', '2026-03-13 07:23:58'),
(37, 'ss', 'ss', '', '2026-03-13 13:35:25', '2026-03-13 07:23:55');

-- --------------------------------------------------------

--
-- Table structure for table `barangay`
--

CREATE TABLE `barangay` (
  `id` int(11) NOT NULL,
  `brgy_name` varchar(100) NOT NULL,
  `brgy_captain` varchar(100) NOT NULL,
  `contact` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barangay`
--

INSERT INTO `barangay` (`id`, `brgy_name`, `brgy_captain`, `contact`) VALUES
(10, 'Alacaygan', 'John Doe', '09090909443'),
(15, 'Alicante', 'Angel Lim', '09958351754'),
(34, 'Poblacion', 'Fernando Poe', '09233345543'),
(35, 'Tomongtong', 'Bong Marcos', '09340244444');

-- --------------------------------------------------------

--
-- Table structure for table `disability_type`
--

CREATE TABLE `disability_type` (
  `id` int(11) NOT NULL,
  `disability_name` varchar(150) NOT NULL,
  `parent_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `disability_type`
--

INSERT INTO `disability_type` (`id`, `disability_name`, `parent_id`) VALUES
(1, 'Deaf or Hard of Hearing', NULL),
(2, 'Intellectual Disability', NULL),
(3, 'Learning Disability', NULL),
(4, 'Mental Disability', NULL),
(5, 'Physical Disability (Orthopedic)', NULL),
(6, 'Psychosocial Disability', NULL),
(7, 'Speech and Language Impairment', NULL),
(8, 'Visual Disability', NULL),
(9, 'Cancer (RA11215)', NULL),
(10, 'Rare Disease (RA10747)', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `distribution_logs`
--

CREATE TABLE `distribution_logs` (
  `id` int(11) NOT NULL,
  `pwd_id` int(11) NOT NULL,
  `applicant_name` varchar(255) DEFAULT NULL,
  `barangay_id` int(11) NOT NULL,
  `barangay_name` varchar(255) DEFAULT NULL,
  `program_name` varchar(255) NOT NULL,
  `remarks` text DEFAULT NULL,
  `date_encoded` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `distribution_logs`
--

INSERT INTO `distribution_logs` (`id`, `pwd_id`, `applicant_name`, `barangay_id`, `barangay_name`, `program_name`, `remarks`, `date_encoded`) VALUES
(120, 94, NULL, 10, NULL, 'Free Medical Consultation and Check-up', 'free checkup', '2026-03-11 00:36:37'),
(121, 90, NULL, 10, NULL, 'Free Medical Consultation and Check-up', 'free checkup', '2026-03-11 00:36:37'),
(122, 91, NULL, 10, NULL, 'Free Medical Consultation and Check-up', 'free checkup', '2026-03-11 00:36:37'),
(123, 92, NULL, 15, NULL, 'Free Medical Consultation and Check-up', 'free checkup', '2026-03-11 00:36:37'),
(124, 93, NULL, 34, NULL, 'Free Medical Consultation and Check-up', 'free checkup', '2026-03-11 00:36:37'),
(125, 90, NULL, 10, NULL, ' PWD Inclusive Job Fair', 'Released from Barangay Request: ss', '2026-03-10 17:38:03'),
(126, 90, NULL, 10, NULL, 'Wheelchair', 'Released from Barangay Request: needy', '2026-03-10 17:38:37'),
(127, 98, NULL, 10, NULL, 'Tulong Hanap Buhay', 'ddd', '2026-03-12 16:13:51'),
(128, 101, 'DOE, JOHN', 10, 'Alacaygan', 'Scholarship Program', 'dd', '2026-03-13 00:39:27'),
(129, 98, 'MESIAS, OLIVER', 10, 'Alacaygan', 'Scholarship Program', 'dd', '2026-03-13 00:39:27'),
(130, 100, 'SNN, MSMMS', 10, 'Alacaygan', 'Scholarship Program', 'dd', '2026-03-13 00:39:27'),
(131, 99, 'SS, SSSS', 10, 'Alacaygan', 'Scholarship Program', 'dd', '2026-03-13 00:39:27'),
(132, 101, 'DOE, JOHN', 10, 'Alacaygan', 'Scholarship Program', 'dd', '2026-03-13 00:39:28'),
(133, 98, 'MESIAS, OLIVER', 10, 'Alacaygan', 'Scholarship Program', 'dd', '2026-03-13 00:39:28'),
(134, 100, 'SNN, MSMMS', 10, 'Alacaygan', 'Scholarship Program', 'dd', '2026-03-13 00:39:28'),
(135, 99, 'SS, SSSS', 10, 'Alacaygan', 'Scholarship Program', 'dd', '2026-03-13 00:39:28'),
(136, 101, NULL, 10, NULL, 'Scholarship Program', 'Released from Barangay Request: ', '2026-03-12 17:44:10'),
(137, 100, 'snn, msmms', 10, 'Alacaygan', 'Scholarship Program', 'Released from Barangay Request: aa', '2026-03-12 17:46:39'),
(138, 99, 'ss, ssss', 10, 'Alacaygan', 'Scholarship Program', 'Released from Barangay Request: dd', '2026-03-12 17:55:35'),
(139, 98, 'mesias, oliver', 10, 'Alacaygan', 'Scholarship Program', 'Released from Barangay Request: sss', '2026-03-12 17:57:46'),
(140, 99, 'ss, ssss', 10, 'Alacaygan', ' PWD Inclusive Job Fair', 'Released from Barangay Request: ss', '2026-03-12 17:59:23'),
(141, 101, 'doe, john', 10, 'Alacaygan', 'Tulong Hanap Buhay', 'Released from Barangay Request: ss', '2026-03-12 18:32:52'),
(142, 103, 'DD, DDD', 10, 'Alacaygan', 'Tulong Hanap Buhay', 'ccc', '2026-03-13 05:33:26'),
(143, 103, 'DD, DDD', 10, 'Alacaygan', 'Tulong Hanap Buhay', 'ccc', '2026-03-13 05:33:27'),
(144, 98, 'MESIAS, OLIVER', 10, 'Alacaygan', 'Scholarship Program', 'c', '2026-03-13 05:33:41'),
(145, 99, 'SS, SSSS', 10, 'Alacaygan', 'Tulong Hanap Buhay', 'ddd', '2026-03-13 05:35:09'),
(146, 103, 'DD, DDD', 10, 'Alacaygan', 'Scholarship Program', 'sss', '2026-03-13 05:36:09'),
(147, 99, 'SS, SSSS', 10, 'Alacaygan', 'Scholarship Program', 'sss', '2026-03-13 05:36:09'),
(148, 101, 'DOE, JOHN', 10, 'Alacaygan', 'Scholarship Program', '', '2026-03-13 05:37:13'),
(149, 101, 'DOE, JOHN', 10, 'Alacaygan', 'Scholarship Program', '', '2026-03-13 05:37:14'),
(150, 103, 'DD, DDD', 10, 'Alacaygan', ' PWD Inclusive Job Fair', 'ddd', '2026-03-13 05:44:33'),
(151, 101, 'doe, john', 10, 'Alacaygan', 'Tulong Hanap Buhay', 'Released from Barangay Request: 12', '2026-03-12 23:21:10'),
(152, 103, 'dd, ddd', 10, 'Alacaygan', 'Tulong Hanap Buhay', 'Released from Barangay Request: 12', '2026-03-12 23:21:15'),
(153, 101, 'doe, john', 10, 'Alacaygan', 'Tulong Hanap Buhay', 'Released from Barangay Request: dd', '2026-03-12 23:21:59'),
(154, 98, 'mesias, oliver', 10, 'Alacaygan', 'Tulong Hanap Buhay', 'Released from Barangay Request: 12', '2026-03-12 23:22:34'),
(155, 103, 'DD, DDD', 10, 'Alacaygan', 'Tulong Hanap Buhay', '', '2026-03-13 06:30:48'),
(156, 101, 'DOE, JOHN', 10, 'Alacaygan', 'Tulong Hanap Buhay', '', '2026-03-13 06:30:48'),
(157, 98, 'MESIAS, OLIVER', 10, 'Alacaygan', 'Tulong Hanap Buhay', '', '2026-03-13 06:30:48'),
(158, 100, 'SNN, MSMMS', 10, 'Alacaygan', 'Tulong Hanap Buhay', '', '2026-03-13 06:30:48'),
(159, 99, 'SS, SSSS', 10, 'Alacaygan', 'Tulong Hanap Buhay', '', '2026-03-13 06:30:48'),
(160, 103, 'dd, ddd', 10, 'Alacaygan', 'Tulong Hanap Buhay', 'Released from Barangay Request: ww', '2026-03-12 23:34:32'),
(161, 101, 'DOE, JOHN', 10, 'Alacaygan', 'Tulong Hanap Buhay', 'xxxxxxxx', '2026-03-13 06:37:35'),
(162, 101, 'doe, john', 10, 'Alacaygan', 'Tulong Hanap Buhay', 'Released from Barangay Request: ww', '2026-03-12 23:42:35'),
(163, 99, 'SS, SSSS', 10, 'Alacaygan', 'Tulong Hanap Buhay', '', '2026-03-13 06:45:57'),
(164, 103, 'DD, DDD', 10, 'Alacaygan', 'mkiii', 'xx', '2026-03-13 06:48:32'),
(165, 101, 'DOE, JOHN', 10, 'Alacaygan', 'mkiii', 'xx', '2026-03-13 06:48:32');

-- --------------------------------------------------------

--
-- Table structure for table `doctor_time_slots`
--

CREATE TABLE `doctor_time_slots` (
  `id` int(11) NOT NULL,
  `slot_date` date NOT NULL,
  `slot_time` varchar(20) DEFAULT NULL,
  `is_available` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor_time_slots`
--

INSERT INTO `doctor_time_slots` (`id`, `slot_date`, `slot_time`, `is_available`) VALUES
(299, '2026-03-02', '800900', 0),
(300, '2026-03-02', '9001000', 1),
(301, '2026-03-02', '10001100', 1),
(302, '2026-03-02', '11001200', 0),
(303, '2026-03-02', '100200', 0),
(304, '2026-03-02', '200300', 0),
(305, '2026-03-02', '300400', 0),
(307, '2026-03-13', '11001200', 0),
(308, '2026-03-04', '9001000', 0),
(309, '2026-03-03', '9001000', 0),
(310, '2026-03-03', '10001100', 0),
(311, '2026-03-03', '800900', 0),
(312, '2026-03-03', '11001200', 0),
(313, '2026-03-03', '200300', 0),
(319, '2026-04-01', '800900', 0),
(320, '2026-04-01', '10001100', 0),
(321, '2026-04-01', '9001000', 0),
(322, '2026-04-01', '11001200', 0),
(323, '2026-04-01', '100200', 0),
(324, '2026-04-01', '200300', 0),
(325, '2026-04-01', '300400', 0),
(326, '2026-03-03', '100200', 0),
(335, '2026-03-03', '300400', 0),
(336, '2026-03-04', '800900', 0);

-- --------------------------------------------------------

--
-- Table structure for table `myusers`
--

CREATE TABLE `myusers` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('super_admin','barangay_admin','doctor','pwd') NOT NULL DEFAULT 'barangay_admin',
  `barangay_id` int(11) DEFAULT NULL,
  `related_pwd_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `myusers`
--

INSERT INTO `myusers` (`user_id`, `full_name`, `email`, `password`, `role`, `barangay_id`, `related_pwd_id`, `created_at`) VALUES
(1, 'Super Admin', 'admin@gmail.com', 'admin123', 'super_admin', NULL, NULL, '2025-09-23 03:06:39'),
(9, 'John Doe', 'alacaygan@gmail.com', '$2y$10$paqgz32B9SNLs6SjDMYJ2.2T.b7/RWT2Hsb.VjyaM9jedzmFPEpvi', 'barangay_admin', 10, NULL, '2025-12-02 13:54:31'),
(14, 'Angel Lim', 'alicante@gmail.com', '$2y$10$iorPdlA6TWrtcWG.wj.N2O/TIguB4ufTvd2628KZJCInKwBovKveq', 'barangay_admin', 15, NULL, '2025-12-02 14:06:31'),
(17, 'John Doe', 'doctor@test.com', 'doctor123', 'doctor', NULL, NULL, '2026-01-26 02:57:09'),
(66, 'Sarah Labati', 'sarah@gmail.com', '$2y$10$hil/BOQdI3MAM9ZVftF56OZFEJ2D1u7fFDBtHUF.4XHyTOTX5K3.e', 'pwd', NULL, 90, '2026-03-10 23:28:30'),
(67, 'Jawe Arloma', 'poblacion@gmail.com', '$2y$10$P7kuBnq3pbx4Ybtu7Nx/e.nq6mklDe2VercaBIqmr3E7gYNtxT0LG', 'barangay_admin', 34, NULL, '2026-03-10 23:32:28'),
(68, 'Johnny Mesias', 'mesias@gmail.com', '$2y$10$EmRE44DzNkGC/DvaU8ERWugLWfL8f7xLAkM6PeMteSJzzUNxZXBF6', 'pwd', NULL, 91, '2026-03-10 23:46:01'),
(69, 'Kim Gonzaga', 'gonzaga@gmail.com', '$2y$10$72Kjj.O2umJb9xKiYeN8j..yYpoe535mokfrpj.1Jj/Dtr2LevwVO', 'pwd', NULL, 92, '2026-03-10 23:50:58'),
(70, 'Julia Aloha', 'aloha@gmail.com', '$2y$10$j0auwmh6Sbnq2.npG/06ruT773IWRRGdbNsGBIu.IRynUtOFX8d06', 'pwd', NULL, 94, '2026-03-11 00:00:24'),
(71, 'Erika Gavin', 'gavin@gmail.com', '$2y$10$WkbFaMURuSXvKqSNGF5uHe8gb8c/QeDJfiFUKd066PhFt5zK.ruwe', 'pwd', NULL, 93, '2026-03-11 00:00:29'),
(72, 'john doe', 'ddd@g.vvv', '$2y$10$OL/rpS/SKcepq9GZE83CneHcRASFB25CkSEitXBNoURc4na9a5aG6', 'pwd', NULL, 101, '2026-03-12 16:09:42'),
(73, 'oliver mesias', 'edd@gmail.com', '$2y$10$eyF5UHXjCPDAKnAoXakQaeTm5jSnRyvFFixHnqdmSoazIHnqVAnea', 'pwd', NULL, 98, '2026-03-12 16:13:05'),
(74, 'msmms snn', 'sss@mdd.d', '$2y$10$.ng.O0SZ8UbOe1j5mtcWHeUNNX6rL6dysnFBE6fVycGecDR9G4W9y', 'pwd', NULL, 100, '2026-03-12 16:13:12'),
(75, 'ssss ss', 'ddd@fg.bbbb', '$2y$10$mK1ixXa7fmpZoJAQPd9/fuptaLVWrdjCqVuSDesdVsfmRoriUwx8y', 'pwd', NULL, 99, '2026-03-12 16:13:19'),
(76, 'ddd dd', 'xxx@vv.b', '$2y$10$cag2aA8kANnKcfOfU2YMhuTTiB6y5Ydc0C5eDEslSr5gX8EjtHSyq', 'pwd', NULL, 103, '2026-03-13 04:16:12'),
(78, 'oliver mesias', 'edd@gmail.cfffom', '$2y$10$pDoGRVo3k9HWngUu6zCktOHQTtloD0ksMYtPFd0sWxumJEEG2LSw2', 'pwd', NULL, 98, '2026-03-13 08:57:29');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `event_date` date NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `title`, `content`, `event_date`, `image`, `created_at`) VALUES
(14, 'Monthly giving of  Allowance', 'Office of Municipal Social Welfare Development Office distributed a cash assistance worth 3,000 to every PWD benefeciary in the Municipality', '2026-03-05', '1772775518_images (1).jpg', '2026-03-06 05:38:38'),
(21, 'Christmas Party', 'Last December 20, 2025, the MSWDO organized a year end party for PWD benefeciaries in the EB Magalona', '2025-12-20', '1773190543_images (9).jpg', '2026-03-11 00:55:43');

-- --------------------------------------------------------

--
-- Table structure for table `news_archive`
--

CREATE TABLE `news_archive` (
  `archive_id` int(11) NOT NULL,
  `id` int(11) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `original_created_at` datetime DEFAULT NULL,
  `archived_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `news_archive`
--

INSERT INTO `news_archive` (`archive_id`, `id`, `title`, `content`, `image`, `event_date`, `original_created_at`, `archived_at`) VALUES
(6, 15, 'Giving of Wheel Chairs', 'The Province of Negros Occidental spearheaded by the Governor distrubuted a wheel chair to all PWDs who needs this devices in collaboration with the Office of the Mayor in EB Magalona', '1772775774_images (2).jpg', '2026-03-07', '2026-03-06 13:42:54', '2026-03-13 07:24:05');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `barangay_id` int(11) DEFAULT NULL,
  `pwd_id` int(11) DEFAULT NULL,
  `user_type` enum('barangay','pwd','all') NOT NULL DEFAULT 'all',
  `message` text NOT NULL,
  `status` enum('unread','read') DEFAULT 'unread',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `read_by_admin` tinyint(1) DEFAULT 0,
  `read_by_brgy` tinyint(1) DEFAULT 0,
  `read_by_pwd` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `barangay_id`, `pwd_id`, `user_type`, `message`, `status`, `created_at`, `read_by_admin`, `read_by_brgy`, `read_by_pwd`) VALUES
(269, 10, 107, 'barangay', 'The rejected request for (oliver laasdtt) has been Restored to Pending status.', 'unread', '2026-03-13 04:22:11', 0, 0, 0),
(270, 10, 106, 'barangay', 'The rejected request for (mmai wwwwee) has been Restored to Pending status.', 'unread', '2026-03-13 04:22:23', 0, 0, 0),
(271, 10, NULL, 'all', 'Appointment scheduled for oliver laasdtt on March 3, 2026 at 9:00-10:00 AM. Status: Screening.', 'unread', '2026-03-13 04:24:28', 1, 0, 0),
(272, 10, NULL, 'barangay', 'Application Rejected: The application for mmai wwwwee has been denied. Reason: ssss', 'unread', '2026-03-13 04:32:06', 0, 0, 0),
(273, 10, 106, 'barangay', 'The rejected request for (mmai wwwwee) has been Restored to Pending status.', 'unread', '2026-03-13 04:32:14', 0, 1, 0),
(274, 10, NULL, 'barangay', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(275, 15, NULL, 'barangay', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(276, 34, NULL, 'barangay', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(277, NULL, 90, 'pwd', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(278, NULL, 91, 'pwd', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(279, NULL, 92, 'pwd', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(280, NULL, 94, 'pwd', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(281, NULL, 93, 'pwd', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(282, NULL, 101, 'pwd', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(283, NULL, 98, 'pwd', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(284, NULL, 100, 'pwd', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(285, NULL, 99, 'pwd', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(286, NULL, 103, 'pwd', 'MSWDO added new announcement: ss', 'unread', '2026-03-13 05:35:25', 0, 0, 0),
(287, 10, 101, 'barangay', 'Your request for \'Tulong Hanap Buhay\' has been Approved. Schedule: March 10, 10 AM at cityhall.', 'unread', '2026-03-13 05:46:03', 1, 0, 0),
(288, 10, 99, 'barangay', 'Your request for \'Tulong Hanap Buhay\' was Rejected. Reason: not eligible', 'unread', '2026-03-13 05:46:39', 1, 0, 0),
(289, 10, NULL, 'all', 'New Service Request: Brgy. Alacaygan requested \'Tulong Hanap Buhay\' for 5 PWDs.', 'unread', '2026-03-13 05:47:12', 1, 0, 0),
(290, 10, 103, 'barangay', 'Your request for \'Tulong Hanap Buhay\' has been Approved. Schedule: tomotrr.', 'unread', '2026-03-13 05:47:46', 1, 1, 0),
(291, 10, 101, 'barangay', 'Your request for \'Tulong Hanap Buhay\' has been Approved. Schedule: ss.', 'unread', '2026-03-13 05:48:13', 1, 0, 0),
(292, 10, 100, 'barangay', 'Your request for \'Tulong Hanap Buhay\' was Rejected. Reason: ssss', 'unread', '2026-03-13 06:17:23', 1, 0, 0),
(293, 10, 101, 'barangay', 'The requested service \'Tulong Hanap Buhay\' for doe, john has been officially Released.', 'unread', '2026-03-13 06:21:10', 1, 0, 0),
(294, 10, 103, 'barangay', 'The requested service \'Tulong Hanap Buhay\' for dd, ddd has been officially Released.', 'unread', '2026-03-13 06:21:15', 1, 0, 0),
(295, 10, 101, 'barangay', 'The requested service \'Tulong Hanap Buhay\' for doe, john has been officially Released.', 'unread', '2026-03-13 06:21:59', 1, 0, 0),
(296, 10, 98, 'barangay', 'Your request for \'Tulong Hanap Buhay\' has been Approved. Schedule: ddd.', 'unread', '2026-03-13 06:22:23', 1, 0, 0),
(297, 10, 98, 'barangay', 'The requested service \'Tulong Hanap Buhay\' for mesias, oliver has been officially Released.', 'unread', '2026-03-13 06:22:34', 1, 0, 0),
(298, 10, 99, 'barangay', 'Your request for \'Tulong Hanap Buhay\' has been Approved. Schedule: sss.', 'unread', '2026-03-13 06:23:23', 1, 0, 0),
(299, 10, NULL, 'all', 'New Service Request: Brgy. Alacaygan requested \'Tulong Hanap Buhay\' for 5 PWDs.', 'unread', '2026-03-13 06:25:20', 0, 0, 0),
(300, 10, 103, 'barangay', 'Your request for \'Tulong Hanap Buhay\' has been Approved. Schedule: ddd.', 'unread', '2026-03-13 06:26:14', 1, 0, 0),
(301, 10, 101, 'barangay', 'Your request for \'Tulong Hanap Buhay\' has been Approved. Schedule: ss.', 'unread', '2026-03-13 06:28:44', 1, 0, 0),
(302, 10, 98, 'barangay', 'Your request for \'Tulong Hanap Buhay\' has been Approved. Schedule: sss.', 'unread', '2026-03-13 06:31:17', 1, 0, 0),
(303, 10, 103, 'barangay', 'The requested service \'Tulong Hanap Buhay\' for dd, ddd has been officially Released.', 'unread', '2026-03-13 06:34:32', 1, 0, 0),
(304, 10, 100, 'barangay', 'Your request for \'Tulong Hanap Buhay\' has been Approved. Schedule: dd.', 'unread', '2026-03-13 06:38:08', 1, 0, 0),
(305, 10, 101, 'barangay', 'The requested service \'Tulong Hanap Buhay\' for doe, john has been officially Released.', 'unread', '2026-03-13 06:42:35', 1, 0, 0),
(306, 10, 99, 'barangay', 'Your request for \'Tulong Hanap Buhay\' was Rejected. Reason: sss', 'unread', '2026-03-13 06:42:41', 1, 0, 0),
(307, 10, NULL, 'all', 'New Service Request: Brgy. Alacaygan requested \'Scholarship Program\' for 1 PWDs.', 'unread', '2026-03-13 06:44:47', 0, 0, 0),
(308, 10, NULL, 'all', 'New Service Request: Brgy. Alacaygan requested \'Scholarship Program\' for 1 PWDs.', 'unread', '2026-03-13 06:45:28', 0, 0, 0),
(309, 10, 99, 'barangay', 'The rejected request for Tulong Hanap Buhay (ss, ssss) has been Restored to Pending status.', 'unread', '2026-03-13 06:47:44', 1, 0, 0),
(310, 10, NULL, 'all', 'New Service Request: Brgy. Alacaygan requested \'1233\' for 2 PWDs.', 'unread', '2026-03-13 06:49:00', 0, 0, 0),
(311, 10, 98, 'barangay', 'Your request for \'1233\' was Rejected. Reason: ss', 'unread', '2026-03-13 06:49:15', 1, 0, 0),
(312, 10, 98, 'barangay', 'The rejected request for 1233 (mesias, oliver) has been Restored to Pending status.', 'unread', '2026-03-13 06:49:22', 1, 0, 0),
(313, 10, 98, 'barangay', 'Your request for \'1233\' has been Approved. Schedule: march 12.', 'unread', '2026-03-13 06:49:55', 1, 0, 0),
(314, 10, 100, 'barangay', 'The rejected request for Tulong Hanap Buhay (snn, msmms) has been Restored to Pending status.', 'unread', '2026-03-13 07:09:03', 1, 0, 0),
(315, 10, 99, 'barangay', 'The rejected request for Tulong Hanap Buhay (ss, ssss) has been Restored to Pending status.', 'unread', '2026-03-13 07:10:01', 1, 0, 0),
(316, 10, 100, 'barangay', 'The rejected request for Tulong Hanap Buhay (snn, msmms) has been Restored to Pending status.', 'unread', '2026-03-13 07:12:07', 1, 0, 0),
(317, 10, 98, 'barangay', 'The rejected request for Tulong Hanap Buhay (mesias, oliver) has been Restored to Pending status.', 'unread', '2026-03-13 07:12:25', 1, 0, 0),
(318, 10, 100, 'barangay', 'Your request for \'1233\' was Rejected. Reason: dd', 'unread', '2026-03-13 07:12:56', 1, 0, 0),
(319, 10, 100, 'barangay', 'The rejected request for 1233 (snn, msmms) has been Restored to Pending status.', 'unread', '2026-03-13 07:19:28', 1, 0, 0),
(320, 10, 102, 'barangay', 'The rejected request for (xxx xxxx) has been Restored to Pending status.', 'unread', '2026-03-13 07:19:39', 0, 0, 0),
(321, 10, 100, 'barangay', 'Your request for \'1233\' was Rejected. Reason: ddd', 'unread', '2026-03-13 07:23:44', 1, 0, 0),
(322, 10, 103, 'barangay', 'Your request for \'Scholarship Program\' was Rejected. Reason: dd', 'unread', '2026-03-13 07:23:47', 1, 0, 0),
(323, 10, 103, 'barangay', 'Your request for \'Scholarship Program\' was Rejected. Reason: dd', 'unread', '2026-03-13 07:23:50', 1, 0, 0),
(324, 10, NULL, 'barangay', 'Application Rejected: The application for xxx xxxx has been denied. Reason: dd', 'unread', '2026-03-13 07:24:15', 0, 0, 0),
(325, 10, 103, 'barangay', 'The rejected request for Scholarship Program (dd, ddd) has been Restored to Pending status.', 'unread', '2026-03-13 07:24:26', 1, 0, 0),
(326, 10, 103, 'barangay', 'The rejected request for Scholarship Program (dd, ddd) has been Restored to Pending status.', 'unread', '2026-03-13 07:30:00', 1, 0, 0),
(327, 10, 102, 'barangay', 'The rejected request for (xxx xxxx) has been Restored to Pending status.', 'unread', '2026-03-13 07:30:19', 0, 0, 0),
(328, 10, NULL, 'all', 'Appointment scheduled for mmai wwwwee on March 3, 2026 at 11:00-12:00 PM. Status: Screening.', 'unread', '2026-03-13 07:32:29', 0, 0, 0),
(329, 10, NULL, 'all', 'Medical Assessment completed for oliver laasdtt. Record is now Waiting for Approval.', 'unread', '2026-03-13 07:33:04', 0, 0, 0),
(330, 10, NULL, 'all', 'Medical Assessment completed for mmai wwwwee. Record is now Waiting for Approval.', 'unread', '2026-03-13 07:33:17', 1, 0, 0),
(331, 10, NULL, 'barangay', 'Application Rejected: The application for xxx xxxx has been denied. Reason: eed', 'unread', '2026-03-13 07:48:28', 0, 0, 0),
(332, 10, NULL, 'barangay', 'Application Rejected: The application for oliver laasdtt has been denied. Reason: ddd', 'unread', '2026-03-13 07:48:33', 0, 0, 0),
(333, 10, NULL, 'barangay', 'Application Rejected: The application for ddd dd has been denied. Reason: www', 'unread', '2026-03-13 08:00:54', 0, 0, 0),
(334, 10, NULL, 'barangay', 'Application Rejected: The application for john doe has been denied. Reason: wwwww', 'unread', '2026-03-13 08:01:08', 0, 0, 0),
(335, 10, 101, 'barangay', 'The rejected request for (john doe) has been Restored to Pending status.', 'unread', '2026-03-13 08:01:20', 0, 0, 0),
(336, 10, NULL, 'barangay', 'Application Rejected: The application for john doe has been denied. Reason: ffff', 'unread', '2026-03-13 08:17:12', 0, 0, 0),
(337, 10, 101, 'barangay', 'The rejected request for (john doe) has been Restored to Pending status.', 'unread', '2026-03-13 08:17:21', 0, 0, 0),
(338, 10, NULL, 'barangay', 'Application Rejected: The application for oliver mesias has been denied. Reason: 1234567890122ws', 'unread', '2026-03-13 08:17:57', 0, 0, 0),
(339, 10, NULL, 'barangay', 'Application Rejected: The application for john doe has been denied. Reason: oki', 'unread', '2026-03-13 08:40:41', 0, 0, 0),
(340, 10, 101, 'barangay', 'The rejected request for (john doe) has been Restored to Pending status.', 'unread', '2026-03-13 08:40:50', 0, 0, 0),
(341, 10, NULL, 'barangay', 'Application Rejected: The application for msmms snn has been denied. Reason: lusot', 'unread', '2026-03-13 08:41:03', 0, 0, 0),
(342, 10, 100, 'barangay', 'The rejected request for (msmms snn) has been Restored to Pending status.', 'unread', '2026-03-13 08:41:17', 0, 0, 0),
(343, 10, NULL, 'barangay', 'Application Rejected: The application for john doe has been denied. Reason: 1233', 'unread', '2026-03-13 08:54:21', 0, 0, 0),
(344, 10, 101, 'barangay', 'The rejected request for (john doe) has been Restored to Pending status.', 'unread', '2026-03-13 08:54:29', 0, 0, 0),
(345, 10, NULL, 'barangay', 'Application Rejected: The application for ssss ss has been denied. Reason: fffff', 'unread', '2026-03-13 08:54:40', 0, 0, 0),
(346, 10, 99, 'barangay', 'The rejected request for (ssss ss) has been Restored to Official status.', 'unread', '2026-03-13 08:54:47', 0, 0, 0),
(347, 10, NULL, 'barangay', 'Application Rejected: The application for mmai wwwwee has been denied. Reason: 1222', 'unread', '2026-03-13 08:55:05', 0, 0, 0),
(348, 10, 98, 'barangay', 'The rejected request for (oliver mesias) has been Restored to Pending status.', 'unread', '2026-03-13 08:55:11', 0, 0, 0),
(349, 10, 102, 'barangay', 'The rejected request for (xxx xxxx) has been Restored to Pending status.', 'unread', '2026-03-13 08:55:14', 0, 0, 0),
(350, 10, 103, 'barangay', 'The rejected request for (ddd dd) has been Restored to Pending status.', 'unread', '2026-03-13 08:55:17', 0, 0, 0),
(351, 10, 106, 'barangay', 'The rejected request for (mmai wwwwee) has been Restored to Pending status.', 'unread', '2026-03-13 08:55:19', 0, 0, 0),
(352, 10, 107, 'barangay', 'The rejected request for (oliver laasdtt) has been Restored to Pending status.', 'unread', '2026-03-13 08:56:00', 0, 1, 0),
(353, 10, NULL, 'barangay', 'Application Rejected: The application for ssss ss has been denied. Reason: fr', 'unread', '2026-03-13 08:56:09', 0, 0, 0),
(354, 10, 100, 'barangay', 'The rejected request for 1233 (snn, msmms) has been Restored to Pending status.', 'unread', '2026-03-13 08:56:13', 1, 0, 0),
(355, 10, NULL, 'all', 'Appointment scheduled for oliver mesias on March 3, 2026 at 2:00-3:00 PM. Status: Screening.', 'unread', '2026-03-13 08:56:31', 1, 0, 0),
(356, 10, NULL, 'all', 'Medical Assessment completed for oliver mesias. Record is now Waiting for Approval.', 'unread', '2026-03-13 08:56:50', 1, 0, 0),
(357, 10, NULL, 'all', 'Registration Finalized: oliver mesias. Login: edd@gmail.cfffom / Password: mesiaso2026', 'unread', '2026-03-13 08:57:29', 1, 0, 0),
(358, 10, NULL, 'barangay', 'Application Rejected: The application for oliver mesias has been denied. Reason: fff', 'unread', '2026-03-13 08:57:37', 0, 0, 0),
(359, 10, 98, 'barangay', 'The rejected request for (oliver mesias) has been Restored to Official status.', 'unread', '2026-03-13 08:57:48', 0, 0, 0),
(360, 10, 99, 'barangay', 'The rejected request for (ssss ss) has been Restored to Official status.', 'unread', '2026-03-13 08:57:52', 0, 0, 0),
(361, 10, NULL, 'barangay', 'Application Rejected: The application for oliver mesias has been denied. Reason: dd', 'unread', '2026-03-13 08:58:01', 0, 1, 0),
(362, 10, 98, 'barangay', 'The rejected request for (oliver mesias) has been Restored to Official status.', 'unread', '2026-03-13 08:58:08', 0, 1, 0),
(363, 10, 103, 'barangay', 'Your request for \'Scholarship Program\' was Rejected. Reason: cc', 'unread', '2026-03-13 09:02:41', 1, 1, 0),
(364, 10, 100, 'barangay', 'Your request for \'1233\' was Rejected. Reason: ccc', 'unread', '2026-03-13 09:02:44', 1, 1, 0),
(365, 10, NULL, 'barangay', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 1, 0),
(366, 15, NULL, 'barangay', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(367, 34, NULL, 'barangay', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(368, NULL, 90, 'pwd', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(369, NULL, 91, 'pwd', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(370, NULL, 92, 'pwd', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(371, NULL, 94, 'pwd', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(372, NULL, 93, 'pwd', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(373, NULL, 101, 'pwd', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(374, NULL, 98, 'pwd', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(375, NULL, 100, 'pwd', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(376, NULL, 99, 'pwd', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(377, NULL, 103, 'pwd', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(378, NULL, 98, 'pwd', 'MSWDO added new services: ddd', 'unread', '2026-03-13 09:10:17', 0, 0, 0),
(379, 10, NULL, 'all', 'New Service Request: Brgy. Alacaygan requested \'ddd\' for 1 PWDs.', 'unread', '2026-03-13 09:19:43', 0, 0, 0),
(380, 10, NULL, 'all', 'Appointment scheduled for john doe on March 3, 2026 at 10:00-11:00 AM. Status: Screening.', 'unread', '2026-03-13 09:31:42', 0, 0, 0),
(381, 10, NULL, 'all', 'Medical Assessment completed for john doe. Record is now Waiting for Approval.', 'unread', '2026-03-13 09:34:31', 0, 0, 0),
(382, 10, NULL, 'barangay', 'Application Rejected: The application for oliver mesias has been denied. Reason: 123', 'unread', '2026-03-13 10:00:40', 0, 0, 0),
(383, 10, 98, 'barangay', 'The rejected request for (oliver mesias) has been Restored to Official status.', 'unread', '2026-03-13 10:00:57', 0, 0, 0),
(384, 10, NULL, 'barangay', 'Application Rejected: The application for john doe has been denied. Reason: sss', 'unread', '2026-03-13 10:01:32', 0, 0, 0),
(385, 10, 101, 'barangay', 'The rejected request for (john doe) has been Restored to Pending status.', 'unread', '2026-03-13 10:01:44', 0, 0, 0),
(386, 10, NULL, 'all', 'Appointment scheduled for john doe on March 3, 2026 at 11:00-12:00 PM. Status: Screening.', 'unread', '2026-03-13 10:03:43', 0, 0, 0),
(387, 10, NULL, 'all', 'Medical Assessment completed for john doe. Record is now Waiting for Approval.', 'unread', '2026-03-13 10:11:07', 0, 0, 0),
(388, 10, NULL, 'barangay', 'Application Rejected: The application for john doe has been denied. Reason: ccc', 'unread', '2026-03-13 10:11:21', 0, 0, 0),
(389, 10, 101, 'barangay', 'The rejected request for (john doe) has been Restored to Pending status.', 'unread', '2026-03-13 10:11:27', 0, 0, 0),
(390, 10, NULL, 'all', 'Appointment scheduled for john doe on March 3, 2026 at 1:00-2:00 PM. Status: Screening.', 'unread', '2026-03-13 10:11:33', 0, 0, 0),
(391, 10, NULL, 'all', 'Medical Assessment completed for john doe. Record is now Waiting for Approval.', 'unread', '2026-03-13 10:11:53', 0, 0, 0),
(392, 10, NULL, 'all', 'Appointment scheduled for oliver laasdtt on March 3, 2026 at 3:00-4:00 PM. Status: Screening.', 'unread', '2026-03-13 10:18:18', 0, 1, 0),
(393, 10, NULL, 'all', 'Appointment scheduled for ddd dd on March 4, 2026 at 8:00-9:00 AM. Status: Screening.', 'unread', '2026-03-13 10:30:55', 0, 1, 0),
(394, 10, NULL, 'all', 'Appointment scheduled for msmms snn on March 2, 2026 at 8:00-9:00 AM. Status: Screening.', 'unread', '2026-03-13 11:01:59', 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `pwd`
--

CREATE TABLE `pwd` (
  `id` int(11) NOT NULL,
  `new_applicant_or_renewal` enum('New','Renewal') DEFAULT NULL,
  `pwd_number` varchar(50) DEFAULT NULL,
  `barangay_id` int(11) NOT NULL,
  `date_applied` date NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `suffix` varchar(20) DEFAULT NULL,
  `birth_date` date NOT NULL,
  `gender` enum('Male','Female') NOT NULL,
  `civil_status` enum('Single','Married','Widowed','Separated','Cohabitation') NOT NULL,
  `disability_type` int(11) NOT NULL,
  `disability_cause` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `municipality` varchar(100) DEFAULT 'EB Magalona',
  `province` varchar(100) DEFAULT 'Negros Occidental',
  `region` varchar(100) DEFAULT 'Region VI',
  `contact_number` varchar(20) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `education` enum('None','Kindergarten','Elementary','Junior High School','Senior High School','College','Vocational','Post Graduate') DEFAULT NULL,
  `employment_status` enum('Employed','Unemployed','Self-employed') DEFAULT NULL,
  `occupation` varchar(150) DEFAULT NULL,
  `organization_name` varchar(255) DEFAULT NULL,
  `organization_contact_person` varchar(255) DEFAULT NULL,
  `organization_contact_number` varchar(50) DEFAULT NULL,
  `sss_no` varchar(50) DEFAULT NULL,
  `gsis_no` varchar(50) DEFAULT NULL,
  `pagibig_no` varchar(50) DEFAULT NULL,
  `psn_no` varchar(50) DEFAULT NULL,
  `philhealth_no` varchar(50) DEFAULT NULL,
  `father_lastname` varchar(100) DEFAULT NULL,
  `father_firstname` varchar(100) DEFAULT NULL,
  `father_middlename` varchar(100) DEFAULT NULL,
  `mother_lastname` varchar(100) DEFAULT NULL,
  `mother_firstname` varchar(100) DEFAULT NULL,
  `mother_middlename` varchar(100) DEFAULT NULL,
  `guardian_lastname` varchar(100) DEFAULT NULL,
  `guardian_firstname` varchar(100) DEFAULT NULL,
  `guardian_middlename` varchar(100) DEFAULT NULL,
  `accomplished_by_type` enum('Applicant','Guardian','Representative') DEFAULT 'Applicant',
  `acc_lastname` varchar(100) DEFAULT NULL,
  `acc_firstname` varchar(100) DEFAULT NULL,
  `acc_middlename` varchar(100) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `status` enum('Pending','Screening','For Approval','Official','Rejected') DEFAULT 'Pending',
  `previous_status` varchar(50) DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  `diagnosis` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `approved_at` date DEFAULT NULL,
  `physician_name` varchar(150) DEFAULT NULL,
  `physician_license` varchar(50) DEFAULT NULL,
  `screening_officer` varchar(100) DEFAULT NULL,
  `functional_assessments` text DEFAULT NULL,
  `assistive_devices` text DEFAULT NULL,
  `motor_disability` text DEFAULT NULL,
  `visual_impairment` text DEFAULT NULL,
  `hearing_impairment` text DEFAULT NULL,
  `speech_impairment` text DEFAULT NULL,
  `mental_impairment` text DEFAULT NULL,
  `deformity_details` text DEFAULT NULL,
  `assessment_etiology` varchar(255) DEFAULT NULL,
  `etiology_details` varchar(255) DEFAULT NULL,
  `assistive_devices_other` varchar(255) DEFAULT NULL,
  `physician_ptr` varchar(50) DEFAULT NULL,
  `validated_by_id` int(11) DEFAULT NULL,
  `screening_date` date DEFAULT NULL,
  `screening_time` time DEFAULT NULL,
  `appointment_slot_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pwd`
--

INSERT INTO `pwd` (`id`, `new_applicant_or_renewal`, `pwd_number`, `barangay_id`, `date_applied`, `last_name`, `first_name`, `middle_name`, `suffix`, `birth_date`, `gender`, `civil_status`, `disability_type`, `disability_cause`, `address`, `municipality`, `province`, `region`, `contact_number`, `email`, `education`, `employment_status`, `occupation`, `organization_name`, `organization_contact_person`, `organization_contact_number`, `sss_no`, `gsis_no`, `pagibig_no`, `psn_no`, `philhealth_no`, `father_lastname`, `father_firstname`, `father_middlename`, `mother_lastname`, `mother_firstname`, `mother_middlename`, `guardian_lastname`, `guardian_firstname`, `guardian_middlename`, `accomplished_by_type`, `acc_lastname`, `acc_firstname`, `acc_middlename`, `photo`, `profile_picture`, `status`, `previous_status`, `rejection_reason`, `diagnosis`, `created_at`, `approved_at`, `physician_name`, `physician_license`, `screening_officer`, `functional_assessments`, `assistive_devices`, `motor_disability`, `visual_impairment`, `hearing_impairment`, `speech_impairment`, `mental_impairment`, `deformity_details`, `assessment_etiology`, `etiology_details`, `assistive_devices_other`, `physician_ptr`, `validated_by_id`, `screening_date`, `screening_time`, `appointment_slot_id`) VALUES
(98, 'New', '', 10, '2026-03-23', 'mesias', 'oliver', 'ffff', '', '2026-03-19', 'Male', 'Single', 9, 'Autism', 'fmfmfffmf', 'EB Magalona', 'Negros Occidental', 'Region VI', 'ddd', 'edd@gmail.cfffom', 'None', 'Employed', '', '', '', '', '', '', '', '', '', 'mesias', 'oliver', 'ffff', 'mesias', 'oliver', 'ffff', 'mesias', 'oliver', 'ffff', 'Applicant', '', '', '', '1773315712_69b2a68071af8.jpg', NULL, 'Official', NULL, NULL, 's', '2026-03-12 11:41:52', NULL, 'sss', 'ss', NULL, '001 Weak, paralyzed left leg', 'None', 'None', 'None', 'None', 'None', 'None', 'None', 'N/A', '', '', 'ccc', 17, NULL, NULL, 313),
(99, 'New', '', 10, '2223-12-23', 'ss', 'ssss', '', '', '2026-03-05', 'Male', 'Single', 1, 'Autism', 'dddd', 'EB Magalona', 'Negros Occidental', 'Region VI', 'ddd', 'ddd@fg.bbbb', 'None', 'Employed', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'Applicant', '', '', '', '', NULL, 'Official', NULL, NULL, 'ss', '2026-03-12 13:17:47', NULL, 'Noel b. aragon', 's', NULL, '002 Weak, paralyzed right leg', 'None', 'None', 'None', 'None', 'None', 'None', 'None', 'N/A', '', '', 's', 17, NULL, NULL, 275),
(100, 'New', '', 10, '2026-03-12', 'snn', 'msmms', '', '', '2026-03-13', 'Male', 'Single', 1, 'Autism', 'smms', 'EB Magalona', 'Negros Occidental', 'Region VI', 'ss', 'sss@mdd.d', 'None', 'Employed', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'Applicant', '', '', '', '', NULL, 'Screening', NULL, NULL, 'sss', '2026-03-12 15:42:07', NULL, 'ss', 'ss', NULL, '001 Weak, paralyzed left leg', 'None', 'None', 'None', 'None', 'None', 'None', 'None', 'N/A', '', '', 'ss', 17, NULL, NULL, 299),
(101, 'Renewal', '', 10, '2026-03-12', 'doe', 'john', 'sample', '', '2000-01-01', 'Male', 'Single', 1, 'Autism', 'sample', 'EB Magalona', 'Negros Occidental', 'Region VI', '0382284932244', 'ddd@g.vvv', 'None', 'Employed', 'Farmer', 'N/A', 'N/A', '', '01284-234', 'N/A', 'N/A', 'N/A', '0839-2922', 'Mesias', 'Argie', 'Magiba', 'Mendoza', 'Annie', 'Colora', 'Mesias', 'Argie', 'Argie', 'Applicant', 'Osorio', 'Ronnie', 'Magapo', '', NULL, 'For Approval', 'Validated', NULL, 'dd', '2026-03-12 16:05:45', NULL, 'dd', 'd', NULL, '001 Weak, paralyzed left leg', 'None', 'None', 'None', 'None', 'None', 'None', 'None', 'N/A', '', 'dd', 'dd', 17, NULL, NULL, 326),
(102, 'New', '', 10, '2026-03-03', 'xxxx', 'xxx', 'xxx', '', '2026-03-18', 'Male', 'Single', 1, 'Autism', 'xxx', 'EB Magalona', 'Negros Occidental', 'Region VI', 'xx', 'xxxxx@vv.bvv', 'None', 'Employed', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'Applicant', '', '', '', 'PWD_102_1773372352_69b383c0d667a.png', NULL, 'Pending', NULL, NULL, NULL, '2026-03-13 02:42:06', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(103, 'New', '', 10, '2026-03-11', 'dd', 'ddd', 'ddd', '', '2026-03-13', 'Male', 'Single', 3, 'Autism', '       xxx', 'EB Magalona', 'Negros Occidental', 'Region VI', 'xxxx', 'xxx@vv.b', 'None', 'Employed', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', '', 'Applicant', '', '', '', '', NULL, 'Screening', NULL, NULL, 'ss', '2026-03-13 02:43:41', NULL, 'Noel b. aragon', 's', NULL, '002 Weak, paralyzed right leg', 'None', 'None', 'None', 'None', 'None', 'None', 'None', 'N/A', '', '', 's', 17, NULL, NULL, 336),
(106, 'New', '', 10, '2026-03-12', 'wwwwee', 'mmai', 'sample', '', '2000-01-01', 'Male', 'Single', 6, 'Down Syndrome', 'sample', 'EB Magalona', 'Negros Occidental', 'Region VI', '0382284932244', 'ddd@g.vvv', 'None', 'Employed', 'Farmer', 'N/A', 'N/A', '', '01284-234', 'N/A', 'N/A', 'N/A', '0839-2922', 'Mesias', 'Argie', 'Magiba', 'Mendoza', 'Annie', 'Colora', 'Mesias', 'Argie', 'Argie', 'Applicant', 'Osorio', 'Ronnie', 'Magapo', '', NULL, 'Pending', NULL, NULL, 'A', '2026-03-13 03:58:08', NULL, 'Noel b. aragon', 's', NULL, '001 Weak, paralyzed left leg', 'None', 'None', 'None', 'None', 'None', 'None', 'None', 'N/A', '', '', 's', 17, NULL, NULL, 312),
(107, 'Renewal', '', 10, '2026-03-23', 'laasdtt', 'oliver', 'ffff', '', '2026-03-19', 'Male', 'Single', 3, 'Autism', 'fmfmfffmf', 'EB Magalona', 'Negros Occidental', 'Region VI', 'ddd', 'edd@gmail.com', 'None', 'Employed', '', '  ', '', '', '', '', '', '', '', 'mesias', 'oliver', 'ffff', 'mesias', 'oliver', 'ffff', 'mesias', 'oliver', 'ffff', 'Applicant', '', '', '', '', NULL, 'Screening', NULL, NULL, 'S', '2026-03-13 04:19:24', NULL, 'Noel b. aragon', 's', NULL, '002 Weak, paralyzed right leg', 'None', 'None', 'None', 'None', 'None', 'None', 'None', 'N/A', '', '', 's', 17, NULL, NULL, 335);

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `provider` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `contact` varchar(100) DEFAULT NULL,
  `schedule` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `title`, `category`, `status`, `provider`, `description`, `location`, `contact`, `schedule`, `created_at`) VALUES
(9, 'Free Medical Consultation and Check-up', 'Healthcare', 'Active', 'City Health Office (CHO)', 'Monthly medical missions providing free general check-ups, blood pressure monitoring, and basic medicine for all registered PWDs in the community.', 'City Health Center, Brgy. 2', '(033) 123-4567', 'Every 1st and 3rd Monday of the Month, 8:00 AM – 12:00 PM', '2026-03-06 05:33:59'),
(10, ' PWD Inclusive Job Fair', 'Livelihood', 'Active', 'Province of Negros Occidental', 'Join us for the annual PWD Job Fair! This event features top employers committed to inclusive hiring practices. On-site application assistance, resume reviewing, and interview coaching will be available. Open to all skilled Persons with Disabilities. Please bring your valid PWD ID and multiple copies of your resume. Pre-registration is encouraged.', 'Pavillion', '0444', 'Every Monday, 1 PM', '2026-03-06 05:35:58'),
(18, 'Scholarship Program', 'Education', 'Active', 'NOSP', 'The office of the Governor are providing a scholarship for those PWD who are still schooling', 'Bacolod City', 'Miss Errah', 'Monday-Friday, 8-5 PM', '2026-03-11 00:36:09'),
(19, 'Tulong Hanap Buhay', '', 'Active', '', 'The office of the Agriculture provides a service exclusively for PWDs in the EB Magalona, They will provide an animals that will help the PWD earn money', '', '', '', '2026-03-11 00:57:33'),
(21, 'ddd', 'ddd', 'Active', 'ddddd', 'ddd', 'dddd', '', 'd', '2026-03-13 09:10:17');

-- --------------------------------------------------------

--
-- Table structure for table `service_archive`
--

CREATE TABLE `service_archive` (
  `archive_id` int(11) NOT NULL,
  `id` int(11) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `provider` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `contact` varchar(100) DEFAULT NULL,
  `schedule` varchar(255) DEFAULT NULL,
  `barangay_id` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `original_created_at` datetime DEFAULT NULL,
  `archived_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_archive`
--

INSERT INTO `service_archive` (`archive_id`, `id`, `title`, `category`, `status`, `provider`, `description`, `location`, `contact`, `schedule`, `barangay_id`, `image`, `original_created_at`, `archived_at`) VALUES
(4, 20, 'fv', '', '', '', 'ccc', '', '', '', NULL, NULL, '2026-03-13 10:20:07', '2026-03-13 09:10:06');

-- --------------------------------------------------------

--
-- Table structure for table `service_requests`
--

CREATE TABLE `service_requests` (
  `id` int(11) NOT NULL,
  `barangay_id` int(11) NOT NULL,
  `barangay_name` varchar(255) DEFAULT NULL,
  `pwd_id` int(11) NOT NULL,
  `applicant_name` varchar(255) DEFAULT NULL,
  `service_type` varchar(255) NOT NULL,
  `remarks` text DEFAULT NULL,
  `status` enum('Pending','Approved','Completed','Rejected') NOT NULL DEFAULT 'Pending',
  `date_rejected` datetime DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  `schedule_date` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `service_requests`
--

INSERT INTO `service_requests` (`id`, `barangay_id`, `barangay_name`, `pwd_id`, `applicant_name`, `service_type`, `remarks`, `status`, `date_rejected`, `rejection_reason`, `schedule_date`, `created_at`) VALUES
(136, 10, 'Alacaygan', 101, 'doe, john', 'Tulong Hanap Buhay', 'ss', '', NULL, NULL, 'sdd', '2026-03-13 01:32:14'),
(137, 10, 'Alacaygan', 98, 'mesias, oliver', 'Tulong Hanap Buhay', NULL, 'Pending', NULL, NULL, NULL, '2026-03-13 01:33:27'),
(138, 10, 'Alacaygan', 100, 'snn, msmms', 'Tulong Hanap Buhay', NULL, 'Pending', NULL, NULL, NULL, '2026-03-13 02:29:08'),
(139, 10, 'Alacaygan', 99, 'ss, ssss', 'Tulong Hanap Buhay', NULL, 'Pending', NULL, NULL, NULL, '2026-03-13 05:46:39'),
(140, 10, 'Alacaygan', 101, 'doe, john', 'Tulong Hanap Buhay', 'dd', '', NULL, NULL, 'March 10, 10 AM at cityhall', '2026-03-13 04:12:01'),
(141, 10, 'Alacaygan', 103, 'dd, ddd', 'Tulong Hanap Buhay', '12', '', NULL, NULL, 'tomotrr', '2026-03-13 05:47:12'),
(142, 10, 'Alacaygan', 101, 'doe, john', 'Tulong Hanap Buhay', '12', '', NULL, NULL, 'ss', '2026-03-13 05:47:12'),
(143, 10, 'Alacaygan', 98, 'mesias, oliver', 'Tulong Hanap Buhay', '12', '', NULL, NULL, 'ddd', '2026-03-13 05:47:12'),
(144, 10, 'Alacaygan', 100, 'snn, msmms', 'Tulong Hanap Buhay', NULL, 'Pending', NULL, NULL, NULL, '2026-03-13 06:17:23'),
(145, 10, 'Alacaygan', 99, 'ss, ssss', 'Tulong Hanap Buhay', '12', 'Approved', NULL, NULL, 'sss', '2026-03-13 05:47:12'),
(146, 10, 'Alacaygan', 103, 'dd, ddd', 'Tulong Hanap Buhay', 'ww', '', NULL, NULL, 'ddd', '2026-03-13 06:25:20'),
(147, 10, 'Alacaygan', 101, 'doe, john', 'Tulong Hanap Buhay', 'ww', '', NULL, NULL, 'ss', '2026-03-13 06:25:20'),
(148, 10, 'Alacaygan', 98, 'mesias, oliver', 'Tulong Hanap Buhay', 'ww', 'Approved', NULL, NULL, 'sss', '2026-03-13 06:25:20'),
(149, 10, 'Alacaygan', 100, 'snn, msmms', 'Tulong Hanap Buhay', 'ww', 'Approved', NULL, NULL, 'dd', '2026-03-13 06:25:20'),
(150, 10, 'Alacaygan', 99, 'ss, ssss', 'Tulong Hanap Buhay', NULL, 'Pending', NULL, NULL, NULL, '2026-03-13 06:42:41'),
(151, 10, 'Alacaygan', 103, 'dd, ddd', 'Scholarship Program', 'cc', 'Rejected', NULL, NULL, '', '2026-03-13 09:02:41'),
(152, 10, 'Alacaygan', 103, 'dd, ddd', 'Scholarship Program', NULL, 'Pending', NULL, NULL, NULL, '2026-03-13 07:23:47'),
(153, 10, 'Alacaygan', 98, 'mesias, oliver', '1233', NULL, 'Approved', NULL, NULL, 'march 12', '2026-03-13 06:49:15'),
(154, 10, 'Alacaygan', 100, 'snn, msmms', '1233', 'ccc', 'Rejected', NULL, NULL, '', '2026-03-13 09:02:44'),
(155, 10, NULL, 98, NULL, 'ddd', '    ', 'Pending', NULL, NULL, NULL, '2026-03-13 09:19:42');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `announcement_archive`
--
ALTER TABLE `announcement_archive`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `barangay`
--
ALTER TABLE `barangay`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `disability_type`
--
ALTER TABLE `disability_type`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `distribution_logs`
--
ALTER TABLE `distribution_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doctor_time_slots`
--
ALTER TABLE `doctor_time_slots`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_slot` (`slot_date`,`slot_time`);

--
-- Indexes for table `myusers`
--
ALTER TABLE `myusers`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `user_email` (`email`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news_archive`
--
ALTER TABLE `news_archive`
  ADD PRIMARY KEY (`archive_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `barangay_id` (`barangay_id`),
  ADD KEY `pwd_id` (`pwd_id`);

--
-- Indexes for table `pwd`
--
ALTER TABLE `pwd`
  ADD PRIMARY KEY (`id`),
  ADD KEY `barangay_id` (`barangay_id`),
  ADD KEY `disability_type` (`disability_type`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `service_archive`
--
ALTER TABLE `service_archive`
  ADD PRIMARY KEY (`archive_id`);

--
-- Indexes for table `service_requests`
--
ALTER TABLE `service_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pwd_id` (`pwd_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `barangay`
--
ALTER TABLE `barangay`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `disability_type`
--
ALTER TABLE `disability_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `distribution_logs`
--
ALTER TABLE `distribution_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=166;

--
-- AUTO_INCREMENT for table `doctor_time_slots`
--
ALTER TABLE `doctor_time_slots`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=337;

--
-- AUTO_INCREMENT for table `myusers`
--
ALTER TABLE `myusers`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=79;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `news_archive`
--
ALTER TABLE `news_archive`
  MODIFY `archive_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=395;

--
-- AUTO_INCREMENT for table `pwd`
--
ALTER TABLE `pwd`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=108;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `service_archive`
--
ALTER TABLE `service_archive`
  MODIFY `archive_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `service_requests`
--
ALTER TABLE `service_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=156;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `pwd`
--
ALTER TABLE `pwd`
  ADD CONSTRAINT `pwd_ibfk_1` FOREIGN KEY (`barangay_id`) REFERENCES `barangay` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pwd_ibfk_2` FOREIGN KEY (`disability_type`) REFERENCES `disability_type` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `service_requests`
--
ALTER TABLE `service_requests`
  ADD CONSTRAINT `service_requests_ibfk_1` FOREIGN KEY (`pwd_id`) REFERENCES `pwd` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
