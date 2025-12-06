-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2025 at 02:22 AM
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
-- Database: `school_portal`
--

-- --------------------------------------------------------

--
-- Table structure for table `academic_years`
--

CREATE TABLE `academic_years` (
  `ay_id` int(11) NOT NULL,
  `label` varchar(20) NOT NULL,
  `is_active` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `academic_years`
--

INSERT INTO `academic_years` (`ay_id`, `label`, `is_active`, `created_at`) VALUES
(1, '2024-2025', 1, '2025-12-02 18:12:41'),
(2, '2026-2027', 0, '2025-12-02 18:12:51');

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) DEFAULT 'admin',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `full_name`, `email`, `password`, `role`, `created_at`) VALUES
(1, 'admin', 'admin@gmail.com', '$2y$10$pVK7kjVjJOM8.P4/qMTbKuDCKZTpoWXlFIAnErtG4fm3DuFjajYki', 'admin', '2025-11-29 23:12:43');

-- --------------------------------------------------------

--
-- Table structure for table `admin_logs`
--

CREATE TABLE `admin_logs` (
  `log_id` int(11) NOT NULL,
  `admin_email` varchar(150) NOT NULL,
  `action` varchar(255) NOT NULL,
  `details` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_logs`
--

INSERT INTO `admin_logs` (`log_id`, `admin_email`, `action`, `details`, `created_at`) VALUES
(1, 'admin@gmail.com', 'add_faculty', 'email=bob@gmail.com', '2025-11-30 00:17:55'),
(2, 'admin@gmail.com', 'delete_student', 'student_id=2', '2025-11-30 01:51:19'),
(3, 'admin@gmail.com', 'add_student', 'email=emil@gmail.com', '2025-11-30 01:51:31'),
(4, 'admin@gmail.com', 'add_student', 'email=yeah@gmail.com', '2025-11-30 01:53:07'),
(5, 'admin@gmail.com', 'add_student', 'email=aj@gmail.com', '2025-11-30 01:57:08'),
(6, 'admin@gmail.com', 'add_faculty', 'email=gayak@gmail.com', '2025-11-30 01:58:38'),
(7, 'admin@gmail.com', 'add_year_level', 'year=1', '2025-12-02 18:13:01'),
(8, 'admin@gmail.com', 'add_year_level', 'year=2', '2025-12-02 18:13:02'),
(9, 'admin@gmail.com', 'add_year_level', 'year=3', '2025-12-02 18:13:04'),
(10, 'admin@gmail.com', 'add_year_level', 'year=4', '2025-12-02 18:13:06'),
(11, 'admin@gmail.com', 'add_block', 'year_id=1 block=ACT-1A capacity=40', '2025-12-02 18:15:08'),
(12, 'admin@gmail.com', 'add_subject', 'code=IAS101', '2025-12-04 07:45:38'),
(13, 'admin@gmail.com', 'add_subject', 'code=IT ELEC1-AP', '2025-12-04 07:46:13'),
(14, 'admin@gmail.com', 'add_subject', 'code=ITTRENDS100', '2025-12-04 07:46:51'),
(15, 'admin@gmail.com', 'add_subject', 'code=MS102', '2025-12-04 07:47:48'),
(16, 'admin@gmail.com', 'add_subject', 'code=MST100', '2025-12-04 07:48:36'),
(17, 'admin@gmail.com', 'add_subject', 'code=SA101', '2025-12-04 07:49:14'),
(18, 'admin@gmail.com', 'add_subject', 'code=VD101', '2025-12-04 07:49:42'),
(19, 'admin@gmail.com', 'add_block', 'year_id=1 block=ACT-1B capacity=40', '2025-12-04 07:50:11'),
(20, 'admin@gmail.com', 'add_block', 'year_id=1 block=ACT-1C capacity=40', '2025-12-04 07:50:24'),
(21, 'admin@gmail.com', 'add_block', 'year_id=1 block=ACT-1D capacity=40', '2025-12-04 07:50:28'),
(22, 'admin@gmail.com', 'add_block', 'year_id=1 block=ACT-1E capacity=40', '2025-12-04 07:50:33'),
(23, 'admin@gmail.com', 'add_block', 'year_id=2 block=ACT-2A capacity=40', '2025-12-04 07:50:55'),
(24, 'admin@gmail.com', 'add_block', 'year_id=2 block=ACT-2B capacity=40', '2025-12-04 07:51:15'),
(25, 'admin@gmail.com', 'add_block', 'year_id=2 block=ACT-2C capacity=40', '2025-12-04 07:51:22'),
(26, 'admin@gmail.com', 'add_block', 'year_id=2 block=ACT-2D capacity=40', '2025-12-04 07:51:33'),
(27, 'admin@gmail.com', 'add_block', 'year_id=2 block=ACT-2E capacity=40', '2025-12-04 07:51:57'),
(28, 'admin@gmail.com', 'add_block', 'year_id=3 block=AP-3A capacity=40', '2025-12-04 07:52:21'),
(29, 'admin@gmail.com', 'add_block', 'year_id=3 block=AP-3B capacity=40', '2025-12-04 07:52:28'),
(30, 'admin@gmail.com', 'add_block', 'year_id=3 block=AP-3C capacity=40', '2025-12-04 07:53:01'),
(31, 'admin@gmail.com', 'add_block', 'year_id=3 block=DD-3A capacity=40', '2025-12-04 07:53:11'),
(32, 'admin@gmail.com', 'add_block', 'year_id=3 block=DD-3B capacity=40', '2025-12-04 07:53:20'),
(33, 'admin@gmail.com', 'add_block', 'year_id=4 block=AP-4A capacity=40', '2025-12-04 07:53:28'),
(34, 'admin@gmail.com', 'add_block', 'year_id=4 block=AP-4B capacity=40', '2025-12-04 07:53:37'),
(35, 'admin@gmail.com', 'add_block', 'year_id=4 block=AP-4C capacity=40', '2025-12-04 07:53:45'),
(36, 'admin@gmail.com', 'add_block', 'year_id=4 block=DD-4A capacity=40', '2025-12-04 07:53:57'),
(37, 'admin@gmail.com', 'add_block', 'year_id=4 block=DD-4B capacity=40', '2025-12-04 07:54:06');

-- --------------------------------------------------------

--
-- Table structure for table `blocks`
--

CREATE TABLE `blocks` (
  `block_id` int(11) NOT NULL,
  `year_id` int(11) NOT NULL,
  `block_name` varchar(64) NOT NULL,
  `capacity` int(11) NOT NULL DEFAULT 40,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `blocks`
--

INSERT INTO `blocks` (`block_id`, `year_id`, `block_name`, `capacity`, `created_at`) VALUES
(1, 1, 'ACT-1A', 40, '2025-12-02 18:15:08'),
(2, 1, 'ACT-1B', 40, '2025-12-04 07:50:11'),
(3, 1, 'ACT-1C', 40, '2025-12-04 07:50:23'),
(4, 1, 'ACT-1D', 40, '2025-12-04 07:50:28'),
(5, 1, 'ACT-1E', 40, '2025-12-04 07:50:33'),
(6, 2, 'ACT-2A', 40, '2025-12-04 07:50:55'),
(7, 2, 'ACT-2B', 40, '2025-12-04 07:51:15'),
(8, 2, 'ACT-2C', 40, '2025-12-04 07:51:22'),
(9, 2, 'ACT-2D', 40, '2025-12-04 07:51:33'),
(10, 2, 'ACT-2E', 40, '2025-12-04 07:51:57'),
(11, 3, 'AP-3A', 40, '2025-12-04 07:52:21'),
(12, 3, 'AP-3B', 40, '2025-12-04 07:52:28'),
(13, 3, 'AP-3C', 40, '2025-12-04 07:53:01'),
(14, 3, 'DD-3A', 40, '2025-12-04 07:53:11'),
(15, 3, 'DD-3B', 40, '2025-12-04 07:53:20'),
(16, 4, 'AP-4A', 40, '2025-12-04 07:53:28'),
(17, 4, 'AP-4B', 40, '2025-12-04 07:53:37'),
(18, 4, 'AP-4C', 40, '2025-12-04 07:53:45'),
(19, 4, 'DD-4A', 40, '2025-12-04 07:53:57'),
(20, 4, 'DD-4B', 40, '2025-12-04 07:54:06');

-- --------------------------------------------------------

--
-- Table structure for table `class_enrollments`
--

CREATE TABLE `class_enrollments` (
  `id` int(11) NOT NULL,
  `faculty_subject_id` int(11) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `class_schedules`
--

CREATE TABLE `class_schedules` (
  `schedule_id` int(11) NOT NULL,
  `faculty_subject_id` int(11) NOT NULL,
  `day_of_week` enum('Mon','Tue','Wed','Thu','Fri','Sat') DEFAULT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `room` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_requests`
--

CREATE TABLE `enrollment_requests` (
  `request_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faculty`
--

CREATE TABLE `faculty` (
  `id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `department` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faculty`
--

INSERT INTO `faculty` (`id`, `full_name`, `email`, `password`, `department`, `created_at`) VALUES
(1, 'bob ong', 'bob@gmail.com', '$2y$10$Iin71wGicU3IoZJU1W8p/./DCXLP7gP6zgV6AJ0W1ocwUdE/mhpDC', 'BSIT', '2025-11-30 00:17:55'),
(2, 'gayak na', 'gayak@gmail.com', '$2y$10$6q.94JaU2NpM9PseHxXqR.zxEVEly3ubYJJnq4vL7NYK6Pehooy6u', 'BSIT', '2025-11-30 01:58:38');

-- --------------------------------------------------------

--
-- Table structure for table `faculty_notifications`
--

CREATE TABLE `faculty_notifications` (
  `notification_id` int(11) NOT NULL,
  `faculty_id` int(10) UNSIGNED NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faculty_subjects`
--

CREATE TABLE `faculty_subjects` (
  `id` int(11) NOT NULL,
  `faculty_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(11) NOT NULL,
  `block_id` int(11) NOT NULL,
  `year_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `grades`
--

CREATE TABLE `grades` (
  `grade_id` int(11) NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `faculty_subject_id` int(11) NOT NULL,
  `grade` varchar(10) DEFAULT NULL,
  `remarks` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `green_forms`
--

CREATE TABLE `green_forms` (
  `form_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `year_level` int(11) NOT NULL,
  `block_id` int(11) NOT NULL,
  `generated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `green_form_subjects`
--

CREATE TABLE `green_form_subjects` (
  `id` int(10) UNSIGNED NOT NULL,
  `form_id` int(10) UNSIGNED NOT NULL,
  `subject_id` int(11) NOT NULL,
  `faculty_id` int(10) UNSIGNED DEFAULT NULL,
  `schedule_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `registration_requests`
--

CREATE TABLE `registration_requests` (
  `request_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `status` enum('pending','accepted','rejected') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `full_name`, `email`, `password`, `created_at`) VALUES
(1, 'john doe', 'example@gmail.com', '$2y$10$0PM/MO6X0gdu3oKmY/gFbO0dgJLHyI6TQj4RHOa2tZC6/TGZVarUG', '2025-11-29 22:38:12'),
(3, 'emil garcia', 'emil@gmail.com', '$2y$10$HOmU5w5v60AjO9jxKrLxNOmp9E8X1M4HwwE6P7yAT08u3/Sua8vG.', '2025-11-30 01:51:31'),
(5, 'yeah yeah', 'yeah@gmail.com', '$2y$10$/UCdtFrRlY77he3GnLWf/OZCxoJcHmWg.ZAOa9c3cBk38D.Hmw7PS', '2025-11-30 01:53:07'),
(7, 'aj', 'aj@gmail.com', '$2y$10$wd3c.z00mzL5oT5K6l4u1OiDOJjhIoqnc1pi9Q5v.bURgxcYz11Bi', '2025-11-30 01:57:08');

-- --------------------------------------------------------

--
-- Table structure for table `student_documents`
--

CREATE TABLE `student_documents` (
  `doc_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_type` varchar(50) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_documents`
--

INSERT INTO `student_documents` (`doc_id`, `student_id`, `file_name`, `file_path`, `file_type`, `uploaded_at`) VALUES
(1, 5, '1764675817_student.jpg', 'uploads/students/1764675817_student.jpg', 'image/jpeg', '2025-12-02 11:43:37');

-- --------------------------------------------------------

--
-- Table structure for table `student_education_background`
--

CREATE TABLE `student_education_background` (
  `edu_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `highschool` varchar(255) DEFAULT NULL,
  `highschool_address` text DEFAULT NULL,
  `highschool_year` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_education_background`
--

INSERT INTO `student_education_background` (`edu_id`, `student_id`, `highschool`, `highschool_address`, `highschool_year`) VALUES
(1, 5, 'yeah national highschool', 'brgy. yeah, yeah, yeah city', '2020');

-- --------------------------------------------------------

--
-- Table structure for table `student_enrollments`
--

CREATE TABLE `student_enrollments` (
  `enrollment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `enrolled_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_enrollment_status`
--

CREATE TABLE `student_enrollment_status` (
  `status_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `year_level` int(11) NOT NULL,
  `block_id` int(11) NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `status` enum('not_enrolled','pending','enrolled') DEFAULT 'not_enrolled',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_family_info`
--

CREATE TABLE `student_family_info` (
  `family_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `father_name` varchar(150) DEFAULT NULL,
  `mother_name` varchar(150) DEFAULT NULL,
  `guardian_name` varchar(150) DEFAULT NULL,
  `emergency_contact` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_family_info`
--

INSERT INTO `student_family_info` (`family_id`, `student_id`, `father_name`, `mother_name`, `guardian_name`, `emergency_contact`) VALUES
(1, 5, 'yeaheh', 'yeash', 'yeaheh', '09987654321');

-- --------------------------------------------------------

--
-- Table structure for table `student_profiles`
--

CREATE TABLE `student_profiles` (
  `profile_id` int(10) UNSIGNED NOT NULL,
  `student_id` int(10) UNSIGNED NOT NULL,
  `birthdate` date DEFAULT NULL,
  `contact_number` varchar(50) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_profiles`
--

INSERT INTO `student_profiles` (`profile_id`, `student_id`, `birthdate`, `contact_number`, `address`, `gender`, `created_at`) VALUES
(1, 5, '2005-03-22', '09123456789', 'brgy. yeah, yeah, yeah city', 'Male', '2025-12-02 11:42:05');

-- --------------------------------------------------------

--
-- Table structure for table `subjects`
--

CREATE TABLE `subjects` (
  `subject_id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `units` int(11) NOT NULL DEFAULT 3,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subjects`
--

INSERT INTO `subjects` (`subject_id`, `code`, `title`, `units`, `created_at`) VALUES
(1, 'IAS101', 'Information Assurance and Security', 2, '2025-12-04 07:45:38'),
(2, 'IT ELEC1-AP', 'Agile Programming', 2, '2025-12-04 07:46:13'),
(3, 'ITTRENDS100', 'Current Trends in IT', 3, '2025-12-04 07:46:51'),
(4, 'MS102', 'Quantitative Methods', 3, '2025-12-04 07:47:48'),
(5, 'MST100', 'Mathematics and Statistics for IT', 2, '2025-12-04 07:48:36'),
(6, 'SA101', 'System Administration and Maintenance', 2, '2025-12-04 07:49:14'),
(7, 'VD101', 'Reading Visual Arts', 3, '2025-12-04 07:49:42');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(150) DEFAULT NULL,
  `setting_value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `year_levels`
--

CREATE TABLE `year_levels` (
  `year_id` int(11) NOT NULL,
  `year_level` tinyint(4) NOT NULL CHECK (`year_level` between 1 and 4)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `year_levels`
--

INSERT INTO `year_levels` (`year_id`, `year_level`) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `academic_years`
--
ALTER TABLE `academic_years`
  ADD PRIMARY KEY (`ay_id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `admin_logs`
--
ALTER TABLE `admin_logs`
  ADD PRIMARY KEY (`log_id`);

--
-- Indexes for table `blocks`
--
ALTER TABLE `blocks`
  ADD PRIMARY KEY (`block_id`),
  ADD KEY `year_id` (`year_id`);

--
-- Indexes for table `class_enrollments`
--
ALTER TABLE `class_enrollments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `faculty_subject_id` (`faculty_subject_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `class_schedules`
--
ALTER TABLE `class_schedules`
  ADD PRIMARY KEY (`schedule_id`),
  ADD KEY `faculty_subject_id` (`faculty_subject_id`);

--
-- Indexes for table `enrollment_requests`
--
ALTER TABLE `enrollment_requests`
  ADD PRIMARY KEY (`request_id`);

--
-- Indexes for table `faculty`
--
ALTER TABLE `faculty`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `faculty_notifications`
--
ALTER TABLE `faculty_notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `faculty_id` (`faculty_id`);

--
-- Indexes for table `faculty_subjects`
--
ALTER TABLE `faculty_subjects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `faculty_id` (`faculty_id`),
  ADD KEY `subject_id` (`subject_id`),
  ADD KEY `block_id` (`block_id`),
  ADD KEY `year_id` (`year_id`);

--
-- Indexes for table `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`grade_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `faculty_subject_id` (`faculty_subject_id`);

--
-- Indexes for table `green_forms`
--
ALTER TABLE `green_forms`
  ADD PRIMARY KEY (`form_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `block_id` (`block_id`);

--
-- Indexes for table `green_form_subjects`
--
ALTER TABLE `green_form_subjects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `form_id` (`form_id`),
  ADD KEY `subject_id` (`subject_id`),
  ADD KEY `faculty_id` (`faculty_id`),
  ADD KEY `schedule_id` (`schedule_id`);

--
-- Indexes for table `registration_requests`
--
ALTER TABLE `registration_requests`
  ADD PRIMARY KEY (`request_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `student_documents`
--
ALTER TABLE `student_documents`
  ADD PRIMARY KEY (`doc_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `student_education_background`
--
ALTER TABLE `student_education_background`
  ADD PRIMARY KEY (`edu_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `student_enrollments`
--
ALTER TABLE `student_enrollments`
  ADD PRIMARY KEY (`enrollment_id`);

--
-- Indexes for table `student_enrollment_status`
--
ALTER TABLE `student_enrollment_status`
  ADD PRIMARY KEY (`status_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `block_id` (`block_id`);

--
-- Indexes for table `student_family_info`
--
ALTER TABLE `student_family_info`
  ADD PRIMARY KEY (`family_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `student_profiles`
--
ALTER TABLE `student_profiles`
  ADD PRIMARY KEY (`profile_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`subject_id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `year_levels`
--
ALTER TABLE `year_levels`
  ADD PRIMARY KEY (`year_id`),
  ADD UNIQUE KEY `year_level` (`year_level`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `academic_years`
--
ALTER TABLE `academic_years`
  MODIFY `ay_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `admin_logs`
--
ALTER TABLE `admin_logs`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `blocks`
--
ALTER TABLE `blocks`
  MODIFY `block_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `class_enrollments`
--
ALTER TABLE `class_enrollments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `class_schedules`
--
ALTER TABLE `class_schedules`
  MODIFY `schedule_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enrollment_requests`
--
ALTER TABLE `enrollment_requests`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faculty`
--
ALTER TABLE `faculty`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `faculty_notifications`
--
ALTER TABLE `faculty_notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faculty_subjects`
--
ALTER TABLE `faculty_subjects`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `grades`
--
ALTER TABLE `grades`
  MODIFY `grade_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `green_forms`
--
ALTER TABLE `green_forms`
  MODIFY `form_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `green_form_subjects`
--
ALTER TABLE `green_form_subjects`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `registration_requests`
--
ALTER TABLE `registration_requests`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `student_documents`
--
ALTER TABLE `student_documents`
  MODIFY `doc_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `student_education_background`
--
ALTER TABLE `student_education_background`
  MODIFY `edu_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `student_enrollments`
--
ALTER TABLE `student_enrollments`
  MODIFY `enrollment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_enrollment_status`
--
ALTER TABLE `student_enrollment_status`
  MODIFY `status_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_family_info`
--
ALTER TABLE `student_family_info`
  MODIFY `family_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `student_profiles`
--
ALTER TABLE `student_profiles`
  MODIFY `profile_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subjects`
--
ALTER TABLE `subjects`
  MODIFY `subject_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `year_levels`
--
ALTER TABLE `year_levels`
  MODIFY `year_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blocks`
--
ALTER TABLE `blocks`
  ADD CONSTRAINT `blocks_ibfk_1` FOREIGN KEY (`year_id`) REFERENCES `year_levels` (`year_id`) ON DELETE CASCADE;

--
-- Constraints for table `class_enrollments`
--
ALTER TABLE `class_enrollments`
  ADD CONSTRAINT `class_enrollments_ibfk_1` FOREIGN KEY (`faculty_subject_id`) REFERENCES `faculty_subjects` (`id`),
  ADD CONSTRAINT `class_enrollments_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`);

--
-- Constraints for table `class_schedules`
--
ALTER TABLE `class_schedules`
  ADD CONSTRAINT `class_schedules_ibfk_1` FOREIGN KEY (`faculty_subject_id`) REFERENCES `faculty_subjects` (`id`);

--
-- Constraints for table `faculty_notifications`
--
ALTER TABLE `faculty_notifications`
  ADD CONSTRAINT `faculty_notifications_ibfk_1` FOREIGN KEY (`faculty_id`) REFERENCES `faculty` (`id`);

--
-- Constraints for table `faculty_subjects`
--
ALTER TABLE `faculty_subjects`
  ADD CONSTRAINT `faculty_subjects_ibfk_1` FOREIGN KEY (`faculty_id`) REFERENCES `faculty` (`id`),
  ADD CONSTRAINT `faculty_subjects_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`),
  ADD CONSTRAINT `faculty_subjects_ibfk_3` FOREIGN KEY (`block_id`) REFERENCES `blocks` (`block_id`),
  ADD CONSTRAINT `faculty_subjects_ibfk_4` FOREIGN KEY (`year_id`) REFERENCES `year_levels` (`year_id`);

--
-- Constraints for table `grades`
--
ALTER TABLE `grades`
  ADD CONSTRAINT `grades_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`),
  ADD CONSTRAINT `grades_ibfk_2` FOREIGN KEY (`faculty_subject_id`) REFERENCES `faculty_subjects` (`id`);

--
-- Constraints for table `green_forms`
--
ALTER TABLE `green_forms`
  ADD CONSTRAINT `green_forms_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `green_forms_ibfk_2` FOREIGN KEY (`block_id`) REFERENCES `blocks` (`block_id`);

--
-- Constraints for table `green_form_subjects`
--
ALTER TABLE `green_form_subjects`
  ADD CONSTRAINT `green_form_subjects_ibfk_1` FOREIGN KEY (`form_id`) REFERENCES `green_forms` (`form_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `green_form_subjects_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`),
  ADD CONSTRAINT `green_form_subjects_ibfk_3` FOREIGN KEY (`faculty_id`) REFERENCES `faculty` (`id`),
  ADD CONSTRAINT `green_form_subjects_ibfk_4` FOREIGN KEY (`schedule_id`) REFERENCES `class_schedules` (`schedule_id`);

--
-- Constraints for table `student_documents`
--
ALTER TABLE `student_documents`
  ADD CONSTRAINT `student_documents_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_education_background`
--
ALTER TABLE `student_education_background`
  ADD CONSTRAINT `student_education_background_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_enrollment_status`
--
ALTER TABLE `student_enrollment_status`
  ADD CONSTRAINT `student_enrollment_status_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_enrollment_status_ibfk_2` FOREIGN KEY (`block_id`) REFERENCES `blocks` (`block_id`);

--
-- Constraints for table `student_family_info`
--
ALTER TABLE `student_family_info`
  ADD CONSTRAINT `student_family_info_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_profiles`
--
ALTER TABLE `student_profiles`
  ADD CONSTRAINT `student_profiles_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
