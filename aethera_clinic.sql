-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 31, 2026 at 05:54 AM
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
-- Database: `aethera_clinic`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` varchar(20) NOT NULL,
  `queue_number` varchar(20) NOT NULL,
  `patient_name` varchar(100) NOT NULL,
  `patient_email` varchar(100) NOT NULL,
  `patient_phone` varchar(20) DEFAULT NULL,
  `doctor_id` varchar(10) NOT NULL,
  `doctor_name` varchar(100) NOT NULL,
  `specialization` varchar(100) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `status` enum('Scheduled','InProgress','Completed') DEFAULT 'Scheduled',
  `complaint` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `queue_number`, `patient_name`, `patient_email`, `patient_phone`, `doctor_id`, `doctor_name`, `specialization`, `appointment_date`, `appointment_time`, `status`, `complaint`, `created_at`) VALUES
('APT1785467551246', 'UMU-0009', 'kael', 'kael@gmal.com', '087648972354', 'DOC002', 'dr. Bagas Saputra', 'Dokter Umum', '2026-07-31', '08:00:00', 'Scheduled', '-', '2026-07-31 03:12:31'),
('APT1785467593244', 'GIG-0009', 'zyro', 'zyro@gmail.com', '087634997541', 'DOC006', 'dr. Farhan Hakim, Sp.KG', 'Gigi / Kedokteran Gigi', '2026-08-05', '09:00:00', 'Scheduled', '-', '2026-07-31 03:13:13'),
('APT1785467781108', 'UMU-0010', 'lyra', 'lyra@gmail.com', '087854227094', 'DOC002', 'dr. Bagas Saputra', 'Dokter Umum', '2026-07-31', '08:00:00', 'Scheduled', '-', '2026-07-31 03:16:21'),
('APT1785468197068', 'SAR-0006', 'vael', 'vael@gmail.com', '089805431167', 'DOC004', 'dr. Dimas Aditya, Sp.N', 'Saraf / Neurologi', '2026-08-08', '13:00:00', 'Scheduled', '-', '2026-07-31 03:23:17'),
('APT1785468564349', 'DAL-0006', 'aurelia', 'aurelia@gmail.com', '087644678832', 'DOC003', 'dr. Citra Dewi, Sp.PD', 'Penyakit Dalam', '2026-08-10', '10:00:00', 'Scheduled', '-', '2026-07-31 03:29:24'),
('APT1785468609149', 'DER-0003', 'elvano', 'elvano@gmail.com', '087777321765', 'DOC001', 'dr. Alisha Pratama, Sp.KK', 'Dermatologi & Kelamin', '2026-07-31', '09:00:00', 'Scheduled', '-', '2026-07-31 03:30:09');

-- --------------------------------------------------------

--
-- Table structure for table `clinic_settings`
--

CREATE TABLE `clinic_settings` (
  `id` int(11) NOT NULL DEFAULT 1,
  `clinic_name` varchar(100) DEFAULT 'Aethera Clinic',
  `clinic_address` text DEFAULT NULL,
  `clinic_phone` varchar(20) DEFAULT NULL,
  `clinic_email` varchar(100) DEFAULT NULL,
  `working_hours` varchar(100) DEFAULT 'Senin - Sabtu, 08:00 - 20:00',
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clinic_settings`
--

INSERT INTO `clinic_settings` (`id`, `clinic_name`, `clinic_address`, `clinic_phone`, `clinic_email`, `working_hours`, `updated_at`) VALUES
(1, 'Aethera Clinic', 'Jl. Kesehatan No. 123, Yogyakarta', '(021) 1234-5678', 'aethera@gmail.com', 'Senin - Sabtu, 08:00 - 20:00', '2026-07-25 02:39:42');

-- --------------------------------------------------------

--
-- Table structure for table `completed_appointments`
--

CREATE TABLE `completed_appointments` (
  `id` varchar(20) NOT NULL,
  `queue_number` varchar(20) NOT NULL,
  `patient_name` varchar(100) NOT NULL,
  `patient_email` varchar(100) NOT NULL,
  `patient_phone` varchar(20) DEFAULT NULL,
  `doctor_id` varchar(10) NOT NULL,
  `doctor_name` varchar(100) NOT NULL,
  `specialization` varchar(100) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `complaint` text DEFAULT NULL,
  `fee` int(11) DEFAULT 0,
  `payment_status` enum('Lunas','Belum') DEFAULT 'Lunas',
  `completed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `id` varchar(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `specialization` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `fee` int(11) DEFAULT 0,
  `status` enum('Available','Off') DEFAULT 'Available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`id`, `name`, `specialization`, `phone`, `fee`, `status`, `created_at`) VALUES
('DOC001', 'dr. Alisha Pratama, Sp.KK', 'Dermatologi & Kelamin', '08111222333', 150000, 'Available', '2026-07-25 02:39:13'),
('DOC002', 'dr. Bagas Saputra', 'Dokter Umum', '08144555666', 50000, 'Available', '2026-07-25 02:39:13'),
('DOC003', 'dr. Citra Dewi, Sp.PD', 'Penyakit Dalam', '08133444555', 100000, 'Available', '2026-07-25 02:39:13'),
('DOC004', 'dr. Dimas Aditya, Sp.N', 'Saraf / Neurologi', '08199887766', 150000, 'Available', '2026-07-25 02:39:13'),
('DOC005', 'dr. Elina Wijaya, Sp.JP', 'Jantung / Kardiologi', '08188776655', 150000, 'Available', '2026-07-25 02:39:13'),
('DOC006', 'dr. Farhan Hakim, Sp.KG', 'Gigi / Kedokteran Gigi', '08177665544', 80000, 'Available', '2026-07-25 02:39:13');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `id` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `registered_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`id`, `name`, `email`, `phone`, `address`, `registered_at`) VALUES
('PAT1785467551282', 'kael', 'kael@gmal.com', '087648972354', '', '2026-07-30 20:12:31'),
('PAT1785467593256', 'zyro', 'zyro@gmail.com', '087634997541', '', '2026-07-30 20:13:13'),
('PAT1785467781130', 'lyra', 'lyra@gmail.com', '087854227094', '', '2026-07-30 20:16:21'),
('PAT1785468197103', 'vael', 'vael@gmail.com', '089805431167', '', '2026-07-30 20:23:17'),
('PAT1785468564361', 'aurelia', 'aurelia@gmail.com', '087644678832', '', '2026-07-30 20:29:24'),
('PAT1785468609179', 'elvano', 'elvano@gmail.com', '087777321765', '', '2026-07-30 20:30:09');

-- --------------------------------------------------------

--
-- Table structure for table `queue_counters`
--

CREATE TABLE `queue_counters` (
  `specialization` varchar(100) NOT NULL,
  `counter` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `queue_counters`
--

INSERT INTO `queue_counters` (`specialization`, `counter`) VALUES
('Dermatologi & Kelamin', 4),
('Dokter Umum', 11),
('Gigi / Kedokteran Gigi', 10),
('Jantung / Kardiologi', 4),
('Penyakit Dalam', 7),
('Saraf / Neurologi', 7);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `clinic_settings`
--
ALTER TABLE `clinic_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `completed_appointments`
--
ALTER TABLE `completed_appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `queue_counters`
--
ALTER TABLE `queue_counters`
  ADD PRIMARY KEY (`specialization`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `completed_appointments`
--
ALTER TABLE `completed_appointments`
  ADD CONSTRAINT `completed_appointments_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctors` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
