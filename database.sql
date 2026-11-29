-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 29, 2026 at 01:56 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `25_26_a`
--
CREATE DATABASE IF NOT EXISTS `25_26_a` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `25_26_a`;

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int NOT NULL,
  `Cname` varchar(30) NOT NULL,
  `Service` varchar(30) NOT NULL,
  `Date` date NOT NULL,
  `Time` time NOT NULL,
  `Status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `Cname`, `Service`, `Date`, `Time`, `Status`) VALUES
(1, 'Sarita Shah', 'Hair Cut', '2026-02-20', '11:00:00', 'Cancelled'),
(2, 'Aditi Singh', 'Facial', '2026-02-21', '14:00:00', 'Confirmed'),
(3, 'Ishita Mehta', 'Manicure', '2026-02-22', '11:00:00', 'Cancelled'),
(4, 'Pooja Desai', 'Nail Art', '2026-02-23', '13:00:00', 'Pending'),
(5, 'Sneha Rao', 'Hair Coloring', '2026-02-24', '15:00:00', 'Confirmed'),
(6, 'Naina Sharma', 'Makeup', '2026-02-25', '12:30:00', 'Pending'),
(7, 'Meera Patel', 'Massage', '2026-02-26', '16:00:00', 'Confirmed'),
(8, 'Diya Thakkar', 'Pedicure', '2026-02-27', '09:30:00', 'Cancelled'),
(9, 'Ananya Sharma', 'Hair Cut', '2026-02-28', '10:30:00', 'Pending'),
(10, 'Neer Patel', 'Facial', '2026-03-01', '11:15:00', 'Confirmed'),
(11, 'Kinjal Vyas', 'Hair Cut', '2026-03-21', '10:30:00', 'Confirmed'),
(12, 'Sapna More', 'Facial', '2026-03-21', '14:00:00', 'Pending'),
(13, 'Bhakti Shah', 'Manicure', '2026-03-20', '11:00:00', 'Confirmed'),
(14, 'Tanya Singh', 'Nail Art', '2026-03-19', '16:30:00', 'Pending'),
(15, 'Drashti Rao', 'Hair Coloring', '2026-03-18', '09:00:00', 'Confirmed'),
(16, 'Zarna Desai', 'Makeup', '2026-03-17', '13:00:00', 'Confirmed'),
(17, 'Nidhi Patel', 'Pedicure', '2026-03-16', '15:45:00', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `offers`
--

CREATE TABLE `offers` (
  `id` int NOT NULL,
  `offername` varchar(100) NOT NULL,
  `discount` int NOT NULL,
  `starting_date` date NOT NULL,
  `expiry_date` date NOT NULL,
  `status` enum('Active','Expired') DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `offers`
--

INSERT INTO `offers` (`id`, `offername`, `discount`, `starting_date`, `expiry_date`, `status`) VALUES
(1, 'Monsoon Skin Refresh', 12, '2026-06-01', '2026-08-15', 'Active'),
(2, 'First Visit Welcome Offer', 50, '2026-01-01', '2026-12-31', 'Active'),
(3, 'Weekend Hair Color Promo', 25, '2026-03-20', '2026-03-14', 'Expired'),
(4, 'Pedicure & Manicure Kit', 18, '2026-04-01', '2026-04-10', 'Active'),
(5, 'Bridal Early Bird Discount', 30, '2026-05-01', '2026-05-31', 'Active'),
(6, 'Special Facial Glow Pack', 30, '2026-03-25', '2026-04-05', 'Active'),
(7, 'Summer Glow', 35, '2026-02-28', '2026-03-15', 'Expired'),
(8, 'Wedding Special', 40, '2026-01-15', '2026-02-14', 'Expired');

-- --------------------------------------------------------

--
-- Table structure for table `onlinepayment`
--

CREATE TABLE `onlinepayment` (
  `id` int NOT NULL,
  `Cname` varchar(30) NOT NULL,
  `Service` varchar(30) NOT NULL,
  `Amount` int NOT NULL,
  `PayStatus` varchar(15) NOT NULL,
  `PayDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `onlinepayment`
--

INSERT INTO `onlinepayment` (`id`, `Cname`, `Service`, `Amount`, `PayStatus`, `PayDate`) VALUES
(1, 'Drashti Sharma', 'Hair Cut', 900, 'Completed', '2026-02-10'),
(2, 'Riya Patel', 'Facial', 400, 'Pending', '2026-02-11'),
(3, 'Vensi Patel', 'Nail Art', 600, 'Completed', '2026-03-19'),
(4, 'Krisha Bhingradiya', 'Nail Art', 700, 'Completed', '2026-03-19'),
(5, 'Jaldhara Jadav', 'Hair Cut', 500, 'Completed', '2026-03-28'),
(6, 'Aditi Singh', 'Bridal Makeup', 5000, 'Completed', '2026-02-21'),
(7, 'Ishita Mehta', 'Hair Spa & Styling', 1500, 'Pending', '2026-02-22'),
(8, 'Pooja Desai', 'Full Body Massage', 2500, 'Completed', '2026-02-23'),
(9, 'Sneha Rao', 'Premium Facial', 1200, 'Completed', '2026-02-24'),
(10, 'Naina Sharma', 'Nail Art & Extension', 800, 'Pending', '2026-02-25'),
(11, 'Meera Patel', 'Hair Coloring', 3500, 'Completed', '2026-02-26'),
(12, 'Diya Thakkar', 'Pedicure & Manicure', 1100, 'Completed', '2026-02-27'),
(13, 'Ananya Sharma', 'Advance Hair Cut', 700, 'Pending', '2026-02-28'),
(14, 'Neer Patel', 'Skin Treatment', 4500, 'Completed', '2026-03-01'),
(15, 'Riya Shah', 'Party Makeup', 2000, 'Completed', '2026-03-02');

-- --------------------------------------------------------

--
-- Table structure for table `registration`
--

CREATE TABLE `registration` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `token_expiry` datetime DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT 'default.jpg',
  `otp_attempts` int DEFAULT '0',
  `last_otp_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `registration`
--

INSERT INTO `registration` (`id`, `name`, `email`, `password`, `token`, `created_at`, `token_expiry`, `phone`, `profile_image`, `otp_attempts`, `last_otp_time`) VALUES
(1, 'Drashti Borad', 'drashtiborad2006@gmail.com', 'Drashti@1234', '819382', '2026-03-22 03:41:32', NULL, '7016079708', 'default.jpg', 0, '2026-03-22 21:33:37'),
(2, 'Krisha Nonghanvadra', 'krishan@beautyheaven.com', 'admin@456', NULL, '2026-03-22 03:41:32', NULL, '4598655421', 'default.jpg', 0, NULL),
(3, 'Krisha Bhingradiya', 'krishab@beautyheaven.com', 'admin@789', NULL, '2026-03-22 03:41:32', NULL, '7897415824', 'default.jpg', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int NOT NULL,
  `ServiceName` varchar(100) NOT NULL,
  `Description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `ServiceName`, `Description`) VALUES
(2, 'Facial', 'Relaxing facial treatments to rejuvenate and glow your skin.'),
(3, 'Manicure', 'Elegant manicure and hand care services including shaping.'),
(5, 'Hair Coloring', 'Professional hair coloring with vibrant and safe shades.'),
(6, 'Makeup', 'Bridal and party makeup services by expert artists.'),
(7, 'Massage Therapy', 'Full body relaxing massages for stress relief and wellness.'),
(8, 'Pedicure', 'Professional pedicure services for healthy and clean feet.');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `joined_date` date NOT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `country` varchar(100) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `joined_date`, `status`, `country`, `gender`, `password`) VALUES
(1, 'Sarita Shah', 'sarita@email.com', '9876543210', '2026-01-15', 'Active', 'India', 'Female', 'Sarita@123'),
(2, 'Aditi Singh', 'aditi@email.com', '9876543211', '2026-01-20', 'Inactive', 'India', 'Female', 'Aditi@123'),
(3, 'Ishita Mehta', 'ishita@email.com', '9876543212', '2026-02-05', 'Active', 'India', 'Female', 'Ishi#1234'),
(4, 'Pooja Desai', 'pooja@email.com', '9876543213', '2026-02-10', 'Active', 'India', 'Female', '7589@Pooja'),
(5, 'Sneha Rao', 'sneha@email.com', '9876543214', '2026-02-12', 'Inactive', 'USA', 'Female', 'Sneha@7894'),
(6, 'Naina Sharma', 'naina@email.com', '9876543215', '2026-02-15', 'Active', 'India', 'Female', 'Sharma@1234'),
(8, 'Diya Thakkar', 'diya@email.com', '9876543217', '2026-02-20', 'Inactive', 'Canada', 'Female', 'Diya@1456'),
(9, 'Ananya Sharma', 'ananya@email.com', '9876543218', '2026-02-22', 'Active', 'India', 'Female', 'Ananya@456'),
(10, 'Neer Patel', 'neer@email.com', '9876543219', '2026-02-25', 'Inactive', 'India', 'Female', 'Neer@789'),
(11, 'Nidhi Kanani', 'nidhi@email.com', '9825011221', '2026-03-10', 'Active', 'India', 'Female', 'Nidhu@45'),
(12, 'Rinal Savaliya', 'rinal@email.com', '9898022332', '2026-03-11', 'Active', 'UK', 'Female', 'Rinku@489'),
(13, 'Krupa Vaghani', 'krupa@email.com', '9724033443', '2026-03-12', 'Active', 'India', 'Female', 'Kupi#456'),
(14, 'Dhara Malaviya', 'dhara@email.com', '9033044554', '2026-03-13', 'Active', 'India', 'Female', '1215@Dharu'),
(15, 'Bansi Dobariya', 'bansi@email.com', '9909055665', '2026-03-14', 'Active', 'USA', 'Female', '#Banshi123'),
(16, 'Hetal Radadiya', 'hetal@email.com', '9426066776', '2026-03-15', 'Inactive', 'India', 'Female', 'Hetu@456'),
(17, 'Janhvi Gajera', 'janhvi@email.com', '9510077887', '2026-03-16', 'Active', 'India', 'Female', 'Jgajera@456'),
(18, 'Kinjal Lukhi', 'kinjal@email.com', '9638088998', '2026-03-17', 'Active', 'Canada', 'Female', 'Kinju#452'),
(19, 'Pinal Hirapara', 'pinal@email.com', '9725099009', '2026-03-18', 'Inactive', 'India', 'Female', 'Pinal@1712'),
(20, 'Meghna Pansuriya', 'meghna@email.com', '9824011001', '2026-03-19', 'Active', 'UK', 'Female', '#Meghna311'),
(22, 'Neha Sharma', 'Neha506@gmail.com', '7894521365', '2026-03-19', 'Active', 'India', 'Female', 'Neha@452'),
(23, 'Neeta Patel', 'Neeta564@gmail.com', '7412689896', '2026-03-19', 'Active', 'India', 'Female', 'Neetu@'),
(24, 'Nisha Vora', 'nisha.v@example.com', '9825012345', '2026-03-21', 'Active', 'India', 'Female', 'Nisha@2424'),
(25, 'Bhairavi Shah', 'bhairavi@example.com', '9426054321', '2026-03-21', 'Active', 'India', 'Female', 'Bhai@2525'),
(26, 'Sneha Mehta', 'sneha@example.com', '9876543210', '2026-03-01', 'Active', 'India', 'Female', 'pass123'),
(27, 'Kavita Shah', 'kavita@example.com', '9123456789', '2026-03-05', 'Active', 'India', 'Female', 'user456'),
(28, 'Deepa Rao', 'deepa@example.com', '8877665544', '2026-03-10', 'Active', 'India', 'Female', 'test789'),
(29, 'Riya Patel', 'riya@example.com', '7766554433', '2026-03-12', 'Inactive', 'India', 'Female', 'riya123'),
(30, 'Anjali Singh', 'anjali@example.com', '9988776655', '2026-03-15', 'Active', 'India', 'Female', 'pass999'),
(31, 'Sneha Mehta', 'sneha@example.com', '9876543210', '2026-03-01', 'Active', 'India', 'Female', 'Sneha@2026'),
(32, 'Kavita Shah', 'kavita@example.com', '9123456789', '2026-03-02', 'Active', 'India', 'Female', 'Kavita#456'),
(33, 'Deepa Rao', 'deepa@example.com', '8877665544', '2026-03-03', 'Active', 'India', 'Female', 'Deepa_789'),
(34, 'Riya Patel', 'riya@example.com', '7766554433', '2026-03-04', 'Inactive', 'India', 'Female', 'Riya!123'),
(35, 'Anjali Singh', 'anjali@example.com', '9988776655', '2026-03-05', 'Active', 'India', 'Female', 'Anjali@999'),
(36, 'Mansi Rana', 'mansi@example.com', '6655443322', '2026-03-06', 'Active', 'India', 'Female', 'Mansi*555'),
(37, 'Hiral Joshi', 'hiral@example.com', '9911223344', '2026-03-07', 'Inactive', 'India', 'Female', 'Hiral_000'),
(38, 'Jinal Dave', 'jinal@example.com', '8822334455', '2026-03-08', 'Active', 'India', 'Female', 'Jinal$111'),
(39, 'Pooja Gadhvi', 'pooja@example.com', '7733445566', '2026-03-09', 'Active', 'India', 'Female', 'Pooja#222'),
(40, 'Bhakti Vyas', 'bhakti@example.com', '9944556677', '2026-03-10', 'Active', 'India', 'Female', 'Bhakti@333'),
(41, 'Drashti Shah', 'drashti@example.com', '8855667788', '2026-03-11', 'Inactive', 'India', 'Female', 'Drashti_444'),
(42, 'Nisha Parmar', 'nisha@example.com', '7766778899', '2026-03-12', 'Active', 'India', 'Female', 'Nisha!555'),
(43, 'Kinjal Solanki', 'kinjal@example.com', '9977889900', '2026-03-13', 'Active', 'India', 'Female', 'Kinjal#666'),
(44, 'Sapna Vaghela', 'sapna@example.com', '8888990011', '2026-03-14', 'Active', 'India', 'Female', 'Sapna@777'),
(45, 'Tanya Rajput', 'tanya@example.com', '7799001122', '2026-03-15', 'Inactive', 'India', 'Female', 'Tanya_888'),
(46, 'Zarna Desai', 'zarna@example.com', '9900112233', '2026-03-16', 'Active', 'India', 'Female', 'Zarna$999'),
(47, 'Nidhi Raval', 'nidhi@example.com', '8811223344', '2026-03-17', 'Active', 'India', 'Female', 'Nidhi#101'),
(48, 'Ishani Bhatt', 'ishani@example.com', '7722334455', '2026-03-18', 'Active', 'India', 'Female', 'Ishani@202'),
(49, 'Maitri Vyas', 'maitri@example.com', '9933445566', '2026-03-19', 'Inactive', 'India', 'Female', 'Maitri_303'),
(50, 'Binal Gadhvi', 'binal@example.com', '8844556677', '2026-03-20', 'Active', 'India', 'Female', 'Binal!404'),
(51, 'Charmi Trivedi', 'charmi@example.com', '7755667788', '2026-03-21', 'Active', 'India', 'Female', 'Charmi#505'),
(52, 'Dhara Kapadia', 'dhara@example.com', '9966778899', '2026-03-21', 'Active', 'India', 'Female', 'Dhara@606'),
(53, 'Esha Modi', 'esha@example.com', '8877889900', '2026-03-21', 'Inactive', 'India', 'Female', 'Esha_707'),
(54, 'Falguni Shah', 'falguni@example.com', '7788990011', '2026-03-21', 'Active', 'India', 'Female', 'Falguni$808'),
(55, 'Gopi Lad', 'gopi@example.com', '9999001122', '2026-03-21', 'Active', 'India', 'Female', 'Gopi#909'),
(56, 'Heena Raval', 'heena@example.com', '8800112233', '2026-03-21', 'Active', 'India', 'Female', 'Heena@010'),
(57, 'Ira Parmar', 'ira@example.com', '7711223344', '2026-03-21', 'Inactive', 'India', 'Female', 'Ira_110'),
(58, 'Jhanvi Vyas', 'jhanvi@example.com', '9922334455', '2026-03-21', 'Active', 'India', 'Female', 'Jhanvi!210'),
(59, 'Komal Rana', 'komal@example.com', '8833445566', '2026-03-21', 'Active', 'India', 'Female', 'Komal#310'),
(60, 'Lopa Mudra', 'lopa@example.com', '7744556677', '2026-03-21', 'Active', 'India', 'Female', 'Lopa@410');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `offers`
--
ALTER TABLE `offers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `onlinepayment`
--
ALTER TABLE `onlinepayment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `registration`
--
ALTER TABLE `registration`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `offers`
--
ALTER TABLE `offers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `onlinepayment`
--
ALTER TABLE `onlinepayment`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `registration`
--
ALTER TABLE `registration`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;
--
-- Database: `25_26_website`
--
CREATE DATABASE IF NOT EXISTS `25_26_website` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `25_26_website`;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`) VALUES
(1, 'John Doe', 'john@example.com'),
(2, 'Jane Smith', 'jane@example.com');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- Database: `cutekaya_db`
--
CREATE DATABASE IF NOT EXISTS `cutekaya_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `cutekaya_db`;

-- --------------------------------------------------------

--
-- Table structure for table `about_us`
--

CREATE TABLE `about_us` (
  `id` int NOT NULL,
  `our_story` longtext COLLATE utf8mb4_unicode_ci,
  `our_mission` longtext COLLATE utf8mb4_unicode_ci,
  `our_vision` longtext COLLATE utf8mb4_unicode_ci,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `about_us`
--

INSERT INTO `about_us` (`id`, `our_story`, `our_mission`, `our_vision`, `updated_at`) VALUES
(1, '', '', '', '2026-11-28 10:36:55');

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `address_id` int NOT NULL,
  `user_id` int NOT NULL,
  `title` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'Home',
  `full_address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pincode` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`address_id`, `user_id`, `title`, `full_address`, `city`, `state`, `pincode`, `phone`, `is_default`, `created_at`) VALUES
(3, 1, 'Home', '12, Shanti Nagar, Near Main Road', 'Ahmedabad', 'Gujarat', '380001', '9876543210', 1, '2026-11-28 17:30:26'),
(4, 2, 'Home', '24, Green Park Society, Satellite Road', 'Ahmedabad', 'Gujarat', '380015', '9876543211', 1, '2026-11-28 17:30:26'),
(5, 3, 'Home', '15, Shreeji Residency, Ring Road', 'Surat', 'Gujarat', '395002', '9876543212', 1, '2026-11-28 17:30:26'),
(6, 4, 'Home', '8, Krishna Avenue, University Road', 'Rajkot', 'Gujarat', '360005', '9876543213', 1, '2026-11-28 17:30:26'),
(7, 5, 'Home', '32, Royal Heights, Maninagar', 'Ahmedabad', 'Gujarat', '380008', '9876543214', 1, '2026-11-28 17:30:26'),
(8, 6, 'Home', '19, Tulsi Apartment, Alkapuri', 'Vadodara', 'Gujarat', '390007', '9876543215', 1, '2026-11-28 17:30:26'),
(9, 7, 'Home', '6, Radhe Complex, Kalawad Road', 'Rajkot', 'Gujarat', '360001', '9876543216', 1, '2026-11-28 17:30:26'),
(10, 8, 'Home', '21, Noor Residency, Vesu', 'Surat', 'Gujarat', '395007', '9876543217', 1, '2026-11-28 17:30:26'),
(11, 9, 'Home', '10, Sai Darshan Society, Navrangpura', 'Ahmedabad', 'Gujarat', '380009', '9876543218', 1, '2026-11-28 17:30:26'),
(12, 10, 'Home', '45, Lotus Residency, Gotri', 'Vadodara', 'Gujarat', '390021', '9876543219', 1, '2026-11-28 17:30:26');

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `admin_id` int NOT NULL,
  `admin_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `profile_image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`admin_id`, `admin_name`, `email`, `password`, `created_at`, `profile_image`) VALUES
(1, 'CuteKaya Admin', 'admin@cutekaya.com', 'admin123', '2026-11-28 09:54:12', '');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `cart_id` int NOT NULL,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `quantity` int DEFAULT '1',
  `added_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `product_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_image` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`cart_id`, `user_id`, `product_id`, `quantity`, `added_at`, `product_name`, `product_image`, `price`) VALUES
(1, 1, 23, 2, '2026-11-22 12:11:30', 'Whitening Cream', 'assets/images/Whitening_Cream.png', 399.00),
(2, 1, 22, 1, '2026-11-22 12:11:53', 'Vitamin C Serum', 'assets/images/Vitamin_C.png', 599.00),
(3, 1, 19, 1, '2026-11-22 12:20:44', 'Spa Concept Shampoo', 'assets/images/Spa_Concept.png', 399.00),
(4, 1, 18, 2, '2026-11-22 12:21:00', 'Skin Rejuvenating Cream', 'assets/images/Skin_Rejuvenating.png', 449.00),
(5, 1, 20, 2, '2026-11-22 12:21:23', 'Sun Cream', 'assets/images/Sun_Cream.png', 499.00);

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int NOT NULL,
  `name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_count` int DEFAULT '0',
  `display_order` int DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `name`, `slug`, `image_url`, `product_count`, `display_order`, `is_active`, `created_at`) VALUES
(1, 'Skin Care', 'skin-care', 'assets/images/Hydra_Serum.png', 12, 1, 1, '2026-11-22 08:06:00'),
(2, 'Hair Care', 'hair-care', 'assets/images/hair_serum.png', 6, 2, 1, '2026-11-22 08:06:00'),
(3, 'Body Care', 'body-care', 'assets/images/lotion.png', 2, 3, 1, '2026-11-22 08:06:00'),
(4, 'Bath Care', 'bath-care', 'assets/images/Neem_Soap.png', 2, 4, 1, '2026-11-22 08:06:00');

-- --------------------------------------------------------

--
-- Table structure for table `collections`
--

CREATE TABLE `collections` (
  `collection_id` int NOT NULL,
  `title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtitle` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `display_order` int DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `collections`
--

INSERT INTO `collections` (`collection_id`, `title`, `subtitle`, `description`, `image_url`, `display_order`, `is_active`, `created_at`) VALUES
(1, 'Best Sellers', 'Customer Favorites', 'Discover our most loved skincare and haircare products.', 'assets/images/Hydra_Serum.png', 1, 1, '2026-11-22 08:06:00'),
(2, 'New Arrivals', 'Freshly Added Products', 'Explore the newest additions to CuteKaya.', 'assets/images/Vitamin_C.png', 2, 1, '2026-11-22 08:06:00'),
(3, 'Everyday Essentials', 'Daily Beauty Routine', 'Essential products for everyday skin and hair care.', 'assets/images/Herbal_Facewash.png', 3, 1, '2026-11-22 08:06:00'),
(4, 'Herbal Collection', 'Nature Inspired Beauty', 'Explore herbal products inspired by natural ingredients.', 'assets/images/Neem_Soap.png', 4, 1, '2026-11-22 08:06:00');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `coupon_id` int NOT NULL,
  `coupon_code` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_type` enum('percentage','fixed') COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `min_order_amount` decimal(10,2) DEFAULT '0.00',
  `max_discount` decimal(10,2) DEFAULT NULL,
  `start_date` datetime DEFAULT NULL,
  `expiry_date` datetime DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`coupon_id`, `coupon_code`, `discount_type`, `discount_value`, `min_order_amount`, `max_discount`, `start_date`, `expiry_date`, `is_active`, `created_at`) VALUES
(1, 'WELCOME10', 'percentage', 10.00, 499.00, 200.00, '2026-11-26 13:35:42', '2027-12-31 23:59:59', 1, '2026-11-26 08:05:42'),
(2, 'KAYA20', 'percentage', 20.00, 999.00, 300.00, '2026-11-26 13:35:42', '2027-12-31 23:59:59', 1, '2026-11-26 08:05:42'),
(3, 'SAVE100', 'fixed', 100.00, 799.00, NULL, '2026-11-26 13:35:42', '2027-12-31 23:59:59', 1, '2026-11-26 08:05:42'),
(4, 'K15', 'percentage', 15.00, 0.00, NULL, '2026-11-26 13:49:38', '2027-12-31 23:59:59', 1, '2026-11-26 08:19:38');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('order','promo','reward','system') COLLATE utf8mb4_unicode_ci DEFAULT 'system',
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int NOT NULL,
  `order_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` int NOT NULL,
  `address_id` int DEFAULT NULL,
  `delivery_method` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'Standard Delivery',
  `payment_method` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT 'UPI / Net Banking',
  `subtotal` decimal(10,2) DEFAULT '0.00',
  `shipping` decimal(10,2) DEFAULT '0.00',
  `tax` decimal(10,2) DEFAULT '0.00',
  `total` decimal(10,2) DEFAULT '0.00',
  `order_status` enum('pending','paid','shipped','delivered','cancelled') COLLATE utf8mb4_unicode_ci DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `order_number`, `user_id`, `address_id`, `delivery_method`, `payment_method`, `subtotal`, `shipping`, `tax`, `total`, `order_status`, `created_at`, `updated_at`) VALUES
(7, 'CK2002', 2, 4, 'Express Delivery', 'Cash on Delivery', 850.00, 15.00, 42.50, 907.50, 'pending', '2026-11-29 04:56:52', '2026-11-29 04:56:52'),
(8, 'CK2003', 3, 5, 'Standard Delivery', 'UPI / Net Banking', 1600.00, 0.00, 80.00, 1680.00, 'shipped', '2026-11-29 04:56:52', '2026-11-29 04:56:52'),
(9, 'CK2004', 4, 6, 'Standard Delivery', 'UPI / Net Banking', 600.00, 0.00, 30.00, 630.00, 'delivered', '2026-11-29 04:56:52', '2026-11-29 04:56:52'),
(10, 'CK2005', 5, 7, 'Express Delivery', 'Cash on Delivery', 1000.00, 15.00, 50.00, 1065.00, 'pending', '2026-11-29 04:56:52', '2026-11-29 04:56:52');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int NOT NULL,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  `product_title` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `quantity` int DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_title`, `product_image`, `price`, `quantity`) VALUES
(2, 7, 2, 'Aloe Vera Gel', 'assets/images/Aloevera.png', 249.00, 1),
(3, 8, 3, 'Anti Acne Facewash', 'assets/images/Anti_Acne.png', 299.00, 2),
(4, 9, 4, 'Anti Dandruff Shampoo', 'assets/images/Anti_Dandruff.png', 349.00, 1),
(5, 10, 5, 'Body Lotion', 'assets/images/lotion.png', 299.00, 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_otp`
--

CREATE TABLE `password_reset_otp` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `otp_code` varchar(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `otp_hash` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attempts` int DEFAULT '0',
  `is_used` tinyint(1) DEFAULT '0',
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_otp`
--

INSERT INTO `password_reset_otp` (`id`, `user_id`, `email`, `otp_code`, `otp_hash`, `attempts`, `is_used`, `expires_at`, `created_at`) VALUES
(1, 1, 'drashtiborad@gmail.com', '877441', NULL, 0, 0, '2026-11-21 06:29:08', '2026-11-21 06:24:08'),
(2, 1, 'drashtiborad@gmail.com', '195329', NULL, 0, 0, '2026-11-21 06:32:20', '2026-11-21 06:27:20'),
(3, 1, 'drashtiborad2006@gmail.com', '808067', NULL, 0, 1, '2026-11-21 06:35:54', '2026-11-21 06:30:54'),
(4, 1, 'drashtiborad2006@gmail.com', '892022', NULL, 0, 1, '2026-11-21 06:45:15', '2026-11-21 06:40:15'),
(5, 1, 'drashtiborad2006@gmail.com', '283588', NULL, 0, 1, '2026-11-21 06:49:51', '2026-11-21 06:44:51'),
(6, 1, 'drashtiborad2006@gmail.com', '308939', NULL, 0, 1, '2026-11-21 06:52:41', '2026-11-21 06:47:41'),
(7, 1, 'drashtiborad2006@gmail.com', '623562', NULL, 0, 1, '2026-11-22 04:15:25', '2026-11-22 04:10:25'),
(8, 1, 'drashtiborad2006@gmail.com', '513545', NULL, 1, 1, '2026-11-22 04:19:39', '2026-11-22 04:14:39'),
(9, 1, 'drashtiborad2006@gmail.com', '577941', NULL, 0, 1, '2026-11-22 04:25:19', '2026-11-22 04:20:19'),
(10, 1, 'drashtiborad2006@gmail.com', '4654', NULL, 0, 1, '2026-11-22 04:30:52', '2026-11-22 04:25:52'),
(11, 1, 'drashtiborad2006@gmail.com', '2332', NULL, 0, 1, '2026-11-22 04:30:54', '2026-11-22 04:25:54'),
(12, 1, 'drashtiborad2006@gmail.com', '4875', NULL, 0, 1, '2026-11-22 04:30:55', '2026-11-22 04:25:55'),
(13, 1, 'drashtiborad2006@gmail.com', '6359', NULL, 0, 1, '2026-11-22 04:30:55', '2026-11-22 04:25:55'),
(14, 1, 'drashtiborad2006@gmail.com', '8720', NULL, 0, 1, '2026-11-22 04:30:58', '2026-11-22 04:25:58'),
(15, 1, 'drashtiborad2006@gmail.com', '6222', NULL, 0, 0, '2026-11-22 04:31:55', '2026-11-22 04:26:55'),
(16, 1, 'drashtiborad2006@gmail.com', '977348', NULL, 0, 0, '2026-11-22 04:33:16', '2026-11-22 04:28:16'),
(17, 1, 'drashtiborad2006@gmail.com', '217762', NULL, 0, 0, '2026-11-22 04:36:59', '2026-11-22 04:31:59'),
(18, 1, 'drashtiborad2006@gmail.com', '128497', NULL, 0, 0, '2026-11-22 04:46:54', '2026-11-22 04:41:54');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_used` tinyint(1) DEFAULT '0',
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int NOT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtitle` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` decimal(10,2) NOT NULL,
  `mrp` decimal(10,2) DEFAULT NULL,
  `size` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT '50ml',
  `stock` int DEFAULT '0',
  `category_id` int DEFAULT NULL,
  `collection_id` int DEFAULT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tag` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT '0.0',
  `review_count` int DEFAULT '0',
  `overview` text COLLATE utf8mb4_unicode_ci,
  `ingredients` text COLLATE utf8mb4_unicode_ci,
  `how_to_use` text COLLATE utf8mb4_unicode_ci,
  `highlights` text COLLATE utf8mb4_unicode_ci,
  `is_vegan` tinyint(1) DEFAULT '1',
  `is_cruelty_free` tinyint(1) DEFAULT '1',
  `is_paraben_free` tinyint(1) DEFAULT '1',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `title`, `subtitle`, `description`, `price`, `mrp`, `size`, `stock`, `category_id`, `collection_id`, `image_url`, `tag`, `rating`, `review_count`, `overview`, `ingredients`, `how_to_use`, `highlights`, `is_vegan`, `is_cruelty_free`, `is_paraben_free`, `is_active`, `created_at`) VALUES
(2, 'Aloe Vera Gel', 'ALOE VERA SKINCARE', 'Aloe vera gel for daily skincare.', 249.00, 349.00, '100ml', 50, 1, 4, 'assets/images/Aloevera.png', 'HERBAL', 4.5, 120, 'Aloe vera gel for skin hydration.', 'Aloe Vera Extract', 'Apply gently on clean skin.', 'Hydrating, soothing, refreshing', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(3, 'Anti Acne Facewash', 'ANTI ACNE CLEANSER', 'Facewash for acne prone skin.', 299.00, 399.00, '100ml', 50, 1, 1, 'assets/images/Anti_Acne.png', 'BESTSELLER', 4.5, 100, 'Daily cleansing facewash.', 'Neem, Aloe Vera', 'Apply on wet face and rinse.', 'Cleansing, refreshing', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(4, 'Anti Dandruff Shampoo', 'HAIR CARE', 'Anti dandruff shampoo.', 349.00, 449.00, '200ml', 50, 2, 1, 'assets/images/Anti_Dandruff.png', 'POPULAR', 4.4, 90, 'Hair and scalp cleansing shampoo.', 'Hair care ingredients', 'Apply on wet hair, massage and rinse.', 'Scalp cleansing, hair care', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(5, 'Body Lotion', 'BODY CARE', 'Moisturizing lotion for everyday use.', 299.00, 399.00, '200ml', 50, 3, 3, 'assets/images/lotion.png', 'NEW', 4.5, 80, 'Daily moisturizing lotion.', 'Moisturizing ingredients', 'Apply to body and massage.', 'Moisturizing, softness', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(6, 'Creamy Glow Facewash', 'GLOWING SKIN', 'Creamy facewash for daily cleansing.', 249.00, 349.00, '100ml', 50, 1, 3, 'assets/images/Glow_Facewash.png', 'POPULAR', 4.5, 100, 'Creamy facial cleanser.', 'Botanical extracts', 'Apply on wet face and rinse.', 'Cleansing, refreshing', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(7, 'Keratin Hair Mask', 'HAIR REPAIR', 'Hair mask for smooth and nourished hair.', 499.00, 699.00, '200ml', 50, 2, 1, 'assets/images/Hair_Mask.png', 'BESTSELLER', 4.6, 100, 'Conditioning hair mask.', 'Keratin, conditioning ingredients', 'Apply to hair and rinse after a few minutes.', 'Hair conditioning, softness', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(8, 'Argan Hair Serum', 'HAIR CARE', 'Hair serum for smooth and shiny hair.', 399.00, 549.00, '50ml', 50, 2, 1, 'assets/images/hair_serum.png', 'POPULAR', 4.5, 100, 'Hair serum for smooth hair.', 'Argan oil', 'Apply a small quantity to hair lengths.', 'Smoothness, shine', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(9, 'Herbal Facewash', 'HERBAL SKINCARE', 'Herbal facewash for gentle cleansing.', 249.00, 349.00, '100ml', 50, 1, 4, 'assets/images/Herbal_Facewash.png', 'HERBAL', 4.4, 80, 'Herbal facial cleanser.', 'Herbal extracts', 'Apply on wet face and rinse.', 'Herbal cleansing, freshness', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(10, 'Honey Almond Cream', 'HONEY & ALMOND', 'Honey and almond skincare cream.', 349.00, 499.00, '100ml', 50, 1, 3, 'assets/images/Honey&Almond.png', 'POPULAR', 4.5, 100, 'Honey and almond skincare cream.', 'Honey, almond extracts', 'Apply to clean skin.', 'Moisturizing, nourishing', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(11, 'Hyaluronic Serum', 'HYDRATION', 'Hydrating serum for daily skincare.', 599.00, 799.00, '30ml', 50, 1, 1, 'assets/images/Hydra_Serum.png', 'BESTSELLER', 4.7, 150, 'Hydration focused facial serum.', 'Hyaluronic acid', 'Apply a few drops to clean skin.', 'Hydration, lightweight care', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(12, 'Keratin Shampoo', 'HAIR CARE', 'Keratin shampoo for hair cleansing.', 349.00, 499.00, '200ml', 50, 2, 3, 'assets/images/Keratin_Shampoo.png', 'POPULAR', 4.5, 100, 'Keratin hair cleansing shampoo.', 'Keratin', 'Apply on wet hair and rinse.', 'Hair cleansing, smoothness', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(13, 'Body Lotion', 'DAILY BODY CARE', 'Daily moisturizing body lotion.', 299.00, 399.00, '200ml', 50, 3, 3, 'assets/images/lotion.png', 'NEW', 4.4, 80, 'Body moisturizing lotion.', 'Moisturizing ingredients', 'Apply to skin and massage.', 'Daily moisture, softness', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(14, 'Neem Soap', 'HERBAL BATH CARE', 'Neem based herbal bathing soap.', 149.00, 199.00, '100g', 50, 4, 4, 'assets/images/Neem_Soap.png', 'HERBAL', 4.4, 80, 'Neem inspired cleansing soap.', 'Neem extract, soap base', 'Use with water during bathing.', 'Daily cleansing, herbal care', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(15, 'Niacinamide Serum', 'SKINCARE SERUM', 'Niacinamide serum for daily skincare.', 499.00, 699.00, '30ml', 50, 1, 1, 'assets/images/Niacinamide.png', 'POPULAR', 4.6, 120, 'Niacinamide facial serum.', 'Niacinamide', 'Apply a few drops to clean skin.', 'Daily skincare, lightweight formula', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(16, 'Night Cream', 'NIGHT SKINCARE', 'Night cream for nighttime skincare routine.', 399.00, 549.00, '50g', 50, 1, 3, 'assets/images/Night_Cream.png', 'NEW', 4.5, 90, 'Nighttime moisturizing cream.', 'Moisturizing ingredients', 'Apply before bedtime.', 'Night care, moisture', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(17, 'Onion Hair Oil', 'HAIR OIL', 'Onion hair oil for hair care.', 349.00, 499.00, '100ml', 50, 2, 4, 'assets/images/Onion_Oil.png', 'POPULAR', 4.5, 100, 'Hair oil for hair care routine.', 'Onion extract, hair oil base', 'Massage gently into scalp and hair.', 'Hair nourishment, scalp massage', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(18, 'Skin Rejuvenating Cream', 'SKINCARE', 'Skin rejuvenating cream for daily skincare.', 449.00, 599.00, '50g', 50, 1, 2, 'assets/images/Skin_Rejuvenating.png', 'NEW', 4.5, 90, 'Daily skincare cream.', 'Botanical extracts', 'Apply gently to clean skin.', 'Skin care, moisturizing', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(19, 'Spa Concept Shampoo', 'SPA HAIR CARE', 'Spa concept shampoo for hair cleansing.', 399.00, 549.00, '200ml', 50, 2, 2, 'assets/images/Spa_Concept.png', 'POPULAR', 4.5, 100, 'Refreshing hair cleansing shampoo.', 'Hair cleansing ingredients', 'Apply on wet hair and rinse.', 'Hair cleansing, refreshing care', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(20, 'Sun Cream', 'SUN PROTECTION', 'Sun cream for everyday sun care.', 499.00, 699.00, '50g', 50, 1, 1, 'assets/images/Sun_Cream.png', 'BESTSELLER', 4.6, 120, 'Sun protection skincare.', 'Sun protection ingredients', 'Apply evenly before sun exposure.', 'Daily sun care, skin protection', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(21, 'Ubtan Facewash', 'TRADITIONAL SKINCARE', 'Ubtan facewash for everyday cleansing.', 249.00, 349.00, '100ml', 36, 1, 4, 'assets/images/Ubtan_Facewash.png', 'POPULAR', 4.5, 100, 'Ubtan inspired facial cleanser.', 'Ubtan, botanical extracts', 'Apply on wet face and rinse.', 'Cleansing, traditional skincare', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(22, 'Vitamin C Serum', 'BRIGHTENING SERUM', 'Vitamin C serum for daily skincare.', 599.00, 799.00, '30ml', 50, 1, 1, 'assets/images/Vitamin_C.png', 'BESTSELLER', 4.6, 120, 'Vitamin C facial serum.', 'Vitamin C', 'Apply a few drops to clean skin.', 'Daily skincare, serum care', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(23, 'Whitening Cream', 'SKIN CARE', 'Skin care cream for daily use.', 399.00, 549.00, '50g', 50, 1, 3, 'assets/images/Whitening_Cream.png', 'POPULAR', 4.4, 80, 'Daily skincare cream.', 'Skincare ingredients', 'Apply gently to clean skin.', 'Moisturizing, daily skincare', 1, 1, 1, 1, '2026-11-22 08:06:59'),
(24, 'Active Face Wash', 'Skincare', 'skin glowing', 390.00, 390.00, '50ml', 100, NULL, NULL, 'uploads/products/product_6b0ad1ad1225e0.49721570.jpg', 'ORGANIC, HANDMADE', 0.0, 0, NULL, NULL, NULL, NULL, 1, 1, 1, 0, '2026-11-28 13:05:49');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` int NOT NULL,
  `product_id` int NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `display_order` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` int NOT NULL,
  `product_id` int NOT NULL,
  `user_id` int NOT NULL,
  `order_id` int DEFAULT NULL,
  `rating` tinyint NOT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `is_verified_purchase` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `review_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `is_flagged` tinyint(1) NOT NULL DEFAULT '0',
  `admin_reply` text COLLATE utf8mb4_unicode_ci,
  `admin_reply_at` datetime DEFAULT NULL
) ;

-- --------------------------------------------------------

--
-- Table structure for table `rewards`
--

CREATE TABLE `rewards` (
  `reward_id` int NOT NULL,
  `user_id` int NOT NULL,
  `points` int DEFAULT '0',
  `reason` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dob` date DEFAULT NULL,
  `profile_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_verified` tinyint(1) DEFAULT '0',
  `membership_since` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `date_of_birth` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `mobile`, `password`, `dob`, `profile_image`, `is_verified`, `membership_since`, `created_at`, `updated_at`, `date_of_birth`) VALUES
(1, 'Drashti Borad', 'drashtiborad2006@gmail.com', '9526853983', '123456', '2006-11-03', 'uploads/profile/user_1_1795679928.jpg', 1, '2026', '2026-11-21 06:08:10', '2026-11-26 08:16:51', NULL),
(2, 'Drashti Borad', 'dborad987@rku.ac.in', '', 'Drashti@1234', '2006-11-03', NULL, 0, NULL, '2026-11-22 10:52:20', '2026-11-26 07:39:46', NULL),
(3, 'Aarav Patel', 'aarav@gmail.com', '9876543210', '123456', '2000-05-12', '', 1, '2025', '2026-11-28 17:29:25', '2026-11-28 17:29:25', NULL),
(4, 'Diya Shah', 'diya@gmail.com', '9876543211', '123456', '2001-08-20', '', 1, '2025', '2026-11-28 17:29:25', '2026-11-28 17:29:25', NULL),
(5, 'Krisha Mehta', 'krisha@gmail.com', '9876543212', '123456', '2002-03-15', '', 1, '2025', '2026-11-28 17:29:25', '2026-11-28 17:29:25', NULL),
(6, 'Riya Joshi', 'riya@gmail.com', '9876543213', '123456', '2000-11-25', '', 1, '2025', '2026-11-28 17:29:25', '2026-11-28 17:29:25', NULL),
(7, 'Neha Trivedi', 'neha@gmail.com', '9876543214', '123456', '2001-06-18', '', 1, '2025', '2026-11-28 17:29:25', '2026-11-28 17:29:25', NULL),
(8, 'Mahi Desai', 'mahi@gmail.com', '9876543215', '123456', '2003-02-09', '', 1, '2025', '2026-11-28 17:29:25', '2026-11-28 17:29:25', NULL),
(9, 'Kavya Parmar', 'kavya@gmail.com', '9876543216', '123456', '1999-09-14', '', 1, '2025', '2026-11-28 17:29:25', '2026-11-28 17:29:25', NULL),
(10, 'Sana Khan', 'sana@gmail.com', '9876543217', '123456', '2002-12-05', '', 1, '2025', '2026-11-28 17:29:25', '2026-11-28 17:29:25', NULL),
(11, 'Isha Dave', 'isha@gmail.com', '9876543218', '123456', '2001-04-22', '', 1, '2025', '2026-11-28 17:29:25', '2026-11-28 17:29:25', NULL),
(12, 'Pooja Solanki', 'pooja@gmail.com', '9876543219', '123456', '2000-07-30', '', 1, '2025', '2026-11-28 17:29:25', '2026-11-28 17:29:25', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  `added_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`id`, `user_id`, `product_id`, `added_at`) VALUES
(1, 1, 23, '2026-11-22 11:09:40'),
(2, 1, 22, '2026-11-22 12:12:01'),
(3, 1, 20, '2026-11-22 12:12:11');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_us`
--
ALTER TABLE `about_us`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`address_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`cart_id`),
  ADD UNIQUE KEY `unique_cart_item` (`user_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `collections`
--
ALTER TABLE `collections`
  ADD PRIMARY KEY (`collection_id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`coupon_id`),
  ADD UNIQUE KEY `coupon_code` (`coupon_code`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_read` (`user_id`,`is_read`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `address_id` (`address_id`),
  ADD KEY `idx_status` (`order_status`),
  ADD KEY `idx_user` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `password_reset_otp`
--
ALTER TABLE `password_reset_otp`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_token` (`token`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `idx_category` (`category_id`),
  ADD KEY `idx_collection` (`collection_id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `rewards`
--
ALTER TABLE `rewards`
  ADD PRIMARY KEY (`reward_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_wishlist_item` (`user_id`,`product_id`),
  ADD KEY `product_id` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_us`
--
ALTER TABLE `about_us`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `address_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `admin_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `cart_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `collections`
--
ALTER TABLE `collections`
  MODIFY `collection_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `coupon_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `password_reset_otp`
--
ALTER TABLE `password_reset_otp`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `review_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rewards`
--
ALTER TABLE `rewards`
  MODIFY `reward_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`address_id`) REFERENCES `addresses` (`address_id`) ON DELETE SET NULL;

--
-- Constraints for table `password_reset_otp`
--
ALTER TABLE `password_reset_otp`
  ADD CONSTRAINT `password_reset_otp_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD CONSTRAINT `password_reset_tokens_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`collection_id`) REFERENCES `collections` (`collection_id`) ON DELETE SET NULL;

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `product_images_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE SET NULL;

--
-- Constraints for table `rewards`
--
ALTER TABLE `rewards`
  ADD CONSTRAINT `rewards_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD CONSTRAINT `fk_wishlist_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlist_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlist_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON DELETE CASCADE;
--
-- Database: `daisydream`
--
CREATE DATABASE IF NOT EXISTS `daisydream` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `daisydream`;

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `admin_id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`admin_id`, `name`, `email`, `password`, `created_at`) VALUES
(1, 'Drashti Borad', 'admin@daisydream.com', 'admin123', '2026-09-19 15:47:29');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int NOT NULL,
  `user_id` int NOT NULL,
  `schedule_id` int NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `event_date` date NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `status` enum('Pending','Accepted','Rejected') DEFAULT 'Pending',
  `booking_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `user_id`, `schedule_id`, `customer_name`, `email`, `phone`, `address`, `event_date`, `payment_method`, `status`, `booking_date`) VALUES
(45, 15, 1, 'Riya Patel', 'riya15@gmail.com', '9876543210', 'Ahmedabad', '2026-10-15', 'UPI', 'Accepted', '2026-09-23 03:45:20'),
(46, 16, 2, 'Khushi Shah', 'khushi16@gmail.com', '9876501234', 'Vadodara', '2026-10-20', 'Cash', 'Pending', '2026-09-23 05:00:45'),
(47, 17, 3, 'Hetvi Joshi', 'hetvi17@gmail.com', '9123456780', 'Surat', '2026-11-05', 'Card', 'Accepted', '2026-09-23 05:50:15'),
(48, 18, 13, 'Priya Mehta', 'priya18@gmail.com', '9012345678', 'Rajkot', '2028-11-21', 'UPI', 'Accepted', '2026-09-23 06:35:30'),
(49, 19, 14, 'Neha Trivedi', 'neha19@gmail.com', '9345678120', 'Jamnagar', '2026-10-10', 'Cash', 'Pending', '2026-09-23 07:15:10'),
(50, 20, 15, 'Komal Desai', 'komal20@gmail.com', '9456781230', 'Bhavnagar', '2026-12-12', 'Card', 'Accepted', '2026-09-23 07:40:25'),
(51, 21, 16, 'Pooja Rathod', 'pooja21@gmail.com', '9567812340', 'Morbi', '2027-01-16', 'UPI', 'Pending', '2026-09-23 08:05:40'),
(52, 22, 17, 'Mansi Patel', 'mansi22@gmail.com', '9678123450', 'Gandhinagar', '2027-02-20', 'Cash', 'Accepted', '2026-09-23 08:30:55'),
(53, 23, 18, 'Ayesha Khan', 'ayesha23@gmail.com', '9781234560', 'Ahmedabad', '2027-03-13', 'UPI', 'Pending', '2026-09-23 08:55:30'),
(54, 24, 19, 'Jinal Shah', 'jinal24@gmail.com', '9890123456', 'Rajkot', '2027-04-10', 'Card', 'Accepted', '2026-09-23 09:30:10');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `description` text,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `description`, `image`, `created_at`) VALUES
(1, 'Wedding', 'Wedding and marriage events', 'wedding.jpg', '2026-09-19 15:47:29'),
(2, 'Birthday', 'Birthday celebration events', 'birthday.jpg', '2026-09-19 15:47:29'),
(3, 'Corporate', 'Corporate and business events', 'corporate.jpg', '2026-09-19 15:47:29'),
(4, 'Engagement', 'Engagement ceremonies', 'engagement.jpg', '2026-09-19 15:47:29'),
(5, 'Anniversary', 'Anniversary celebrations', 'anniversary.jpg', '2026-09-19 15:47:29'),
(6, 'Wedding', NULL, NULL, '2026-09-22 12:50:46'),
(7, 'Birthday', NULL, NULL, '2026-09-22 12:50:46'),
(8, 'Corporate', NULL, NULL, '2026-09-22 12:50:46'),
(9, 'Anniversary', NULL, NULL, '2026-09-22 12:50:46'),
(10, 'Beach Party', NULL, NULL, '2026-09-22 12:50:46'),
(11, 'Music Festival', NULL, NULL, '2026-09-22 12:50:46'),
(12, 'Engagement', NULL, NULL, '2026-09-22 12:50:46'),
(13, 'Baby Shower', NULL, NULL, '2026-09-22 12:50:46'),
(14, 'Graduation', NULL, NULL, '2026-09-22 12:50:46');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `message_id` int NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`message_id`, `full_name`, `email`, `address`, `message`, `created_at`) VALUES
(2, 'Drashti Borad', 'drashti@gmail.com', 'Rajkot', 'I want to book Birthday Party', '2026-09-22 15:16:55'),
(6, 'Riya Patel', 'riya15@gmail.com', 'Ahmedabad', 'I want to book Birthday Party event.', '2026-09-23 03:45:20'),
(7, 'Khushi Shah', 'khushi16@gmail.com', 'Vadodara', 'I would like to know more about your event packages.', '2026-09-23 05:00:45'),
(8, 'Hetvi Joshi', 'hetvi17@gmail.com', 'Surat', 'Can you provide details about Royal Wedding decoration?', '2026-09-23 05:50:15'),
(9, 'Priya Mehta', 'priya18@gmail.com', 'Rajkot', 'I want to know the price for Corporate Gala.', '2026-09-23 06:35:30'),
(10, 'Neha Trivedi', 'neha19@gmail.com', 'Jamnagar', 'Is Music Festival booking available for next month?', '2026-09-23 07:15:10'),
(11, 'Komal Desai', 'komal20@gmail.com', 'Bhavnagar', 'I need information about your Anniversary Dinner package.', '2026-09-23 07:40:25'),
(12, 'Pooja Rathod', 'pooja21@gmail.com', 'Morbi', 'Can I customize the decoration for a Baby Shower?', '2026-09-23 08:05:40'),
(13, 'Mansi Patel', 'mansi22@gmail.com', 'Gandhinagar', 'Please share the details and pricing for Graduation Party.', '2026-09-23 08:30:55'),
(14, 'Ayesha Khan', 'ayesha23@gmail.com', 'Ahmedabad', 'I am interested in booking an Engagement Ceremony.', '2026-09-23 08:55:30'),
(15, 'Jinal Shah', 'jinal24@gmail.com', 'Rajkot', 'I want to know the availability of Beach Party event.', '2026-09-23 09:30:10'),
(16, 'Drashti', 'drashti@gmail.com', 'Rajkot', 'I Want to book........', '2026-09-23 13:18:47');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int NOT NULL,
  `email` varchar(255) NOT NULL,
  `otp_hash` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `attempts` int NOT NULL DEFAULT '0',
  `verified_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `schedules`
--

CREATE TABLE `schedules` (
  `schedule_id` int NOT NULL,
  `category_id` int NOT NULL,
  `event_title` varchar(150) NOT NULL,
  `event_description` text,
  `event_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `image_data` mediumblob
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `schedules`
--

INSERT INTO `schedules` (`schedule_id`, `category_id`, `event_title`, `event_description`, `event_date`, `start_time`, `end_time`, `price`, `image`, `created_at`, `image_data`) VALUES
(1, 1, 'Royal Wedding', 'Complete wedding event management', '2026-10-15', '10:00:00', '22:00:00', 50000.00, '1790162557_6ab3b67dd4599.png', '2026-09-19 15:47:29', NULL),
(2, 2, 'Birthday Celebration', 'Professional birthday event arrangement', '2026-10-20', '18:00:00', '22:00:00', 15000.00, '1790162265_6ab3b559a2dda.png', '2026-09-19 15:47:29', NULL),
(3, 3, 'Corporate Meetup', 'Corporate meeting and event management', '2026-11-05', '09:00:00', '17:00:00', 30000.00, '1790162810_6ab3b77a0be8a.jpg', '2026-09-19 15:47:29', NULL),
(13, 1, 'Royal Wedding', 'A luxurious wedding experience with elegant decoration, beautiful stage setup, guest management and complete event coordination.', '2026-11-21', '18:00:00', '23:00:00', 150000.00, '1790162519_6ab3b6570155c.webp', '2026-09-22 12:51:49', NULL),
(14, 2, 'Birthday Celebration', 'A memorable birthday celebration with customized decoration, entertainment, cake setup and professional event management.', '2026-10-10', '17:00:00', '21:00:00', 25000.00, '1790162170_6ab3b4face94f.jpg', '2026-09-22 12:51:49', NULL),
(15, 3, 'Corporate Gala', 'A sophisticated corporate gala with professional venue styling, stage management, guest coordination and entertainment.', '2026-12-12', '19:00:00', '23:00:00', 85000.00, '1790162869_6ab3b7b5c0fc7.webp', '2026-09-22 12:51:49', NULL),
(16, 4, 'Anniversary Dinner', 'A romantic anniversary dinner with elegant decoration, personalized setup and complete event coordination.', '2027-01-16', '19:30:00', '23:00:00', 40000.00, '1790162981_6ab3b825c619f.jpg', '2026-09-22 12:51:49', NULL),
(17, 5, 'Beach Party', 'A vibrant beach party with themed decoration, music, entertainment and professional event management.', '2027-02-20', '16:00:00', '22:00:00', 60000.00, '1790163510_6ab3ba3689a2d.jpg', '2026-09-22 12:51:49', NULL),
(18, 6, 'Music Festival', 'A large-scale music festival with stage production, artist coordination, audience management and entertainment.', '2027-03-13', '15:00:00', '23:00:00', 120000.00, '1790163757_6ab3bb2d9f291.jpg', '2026-09-22 12:51:49', NULL),
(19, 7, 'Engagement Ceremony', 'A beautiful engagement ceremony with elegant stage decoration, guest management and complete event planning.', '2027-04-10', '18:00:00', '22:00:00', 55000.00, '1790163995_6ab3bc1ba7390.jpg', '2026-09-22 12:51:49', NULL),
(20, 8, 'Baby Shower', 'A delightful baby shower with customized decoration, games, catering coordination and memorable celebration setup.', '2027-05-08', '16:00:00', '20:00:00', 30000.00, '1790164218_6ab3bcfa0d355.webp', '2026-09-22 12:51:49', NULL),
(21, 9, 'Graduation Party', 'A special graduation celebration with themed decoration, entertainment, photography and event coordination.', '2027-06-05', '17:00:00', '21:00:00', 28000.00, '1790164273_6ab3bd31249a0.jpg', '2026-09-22 12:51:49', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `setting_id` int NOT NULL,
  `website_name` varchar(150) DEFAULT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `office_address` varchar(255) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`setting_id`, `website_name`, `contact_number`, `email`, `office_address`, `logo`) VALUES
(1, 'DaisyDream Event Management', '9876543210', 'info@daisydream.com', 'Rajkot, Gujarat, India', 'uploads/settings/logo_1790091338_6396.png');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`, `phone`, `address`, `created_at`) VALUES
(10, 'Shriya Vekariya', 'vekariyashreeya@gmail.com', '$2y$10$NFNks.DTZLEksDzw3uAGdOXRcxZ7NNDEXdcAtNRkvo9clPA7omlHG', '9904242493', 'Not Provided', '2026-09-21 16:28:16'),
(11, 'Shriya Vekariya', 'vekariyashreeeya@gmail.com', '$2y$10$ValV9zScug5xhV8yrZimDuuwKZYnB7KXcJ9uV8AQw4wWiQ7htRja.', '4457658765', 'Not Provided', '2026-09-22 03:14:03'),
(12, 'Shriya Vekariya', 'vekariyashriya@gmail.com', '$2y$10$B9XVJcTh8lziBh/Omvu2JeeqpHhYJb5Oj/dG43sffw8Kzye78fVvi', '7862996308', 'Not Provided', '2026-09-22 05:22:22'),
(15, 'Riya Patel', 'riya15@gmail.com', '123456', '9876543210', 'Ahmedabad', '2026-09-23 03:45:20'),
(16, 'Khushi Shah', 'khushi16@gmail.com', '123456', '9876501234', 'Vadodara', '2026-09-23 05:00:45'),
(17, 'Hetvi Joshi', 'hetvi17@gmail.com', '123456', '9123456780', 'Surat', '2026-09-23 05:50:15'),
(18, 'Priya Mehta', 'priya18@gmail.com', '123456', '9012345678', 'Rajkot', '2026-09-23 06:35:30'),
(19, 'Neha Trivedi', 'neha19@gmail.com', '123456', '9345678120', 'Jamnagar', '2026-09-23 07:15:10'),
(20, 'Komal Desai', 'komal20@gmail.com', '123456', '9456781230', 'Bhavnagar', '2026-09-23 07:40:25'),
(21, 'Pooja Rathod', 'pooja21@gmail.com', '123456', '9567812340', 'Morbi', '2026-09-23 08:05:40'),
(22, 'Mansi Patel', 'mansi22@gmail.com', '123456', '9678123450', 'Gandhinagar', '2026-09-23 08:30:55'),
(23, 'Ayesha Khan', 'ayesha23@gmail.com', '123456', '9781234560', 'Ahmedabad', '2026-09-23 08:55:30'),
(24, 'Jinal Shah', 'jinal24@gmail.com', '123456', '9890123456', 'Rajkot', '2026-09-23 09:30:10'),
(25, 'Drashti Borad', 'drashti@gmail.com', '123456', '1234569874', 'Not Provided', '2026-10-12 07:09:22'),
(26, 'Borad Drashti', 'drashtiborad2006@gmail.com', '$2y$10$5bVRgr4BZbKpoYwMDn7KCO.Q7bZ6.U/8DEjByYBkZuyllCqh0QkkS', '7896321456', 'Not Provided', '2026-11-23 15:15:55');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `schedule_id` (`schedule_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`message_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`schedule_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`setting_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `admin_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `message_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `schedules`
--
ALTER TABLE `schedules`
  MODIFY `schedule_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `setting_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`schedule_id`) REFERENCES `schedules` (`schedule_id`) ON DELETE CASCADE;

--
-- Constraints for table `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `schedules_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE CASCADE;
--
-- Database: `moment makers`
--
CREATE DATABASE IF NOT EXISTS `moment makers` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `moment makers`;

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `phone` varchar(15) COLLATE utf8mb4_general_ci NOT NULL,
  `address` text COLLATE utf8mb4_general_ci NOT NULL,
  `event_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `event_date` date NOT NULL,
  `payment_method` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `status` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `name`, `email`, `phone`, `address`, `event_name`, `event_date`, `payment_method`, `status`, `created_at`) VALUES
(1, 'shivu', 'dhrumil@gmail.com', '9878979879', 'jbkl,jhk', 'Birthday', '2025-10-25', 'Cash', '', '2025-10-08 08:57:13'),
(2, 'shivu', 'dhrumil@gmail.com', '9878979879', 'jbkl,jhk', 'Birthday', '2025-10-18', 'Cash', '', '2025-10-08 08:58:38'),
(3, 'shivu', 'dhrumil@gmail.com', '9878979879', 'jbkl,jhk', 'Birthday', '2025-10-31', 'Cash', '', '2025-10-08 09:00:18'),
(4, 'shivu', 'dhrumil@gmail.com', '9878979879', 'jbkl,jhk', 'Birthday', '2025-10-11', 'Cash', '', '2025-10-08 09:02:49'),
(5, 'dhrumil', 'dhrumil@gmail.com', '9878979879', 'jbkl,jhk', 'Birthday', '2025-10-25', 'Cash', '', '2025-10-08 09:05:42'),
(6, 'dhrumil', 'dhrumil@gmail.com', '9878979879', 'jbkl,jhk', 'Birthday', '2025-10-25', 'Cash', '', '2025-10-08 09:06:14'),
(7, 'rohit', 'shivu@gmail.com', '9878979879', 'jbkl,jhk', 'Birthday', '2025-10-16', 'Cash', '', '2025-10-08 09:08:13'),
(8, 'shivu', 'shivu@gmail.com', '7861808724', 'sss', 'Wedding', '2025-10-16', 'Cash', '', '2025-10-08 16:51:16'),
(9, 'shivu', 'shivu07@gmail.com', '78654345', 'asadf', 'Wedding', '2025-10-24', 'Cash', '', '2025-10-15 18:25:30'),
(10, 'shivu', 'shivu07@gmail.com', '78654345', 'asadf', 'Birthday', '2025-10-25', 'Cash', '', '2025-10-15 18:34:16'),
(11, 'shivu', 'shivu03@gmail.com', '78654345', 'ddfg', 'Birthday', '2025-10-18', 'Cash', '', '2025-10-15 18:36:21'),
(12, 'shivali', 'shivali32@gmail.com', '78654345', 'aabsgd', 'Birthday', '2025-10-24', 'Cash', '', '2025-10-15 18:44:04'),
(13, 'shivali', 'shivali32@gmail.com', '78654345', 'zxn v', 'Wedding', '2025-10-13', 'Cash', '', '2025-10-15 18:45:07'),
(14, 'shivu', 'shivu01@gmail.com', '78654345', 'zxn v', 'Birthday', '2025-05-16', 'Cash', '', '2025-11-05 23:06:20'),
(15, 'shivali', 'abc12@gmail.com', '78654345', 'asadf', 'Birthday', '2025-02-22', 'Cash', '', '2025-11-06 08:46:25');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int NOT NULL,
  `catname` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `catdescription` text COLLATE utf8mb4_general_ci NOT NULL,
  `image` varchar(150) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `catname`, `catdescription`, `image`) VALUES
(2, 'birthday', 'Birthday', '1759232946_birthday0.jpg'),
(3, 'wedding', 'Wedding', '1759233357_wedding0.jpg'),
(4, 'Reception', 'Reception', '1759233637_reception0.jpg'),
(5, 'engagement', 'Engagement', '1759233382_engagement0.jpg'),
(6, 'babyshower', 'Babyshower', '1759233807_babyshower0.jpg'),
(8, 'job-fair', 'Job-fair', '1759233925_jobfair0.jpg'),
(9, 'seminar', 'Seminar', '1759234034_seminar0.jpg'),
(10, 'Graduation parties', 'Graduation parties', '1759234137_graduation0.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `client`
--

CREATE TABLE `client` (
  `id` int NOT NULL,
  `username` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client`
--

INSERT INTO `client` (`id`, `username`, `email`, `password`, `created_at`) VALUES
(1, 'shivu', 'shivu03@gmail.com', '$2y$10$Xa1boM0sL3K4iwVeVHoLY.8m.Q423PIhGsJ2iT9bIx1C5N2qarQ9i', '2025-10-15 12:43:08'),
(2, 'shivali', 'shivali32@gmail.com', '$2y$10$6u0LPMr7QdwgkPcTzbeDDuj5PZRBOoVPghfbK.vqnQ3UWBL5HrfO6', '2025-10-15 13:13:18'),
(3, 'admin', 'shivali@gmail.com', '$2y$10$yx7QBEBGUX3x4S4W56d5EuABcqgXCDO1zExTo3RkJ4LZrM4gDbxBO', '2025-11-05 16:32:53'),
(4, 'shiva', 'shivu02@gmail.com', '$2y$10$ImF9oy1EWR96QUxReAHqhOlOyBu36lBOc0cU8zav6nnR96/k5ivcy', '2025-11-05 17:16:16'),
(5, 'shiv', 'shivu01@gmail.com', '$2y$10$.9jicsj4TVV9SqncoQ4ppOy2eKM7F1bKloRSEsHNIN0bqERoDqzou', '2025-11-05 17:35:22'),
(6, 'shiyu', 'shivu07@gmail.com', '$2y$10$Vi0git8goPVEwxAFd.AXve/BZmcdZjAeuWdxliGlqCk9WrxzfjYIS', '2025-11-05 18:37:57'),
(7, 'abc', 'abc12@gmail.com', '$2y$10$kyPX/MQr65v4mZrlzP7yj..ayca2zfsw5/wEqNqv54TasKLoSQ3Kq', '2025-11-06 03:12:49'),
(8, 'bcd', 'bcd12@gmail.com', '$2y$10$RY4AGteZsHGniTFoyE3./eyz0rLLc1ZRGdxDPDuQGlWe/yyrVcSD6', '2025-11-06 03:55:08'),
(9, '123', '123@gmail.com', '$2y$10$eXuAgCpGgwyczmoZ3OXnqOKl1BO3T96FrwRExb/oBH55YAQh4BpDu', '2025-11-06 04:11:11'),
(10, 'Drashti', 'dboard@gmail.com', '7016079708', '2026-08-14 05:26:00');

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `id` int NOT NULL,
  `full_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `address` text COLLATE utf8mb4_general_ci NOT NULL,
  `message` text COLLATE utf8mb4_general_ci NOT NULL,
  `submitted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`id`, `full_name`, `email`, `address`, `message`, `submitted_at`) VALUES
(1, 'shivu', 'shivu@gamil.com', 'sdsfd', 'tryfds', '2025-10-14 18:25:38'),
(2, 'shivali', 'shivali@gamil.com', 'good', 'good', '2025-11-06 08:44:05');

-- --------------------------------------------------------

--
-- Table structure for table `event_schedule`
--

CREATE TABLE `event_schedule` (
  `id` int NOT NULL,
  `day_number` int NOT NULL,
  `weekday` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `title` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `description` text COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `event_schedule`
--

INSERT INTO `event_schedule` (`id`, `day_number`, `weekday`, `title`, `start_time`, `end_time`, `image`, `price`, `created_at`, `description`) VALUES
(1, 1, 'Sunday', 'birthday', '10:00:00', '13:00:00', '1762367475_birthday6.jpg', 1000.00, '2025-10-05 17:35:08', 'birthday'),
(3, 2, 'Wednesday', 'baby shower', '13:00:00', '16:00:00', '1762369462_babyshower6.jpg', 60000.00, '2025-10-05 17:35:08', 'babyshower'),
(4, 1, 'Tuesday', 'wedding', '14:00:00', '18:00:00', '1762368113_wedding6.jpg', 100000.00, '2025-10-05 17:35:08', 'wedding'),
(5, 3, 'Sunday', 'birthday', '11:00:00', '14:00:00', '1762369827_birthday7.jpg', 10000.00, '2025-10-05 17:35:08', 'birthday'),
(6, 1, 'Thursday', 'Reception', '19:00:00', '23:00:00', '1762368418_reception6.jpg', 50000.00, '2025-10-05 17:35:08', 'reception'),
(7, 1, 'Saturday', 'seminar', '07:00:00', '11:00:00', '1762368696_seminar6.jpg', 7000.00, '2025-10-05 17:35:08', 'seminar'),
(8, 2, 'Monday', 'engagement', '09:00:00', '13:00:00', '1762369302_engagement6.jpg', 80000.00, '2025-10-05 17:35:08', 'engagement'),
(9, 2, 'Friday', 'job fair', '10:00:00', '17:00:00', '1762369092_jobfair6.jpg', 10000.00, '2025-10-05 17:35:08', 'jobfair'),
(10, 3, 'Tuesday', 'job fair', '15:00:00', '18:00:00', '1762369125_jobfair7.jpg', 10000.00, '2025-10-05 17:35:08', 'jobfair'),
(11, 3, 'Thursday', 'graduation party', '11:00:00', '20:00:00', '1762369789_graduation6.jpg', 60000.00, '2025-10-05 17:35:08', 'graduation party'),
(12, 3, 'Saturday', 'seminar', '07:00:00', '11:00:00', '1762368829_seminar7.jpg', 7000.00, '2025-10-05 17:35:08', 'seminar');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `catid` int NOT NULL,
  `productname` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `productdescription` text COLLATE utf8mb4_general_ci NOT NULL,
  `image` text COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `catid`, `productname`, `productdescription`, `image`) VALUES
(1, 2, 'Birthday Cake Cutting', 'Celebrate your special day with a joyful cake-cutting moment surrounded by friends and family. It’s the sweetest part of the birthday filled with smiles, laughter, and love. 🎂', '1758709094_birthday.jpg'),
(3, 4, 'Elegant Stage Lighting', 'Elegant stage lighting adds beauty and charm, perfectly highlighting performances and creating a magical atmosphere for your event. ✨', '1758628606_reception.jpg'),
(5, 5, 'Ring Exchange Ceremony', 'Ring exchange is a heartfelt moment where the couple shares rings, symbolizing love, commitment, and the start of their journey together. 💍', '1758712786_engagement.jpg'),
(6, 6, 'Charming Baby Shower Decor', 'Charming baby shower décor adds sweetness and joy, with beautiful decorations creating a warm, cheerful, and memorable celebration for everyone. 🎀', '1758715433_babyshower.jpg'),
(10, 2, 'Party Decorations', 'Party decorations make your celebration colorful and joyful. Beautiful lights, balloons, and flowers create a happy atmosphere, making every moment special and full of memories. 🎉', '1758709194_birthday1.jpg'),
(11, 2, 'Fun Games & Activities', 'Fun games and activities make the party exciting and enjoyable. Everyone can join, play, and laugh together, creating happy memories and spreading smiles all around. 🎯', '1758709398_birthday2.jpg'),
(12, 2, 'Live Entertainment', 'Live entertainment adds fun and excitement to your event. Music, dance, and performances make everyone enjoy, creating a lively and joyful atmosphere for all to remember. 🎵', '1758709441_birthday3.jpg'),
(13, 2, 'Exciting Gift Opening Moments', 'Gift-opening moments bring joy and surprise. Friends and family share happiness while unwrapping presents, creating cheerful and memorable experiences for everyone. 🎁', '1758709506_birthday4.jpg'),
(14, 2, 'Friends & Family Group Photo', 'Capture special moments with friends and family in group photos. These memories last forever, keeping smiles, laughter, and togetherness alive from your celebration. 📸', '1758709626_birthday5.jpg'),
(16, 3, 'Beautiful Stage Decoration', 'Beautiful stage decorations make your event elegant and memorable. Flowers, lights, and props create a stunning backdrop, adding charm and a festive feel to every celebration. 🌟', '1758710579_wedding.jpg'),
(17, 3, 'Traditional Mandap Setup', 'Traditional mandap setup adds charm and culture to your ceremony. Decorated with flowers and lights, it creates a sacred and festive atmosphere. 🪔', '1758710699_wedding1.jpg'),
(18, 3, 'Couple Photoshoot Moment', 'Capture beautiful couple moments with a photoshoot. These pictures create lasting memories, filled with love, smiles, and happiness from your special day. 📷', '1758710729_wedding2.jpg'),
(19, 3, 'Delicious Wedding Buffet', 'Enjoy a delicious wedding buffet with a variety of tasty dishes. It brings everyone together to savor food, celebrate, and create happy memories. 🍽️', '1758710762_wedding3.jpg'),
(20, 3, 'Bridal Entry', 'The bridal entry is a joyful and magical moment, welcomed with smiles, cheers, and blessings as the bride walks in beautifully. 🌸', '1758710805_wedding4.jpg'),
(21, 3, 'Royal Lighting Setup', 'Royal lighting setup creates a grand and elegant ambiance. Beautiful lights enhance the décor, adding charm and a magical feel to your special event. ✨', '1758710835_wedding5.jpg'),
(22, 4, 'Grand Couple Entry', ' Grand couple entry creates a memorable and joyful moment, welcoming the couple with cheers, smiles, and excitement from all guests. 💖\r\n', '1758710983_reception1.jpg'),
(23, 4, 'First Dance Moment', 'The first dance is a magical moment filled with love, smiles, and joy, creating unforgettable memories for the couple and everyone watching. 💃🕺', '1758711080_reception2.jpg'),
(24, 4, 'Lavish Reception Dinner', ' Lavish reception dinner offers a delightful dining experience with exquisite food, creating a warm and memorable celebration for all guests. 🍽️\r\n', '1758711110_reception3.jpg'),
(25, 4, 'Classy Floral Decor', 'Classy floral décor adds elegance and charm, enhancing the beauty and ambiance of your event with fresh flowers and tasteful arrangements. 🌸', '1758711150_reception4.jpg'),
(26, 4, 'Charming Night Ambience', 'Charming night ambience creates a magical and cozy atmosphere, with lights and décor setting the perfect mood for celebration and enjoyment. ✨', '1758711182_reception5.jpg'),
(27, 5, 'Happy Couple Portrait', 'A happy couple portrait captures joyful moments, love, and smiles, creating beautiful and lasting memories of their special day with warmth and togetherness. 📸', '1758712848_engagement1.jpg'),
(28, 5, 'Elegant Stage Decor', 'Elegant stage décor adds charm and sophistication, enhancing the event’s beauty with flowers, lights, and stylish arrangements for a memorable celebration. 🌟', '1758712882_engagement2.jpg'),
(29, 5, 'Family & Friends Moments', 'Family and friends moments capture love, laughter, and togetherness, creating cherished memories that celebrate the joy of being with loved ones. 📸', '1758712925_engagement3.jpg'),
(30, 5, 'Tasty Treats & Setup', 'Tasty treats and setup offer delicious food beautifully arranged, creating a delightful experience that everyone can enjoy and remember. 🍰', '1758713205_engagement4.jpg'),
(31, 5, 'Evening Lighting Ambience', 'Evening lighting ambience creates a warm and magical atmosphere, enhancing the beauty of your event and making every moment special. ✨', '1758713088_engagement5.jpg'),
(32, 6, 'Celebrating the Mom-to-be', ' Celebrating the mom-to-be is a joyful and heartwarming moment, filled with love, blessings, smiles, and cheerful memories shared with family and friends. 🤰', '1758715486_babyshower1.jpg'),
(33, 6, 'Cute Themed Cake Table', 'A cute themed cake table adds charm and fun to your celebration, beautifully displaying the cake and treats while enhancing the party’s overall décor. 🎂', '1758715523_babyshower2.jpg'),
(34, 6, 'Guests Enjoying the Event', 'Guests enjoying the event capture happy moments of laughter, fun, and celebration, creating lively and memorable experiences for everyone present. 🎉', '1758715558_babyshower3.jpg'),
(35, 6, 'Fun Baby Shower Games', ' Fun baby shower games bring laughter and excitement, engaging all guests and creating joyful, memorable moments during the celebration. 🎈', '1758715592_babyshower4.jpg'),
(36, 6, 'Gifts and Smiles All Around', ' Gifts and smiles all around create a joyful and heartwarming atmosphere, making the celebration memorable and full of happiness for everyone. 🎁', '1758715628_babyshower5.jpg'),
(37, 8, 'Multiple Company Booths', 'Multiple company booths showcase unique products and services. Explore, connect, and enjoy exciting offers, fun activities, and creative displays all in one vibrant space! 🏢', '1759133918_jobfair.jpg'),
(38, 8, 'Candidates Submitting Resumes', 'Candidates submitting resumes share their skills and experience with employers, hoping to find the right job opportunity and start a successful career journey. 📄', '1759133998_jobfair1.jpg'),
(39, 8, 'On-Spot Interview Setup', 'On-spot interview setup allows candidates to meet recruiters directly, showcasing their skills and confidence for instant hiring opportunities. 💼', '1759134052_jobfair2.jpg'),
(40, 8, 'Huge Turnout at Job Fair', 'A huge turnout at the job fair shows great excitement and opportunity, with many candidates and companies connecting for bright career possibilities. 👥', '1759134091_jobfair3.jpg'),
(41, 8, 'Guidance Counters for Freshers', 'Guidance counters for freshers provide advice, support, and career tips, helping new candidates navigate opportunities and make informed decisions. 🎯', '1759134120_jobfair4.jpg'),
(42, 8, 'Professional Networking Moments', 'Professional networking moments let candidates and employers connect, share ideas, and build valuable relationships for future career growth. 🤝', '1759134155_jobfair5.jpg'),
(43, 9, 'Inspiring Keynote Speech', 'An inspiring keynote speech motivates and guides the audience, sharing insights, experiences, and ideas to spark learning and growth. 🎤', '1759135317_seminar.jpg'),
(44, 9, 'Engaged Attendees Listening', 'Attendees listen actively, ask questions, and interact, making the event lively, informative, and full of meaningful connections. 👂', '1759135388_seminar1.jpg'),
(45, 9, 'Informative Presentations', 'Informative presentations share valuable knowledge clearly, keeping the audience engaged and helping them learn new ideas effectively. 📊', '1759135416_seminar2.jpg'),
(46, 9, 'Interactive Q&A Session', 'Interactive Q&A sessions let participants ask questions and get answers, making the event engaging, informative, and lively. ❓', '1759135451_seminar3.jpg'),
(47, 9, 'Networking Opportunities', 'Networking opportunities help attendees connect, share ideas, and build valuable professional relationships for future growth. 🤝', '1759135484_seminar4.jpg'),
(48, 9, 'Panel of Experts Sharing Insights', 'Experts on the panel share valuable insights and practical advice, helping attendees learn and make informed career decisions. 🎓', '1759135520_seminar5.jpg'),
(49, 10, 'Proud Moment on the Stage', 'A proud moment on the stage celebrates achievements, recognition, and success, creating unforgettable memories for participants. 🏆', '1759232188_graduation.jpg'),
(50, 10, 'Celebrating with Friends', 'Celebrating with friends brings joy, laughter, and shared memories, making every moment special and memorable. 🎉', '1759232235_graduation1.jpg'),
(51, 10, 'Family\'s Endless Support', 'Family’s endless support provides love, encouragement, and strength, helping individuals achieve their goals and overcome challenges. ❤️', '1759232294_graduation2.jpg'),
(52, 10, 'Tossing the Cap in Joy', 'Tossing the graduation cap in joy celebrates achievement, pride, and happiness, creating unforgettable and cherished memories. 🎓', '1759232524_graduation3.jpg'),
(53, 10, 'Sweet Celebration Moments', 'Sweet celebration moments capture joy, laughter, and togetherness, making every event memorable and heartwarming. 🎉', '1759232585_graduation4.jpg'),
(54, 10, 'Fun on the Dance Floor', 'Fun on the dance floor brings energy, laughter, and excitement, making the celebration lively and unforgettable. 💃🕺', '1759232618_graduation5.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `sitesettings`
--

CREATE TABLE `sitesettings` (
  `id` int NOT NULL,
  `sitename` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `address` text COLLATE utf8mb4_general_ci NOT NULL,
  `phoneno` varchar(12) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `image` varchar(100) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sitesettings`
--

INSERT INTO `sitesettings` (`id`, `sitename`, `address`, `phoneno`, `email`, `image`) VALUES
(1, 'DaisyDream Event', 'mavdi main road ,rajkot', '7861808724', 'marakanashivali673@gmail.com', '');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `city` varchar(50) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `city`) VALUES
(1, 'admin', '7016079708', '');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `event_schedule`
--
ALTER TABLE `event_schedule`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sitesettings`
--
ALTER TABLE `sitesettings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `client`
--
ALTER TABLE `client`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `event_schedule`
--
ALTER TABLE `event_schedule`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `sitesettings`
--
ALTER TABLE `sitesettings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- Database: `psee_a`
--
CREATE DATABASE IF NOT EXISTS `psee_a` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `psee_a`;

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `Enrollment` int NOT NULL,
  `Name` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`Enrollment`, `Name`) VALUES
(2425, 'Drashti');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`Enrollment`);
--
-- Database: `psee_c`
--
CREATE DATABASE IF NOT EXISTS `psee_c` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `psee_c`;

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `enrollment_number` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `semester` int DEFAULT NULL,
  `branch` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`enrollment_number`, `name`, `email`, `password`, `semester`, `branch`) VALUES
(1, 'Krishna', 'krishna@gmail.com', '1234', 3, 'CSE');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`enrollment_number`);
--
-- Database: `sem4website`
--
CREATE DATABASE IF NOT EXISTS `sem4website` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `sem4website`;

-- --------------------------------------------------------

--
-- Table structure for table `about_contact`
--

CREATE TABLE `about_contact` (
  `id` int NOT NULL,
  `address` text,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mon_fri` varchar(100) DEFAULT NULL,
  `saturday` varchar(100) DEFAULT NULL,
  `sunday` varchar(100) DEFAULT NULL,
  `appointment_link` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_contact`
--

INSERT INTO `about_contact` (`id`, `address`, `phone`, `email`, `mon_fri`, `saturday`, `sunday`, `appointment_link`) VALUES
(1, '123 Main Street, City', '9876543210', 'salon@email.com', '9am - 7pm', '10am - 5pm', 'Closed', 'booking.php'),
(2, '456 Beauty Road, City', '9876543211', 'info@salon.com', '9am - 6pm', '10am - 4pm', 'Closed', 'booking.php'),
(3, '789 Spa Avenue, City', '9876543212', 'contact@salon.com', '10am - 8pm', '10am - 6pm', 'Closed', 'booking.php');

-- --------------------------------------------------------

--
-- Table structure for table `about_header`
--

CREATE TABLE `about_header` (
  `id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `subtitle` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_header`
--

INSERT INTO `about_header` (`id`, `title`, `subtitle`) VALUES
(1, 'About Our Salon', 'Learn more about our beauty and spa journey'),
(2, 'Who We Are', 'Professional beauty services with love and care'),
(3, 'Our Story', 'From a small salon to a luxury beauty destination');

-- --------------------------------------------------------

--
-- Table structure for table `about_mission_vision`
--

CREATE TABLE `about_mission_vision` (
  `id` int NOT NULL,
  `type` varchar(20) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `icon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_mission_vision`
--

INSERT INTO `about_mission_vision` (`id`, `type`, `title`, `description`, `icon`) VALUES
(1, 'mission', 'Our Mission', 'To provide the best beauty services.', 'bi bi-bullseye'),
(2, 'vision', 'Our Vision', 'To become the best salon in the city.', 'bi bi-eye'),
(3, 'mission', 'Customer Satisfaction', 'Customer happiness is our priority.', 'bi bi-heart');

-- --------------------------------------------------------

--
-- Table structure for table `about_stats`
--

CREATE TABLE `about_stats` (
  `id` int NOT NULL,
  `stat_number` varchar(50) DEFAULT NULL,
  `stat_label` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_stats`
--

INSERT INTO `about_stats` (`id`, `stat_number`, `stat_label`) VALUES
(1, '15+', 'Years of Excellence'),
(2, '500+', 'Happy Clients'),
(3, '20+', 'Beauty Experts');

-- --------------------------------------------------------

--
-- Table structure for table `about_story`
--

CREATE TABLE `about_story` (
  `id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `paragraph1` text,
  `paragraph2` text,
  `image` varchar(255) DEFAULT NULL,
  `signature` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_story`
--

INSERT INTO `about_story` (`id`, `title`, `paragraph1`, `paragraph2`, `image`, `signature`) VALUES
(1, 'Our Journey', 'We started as a small beauty salon.', 'Now we serve hundreds of happy clients.', 'story1.jpg', 'sign1.png'),
(2, 'Beauty With Passion', 'Our passion is beauty and skincare.', 'We believe every client deserves the best.', 'story2.jpg', 'sign2.png'),
(3, 'Growing Together', 'We expanded our services over the years.', 'Our team is now highly professional.', 'story3.jpg', 'sign3.png');

-- --------------------------------------------------------

--
-- Table structure for table `about_timeline`
--

CREATE TABLE `about_timeline` (
  `id` int NOT NULL,
  `year` varchar(10) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_timeline`
--

INSERT INTO `about_timeline` (`id`, `year`, `title`, `description`) VALUES
(1, '2010', 'Salon Founded', 'We started our first salon.'),
(2, '2015', 'Expanded Services', 'Added spa and skincare services.'),
(3, '2022', 'New Branch Opened', 'Opened our second branch.');

-- --------------------------------------------------------

--
-- Table structure for table `about_values`
--

CREATE TABLE `about_values` (
  `id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `icon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_values`
--

INSERT INTO `about_values` (`id`, `title`, `description`, `icon`) VALUES
(1, 'Quality Service', 'We provide high quality beauty services.', 'bi bi-star'),
(2, 'Hygiene', 'We maintain cleanliness and hygiene.', 'bi bi-shield-check'),
(3, 'Customer Care', 'Customer satisfaction is our goal.', 'bi bi-heart');

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `service_id` int DEFAULT NULL,
  `stylist_id` int DEFAULT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `notes` text,
  `status` enum('pending','confirmed','completed','cancelled') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `user_id`, `full_name`, `email`, `phone`, `service_id`, `stylist_id`, `appointment_date`, `appointment_time`, `price`, `notes`, `status`, `created_at`) VALUES
(1, 1, 'Jessica Smith', 'jessica@email.com', '9876543210', 1, 1, '2026-04-10', '10:00:00', 500.00, 'Regular haircut', 'confirmed', '2026-03-23 15:20:35'),
(2, 2, 'Amanda Wilson', 'amanda@email.com', '9876543211', 2, 2, '2026-04-11', '12:30:00', 1500.00, 'Hair coloring appointment', 'confirmed', '2026-03-23 15:20:35'),
(3, 3, 'Rachel Brown', 'rachel@email.com', '9876543253', 3, 3, '2026-04-12', '15:00:00', 1200.00, 'Facial treatment booking', 'pending', '2026-03-23 15:20:35'),
(5, NULL, 'Neha Sharma', 'Neha506@gmail.com', '9876543210', 2, 2, '2026-03-07', '17:00:00', 500.00, 'Step With Layers', 'confirmed', '2026-03-24 11:26:35'),
(6, NULL, 'Drashti Borad', 'drashtiborad2006@gmail.com', '8541287542', 1, 2, '2026-03-31', '18:20:00', 1200.00, 'Regular Hair cut', 'confirmed', '2026-03-30 12:49:15');

-- --------------------------------------------------------

--
-- Table structure for table `appointment_services`
--

CREATE TABLE `appointment_services` (
  `id` int NOT NULL,
  `service_category_id` int DEFAULT NULL,
  `service_name` varchar(150) DEFAULT NULL,
  `description` text,
  `price` decimal(10,2) DEFAULT NULL,
  `duration` int DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `appointment_services`
--

INSERT INTO `appointment_services` (`id`, `service_category_id`, `service_name`, `description`, `price`, `duration`, `image`, `status`) VALUES
(1, 1, 'Hair Cut', 'Professional haircut by expert stylists.', 500.00, 30, 'haircut.jpg', 1),
(2, 2, 'Facial Treatment', 'Deep cleansing facial for glowing skin.', 1200.00, 60, 'facial.jpg', 1),
(3, 3, 'Nail Design', 'Creative nail art and design.', 800.00, 45, 'naildesign.jpg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `excerpt` text,
  `content` longtext,
  `image` varchar(255) DEFAULT NULL,
  `read_more_link` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `category_id`, `title`, `excerpt`, `content`, `image`, `read_more_link`, `created_at`, `status`) VALUES
(1, 1, 'Skincare Routine Tips', 'Daily skincare routine for glowing skin.', 'Full skincare blog content here...', 'blog1.jpg', 'blog-details.php?id=1', '2026-03-23 15:20:34', 1),
(2, 2, 'Hair Care Tips', 'Tips to maintain healthy hair.', 'Full hair care blog content here...', 'blog2.jpg', 'blog-details.php?id=2', '2026-03-23 15:20:34', 1),
(3, 6, 'Makeup Tips for Beginners', 'Easy makeup tips for beginners.', 'Full makeup blog content here...', 'blog3.jpg', 'blog-details.php?id=3', '2026-03-23 15:20:34', 1);

-- --------------------------------------------------------

--
-- Table structure for table `blog_categories`
--

CREATE TABLE `blog_categories` (
  `id` int NOT NULL,
  `category_name` varchar(100) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `blog_categories`
--

INSERT INTO `blog_categories` (`id`, `category_name`, `status`) VALUES
(1, 'Skincare', 1),
(2, 'Haircare', 1),
(3, 'Nails', 1),
(4, 'Makeup', 1),
(5, 'Spa', 1),
(6, 'Wellness', 1);

-- --------------------------------------------------------

--
-- Table structure for table `contact_info`
--

CREATE TABLE `contact_info` (
  `id` int NOT NULL,
  `address` text,
  `phone1` varchar(20) DEFAULT NULL,
  `phone2` varchar(20) DEFAULT NULL,
  `email1` varchar(100) DEFAULT NULL,
  `email2` varchar(100) DEFAULT NULL,
  `instagram` varchar(100) DEFAULT NULL,
  `opening_hours` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `contact_info`
--

INSERT INTO `contact_info` (`id`, `address`, `phone1`, `phone2`, `email1`, `email2`, `instagram`, `opening_hours`) VALUES
(1, '123 Beauty Street, City', '9876543210', '9876543211', 'info@salon.com', 'support@salon.com', '@salonbeauty', 'Mon-Sat 9am - 7pm'),
(2, '456 Spa Road, City', '9876543212', '9876543213', 'contact@salon.com', 'help@salon.com', '@spasalon', 'Mon-Sat 10am - 8pm'),
(3, '789 Hair Avenue, City', '9876543214', '9876543215', 'hair@salon.com', 'service@salon.com', '@hairbeauty', 'Mon-Sun 9am - 9pm');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `service` varchar(100) DEFAULT NULL,
  `message` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `first_name`, `last_name`, `email`, `phone`, `service`, `message`, `created_at`) VALUES
(1, 'Jessica', 'Smith', 'jessica@email.com', '9876543210', 'Hair Styling', 'I want to book an appointment.', '2026-03-23 15:20:34'),
(2, 'Amanda', 'Wilson', 'amanda@email.com', '9876543211', 'Facial', 'Please send facial price list.', '2026-03-23 15:20:34'),
(3, 'Rachel', 'Brown', 'rachel@email.com', '9876543212', 'Nail Art', 'Do you have nail extension service?', '2026-03-23 15:20:34');

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `question` varchar(255) DEFAULT NULL,
  `answer` text,
  `sort_order` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `category_id`, `question`, `answer`, `sort_order`) VALUES
(1, 1, 'How do I book an appointment?', 'You can book online or call us.', 1),
(2, 2, 'What services do you offer?', 'We offer hair, facial, spa and makeup.', 2),
(3, 3, 'What payment methods are accepted?', 'We accept cash, card and UPI.', 3);

-- --------------------------------------------------------

--
-- Table structure for table `faq_categories`
--

CREATE TABLE `faq_categories` (
  `id` int NOT NULL,
  `category_name` varchar(100) DEFAULT NULL,
  `category_slug` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `faq_categories`
--

INSERT INTO `faq_categories` (`id`, `category_name`, `category_slug`) VALUES
(1, 'Appointments', 'appointments'),
(2, 'Services', 'services'),
(3, 'Payments', 'payments');

-- --------------------------------------------------------

--
-- Table structure for table `faq_support`
--

CREATE TABLE `faq_support` (
  `id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `button1_text` varchar(100) DEFAULT NULL,
  `button1_link` varchar(255) DEFAULT NULL,
  `button2_text` varchar(100) DEFAULT NULL,
  `button2_link` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `faq_support`
--

INSERT INTO `faq_support` (`id`, `title`, `description`, `button1_text`, `button1_link`, `button2_text`, `button2_link`) VALUES
(1, 'Still Need Help?', 'Contact our support team.', 'Contact Us', 'contact.php', 'Book Appointment', 'booking.php'),
(2, 'Support Center', 'We are here to help you.', 'Email Us', 'mailto:support@email.com', 'Call Us', 'tel:9876543210'),
(3, 'Customer Support', 'Reach out for any queries.', 'Help Center', 'help.php', 'Chat Now', 'chat.php');

-- --------------------------------------------------------

--
-- Table structure for table `features`
--

CREATE TABLE `features` (
  `id` int NOT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `title` varchar(150) DEFAULT NULL,
  `description` text,
  `sort_order` int DEFAULT '0',
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `features`
--

INSERT INTO `features` (`id`, `icon`, `title`, `description`, `sort_order`, `status`) VALUES
(1, 'fas fa-star', 'Expert Stylists', 'Our team consists of certified professionals...', 1, 1),
(2, 'fas fa-spa', 'Premium Products', 'We use only high-quality, organic products...', 2, 1),
(3, 'fas fa-clock', 'Flexible Hours', 'Open late evenings and weekends...', 3, 1),
(4, 'fas fa-heart', 'Personalized Care', 'Every treatment is customized...', 4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `gallery`
--

INSERT INTO `gallery` (`id`, `image`, `title`) VALUES
(1, 'gallery1.jpg', 'Hair Styling'),
(2, 'gallery2.jpg', 'Facial Treatment'),
(3, 'gallery3.jpg', 'Bridal Makeup');

-- --------------------------------------------------------

--
-- Table structure for table `gallery_categories`
--

CREATE TABLE `gallery_categories` (
  `id` int NOT NULL,
  `category_name` varchar(100) DEFAULT NULL,
  `category_slug` varchar(100) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `gallery_categories`
--

INSERT INTO `gallery_categories` (`id`, `category_name`, `category_slug`, `status`) VALUES
(1, 'Hair', 'hair', 1),
(2, 'Facial', 'facial', 1),
(3, 'Nails', 'nails', 1),
(4, 'Spa', 'spa', 1);

-- --------------------------------------------------------

--
-- Table structure for table `gallery_images`
--

CREATE TABLE `gallery_images` (
  `id` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `overlay_text` varchar(100) DEFAULT NULL,
  `lightbox_title` varchar(255) DEFAULT NULL,
  `sort_order` int DEFAULT '0',
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `gallery_images`
--

INSERT INTO `gallery_images` (`id`, `category_id`, `image`, `title`, `overlay_text`, `lightbox_title`, `sort_order`, `status`) VALUES
(1, 1, 'hair1.jpg', 'Hair Styling', 'Hair Style', 'Beautiful Hair Styling', 1, 1),
(2, 2, 'facial1.jpg', 'Facial Treatment', 'Facial Glow', 'Refreshing Facial Treatment', 2, 1),
(3, 3, 'nails1.jpg', 'Nail Art', 'Nail Design', 'Creative Nail Art Design', 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `hero_section`
--

CREATE TABLE `hero_section` (
  `id` int NOT NULL,
  `subtitle` varchar(100) DEFAULT NULL,
  `title` varchar(150) DEFAULT NULL,
  `description` text,
  `image` varchar(255) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `hero_section`
--

INSERT INTO `hero_section` (`id`, `subtitle`, `title`, `description`, `image`, `rating`, `status`) VALUES
(1, 'Welcome to Luxury', 'The Beauty Haven', 'Experience premium beauty treatments in a serene and welcoming environment.', 'hero.jpg', 5.0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `hero_stats`
--

CREATE TABLE `hero_stats` (
  `id` int NOT NULL,
  `stat_number` varchar(20) DEFAULT NULL,
  `stat_label` varchar(100) DEFAULT NULL,
  `sort_order` int DEFAULT '0',
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `hero_stats`
--

INSERT INTO `hero_stats` (`id`, `stat_number`, `stat_label`, `sort_order`, `status`) VALUES
(1, '15+', 'Years Experience', 1, 1),
(2, '50+', 'Beauty Experts', 2, 1),
(3, '10k+', 'Happy Clients', 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `home_cta`
--

CREATE TABLE `home_cta` (
  `id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `button_text` varchar(100) DEFAULT NULL,
  `button_link` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `home_cta`
--

INSERT INTO `home_cta` (`id`, `title`, `description`, `button_text`, `button_link`) VALUES
(1, 'Book Your Appointment Today', 'Get the best beauty services from our salon.', 'Book Now', 'booking.php'),
(2, 'Special Bridal Packages Available', 'Make your wedding day unforgettable.', 'View Packages', 'bridal.php'),
(3, 'Get 20% Discount on First Visit', 'Limited time offer for new customers.', 'Claim Offer', 'offers.php');

-- --------------------------------------------------------

--
-- Table structure for table `home_features`
--

CREATE TABLE `home_features` (
  `id` int NOT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `home_features`
--

INSERT INTO `home_features` (`id`, `icon`, `title`, `description`) VALUES
(1, 'bi bi-heart', 'Premium Products', 'We use only high quality beauty products.'),
(2, 'bi bi-star', 'Professional Staff', 'Our staff is trained and certified professionals.'),
(3, 'bi bi-clock', 'On Time Service', 'We value your time and provide quick service.');

-- --------------------------------------------------------

--
-- Table structure for table `home_hero`
--

CREATE TABLE `home_hero` (
  `id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `image` varchar(255) DEFAULT NULL,
  `btn1_text` varchar(100) DEFAULT NULL,
  `btn1_link` varchar(255) DEFAULT NULL,
  `btn2_text` varchar(100) DEFAULT NULL,
  `btn2_link` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `home_hero`
--

INSERT INTO `home_hero` (`id`, `title`, `description`, `image`, `btn1_text`, `btn1_link`, `btn2_text`, `btn2_link`) VALUES
(1, 'Beauty & Spa Salon', 'Experience luxury beauty and spa treatments with our professionals.', 'hero1.jpg', 'Book Appointment', 'booking.php', '', ''),
(2, 'Glow Like Never Before', 'Premium skincare, haircare and bridal makeup services.', 'hero2.jpg', 'Explore Services', 'services.php', 'Contact Us', 'contact.php'),
(3, 'Relax, Refresh, Rejuvenate', 'Your beauty is our responsibility.', 'hero3.jpg', 'Book Now', 'booking.php', 'About Us', 'about.php');

-- --------------------------------------------------------

--
-- Table structure for table `home_stats`
--

CREATE TABLE `home_stats` (
  `id` int NOT NULL,
  `stat_number` varchar(50) DEFAULT NULL,
  `stat_label` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `home_stats`
--

INSERT INTO `home_stats` (`id`, `stat_number`, `stat_label`) VALUES
(1, '500+', 'Happy Clients'),
(2, '50+', 'Beauty Services'),
(3, '10+', 'Expert Staff');

-- --------------------------------------------------------

--
-- Table structure for table `login_history`
--

CREATE TABLE `login_history` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `login_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `ip_address` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `login_history`
--

INSERT INTO `login_history` (`id`, `user_id`, `login_time`, `ip_address`) VALUES
(1, 1, '2026-03-23 15:20:35', '192.168.1.1'),
(2, 2, '2026-03-23 15:20:35', '192.168.1.2'),
(3, 3, '2026-03-23 15:20:35', '192.168.1.3');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `type` varchar(50) DEFAULT 'info',
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `type`, `is_read`, `created_at`) VALUES
(1, 1, 'Welcome to Beauty Haven', 'Hello! Thank you for joining our premium beauty community.', 'success', 0, '2026-03-28 14:43:28'),
(2, 1, 'Appointment Confirmed', 'Your hair styling appointment for tomorrow at 10:00 AM is confirmed.', 'info', 0, '2026-03-28 14:43:28'),
(3, 1, 'Security Alert', 'Your password was changed recently. If this wasn\'t you, contact us.', 'danger', 0, '2026-03-28 14:43:28'),
(4, 1, 'New Offer!', 'Get 20% off on your next facial treatment. Use code BEAUTY20.', 'warning', 1, '2026-03-28 14:43:28'),
(5, 1, 'Profile Updated', 'Your profile details have been successfully updated.', 'success', 1, '2026-03-28 14:43:28'),
(6, 4, 'New offer', '50% of on summer glow', 'warning', 0, '2026-03-28 15:00:52');

-- --------------------------------------------------------

--
-- Table structure for table `offers`
--

CREATE TABLE `offers` (
  `id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `promo_code` varchar(50) DEFAULT NULL,
  `discount_val` int NOT NULL,
  `discount_type` enum('percentage','flat') DEFAULT 'percentage',
  `min_purchase` decimal(10,2) DEFAULT '0.00',
  `start_date` date DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `offers`
--

INSERT INTO `offers` (`id`, `title`, `promo_code`, `discount_val`, `discount_type`, `min_purchase`, `start_date`, `expiry_date`, `status`, `created_at`) VALUES
(1, 'Welcome Beauty', 'FIRST50', 50, 'percentage', 0.00, NULL, '2026-12-31', 1, '2026-03-25 12:32:11'),
(2, 'Summer Glow Special', 'SUMMER20', 20, 'percentage', 0.00, NULL, '2026-06-30', 1, '2026-03-25 12:32:11'),
(3, 'Bridal Package Offer', 'BRIDE1000', 1000, 'flat', 0.00, NULL, '2026-05-15', 1, '2026-03-25 12:32:11'),
(4, 'Weekend Pamper', 'WEEKEND10', 10, 'percentage', 0.00, NULL, '2026-03-21', 0, '2026-03-25 12:32:11'),
(5, 'Festival Dhamaka', 'FESTIVE500', 500, 'flat', 0.00, NULL, '2026-11-10', 1, '2026-03-25 12:32:11');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int NOT NULL,
  `email` varchar(150) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expiry` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`id`, `email`, `token`, `expiry`, `created_at`) VALUES
(1, 'jessica@email.com', 'token123', '2026-12-31 23:59:59', '2026-03-23 15:20:35'),
(2, 'amanda@email.com', 'token456', '2026-12-31 23:59:59', '2026-03-23 15:20:35'),
(3, 'rachel@email.com', 'token789', '2026-12-31 23:59:59', '2026-03-23 15:20:35');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int NOT NULL,
  `user_id` int NOT NULL,
  `card_type` varchar(50) DEFAULT NULL,
  `card_last4` varchar(4) DEFAULT NULL,
  `expiry_date` varchar(10) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT '0.00',
  `pay_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_default` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `user_id`, `card_type`, `card_last4`, `expiry_date`, `amount`, `pay_date`, `is_default`) VALUES
(1, 1, 'Visa', '3255', '2026-04', 400.00, '2026-03-24 13:07:55', 1),
(2, 2, 'MasterCard', '3212', '05/27', 180.50, '2026-03-24 13:07:55', 1),
(3, 3, 'Visa', '3213', '09/29', 120.00, '2026-03-24 13:07:55', 1);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `service_id` int DEFAULT NULL,
  `stylist_id` int DEFAULT NULL,
  `rating` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `review` text NOT NULL,
  `verified` tinyint(1) DEFAULT '0',
  `likes` int DEFAULT '0',
  `status` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `name`, `email`, `service_id`, `stylist_id`, `rating`, `title`, `review`, `verified`, `likes`, `status`, `created_at`) VALUES
(1, 1, 'Jessica Smith', 'jessica@email.com', 1, 1, 5, 'Great Haircut', 'Amazing service and friendly staff.', 1, 10, 1, '2026-03-23 15:20:35'),
(2, 2, 'Amanda Wilson', 'amanda@email.com', 2, 2, 4, 'Nice Hair Color', 'Loved the hair color result.', 1, 5, 1, '2026-03-23 15:20:35'),
(3, 3, 'Rachel Brown', 'rachel@email.com', 3, 3, 5, 'Best Facial', 'Very relaxing and professional facial.', 1, 8, 1, '2026-03-23 15:20:35');

-- --------------------------------------------------------

--
-- Table structure for table `review_comments`
--

CREATE TABLE `review_comments` (
  `id` int NOT NULL,
  `review_id` int DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `comment` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `review_comments`
--

INSERT INTO `review_comments` (`id`, `review_id`, `name`, `comment`, `created_at`) VALUES
(1, 1, 'Admin', 'Thank you for your feedback!', '2026-03-23 15:20:35'),
(2, 2, 'Admin', 'Glad you liked the service!', '2026-03-23 15:20:35'),
(3, 3, 'Admin', 'Hope to see you again!', '2026-03-23 15:20:35');

-- --------------------------------------------------------

--
-- Table structure for table `review_photos`
--

CREATE TABLE `review_photos` (
  `id` int NOT NULL,
  `review_id` int DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `review_photos`
--

INSERT INTO `review_photos` (`id`, `review_id`, `photo`) VALUES
(1, 1, 'review1.jpg'),
(2, 2, 'review2.jpg'),
(3, 3, 'review3.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int NOT NULL,
  `treatment_id` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `service_name` varchar(150) DEFAULT NULL,
  `description` text,
  `price` decimal(10,2) DEFAULT NULL,
  `duration` int DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `badge` varchar(50) DEFAULT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `sort_order` int DEFAULT '0',
  `is_popular` tinyint(1) DEFAULT '0',
  `status` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `treatment_id`, `category_id`, `service_name`, `description`, `price`, `duration`, `image`, `badge`, `slug`, `sort_order`, `is_popular`, `status`, `created_at`) VALUES
(1, 1, 1, 'Hair Cut', 'Professional haircut by expert stylists.', 500.00, 30, 'haircut.jpg', 'Trending', 'hair-cut', 1, 1, 1, '2026-03-23 15:20:34'),
(2, 1, 2, 'Hair Coloring', 'Premium hair coloring service with organic products.', 1500.00, 90, 'haircolor.jpg', '', 'hair-coloring', 2, 0, 1, '2026-03-23 15:20:34'),
(3, 2, 3, 'Facial Treatment', 'Deep cleansing facial for glowing skin.', 1200.00, 60, 'facial.jpg', 'Best Seller', 'facial-treatment', 3, 1, 0, '2026-03-23 15:20:34'),
(8, 3, NULL, 'Nail Art', 'Express your style with custom nail art.', 500.00, 60, NULL, 'Trending', NULL, 0, 0, 1, '2026-03-24 11:58:02');

-- --------------------------------------------------------

--
-- Table structure for table `service_categories`
--

CREATE TABLE `service_categories` (
  `id` int NOT NULL,
  `treatment_id` int DEFAULT NULL,
  `category_name` varchar(100) DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `service_categories`
--

INSERT INTO `service_categories` (`id`, `treatment_id`, `category_name`, `icon`) VALUES
(1, 1, 'Hair Cut', 'bi bi-scissors'),
(2, 2, 'Facial Treatment', 'bi bi-droplet'),
(3, 3, 'Nail Design', 'bi bi-gem');

-- --------------------------------------------------------

--
-- Table structure for table `social_links`
--

CREATE TABLE `social_links` (
  `id` int NOT NULL,
  `platform` varchar(50) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `social_links`
--

INSERT INTO `social_links` (`id`, `platform`, `link`, `icon`) VALUES
(1, 'Instagram', 'https://instagram.com', 'bi bi-instagram'),
(2, 'Facebook', 'https://facebook.com', 'bi bi-facebook'),
(3, 'Twitter', 'https://twitter.com', 'bi bi-twitter');

-- --------------------------------------------------------

--
-- Table structure for table `stylists`
--

CREATE TABLE `stylists` (
  `id` int NOT NULL,
  `stylist_name` varchar(100) DEFAULT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `stylists`
--

INSERT INTO `stylists` (`id`, `stylist_name`, `specialization`, `phone`, `email`, `status`) VALUES
(1, 'Jessica Smith', 'Senior Stylist', '9876543210', 'jessica@email.com', 1),
(2, 'Amanda Wilson', 'Makeup Artist', NULL, NULL, 1),
(3, 'Rachel Brown', 'Skincare Specialist', NULL, NULL, 1),
(4, 'Michelle Lee', 'Nail Artist', NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `team_members`
--

CREATE TABLE `team_members` (
  `id` int NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `role` varchar(255) DEFAULT NULL,
  `bio` text,
  `image` varchar(255) DEFAULT NULL,
  `instagram` varchar(255) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `twitter` varchar(255) DEFAULT NULL,
  `pinterest` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `team_members`
--

INSERT INTO `team_members` (`id`, `name`, `role`, `bio`, `image`, `instagram`, `linkedin`, `twitter`, `pinterest`) VALUES
(1, 'Jessica Smith', 'Senior Stylist', 'Hair styling expert.', 'team1.jpg', '#', '#', '#', '#'),
(2, 'Amanda Wilson', 'Makeup Artist', 'Professional makeup artist.', 'team2.jpg', '#', '#', '#', '#'),
(3, 'Rachel Brown', 'Skin Specialist', 'Facial and skincare expert.', 'team3.jpg', '#', '#', '#', '#');

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `message` text,
  `image` varchar(255) DEFAULT NULL,
  `rating` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `name`, `title`, `message`, `image`, `rating`) VALUES
(1, 'Jessica Smith', 'Regular Customer', 'Amazing service and friendly staff!', 'user1.jpg', 5),
(2, 'Amanda Wilson', 'Bride', 'They made my wedding day special with beautiful makeup.', 'user2.jpg', 5),
(3, 'Rachel Brown', 'Customer', 'Very clean salon and professional service.', 'user3.jpg', 4);

-- --------------------------------------------------------

--
-- Table structure for table `treatment_categories`
--

CREATE TABLE `treatment_categories` (
  `id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `slug` varchar(100) DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `treatment_categories`
--

INSERT INTO `treatment_categories` (`id`, `name`, `slug`, `icon`, `status`) VALUES
(1, 'Hair Styling', 'hair-styling', 'bi bi-scissors', 1),
(2, 'Facial & Spa', 'facial-spa', 'bi bi-droplet', 1),
(3, 'Nail Art', 'nail-art', 'bi bi-gem', 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `country_code` varchar(10) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `country` varchar(50) NOT NULL,
  `gender` enum('male','female','other') NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `country_code`, `phone`, `country`, `gender`, `password`, `created_at`, `status`) VALUES
(1, 'Jessica Smith', 'jessica@email.com', '+91', '9876543210', 'India', 'female', 'password123', '2026-03-23 15:20:35', 1),
(2, 'Amanda Wilson', 'amanda@email.com', '+91', '9876543211', 'India', 'female', 'password123', '2026-03-23 15:20:35', 1),
(3, 'Rachel Brown', 'rachel@email.com', '+91', '9876543212', 'India', 'female', 'password123', '2026-03-23 15:20:35', 1),
(4, 'Drashti Borad', 'drashtiborad2006@gmail.com', '+91', '9876543217', 'India', 'female', '70160@Drashti', '2026-03-25 16:20:00', 1);

-- --------------------------------------------------------

--
-- Table structure for table `user_notifications`
--

CREATE TABLE `user_notifications` (
  `notification_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `email_notifications` tinyint(1) DEFAULT '1',
  `sms_notifications` tinyint(1) DEFAULT '1',
  `promotional_emails` tinyint(1) DEFAULT '0',
  `appointment_reminders` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_notifications`
--

INSERT INTO `user_notifications` (`notification_id`, `user_id`, `email_notifications`, `sms_notifications`, `promotional_emails`, `appointment_reminders`) VALUES
(1, 1, 1, 1, 0, 1),
(2, 2, 1, 0, 1, 1),
(3, 3, 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `user_payment_methods`
--

CREATE TABLE `user_payment_methods` (
  `payment_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `card_type` varchar(20) DEFAULT NULL,
  `card_last4` varchar(4) DEFAULT NULL,
  `expiry_date` varchar(10) DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_payment_methods`
--

INSERT INTO `user_payment_methods` (`payment_id`, `user_id`, `card_type`, `card_last4`, `expiry_date`, `is_default`) VALUES
(1, 1, 'Visa', '1234', '12/27', 1),
(2, 2, 'MasterCard', '5678', '11/26', 1),
(3, 3, 'Visa', '9012', '10/28', 1);

-- --------------------------------------------------------

--
-- Table structure for table `user_preferences`
--

CREATE TABLE `user_preferences` (
  `preference_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `theme` varchar(20) DEFAULT 'light',
  `language` varchar(20) DEFAULT 'en',
  `date_format` varchar(20) DEFAULT 'mdy',
  `time_format` varchar(10) DEFAULT '12'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_preferences`
--

INSERT INTO `user_preferences` (`preference_id`, `user_id`, `theme`, `language`, `date_format`, `time_format`) VALUES
(1, 1, 'light', 'en', 'mdy', '12'),
(2, 2, 'dark', 'en', 'dmy', '24'),
(3, 3, 'light', 'en', 'ymd', '12');

-- --------------------------------------------------------

--
-- Table structure for table `user_privacy`
--

CREATE TABLE `user_privacy` (
  `privacy_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `profile_visibility` tinyint(1) DEFAULT '0',
  `show_reviews` tinyint(1) DEFAULT '1',
  `data_sharing` enum('all','essential','none') DEFAULT 'all'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_privacy`
--

INSERT INTO `user_privacy` (`privacy_id`, `user_id`, `profile_visibility`, `show_reviews`, `data_sharing`) VALUES
(1, 1, 1, 1, 'all'),
(2, 2, 0, 1, 'essential'),
(3, 3, 1, 0, 'none');

-- --------------------------------------------------------

--
-- Table structure for table `user_profiles`
--

CREATE TABLE `user_profiles` (
  `user_id` int NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `zip` varchar(10) DEFAULT NULL,
  `timezone` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_profiles`
--

INSERT INTO `user_profiles` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `address`, `city`, `state`, `zip`, `timezone`, `created_at`) VALUES
(1, 'Jessica', 'Smith', 'jessica@email.com', '9876543210', 'Street 1', 'City', 'State', '12345', 'Asia/Kolkata', '2026-03-23 15:20:35'),
(2, 'Amanda', 'Wilson', 'amanda@email.com', '9876543211', 'Street 2', 'City', 'State', '12345', 'Asia/Kolkata', '2026-03-23 15:20:35'),
(3, 'Rachel', 'Brown', 'rachel@email.com', '9876543212', 'Street 3', 'City', 'State', '12345', 'Asia/Kolkata', '2026-03-23 15:20:35'),
(4, 'Drashti', 'Borad', 'drashtiborad2006@gmail.com', '7016086532', '', '', '', '', NULL, '2026-03-26 15:35:40');

-- --------------------------------------------------------

--
-- Table structure for table `user_security`
--

CREATE TABLE `user_security` (
  `security_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `two_factor_enabled` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_security`
--

INSERT INTO `user_security` (`security_id`, `user_id`, `password`, `two_factor_enabled`) VALUES
(1, 1, 'jessica@123', 0),
(2, 2, 'password123', 1),
(3, 3, 'password123', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_contact`
--
ALTER TABLE `about_contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_header`
--
ALTER TABLE `about_header`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_mission_vision`
--
ALTER TABLE `about_mission_vision`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_stats`
--
ALTER TABLE `about_stats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_story`
--
ALTER TABLE `about_story`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_timeline`
--
ALTER TABLE `about_timeline`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_values`
--
ALTER TABLE `about_values`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `service_id` (`service_id`),
  ADD KEY `stylist_id` (`stylist_id`);

--
-- Indexes for table `appointment_services`
--
ALTER TABLE `appointment_services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `blog_categories`
--
ALTER TABLE `blog_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_info`
--
ALTER TABLE `contact_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `faq_categories`
--
ALTER TABLE `faq_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `faq_support`
--
ALTER TABLE `faq_support`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `features`
--
ALTER TABLE `features`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery_categories`
--
ALTER TABLE `gallery_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery_images`
--
ALTER TABLE `gallery_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `hero_section`
--
ALTER TABLE `hero_section`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hero_stats`
--
ALTER TABLE `hero_stats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `home_cta`
--
ALTER TABLE `home_cta`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `home_features`
--
ALTER TABLE `home_features`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `home_hero`
--
ALTER TABLE `home_hero`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `home_stats`
--
ALTER TABLE `home_stats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `login_history`
--
ALTER TABLE `login_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `offers`
--
ALTER TABLE `offers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `promo_code` (`promo_code`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `fk_user_payment` (`user_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `service_id` (`service_id`),
  ADD KEY `stylist_id` (`stylist_id`);

--
-- Indexes for table `review_comments`
--
ALTER TABLE `review_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `review_id` (`review_id`);

--
-- Indexes for table `review_photos`
--
ALTER TABLE `review_photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `review_id` (`review_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `treatment_id` (`treatment_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `service_categories`
--
ALTER TABLE `service_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `treatment_id` (`treatment_id`);

--
-- Indexes for table `social_links`
--
ALTER TABLE `social_links`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stylists`
--
ALTER TABLE `stylists`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `team_members`
--
ALTER TABLE `team_members`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `treatment_categories`
--
ALTER TABLE `treatment_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_payment_methods`
--
ALTER TABLE `user_payment_methods`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_preferences`
--
ALTER TABLE `user_preferences`
  ADD PRIMARY KEY (`preference_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_privacy`
--
ALTER TABLE `user_privacy`
  ADD PRIMARY KEY (`privacy_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_security`
--
ALTER TABLE `user_security`
  ADD PRIMARY KEY (`security_id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_contact`
--
ALTER TABLE `about_contact`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_header`
--
ALTER TABLE `about_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_mission_vision`
--
ALTER TABLE `about_mission_vision`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_stats`
--
ALTER TABLE `about_stats`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_story`
--
ALTER TABLE `about_story`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_timeline`
--
ALTER TABLE `about_timeline`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_values`
--
ALTER TABLE `about_values`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `appointment_services`
--
ALTER TABLE `appointment_services`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `blog_categories`
--
ALTER TABLE `blog_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `contact_info`
--
ALTER TABLE `contact_info`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `faq_categories`
--
ALTER TABLE `faq_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `faq_support`
--
ALTER TABLE `faq_support`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `features`
--
ALTER TABLE `features`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `gallery_categories`
--
ALTER TABLE `gallery_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `gallery_images`
--
ALTER TABLE `gallery_images`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `hero_section`
--
ALTER TABLE `hero_section`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hero_stats`
--
ALTER TABLE `hero_stats`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `home_cta`
--
ALTER TABLE `home_cta`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `home_features`
--
ALTER TABLE `home_features`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `home_hero`
--
ALTER TABLE `home_hero`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `home_stats`
--
ALTER TABLE `home_stats`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `login_history`
--
ALTER TABLE `login_history`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `offers`
--
ALTER TABLE `offers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `review_comments`
--
ALTER TABLE `review_comments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `review_photos`
--
ALTER TABLE `review_photos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `service_categories`
--
ALTER TABLE `service_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `social_links`
--
ALTER TABLE `social_links`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stylists`
--
ALTER TABLE `stylists`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `team_members`
--
ALTER TABLE `team_members`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `treatment_categories`
--
ALTER TABLE `treatment_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_notifications`
--
ALTER TABLE `user_notifications`
  MODIFY `notification_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_payment_methods`
--
ALTER TABLE `user_payment_methods`
  MODIFY `payment_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_preferences`
--
ALTER TABLE `user_preferences`
  MODIFY `preference_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_privacy`
--
ALTER TABLE `user_privacy`
  MODIFY `privacy_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_profiles`
--
ALTER TABLE `user_profiles`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_security`
--
ALTER TABLE `user_security`
  MODIFY `security_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`),
  ADD CONSTRAINT `appointments_ibfk_3` FOREIGN KEY (`stylist_id`) REFERENCES `stylists` (`id`);

--
-- Constraints for table `blogs`
--
ALTER TABLE `blogs`
  ADD CONSTRAINT `blogs_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `blog_categories` (`id`);

--
-- Constraints for table `faqs`
--
ALTER TABLE `faqs`
  ADD CONSTRAINT `faqs_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `faq_categories` (`id`);

--
-- Constraints for table `gallery_images`
--
ALTER TABLE `gallery_images`
  ADD CONSTRAINT `gallery_images_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `gallery_categories` (`id`);

--
-- Constraints for table `login_history`
--
ALTER TABLE `login_history`
  ADD CONSTRAINT `login_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_user_payment` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`),
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`stylist_id`) REFERENCES `stylists` (`id`);

--
-- Constraints for table `review_comments`
--
ALTER TABLE `review_comments`
  ADD CONSTRAINT `review_comments_ibfk_1` FOREIGN KEY (`review_id`) REFERENCES `reviews` (`id`);

--
-- Constraints for table `review_photos`
--
ALTER TABLE `review_photos`
  ADD CONSTRAINT `review_photos_ibfk_1` FOREIGN KEY (`review_id`) REFERENCES `reviews` (`id`);

--
-- Constraints for table `services`
--
ALTER TABLE `services`
  ADD CONSTRAINT `services_ibfk_1` FOREIGN KEY (`treatment_id`) REFERENCES `treatment_categories` (`id`),
  ADD CONSTRAINT `services_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `service_categories` (`id`);

--
-- Constraints for table `service_categories`
--
ALTER TABLE `service_categories`
  ADD CONSTRAINT `service_categories_ibfk_1` FOREIGN KEY (`treatment_id`) REFERENCES `treatment_categories` (`id`);

--
-- Constraints for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD CONSTRAINT `user_notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_profiles` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_payment_methods`
--
ALTER TABLE `user_payment_methods`
  ADD CONSTRAINT `user_payment_methods_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_profiles` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_preferences`
--
ALTER TABLE `user_preferences`
  ADD CONSTRAINT `user_preferences_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_profiles` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_privacy`
--
ALTER TABLE `user_privacy`
  ADD CONSTRAINT `user_privacy_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_profiles` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_security`
--
ALTER TABLE `user_security`
  ADD CONSTRAINT `user_security_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_profiles` (`user_id`) ON DELETE CASCADE;
--
-- Database: `sem4website2`
--
CREATE DATABASE IF NOT EXISTS `sem4website2` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `sem4website2`;

-- --------------------------------------------------------

--
-- Table structure for table `about_contact`
--

CREATE TABLE `about_contact` (
  `id` int NOT NULL,
  `address` text,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mon_fri` varchar(100) DEFAULT NULL,
  `saturday` varchar(100) DEFAULT NULL,
  `sunday` varchar(100) DEFAULT NULL,
  `appointment_link` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_contact`
--

INSERT INTO `about_contact` (`id`, `address`, `phone`, `email`, `mon_fri`, `saturday`, `sunday`, `appointment_link`) VALUES
(1, '123 Main Street, City', '9876543210', 'salon@email.com', '9am - 7pm', '10am - 5pm', 'Closed', 'booking.php'),
(2, '456 Beauty Road, City', '9876543211', 'info@salon.com', '9am - 6pm', '10am - 4pm', 'Closed', 'booking.php'),
(3, '789 Spa Avenue, City', '9876543212', 'contact@salon.com', '10am - 8pm', '10am - 6pm', 'Closed', 'booking.php');

-- --------------------------------------------------------

--
-- Table structure for table `about_header`
--

CREATE TABLE `about_header` (
  `id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `subtitle` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_header`
--

INSERT INTO `about_header` (`id`, `title`, `subtitle`) VALUES
(1, 'About Our Salon', 'Learn more about our beauty and spa journey'),
(2, 'Who We Are', 'Professional beauty services with love and care'),
(3, 'Our Story', 'From a small salon to a luxury beauty destination');

-- --------------------------------------------------------

--
-- Table structure for table `about_mission_vision`
--

CREATE TABLE `about_mission_vision` (
  `id` int NOT NULL,
  `type` varchar(20) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `icon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_mission_vision`
--

INSERT INTO `about_mission_vision` (`id`, `type`, `title`, `description`, `icon`) VALUES
(1, 'mission', 'Our Mission', 'To provide the best beauty services.', 'bi bi-bullseye'),
(2, 'vision', 'Our Vision', 'To become the best salon in the city.', 'bi bi-eye'),
(3, 'mission', 'Customer Satisfaction', 'Customer happiness is our priority.', 'bi bi-heart');

-- --------------------------------------------------------

--
-- Table structure for table `about_stats`
--

CREATE TABLE `about_stats` (
  `id` int NOT NULL,
  `stat_number` varchar(50) DEFAULT NULL,
  `stat_label` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_stats`
--

INSERT INTO `about_stats` (`id`, `stat_number`, `stat_label`) VALUES
(1, '15+', 'Years of Excellence'),
(2, '500+', 'Happy Clients'),
(3, '20+', 'Beauty Experts');

-- --------------------------------------------------------

--
-- Table structure for table `about_story`
--

CREATE TABLE `about_story` (
  `id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `paragraph1` text,
  `paragraph2` text,
  `image` varchar(255) DEFAULT NULL,
  `signature` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_story`
--

INSERT INTO `about_story` (`id`, `title`, `paragraph1`, `paragraph2`, `image`, `signature`) VALUES
(1, 'Our Journey', 'We started as a small beauty salon.', 'Now we serve hundreds of happy clients.', 'story1.jpg', 'sign1.png'),
(2, 'Beauty With Passion', 'Our passion is beauty and skincare.', 'We believe every client deserves the best.', 'story2.jpg', 'sign2.png'),
(3, 'Growing Together', 'We expanded our services over the years.', 'Our team is now highly professional.', 'story3.jpg', 'sign3.png');

-- --------------------------------------------------------

--
-- Table structure for table `about_timeline`
--

CREATE TABLE `about_timeline` (
  `id` int NOT NULL,
  `year` varchar(10) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_timeline`
--

INSERT INTO `about_timeline` (`id`, `year`, `title`, `description`) VALUES
(1, '2010', 'Salon Founded', 'We started our first salon.'),
(2, '2015', 'Expanded Services', 'Added spa and skincare services.'),
(3, '2022', 'New Branch Opened', 'Opened our second branch.');

-- --------------------------------------------------------

--
-- Table structure for table `about_values`
--

CREATE TABLE `about_values` (
  `id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `icon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `about_values`
--

INSERT INTO `about_values` (`id`, `title`, `description`, `icon`) VALUES
(1, 'Quality Service', 'We provide high quality beauty services.', 'bi bi-star'),
(2, 'Hygiene', 'We maintain cleanliness and hygiene.', 'bi bi-shield-check'),
(3, 'Customer Care', 'Customer satisfaction is our goal.', 'bi bi-heart');

-- --------------------------------------------------------

--
-- Table structure for table `admin_notifications`
--

CREATE TABLE `admin_notifications` (
  `id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `notification_type` enum('general','promotion','appointment','system') DEFAULT 'general',
  `target_users` enum('all','specific') DEFAULT 'all',
  `admin_email` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `sent_at` timestamp NULL DEFAULT NULL,
  `status` enum('draft','sent','scheduled') DEFAULT 'sent'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admin_notifications`
--

INSERT INTO `admin_notifications` (`id`, `title`, `message`, `notification_type`, `target_users`, `admin_email`, `created_at`, `sent_at`, `status`) VALUES
(1, 'New Offer Added', 'Use code HAIR 123 and get 50% off on hair treatments', 'general', 'all', 'drashtiborad2006@gmail.com', '2026-04-13 03:07:40', '2026-04-13 03:07:40', 'sent'),
(2, 'New Offer Added', 'Use code HAIR 123 and get 50% off on hair treatments', 'general', 'all', 'drashtiborad2006@gmail.com', '2026-04-13 03:11:59', '2026-04-13 03:11:59', 'sent'),
(3, 'New offer Added', 'Use code HAIR 123 and get 50% off on hair treatments\r\n\r\n', 'promotion', 'specific', 'drashtiborad2006@gmail.com', '2026-04-13 03:13:25', '2026-04-13 03:13:25', 'sent');

-- --------------------------------------------------------

--
-- Table structure for table `admin_users`
--

CREATE TABLE `admin_users` (
  `id` int NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile_pic` varchar(255) DEFAULT 'default_admin.png',
  `role` enum('super_admin','manager','editor') DEFAULT 'super_admin',
  `last_login` datetime DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `admin_users`
--

INSERT INTO `admin_users` (`id`, `full_name`, `email`, `password`, `profile_pic`, `role`, `last_login`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Drashti Borad', 'drashtiborad2006@gmail.com', '70160@Drashti', 'default_admin.png', 'super_admin', NULL, 1, '2026-04-09 15:47:41', '2026-04-09 15:48:40');

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `service_id` int DEFAULT NULL,
  `stylist_id` int DEFAULT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `notes` text,
  `status` enum('pending','confirmed','completed','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'pending',
  `payment_status` varchar(50) DEFAULT 'Pending',
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_gateway` varchar(50) DEFAULT NULL,
  `transaction_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `user_id`, `full_name`, `email`, `phone`, `service_id`, `stylist_id`, `appointment_date`, `appointment_time`, `price`, `notes`, `status`, `payment_status`, `payment_method`, `payment_gateway`, `transaction_id`, `created_at`) VALUES
(1, 1, 'Jessica Smith', 'jessica@email.com', '9876543210', 1, 1, '2026-04-10', '10:00:00', 500.00, 'Regular haircut', 'confirmed', 'Pending', NULL, NULL, NULL, '2026-04-09 14:31:09'),
(3, 3, 'Rachel Brown', 'rachel@email.com', '9876543212', 3, 3, '2026-04-12', '15:00:00', 1200.00, 'Facial treatment booking', 'completed', 'Pending', NULL, NULL, NULL, '2026-04-09 14:31:09'),
(17, 4, 'Drashti Borad', 'jessica@email.com', '9876543210', 3, 1, '2026-04-18', '13:00:00', 600.00, '', 'confirmed', 'pending', NULL, NULL, NULL, '2026-04-10 04:13:59'),
(25, 4, 'Rachel Brown', 'jessica@email.com', '9876543252', 2, 2, '2026-04-16', '13:00:00', 750.00, '', 'confirmed', 'pending', NULL, NULL, NULL, '2026-04-11 05:37:48');

-- --------------------------------------------------------

--
-- Table structure for table `appointment_services`
--

CREATE TABLE `appointment_services` (
  `id` int NOT NULL,
  `service_category_id` int DEFAULT NULL,
  `service_name` varchar(150) DEFAULT NULL,
  `description` text,
  `price` decimal(10,2) DEFAULT NULL,
  `duration` int DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `appointment_services`
--

INSERT INTO `appointment_services` (`id`, `service_category_id`, `service_name`, `description`, `price`, `duration`, `image`, `status`) VALUES
(1, 1, 'Hair Cut', 'Professional haircut by expert stylists.', 500.00, 30, 'haircut.jpg', 1),
(2, 2, 'Facial Treatment', 'Deep cleansing facial for glowing skin.', 1200.00, 60, 'facial.jpg', 1),
(3, 3, 'Nail Design', 'Creative nail art and design.', 800.00, 45, 'naildesign.jpg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `excerpt` text,
  `content` longtext,
  `image` varchar(255) DEFAULT NULL,
  `read_more_link` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `category_id`, `title`, `excerpt`, `content`, `image`, `read_more_link`, `created_at`, `status`) VALUES
(1, 1, 'Skincare Routine Tips', 'Daily skincare routine for glowing skin.', 'Full skincare blog content here...', 'blog1.jpg', 'blog-details.php?id=1', '2026-04-09 14:31:08', 1),
(2, 2, 'Hair Care Tips', 'Tips to maintain healthy hair.', 'Full hair care blog content here...', 'blog2.jpg', 'blog-details.php?id=2', '2026-04-09 14:31:08', 1),
(3, 4, 'Makeup Tips for Beginners', 'Easy makeup tips for beginners.', 'Full makeup blog content here...', 'blog3.jpg', 'blog-details.php?id=3', '2026-04-09 14:31:08', 1);

-- --------------------------------------------------------

--
-- Table structure for table `blog_categories`
--

CREATE TABLE `blog_categories` (
  `id` int NOT NULL,
  `category_name` varchar(100) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `blog_categories`
--

INSERT INTO `blog_categories` (`id`, `category_name`, `status`) VALUES
(1, 'Skincare', 1),
(2, 'Haircare', 1),
(3, 'Nails', 1),
(4, 'Makeup', 1),
(5, 'Spa', 1),
(6, 'Wellness', 1);

-- --------------------------------------------------------

--
-- Table structure for table `contact_info`
--

CREATE TABLE `contact_info` (
  `id` int NOT NULL,
  `address` text,
  `phone1` varchar(20) DEFAULT NULL,
  `phone2` varchar(20) DEFAULT NULL,
  `email1` varchar(100) DEFAULT NULL,
  `email2` varchar(100) DEFAULT NULL,
  `instagram` varchar(100) DEFAULT NULL,
  `opening_hours` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `contact_info`
--

INSERT INTO `contact_info` (`id`, `address`, `phone1`, `phone2`, `email1`, `email2`, `instagram`, `opening_hours`) VALUES
(1, '123 Beauty Street, City', '9876543210', '9876543211', 'info@salon.com', 'support@salon.com', '@salonbeauty', 'Mon-Sat 9am - 7pm'),
(2, '456 Spa Road, City', '9876543212', '9876543213', 'contact@salon.com', 'help@salon.com', '@spasalon', 'Mon-Sat 10am - 8pm'),
(3, '789 Hair Avenue, City', '9876543214', '9876543215', 'hair@salon.com', 'service@salon.com', '@hairbeauty', 'Mon-Sun 9am - 9pm');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `service` varchar(100) DEFAULT NULL,
  `message` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `first_name`, `last_name`, `email`, `phone`, `service`, `message`, `created_at`) VALUES
(1, 'Jessica', 'Smith', 'jessica@email.com', '9876543210', 'Hair Styling', 'I want to book an appointment.', '2026-04-09 14:31:08'),
(2, 'Amanda', 'Wilson', 'amanda@email.com', '9876543211', 'Facial', 'Please send facial price list.', '2026-04-09 14:31:08'),
(3, 'Rachel', 'Brown', 'rachel@email.com', '9876543212', 'Nail Art', 'Do you have nail extension service?', '2026-04-09 14:31:08');

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `question` varchar(255) DEFAULT NULL,
  `answer` text,
  `sort_order` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `category_id`, `question`, `answer`, `sort_order`) VALUES
(1, 1, 'How do I book an appointment?', 'You can book online or call us.', 1),
(2, 2, 'What services do you offer?', 'We offer hair, facial, spa and makeup.', 2),
(3, 3, 'What payment methods are accepted?', 'We accept cash, card and UPI.', 3);

-- --------------------------------------------------------

--
-- Table structure for table `faq_categories`
--

CREATE TABLE `faq_categories` (
  `id` int NOT NULL,
  `category_name` varchar(100) DEFAULT NULL,
  `category_slug` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `faq_categories`
--

INSERT INTO `faq_categories` (`id`, `category_name`, `category_slug`) VALUES
(1, 'Appointments', 'appointments'),
(2, 'Services', 'services'),
(3, 'Payments', 'payments');

-- --------------------------------------------------------

--
-- Table structure for table `faq_support`
--

CREATE TABLE `faq_support` (
  `id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `button1_text` varchar(100) DEFAULT NULL,
  `button1_link` varchar(255) DEFAULT NULL,
  `button2_text` varchar(100) DEFAULT NULL,
  `button2_link` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `faq_support`
--

INSERT INTO `faq_support` (`id`, `title`, `description`, `button1_text`, `button1_link`, `button2_text`, `button2_link`) VALUES
(1, 'Still Need Help?', 'Contact our support team.', 'Contact Us', 'contact.php', 'Book Appointment', 'booking.php'),
(2, 'Support Center', 'We are here to help you.', 'Email Us', 'mailto:support@email.com', 'Call Us', 'tel:9876543210'),
(3, 'Customer Support', 'Reach out for any queries.', 'Help Center', 'help.php', 'Chat Now', 'chat.php');

-- --------------------------------------------------------

--
-- Table structure for table `features`
--

CREATE TABLE `features` (
  `id` int NOT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `title` varchar(150) DEFAULT NULL,
  `description` text,
  `sort_order` int DEFAULT '0',
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `features`
--

INSERT INTO `features` (`id`, `icon`, `title`, `description`, `sort_order`, `status`) VALUES
(1, 'fas fa-star', 'Expert Stylists', 'Our team consists of certified professionals...', 1, 1),
(2, 'fas fa-spa', 'Premium Products', 'We use only high-quality, organic products...', 2, 1),
(3, 'fas fa-clock', 'Flexible Hours', 'Open late evenings and weekends...', 3, 1),
(4, 'fas fa-heart', 'Personalized Care', 'Every treatment is customized...', 4, 1);

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `gallery`
--

INSERT INTO `gallery` (`id`, `image`, `title`) VALUES
(1, 'gallery1.jpg', 'Hair Styling'),
(2, 'gallery2.jpg', 'Facial Treatment'),
(3, 'gallery3.jpg', 'Bridal Makeup');

-- --------------------------------------------------------

--
-- Table structure for table `gallery_categories`
--

CREATE TABLE `gallery_categories` (
  `id` int NOT NULL,
  `category_name` varchar(100) DEFAULT NULL,
  `category_slug` varchar(100) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `gallery_categories`
--

INSERT INTO `gallery_categories` (`id`, `category_name`, `category_slug`, `status`) VALUES
(1, 'Hair', 'hair', 1),
(2, 'Facial', 'facial', 1),
(3, 'Nails', 'nails', 1),
(4, 'Spa', 'spa', 1);

-- --------------------------------------------------------

--
-- Table structure for table `gallery_images`
--

CREATE TABLE `gallery_images` (
  `id` int NOT NULL,
  `category_id` int DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `overlay_text` varchar(100) DEFAULT NULL,
  `lightbox_title` varchar(255) DEFAULT NULL,
  `sort_order` int DEFAULT '0',
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `gallery_images`
--

INSERT INTO `gallery_images` (`id`, `category_id`, `image`, `title`, `overlay_text`, `lightbox_title`, `sort_order`, `status`) VALUES
(1, 1, 'hair1.jpg', 'Hair Styling', 'Hair Style', 'Beautiful Hair Styling', 1, 1),
(2, 2, 'facial1.jpg', 'Facial Treatment', 'Facial Glow', 'Refreshing Facial Treatment', 2, 1),
(3, 3, 'nails1.jpg', 'Nail Art', 'Nail Design', 'Creative Nail Art Design', 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `hero_section`
--

CREATE TABLE `hero_section` (
  `id` int NOT NULL,
  `subtitle` varchar(100) DEFAULT NULL,
  `title` varchar(150) DEFAULT NULL,
  `description` text,
  `image` varchar(255) DEFAULT NULL,
  `rating` decimal(2,1) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `hero_section`
--

INSERT INTO `hero_section` (`id`, `subtitle`, `title`, `description`, `image`, `rating`, `status`) VALUES
(1, 'Welcome to Luxury', 'The Beauty Haven', 'Experience premium beauty treatments in a serene and welcoming environment.', 'hero.jpg', 5.0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `hero_stats`
--

CREATE TABLE `hero_stats` (
  `id` int NOT NULL,
  `stat_number` varchar(20) DEFAULT NULL,
  `stat_label` varchar(100) DEFAULT NULL,
  `sort_order` int DEFAULT '0',
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `hero_stats`
--

INSERT INTO `hero_stats` (`id`, `stat_number`, `stat_label`, `sort_order`, `status`) VALUES
(1, '15+', 'Years Experience', 1, 1),
(2, '50+', 'Beauty Experts', 2, 1),
(3, '10k+', 'Happy Clients', 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `home_cta`
--

CREATE TABLE `home_cta` (
  `id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `button_text` varchar(100) DEFAULT NULL,
  `button_link` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `home_cta`
--

INSERT INTO `home_cta` (`id`, `title`, `description`, `button_text`, `button_link`) VALUES
(1, 'Book Your Appointment Today', 'Get the best beauty services from our salon.', 'Book Now', 'booking.php'),
(2, 'Special Bridal Packages Available', 'Make your wedding day unforgettable.', 'View Packages', 'bridal.php'),
(3, 'Get 20% Discount on First Visit', 'Limited time offer for new customers.', 'Claim Offer', 'offers.php');

-- --------------------------------------------------------

--
-- Table structure for table `home_features`
--

CREATE TABLE `home_features` (
  `id` int NOT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `home_features`
--

INSERT INTO `home_features` (`id`, `icon`, `title`, `description`) VALUES
(1, 'bi bi-heart', 'Premium Products', 'We use only high quality beauty products.'),
(2, 'bi bi-star', 'Professional Staff', 'Our staff is trained and certified professionals.'),
(3, 'bi bi-clock', 'On Time Service', 'We value your time and provide quick service.');

-- --------------------------------------------------------

--
-- Table structure for table `home_hero`
--

CREATE TABLE `home_hero` (
  `id` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `image` varchar(255) DEFAULT NULL,
  `btn1_text` varchar(100) DEFAULT NULL,
  `btn1_link` varchar(255) DEFAULT NULL,
  `btn2_text` varchar(100) DEFAULT NULL,
  `btn2_link` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `home_hero`
--

INSERT INTO `home_hero` (`id`, `title`, `description`, `image`, `btn1_text`, `btn1_link`, `btn2_text`, `btn2_link`) VALUES
(1, 'Beauty & Spa Salon', 'Experience luxury beauty and spa treatments with our professionals.', 'hero1.jpg', 'Book Appointment', 'booking.php', 'View Services', 'services.php'),
(2, 'Glow Like Never Before', 'Premium skincare, haircare and bridal makeup services.', 'hero2.jpg', 'Explore Services', 'services.php', 'Contact Us', 'contact.php'),
(3, 'Relax, Refresh, Rejuvenate', 'Your beauty is our responsibility.', 'hero3.jpg', 'Book Now', 'booking.php', 'About Us', 'about.php');

-- --------------------------------------------------------

--
-- Table structure for table `home_stats`
--

CREATE TABLE `home_stats` (
  `id` int NOT NULL,
  `stat_number` varchar(50) DEFAULT NULL,
  `stat_label` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `home_stats`
--

INSERT INTO `home_stats` (`id`, `stat_number`, `stat_label`) VALUES
(1, '500+', 'Happy Clients'),
(2, '50+', 'Beauty Services'),
(3, '10+', 'Expert Staff');

-- --------------------------------------------------------

--
-- Table structure for table `login_history`
--

CREATE TABLE `login_history` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `login_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `ip_address` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `login_history`
--

INSERT INTO `login_history` (`id`, `user_id`, `login_time`, `ip_address`) VALUES
(1, 1, '2026-04-09 14:31:09', '192.168.1.1'),
(2, 2, '2026-04-09 14:31:09', '192.168.1.2'),
(3, 3, '2026-04-09 14:31:09', '192.168.1.3');

-- --------------------------------------------------------

--
-- Table structure for table `notification_recipients`
--

CREATE TABLE `notification_recipients` (
  `id` int NOT NULL,
  `notification_id` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `email_sent` tinyint(1) DEFAULT '0',
  `sent_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `notification_recipients`
--

INSERT INTO `notification_recipients` (`id`, `notification_id`, `user_id`, `email_sent`, `sent_at`) VALUES
(1, 1, 1, 1, '2026-04-13 03:07:48'),
(2, 1, 2, 1, '2026-04-13 03:07:54'),
(3, 1, 3, 1, '2026-04-13 03:07:59'),
(4, 2, 1, 1, '2026-04-13 03:12:04'),
(5, 2, 2, 1, '2026-04-13 03:12:08'),
(6, 2, 3, 1, '2026-04-13 03:12:13'),
(7, 2, 4, 1, '2026-04-13 03:12:18'),
(8, 3, 4, 1, '2026-04-13 03:13:32');

-- --------------------------------------------------------

--
-- Table structure for table `offers`
--

CREATE TABLE `offers` (
  `id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `promo_code` varchar(50) DEFAULT NULL,
  `discount_val` int NOT NULL,
  `discount_type` enum('percentage','flat') DEFAULT 'percentage',
  `min_purchase` decimal(10,2) DEFAULT '0.00',
  `start_date` date DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `offers`
--

INSERT INTO `offers` (`id`, `title`, `promo_code`, `discount_val`, `discount_type`, `min_purchase`, `start_date`, `expiry_date`, `status`, `created_at`) VALUES
(1, 'Welcome Beauty', 'FIRST50', 50, 'percentage', 0.00, NULL, '2026-12-31', 1, '2026-04-09 14:41:44'),
(3, 'Bridal Package Offer', 'BRIDE1000', 1000, 'flat', 0.00, NULL, '2026-05-15', 1, '2026-04-09 14:41:44'),
(4, 'Weekend Pamper', 'WEEKEND10', 10, 'percentage', 0.00, NULL, '2026-04-20', 0, '2026-04-09 14:41:44'),
(5, 'Festival Dhamaka', 'FESTIVE500', 500, 'flat', 0.00, NULL, '2026-11-10', 1, '2026-04-09 14:41:44'),
(6, 'Hair Cut', 'Hair 123', 50, 'percentage', 0.00, NULL, '2026-04-17', 0, '2026-04-09 15:51:40');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int NOT NULL,
  `email` varchar(150) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expiry` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`id`, `email`, `token`, `expiry`, `created_at`) VALUES
(1, 'jessica@email.com', 'token123', '2026-12-31 23:59:59', '2026-04-09 14:31:09'),
(2, 'amanda@email.com', 'token456', '2026-12-31 23:59:59', '2026-04-09 14:31:09'),
(3, 'rachel@email.com', 'token789', '2026-12-31 23:59:59', '2026-04-09 14:31:09');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int NOT NULL,
  `user_id` int NOT NULL,
  `transaction_id` varchar(255) NOT NULL,
  `id` int NOT NULL,
  `card_type` varchar(50) DEFAULT NULL,
  `card_last4` varchar(4) DEFAULT NULL,
  `expiry_date` varchar(10) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT '0.00',
  `payment_method` varchar(50) DEFAULT 'online',
  `status` varchar(50) DEFAULT 'pending',
  `pay_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_default` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `user_id`, `transaction_id`, `id`, `card_type`, `card_last4`, `expiry_date`, `amount`, `payment_method`, `status`, `pay_date`, `is_default`) VALUES
(2, 4, 'TXN1775793757', 15, NULL, NULL, NULL, 250.00, 'online', 'success', '2026-04-10 04:02:37', 0),
(3, 4, 'TXN1775794439', 17, NULL, NULL, NULL, 600.00, 'online', 'success', '2026-04-10 04:13:59', 0),
(12, 4, 'TXN1776049393', 26, NULL, NULL, NULL, 250.00, 'online', 'pending', '2026-04-13 03:03:13', 0),
(13, 4, 'TXN1776051123', 27, NULL, NULL, NULL, 1350.00, 'online', 'failed', '2026-04-13 03:32:03', 0),
(14, 4, 'TXN1776952072', 28, NULL, NULL, NULL, 600.00, 'online', 'success', '2026-04-23 13:47:52', 0);

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `service_id` int DEFAULT NULL,
  `stylist_id` int DEFAULT NULL,
  `rating` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `review` text NOT NULL,
  `verified` tinyint(1) DEFAULT '0',
  `likes` int DEFAULT '0',
  `status` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `name`, `email`, `service_id`, `stylist_id`, `rating`, `title`, `review`, `verified`, `likes`, `status`, `created_at`) VALUES
(1, 1, 'Jessica Smith', 'jessica@email.com', 1, 1, 5, 'Great Haircut', 'Amazing service and friendly staff.', 1, 10, 1, '2026-04-09 14:31:09'),
(2, 2, 'Amanda Wilson', 'amanda@email.com', 2, 2, 4, 'Nice Hair Color', 'Loved the hair color result.', 1, 5, 1, '2026-04-09 14:31:09'),
(3, 3, 'Rachel Brown', 'rachel@email.com', 3, 3, 5, 'Best Facial', 'Very relaxing and professional facial.', 1, 8, 1, '2026-04-09 14:31:09');

-- --------------------------------------------------------

--
-- Table structure for table `review_comments`
--

CREATE TABLE `review_comments` (
  `id` int NOT NULL,
  `review_id` int DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `comment` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `review_comments`
--

INSERT INTO `review_comments` (`id`, `review_id`, `name`, `comment`, `created_at`) VALUES
(1, 1, 'Admin', 'Thank you for your feedback!', '2026-04-09 14:31:09'),
(2, 2, 'Admin', 'Glad you liked the service!', '2026-04-09 14:31:09'),
(3, 3, 'Admin', 'Hope to see you again!', '2026-04-09 14:31:09');

-- --------------------------------------------------------

--
-- Table structure for table `review_photos`
--

CREATE TABLE `review_photos` (
  `id` int NOT NULL,
  `review_id` int DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `review_photos`
--

INSERT INTO `review_photos` (`id`, `review_id`, `photo`) VALUES
(1, 1, 'review1.jpg'),
(2, 2, 'review2.jpg'),
(3, 3, 'review3.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int NOT NULL,
  `treatment_id` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `service_name` varchar(150) DEFAULT NULL,
  `description` text,
  `price` decimal(10,2) DEFAULT NULL,
  `duration` int DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `badge` varchar(50) DEFAULT NULL,
  `slug` varchar(150) DEFAULT NULL,
  `sort_order` int DEFAULT '0',
  `is_popular` tinyint(1) DEFAULT '0',
  `status` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `treatment_id`, `category_id`, `service_name`, `description`, `price`, `duration`, `image`, `badge`, `slug`, `sort_order`, `is_popular`, `status`, `created_at`) VALUES
(1, 1, 1, 'Hair Cut', 'Professional haircut by expert stylists.', 500.00, 30, 'haircut.jpg', 'Popular', 'hair-cut', 1, 1, 1, '2026-04-09 14:31:08'),
(2, 1, 2, 'Hair Coloring', 'Premium hair coloring service with organic products.', 1500.00, 90, 'haircolor.jpg', '', 'hair-coloring', 2, 0, 1, '2026-04-09 14:31:08'),
(3, 2, 3, 'Facial Treatment', 'Deep cleansing facial for glowing skin.', 1200.00, 60, 'facial.jpg', 'Best Seller', 'facial-treatment', 3, 1, 1, '2026-04-09 14:31:08');

-- --------------------------------------------------------

--
-- Table structure for table `service_categories`
--

CREATE TABLE `service_categories` (
  `id` int NOT NULL,
  `treatment_id` int DEFAULT NULL,
  `category_name` varchar(100) DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `service_categories`
--

INSERT INTO `service_categories` (`id`, `treatment_id`, `category_name`, `icon`) VALUES
(1, 1, 'Hair Cut', 'bi bi-scissors'),
(2, 2, 'Facial Treatment', 'bi bi-droplet'),
(3, 3, 'Nail Design', 'bi bi-gem');

-- --------------------------------------------------------

--
-- Table structure for table `social_links`
--

CREATE TABLE `social_links` (
  `id` int NOT NULL,
  `platform` varchar(50) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `social_links`
--

INSERT INTO `social_links` (`id`, `platform`, `link`, `icon`) VALUES
(1, 'Instagram', 'https://instagram.com', 'bi bi-instagram'),
(2, 'Facebook', 'https://facebook.com', 'bi bi-facebook'),
(3, 'Twitter', 'https://twitter.com', 'bi bi-twitter');

-- --------------------------------------------------------

--
-- Table structure for table `stylists`
--

CREATE TABLE `stylists` (
  `id` int NOT NULL,
  `stylist_name` varchar(100) DEFAULT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `stylists`
--

INSERT INTO `stylists` (`id`, `stylist_name`, `specialization`, `phone`, `email`, `status`) VALUES
(1, 'Jessica Smith', 'Senior Stylist', NULL, NULL, 1),
(2, 'Amanda Wilson', 'Makeup Artist', NULL, NULL, 1),
(3, 'Rachel Brown', 'Skincare Specialist', NULL, NULL, 1),
(4, 'Michelle Lee', 'Nail Artist', NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `team_members`
--

CREATE TABLE `team_members` (
  `id` int NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `role` varchar(255) DEFAULT NULL,
  `bio` text,
  `image` varchar(255) DEFAULT NULL,
  `instagram` varchar(255) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `twitter` varchar(255) DEFAULT NULL,
  `pinterest` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `team_members`
--

INSERT INTO `team_members` (`id`, `name`, `role`, `bio`, `image`, `instagram`, `linkedin`, `twitter`, `pinterest`) VALUES
(1, 'Jessica Smith', 'Senior Stylist', 'Hair styling expert.', 'team1.jpg', '#', '#', '#', '#'),
(2, 'Amanda Wilson', 'Makeup Artist', 'Professional makeup artist.', 'team2.jpg', '#', '#', '#', '#'),
(3, 'Rachel Brown', 'Skin Specialist', 'Facial and skincare expert.', 'team3.jpg', '#', '#', '#', '#');

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `message` text,
  `image` varchar(255) DEFAULT NULL,
  `rating` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `name`, `title`, `message`, `image`, `rating`) VALUES
(1, 'Jessica Smith', 'Regular Customer', 'Amazing service and friendly staff!', 'user1.jpg', 5),
(2, 'Amanda Wilson', 'Bride', 'They made my wedding day special with beautiful makeup.', 'user2.jpg', 5),
(3, 'Rachel Brown', 'Customer', 'Very clean salon and professional service.', 'user3.jpg', 4);

-- --------------------------------------------------------

--
-- Table structure for table `treatment_categories`
--

CREATE TABLE `treatment_categories` (
  `id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `slug` varchar(100) DEFAULT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `treatment_categories`
--

INSERT INTO `treatment_categories` (`id`, `name`, `slug`, `icon`, `status`) VALUES
(1, 'Hair Styling', 'hair-styling', 'bi bi-scissors', 1),
(2, 'Facial & Spa', 'facial-spa', 'bi bi-droplet', 1),
(3, 'Nail Art', 'nail-art', 'bi bi-gem', 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `country_code` varchar(10) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `country` varchar(50) NOT NULL,
  `gender` enum('male','female','other') NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `country_code`, `phone`, `country`, `gender`, `password`, `created_at`, `status`) VALUES
(1, 'Jessica Smith', 'jessica@email.com', '+91', '9876543210', 'India', 'female', '$2y$10$UxqkXYliO0ZVgJwEg4NF1.BNpO3spMtAKUXMBIqD9LtrGmjCRxGF6', '2026-04-09 14:31:09', 1),
(2, 'Amanda Wilson', 'amanda@email.com', '+91', '9876543211', 'India', 'female', '$2y$10$UxqkXYliO0ZVgJwEg4NF1.BNpO3spMtAKUXMBIqD9LtrGmjCRxGF6', '2026-04-09 14:31:09', 1),
(3, 'Rachel Brown', 'rachel@email.com', '+91', '9876543212', 'India', 'female', '$2y$10$UxqkXYliO0ZVgJwEg4NF1.BNpO3spMtAKUXMBIqD9LtrGmjCRxGF6', '2026-04-09 14:31:09', 1),
(4, 'Drashti Borad', 'drashtiborad2006@gmail.com', '+91', '7016079708', 'India', 'female', '$2y$10$Gg/vd.FLAo5lZopBWSA0Bu/xepTPcW0GcuefavF010WKXpteU3BU6', '2026-04-09 14:38:44', 1);

-- --------------------------------------------------------

--
-- Table structure for table `user_notifications`
--

CREATE TABLE `user_notifications` (
  `notification_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `email_notifications` tinyint(1) DEFAULT '1',
  `sms_notifications` tinyint(1) DEFAULT '1',
  `promotional_emails` tinyint(1) DEFAULT '0',
  `appointment_reminders` tinyint(1) DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_notifications`
--

INSERT INTO `user_notifications` (`notification_id`, `user_id`, `email_notifications`, `sms_notifications`, `promotional_emails`, `appointment_reminders`) VALUES
(1, 1, 1, 1, 0, 1),
(2, 2, 1, 0, 1, 1),
(3, 3, 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `user_payment_methods`
--

CREATE TABLE `user_payment_methods` (
  `payment_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `card_type` varchar(20) DEFAULT NULL,
  `card_last4` varchar(4) DEFAULT NULL,
  `expiry_date` varchar(10) DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_payment_methods`
--

INSERT INTO `user_payment_methods` (`payment_id`, `user_id`, `card_type`, `card_last4`, `expiry_date`, `is_default`) VALUES
(1, 1, 'Visa', '1234', '12/27', 1),
(2, 2, 'MasterCard', '5678', '11/26', 1),
(3, 3, 'Visa', '9012', '10/28', 1);

-- --------------------------------------------------------

--
-- Table structure for table `user_preferences`
--

CREATE TABLE `user_preferences` (
  `preference_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `theme` varchar(20) DEFAULT 'light',
  `language` varchar(20) DEFAULT 'en',
  `date_format` varchar(20) DEFAULT 'mdy',
  `time_format` varchar(10) DEFAULT '12'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_preferences`
--

INSERT INTO `user_preferences` (`preference_id`, `user_id`, `theme`, `language`, `date_format`, `time_format`) VALUES
(1, 1, 'light', 'en', 'mdy', '12'),
(2, 2, 'dark', 'en', 'dmy', '24'),
(3, 3, 'light', 'en', 'ymd', '12');

-- --------------------------------------------------------

--
-- Table structure for table `user_privacy`
--

CREATE TABLE `user_privacy` (
  `privacy_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `profile_visibility` tinyint(1) DEFAULT '0',
  `show_reviews` tinyint(1) DEFAULT '1',
  `data_sharing` enum('all','essential','none') DEFAULT 'all'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_privacy`
--

INSERT INTO `user_privacy` (`privacy_id`, `user_id`, `profile_visibility`, `show_reviews`, `data_sharing`) VALUES
(1, 1, 1, 1, 'all'),
(2, 2, 0, 1, 'essential'),
(3, 3, 1, 0, 'none');

-- --------------------------------------------------------

--
-- Table structure for table `user_profiles`
--

CREATE TABLE `user_profiles` (
  `user_id` int NOT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `zip` varchar(10) DEFAULT NULL,
  `timezone` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `profile_picture` varchar(255) DEFAULT 'images/profile/default-avatar.png',
  `dob` date DEFAULT NULL,
  `preferences` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_profiles`
--

INSERT INTO `user_profiles` (`user_id`, `first_name`, `last_name`, `email`, `phone`, `address`, `city`, `state`, `zip`, `timezone`, `created_at`, `profile_picture`, `dob`, `preferences`) VALUES
(1, 'Jessica', 'Smith', 'jessica@email.com', '9876543210', 'Street 1', 'City', 'State', '12345', 'Asia/Kolkata', '2026-04-09 14:31:09', 'images/profile/default-avatar.png', NULL, NULL),
(2, 'Amanda', 'Wilson', 'amanda@email.com', '9876543211', 'Street 2', 'City', 'State', '12345', 'Asia/Kolkata', '2026-04-09 14:31:09', 'images/profile/default-avatar.png', NULL, NULL),
(3, 'Rachel', 'Brown', 'rachel@email.com', '9876543212', 'Street 3', 'City', 'State', '12345', 'Asia/Kolkata', '2026-04-09 14:31:09', 'images/profile/default-avatar.png', NULL, NULL),
(4, 'Drashti', 'Borad', 'drashtiborad2006@gmail.com', '7016079708', 'Rajkot', 'Rajkot', 'Gujarat', '360005', 'Asia/Kolkata', '2026-04-13 03:11:18', 'uploads/avatar_4_1776951423.jpg', '2006-11-03', 'No Allergies');

-- --------------------------------------------------------

--
-- Table structure for table `user_security`
--

CREATE TABLE `user_security` (
  `security_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `two_factor_enabled` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_security`
--

INSERT INTO `user_security` (`security_id`, `user_id`, `password`, `two_factor_enabled`) VALUES
(1, 1, '$2y$10$UxqkXYliO0ZVgJwEg4NF1.BNpO3spMtAKUXMBIqD9LtrGmjCRxGF6', 0),
(2, 2, '$2y$10$UxqkXYliO0ZVgJwEg4NF1.BNpO3spMtAKUXMBIqD9LtrGmjCRxGF6', 1),
(3, 3, '$2y$10$UxqkXYliO0ZVgJwEg4NF1.BNpO3spMtAKUXMBIqD9LtrGmjCRxGF6', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_contact`
--
ALTER TABLE `about_contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_header`
--
ALTER TABLE `about_header`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_mission_vision`
--
ALTER TABLE `about_mission_vision`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_stats`
--
ALTER TABLE `about_stats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_story`
--
ALTER TABLE `about_story`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_timeline`
--
ALTER TABLE `about_timeline`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `about_values`
--
ALTER TABLE `about_values`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_notifications`
--
ALTER TABLE `admin_notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_users`
--
ALTER TABLE `admin_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `service_id` (`service_id`),
  ADD KEY `stylist_id` (`stylist_id`);

--
-- Indexes for table `appointment_services`
--
ALTER TABLE `appointment_services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `blog_categories`
--
ALTER TABLE `blog_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_info`
--
ALTER TABLE `contact_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `faq_categories`
--
ALTER TABLE `faq_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `faq_support`
--
ALTER TABLE `faq_support`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `features`
--
ALTER TABLE `features`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery_categories`
--
ALTER TABLE `gallery_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery_images`
--
ALTER TABLE `gallery_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `hero_section`
--
ALTER TABLE `hero_section`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hero_stats`
--
ALTER TABLE `hero_stats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `home_cta`
--
ALTER TABLE `home_cta`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `home_features`
--
ALTER TABLE `home_features`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `home_hero`
--
ALTER TABLE `home_hero`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `home_stats`
--
ALTER TABLE `home_stats`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `login_history`
--
ALTER TABLE `login_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `notification_recipients`
--
ALTER TABLE `notification_recipients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notification_id` (`notification_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `offers`
--
ALTER TABLE `offers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `promo_code` (`promo_code`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `fk_user_payment` (`user_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `service_id` (`service_id`),
  ADD KEY `stylist_id` (`stylist_id`);

--
-- Indexes for table `review_comments`
--
ALTER TABLE `review_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `review_id` (`review_id`);

--
-- Indexes for table `review_photos`
--
ALTER TABLE `review_photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `review_id` (`review_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `treatment_id` (`treatment_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `service_categories`
--
ALTER TABLE `service_categories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `treatment_id` (`treatment_id`);

--
-- Indexes for table `social_links`
--
ALTER TABLE `social_links`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stylists`
--
ALTER TABLE `stylists`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `team_members`
--
ALTER TABLE `team_members`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `treatment_categories`
--
ALTER TABLE `treatment_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_payment_methods`
--
ALTER TABLE `user_payment_methods`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_preferences`
--
ALTER TABLE `user_preferences`
  ADD PRIMARY KEY (`preference_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_privacy`
--
ALTER TABLE `user_privacy`
  ADD PRIMARY KEY (`privacy_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_security`
--
ALTER TABLE `user_security`
  ADD PRIMARY KEY (`security_id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_contact`
--
ALTER TABLE `about_contact`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_header`
--
ALTER TABLE `about_header`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_mission_vision`
--
ALTER TABLE `about_mission_vision`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_stats`
--
ALTER TABLE `about_stats`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_story`
--
ALTER TABLE `about_story`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_timeline`
--
ALTER TABLE `about_timeline`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_values`
--
ALTER TABLE `about_values`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `admin_notifications`
--
ALTER TABLE `admin_notifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `admin_users`
--
ALTER TABLE `admin_users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `appointment_services`
--
ALTER TABLE `appointment_services`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `blog_categories`
--
ALTER TABLE `blog_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `contact_info`
--
ALTER TABLE `contact_info`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `faq_categories`
--
ALTER TABLE `faq_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `faq_support`
--
ALTER TABLE `faq_support`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `features`
--
ALTER TABLE `features`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `gallery_categories`
--
ALTER TABLE `gallery_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `gallery_images`
--
ALTER TABLE `gallery_images`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `hero_section`
--
ALTER TABLE `hero_section`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hero_stats`
--
ALTER TABLE `hero_stats`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `home_cta`
--
ALTER TABLE `home_cta`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `home_features`
--
ALTER TABLE `home_features`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `home_hero`
--
ALTER TABLE `home_hero`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `home_stats`
--
ALTER TABLE `home_stats`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `login_history`
--
ALTER TABLE `login_history`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `notification_recipients`
--
ALTER TABLE `notification_recipients`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `offers`
--
ALTER TABLE `offers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `review_comments`
--
ALTER TABLE `review_comments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `review_photos`
--
ALTER TABLE `review_photos`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `service_categories`
--
ALTER TABLE `service_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `social_links`
--
ALTER TABLE `social_links`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stylists`
--
ALTER TABLE `stylists`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `team_members`
--
ALTER TABLE `team_members`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `treatment_categories`
--
ALTER TABLE `treatment_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_notifications`
--
ALTER TABLE `user_notifications`
  MODIFY `notification_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_payment_methods`
--
ALTER TABLE `user_payment_methods`
  MODIFY `payment_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_preferences`
--
ALTER TABLE `user_preferences`
  MODIFY `preference_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_privacy`
--
ALTER TABLE `user_privacy`
  MODIFY `privacy_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_profiles`
--
ALTER TABLE `user_profiles`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_security`
--
ALTER TABLE `user_security`
  MODIFY `security_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`),
  ADD CONSTRAINT `appointments_ibfk_3` FOREIGN KEY (`stylist_id`) REFERENCES `stylists` (`id`);

--
-- Constraints for table `blogs`
--
ALTER TABLE `blogs`
  ADD CONSTRAINT `blogs_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `blog_categories` (`id`);

--
-- Constraints for table `faqs`
--
ALTER TABLE `faqs`
  ADD CONSTRAINT `faqs_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `faq_categories` (`id`);

--
-- Constraints for table `gallery_images`
--
ALTER TABLE `gallery_images`
  ADD CONSTRAINT `gallery_images_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `gallery_categories` (`id`);

--
-- Constraints for table `login_history`
--
ALTER TABLE `login_history`
  ADD CONSTRAINT `login_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `notification_recipients`
--
ALTER TABLE `notification_recipients`
  ADD CONSTRAINT `notification_recipients_ibfk_1` FOREIGN KEY (`notification_id`) REFERENCES `admin_notifications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notification_recipients_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user_profiles` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_user_payment` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`),
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`stylist_id`) REFERENCES `stylists` (`id`);

--
-- Constraints for table `review_comments`
--
ALTER TABLE `review_comments`
  ADD CONSTRAINT `review_comments_ibfk_1` FOREIGN KEY (`review_id`) REFERENCES `reviews` (`id`);

--
-- Constraints for table `review_photos`
--
ALTER TABLE `review_photos`
  ADD CONSTRAINT `review_photos_ibfk_1` FOREIGN KEY (`review_id`) REFERENCES `reviews` (`id`);

--
-- Constraints for table `services`
--
ALTER TABLE `services`
  ADD CONSTRAINT `services_ibfk_1` FOREIGN KEY (`treatment_id`) REFERENCES `treatment_categories` (`id`),
  ADD CONSTRAINT `services_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `service_categories` (`id`);

--
-- Constraints for table `service_categories`
--
ALTER TABLE `service_categories`
  ADD CONSTRAINT `service_categories_ibfk_1` FOREIGN KEY (`treatment_id`) REFERENCES `treatment_categories` (`id`);

--
-- Constraints for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD CONSTRAINT `user_notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_profiles` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_payment_methods`
--
ALTER TABLE `user_payment_methods`
  ADD CONSTRAINT `user_payment_methods_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_profiles` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_preferences`
--
ALTER TABLE `user_preferences`
  ADD CONSTRAINT `user_preferences_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_profiles` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_privacy`
--
ALTER TABLE `user_privacy`
  ADD CONSTRAINT `user_privacy_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_profiles` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_security`
--
ALTER TABLE `user_security`
  ADD CONSTRAINT `user_security_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user_profiles` (`user_id`) ON DELETE CASCADE;
--
-- Database: `tutorial4`
--
CREATE DATABASE IF NOT EXISTS `tutorial4` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `tutorial4`;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `price`, `created_at`) VALUES
(1, 'Water Bottle', 'Hot And Cold Steel Water Bottle', 250.00, '2026-03-29 14:55:41'),
(2, 'Ergonomic School Backpack', 'Water-resistant navy blue bag with padded shoulder straps and 3 compartments.', 1250.00, '2026-03-29 14:57:36'),
(3, 'Geometry Box - Pro', 'Complete set with compass, divider, 15cm ruler, and mechanical pencil.', 299.00, '2026-03-29 14:57:36'),
(4, 'Double-Decker Pencil Case', 'Stylish pink fabric pouch with extra storage for pens and markers.', 180.00, '2026-03-29 14:57:36'),
(5, 'Stainless Steel Water Bottle', 'BPA-free 750ml insulated bottle that keeps water cold for 12 hours.', 450.00, '2026-03-29 14:57:36'),
(6, 'A5 Spiral Notebook (5 Pack)', 'Set of 5 premium 200-page notebooks with high-quality 80GSM paper.', 550.00, '2026-03-29 14:57:36'),
(7, 'Electric Pencil Sharpener', 'Battery-operated heavy-duty sharpener for quick and precise points.', 899.00, '2026-03-29 14:57:36'),
(8, 'Scientific Calculator', 'Advanced 240 functions calculator ideal for high school and college math.', 1150.00, '2026-03-29 14:57:36'),
(9, 'Oxford Dictionary', 'Latest edition paperback dictionary for language and vocabulary building.', 350.00, '2026-03-29 14:57:36'),
(10, 'Gel Pen Set (10 Colors)', 'Smooth-flow gel pens in vibrant colors for art and project work.', 220.00, '2026-03-29 14:57:36'),
(11, 'Lunch Box with Cutlery', 'Microwave-safe leak-proof lunch container with a spoon and fork.', 399.00, '2026-03-29 14:57:36'),
(12, 'Correction Tape (3 Pack)', 'Instant dry correction tape for clean and smudge-free mistakes.', 150.00, '2026-03-29 14:57:36'),
(13, 'Desktop Stationery Organizer', 'Mesh metal holder for pens, sticky notes, and paper clips.', 480.00, '2026-03-29 14:57:36'),
(14, 'USB Rechargeable Desk Lamp', 'LED study lamp with 3 brightness levels and eye protection.', 750.00, '2026-03-29 14:57:36'),
(15, 'Highlighter Set (Pastel)', 'Set of 6 aesthetic pastel highlighters for organized note-taking.', 280.00, '2026-03-29 14:57:36'),
(16, 'Drawing Pad - A3 Size', 'Premium 150GSM thick paper sketchbook for charcoal and watercolor.', 320.00, '2026-03-29 14:57:36'),
(17, 'Magnetic Whiteboard (Small)', '1x1.5 feet portable whiteboard for home study and reminders.', 650.00, '2026-03-29 14:57:36'),
(18, 'Glue Stick Bundle (4 Pack)', 'Non-toxic, washable clear glue sticks for school crafts.', 120.00, '2026-03-29 14:57:36'),
(19, 'Book Covers (Set of 20)', 'Transparent thick plastic covers to protect school textbooks.', 200.00, '2026-03-29 14:57:36'),
(20, 'Sticky Notes Mega Pack', 'Colorful 400-sheet cube for marking important book pages.', 190.00, '2026-03-29 14:57:36'),
(21, 'Back-to-School Combo Kit', 'Mega set including bag, bottle, box, and basic stationery.', 2100.00, '2026-03-29 14:57:36');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `profile_pic` varchar(255) DEFAULT 'default.png'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`, `profile_pic`) VALUES
(1, 'Drashti', 'drashti@beautyhaven.com', 'admin123', '2026-03-29 15:33:30', 'default.png'),
(2, 'Priyanshi_B', 'priyanshi@gmail.com', 'Priyanshi123\r\n', '2026-03-29 15:33:30', 'default.png'),
(3, 'Aarav_Shah', 'aarav.shah@outlook.com', 'aarav@789', '2026-03-29 15:33:30', 'default.png'),
(4, 'Ishani_Mehta', 'ishani.m@yahoo.com', 'ishani2026', '2026-03-29 15:33:30', 'default.png'),
(5, 'Rohan_Patel', 'rohanp@gmail.com', 'rohan123', '2026-03-29 15:33:30', 'default.png'),
(6, 'Anjali_Sharma', 'anjali.s@beautyhaven.in', 'anjali99', '2026-03-29 15:33:30', 'default.png'),
(7, 'Dev_Gajjar', 'dev_gajjar@gmail.com', 'devpass', '2026-03-29 15:33:30', 'default.png'),
(8, 'Kiara_Advani', 'kiara.beauty@icloud.com', 'kiara88', '2026-03-29 15:33:30', 'default.png'),
(9, 'Manav_Joshi', 'manav.j@rediffmail.com', 'manav11', '2026-03-29 15:33:30', 'default.png'),
(10, 'Saniya_Mirza', 'saniya.m@gmail.com', 'saniya55', '2026-03-29 15:33:30', 'default.png'),
(11, 'Raj_Malhotra', 'raj_m@outlook.in', 'rajpass', '2026-03-29 15:33:30', 'default.png'),
(12, 'Sneha_Gupta', 'sneha.g@gmail.com', 'sneha321', '2026-03-29 15:33:30', 'default.png'),
(13, 'Karan_Oberoi', 'karan_o@yahoo.in', 'karan77', '2026-03-29 15:33:30', 'default.png'),
(14, 'Pooja_Vyas', 'pooja.vyas@beautyhaven.org', 'pooja44', '2026-03-29 15:33:30', 'default.png'),
(15, 'Aryan_Khan', 'aryan_k@gmail.com', 'aryan22', '2026-03-29 15:33:30', 'default.png'),
(16, 'Mansi_Thakar', 'mansi_t@gmail.com', 'mansi00', '2026-03-29 15:33:30', 'default.png'),
(17, 'Sahil_Dave', 'sahil_dave@outlook.com', 'sahil88', '2026-03-29 15:33:30', 'default.png'),
(18, 'Nisha_Parmar', 'nisha_p@gmail.com', 'nisha55', '2026-03-29 15:33:30', 'default.png'),
(19, 'Hardik_Pandya', 'hardik.p@cricket.in', 'hardik33', '2026-03-29 15:33:30', 'default.png'),
(20, 'Riya_Soni', 'riya_soni@beautyhaven.net', 'riya11', '2026-03-29 15:33:30', 'default.png');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
--
-- Database: `villagesync`
--
CREATE DATABASE IF NOT EXISTS `villagesync` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `villagesync`;

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'admin', 'admin123', '2026-10-22 13:07:11');

-- --------------------------------------------------------

--
-- Table structure for table `agriculture`
--

CREATE TABLE `agriculture` (
  `id` int NOT NULL,
  `crop_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disease_name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `symptoms` text COLLATE utf8mb4_unicode_ci,
  `remedy` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `agriculture`
--

INSERT INTO `agriculture` (`id`, `crop_name`, `disease_name`, `symptoms`, `remedy`) VALUES
(1, 'ઘઉં', 'લીલી ચપટી', 'પાના પર લીલા જીવડા', 'ઇમિડાક્લોપ્રિડ નો છંટકાવ'),
(2, 'કપાસ', 'ગુલાબી ઈયળ', 'કૂડીમાં છિદ્રો', 'ક્લોરેન્ટ્રાનિલિપ્રોલ'),
(3, 'ટામેટા', 'અંતાનો સડો', 'પાના પર કથ્થઈ ડાઘ', 'મેન્કોઝેબ છંટકાવ'),
(4, 'ડાંગર', 'કરમાવો', 'પાનું પીળું પડે', 'યુરિયા ખાતર'),
(5, 'બટાકા', 'કાળો સડો', 'કંદ કાળો પડે', 'કાર્બેન્ડાઝિમ'),
(6, 'શેરડી', 'લાલ સડો', 'ડંડો લાલ થાય', 'ફંગીસાઇડ'),
(7, 'મગફળી', 'ટિક્કા રોગ', 'પાના પર લીલા ડાઘ', 'કાર્બેન્ડાઝિમ'),
(8, 'તુવેર', 'મોઝેક', 'પાનું સુકાય', 'કીટનાશક'),
(9, 'બાજરી', 'ડાઉની મિલ્ડ્યુ', 'નાના છોડ મરી જાય', 'થાયરમ'),
(10, 'એરંડા', 'પાનું ખાવું', 'ઈયળ પાના ખાય', 'ક્વિનાલફોસ'),
(11, 'જીરું', 'બ્લાઇટ', 'ફૂલ સુકાય', 'મેન્કોઝેબ');

-- --------------------------------------------------------

--
-- Table structure for table `budget`
--

CREATE TABLE `budget` (
  `id` int NOT NULL,
  `project_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `income` decimal(12,2) DEFAULT NULL,
  `expense` decimal(12,2) DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `budget`
--

INSERT INTO `budget` (`id`, `project_name`, `income`, `expense`, `description`, `created_at`) VALUES
(1, 'રસ્તો બનાવવો', 500000.00, 450000.00, 'મુખ્ય રસ્તાનું કામ', '2026-10-22 13:07:11'),
(2, 'સ્ટ્રીટલાઇટ', 150000.00, 120000.00, '50 LED લાઇટ લગાવી', '2026-10-22 13:07:11'),
(3, 'ગટર લાઇન', 200000.00, 180000.00, 'ગટરની સફાઈ', '2026-10-22 13:07:11'),
(4, 'પાણીની ટાંકી', 300000.00, 250000.00, 'નવી ટાંકી બનાવી', '2026-10-22 13:07:11'),
(5, 'પંચાયત ઓફિસ', 100000.00, 80000.00, 'ઓફિસ રિનોવેશન', '2026-10-22 13:07:11'),
(6, 'બગીચો', 50000.00, 40000.00, 'બગીચામાં બેન્ચ', '2026-10-22 13:07:11'),
(7, 'શાળા રિનોવેશન', 250000.00, 200000.00, 'શાળાના રૂમ બનાવ્યા', '2026-10-22 13:07:11'),
(8, 'આરોગ્ય કેમ્પ', 30000.00, 25000.00, 'મફત તપાસ કેમ્પ', '2026-10-22 13:07:11'),
(9, 'કચરા પેટી', 40000.00, 35000.00, 'ગામમાં પેટી મુકી', '2026-10-22 13:07:11'),
(10, 'સીસીટીવી', 120000.00, 100000.00, 'ચોકમાં કેમેરા લગાવ્યા', '2026-10-22 13:07:11'),
(11, 'તળાવ સફાઈ', 80000.00, 75000.00, 'તળાવની સફાઈ કરી', '2026-10-22 13:07:11');

-- --------------------------------------------------------

--
-- Table structure for table `certificates`
--

CREATE TABLE `certificates` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `cert_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purpose` text COLLATE utf8mb4_unicode_ci,
  `status` enum('બાકી','મંજૂર','નામંજૂર') COLLATE utf8mb4_unicode_ci DEFAULT 'બાકી',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `certificates`
--

INSERT INTO `certificates` (`id`, `user_id`, `cert_type`, `purpose`, `status`, `created_at`) VALUES
(1, 1, 'જાતિ પ્રમાણપત્ર', 'કોલેજ એડમિશન માટે', 'મંજૂર', '2026-10-22 13:07:11'),
(2, 2, 'આવક પ્રમાણપત્ર', 'સ્કોલરશિપ માટે', 'બાકી', '2026-10-22 13:07:11'),
(3, 3, 'રહેઠાણ પ્રમાણપત્ર', 'સરકારી નોકરી માટે', 'મંજૂર', '2026-10-22 13:07:11'),
(4, 4, 'જાતિ પ્રમાણપત્ર', 'સ્પર્ધાત્મક પરીક્ષા', 'નામંજૂર', '2026-10-22 13:07:11'),
(5, 5, 'આવક પ્રમાણપત્ર', 'લોન માટે', 'બાકી', '2026-10-22 13:07:11'),
(6, 6, 'રહેઠાણ પ્રમાણપત્ર', 'નવું રાશન કાર્ડ', 'મંજૂર', '2026-10-22 13:07:11'),
(7, 7, 'લગ્ન નોંધણી', 'લગ્ન પ્રમાણપત્ર', 'બાકી', '2026-10-22 13:07:11'),
(8, 8, 'જાતિ પ્રમાણપત્ર', 'એડમિશન', 'મંજૂર', '2026-10-22 13:07:11'),
(9, 9, 'આવક પ્રમાણપત્ર', 'યોજનાનો લાભ', 'બાકી', '2026-10-22 13:07:11'),
(10, 10, 'રહેઠાણ પ્રમાણપત્ર', 'પાસપોર્ટ માટે', '', '2026-10-22 13:07:11'),
(11, 11, 'જાતિ પ્રમાણપત્ર', 'અભ્યાસ માટે', 'મંજૂર', '2026-10-22 13:07:11');

-- --------------------------------------------------------

--
-- Table structure for table `grievances`
--

CREATE TABLE `grievances` (
  `id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `category` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('બાકી','ચાલુ','પૂર્ણ') COLLATE utf8mb4_unicode_ci DEFAULT 'બાકી',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `grievances`
--

INSERT INTO `grievances` (`id`, `user_id`, `category`, `description`, `photo`, `status`, `created_at`) VALUES
(1, 1, 'તૂટેલો રસ્તો', 'મોરવાડા ગામમાં મુખ્ય રસ્તો તૂટી ગયો છે.', NULL, 'બાકી', '2026-10-22 13:07:11'),
(2, 2, 'ગટર', 'રાજકોટમાં ગટર ઉભરાઈ રહી છે.', NULL, 'ચાલુ', '2026-10-22 13:07:11'),
(4, 4, 'સ્ટ્રીટલાઇટ', 'બાવળા ગામમાં સ્ટ્રીટલાઇટ બંધ છે.', NULL, 'બાકી', '2026-10-22 13:07:11'),
(5, 5, 'કચરો', 'સિહોરમાં કચરાના ઢગલા થઈ ગયા છે.', NULL, 'ચાલુ', '2026-10-22 13:07:11'),
(6, 6, 'તૂટેલો રસ્તો', 'ધ્રોલમાં ખાડા પડી ગયા છે.', NULL, 'બાકી', '2026-10-22 13:07:11'),
(7, 7, 'ગટર', 'કેશોદમાં ગટરનું પાણી રસ્તા પર આવે છે.', NULL, 'પૂર્ણ', '2026-10-22 13:07:11'),
(8, 8, 'પાણી', 'કલોલમાં પાણીમાં કીડા છે.', NULL, 'ચાલુ', '2026-10-22 13:07:11'),
(9, 9, 'સ્ટ્રીટલાઇટ', 'પાદરામાં અંધારું છે.', NULL, 'બાકી', '2026-10-22 13:07:11'),
(10, 10, 'અન્ય', 'ખંભાતમાં બજારમાં ગંદકી છે.', NULL, 'બાકી', '2026-10-22 13:07:11'),
(11, 11, 'તૂટેલો રસ્તો', 'નડિયાદમાં રસ્તો ખરાબ છે.', NULL, 'ચાલુ', '2026-10-22 13:07:11'),
(12, 3, 'પાણી', 'મોરવાડા ગામમાં પાણીની અછત છે અને લોકોને પીવા માટે તથા ઘરવપરાશ અને ખેતી માટે પૂરતું પાણી મળતું નથી.', NULL, 'બાકી', '2026-10-22 14:59:33');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` int NOT NULL,
  `poster_id` int DEFAULT NULL,
  `job_title` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `skill` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wage` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `poster_id`, `job_title`, `skill`, `wage`, `phone`, `created_at`) VALUES
(1, 1, 'ઇલેક્ટ્રિશિયન', 'વાયરિંગ', '500', '9876543210', '2026-10-22 13:07:11'),
(2, 2, 'મજૂર', 'બાંધકામ', '400', '9876543211', '2026-10-22 13:07:11'),
(3, 3, 'પ્લમ્બર', 'પાણીની પાઇપ', '600', '9876543212', '2026-10-22 13:07:11'),
(4, 4, 'સુથાર', 'ફર્નિચર', '700', '9876543213', '2026-10-22 13:07:11'),
(5, 5, 'ટ્રેક્ટર ડ્રાઇવર', 'ખેતી', '800', '9876543214', '2026-10-22 13:07:11'),
(6, 6, 'પેઇન્ટર', 'રંગકામ', '550', '9876543215', '2026-10-22 13:07:11'),
(7, 7, 'કારપેન્ટર', 'લાકડાનું કામ', '650', '9876543216', '2026-10-22 13:07:11'),
(8, 8, 'વેલ્ડર', 'લોખંડનું કામ', '750', '9876543217', '2026-10-22 13:07:11'),
(9, 9, 'મિસ્ત્રી', 'ચણતર', '600', '9876543218', '2026-10-22 13:07:11'),
(10, 10, 'માલી', 'બગીચો', '300', '9876543219', '2026-10-22 13:07:11'),
(11, 11, 'ડ્રાઇવર', 'ગાડી ચલાવવી', '450', '9876543220', '2026-10-22 13:07:11');

-- --------------------------------------------------------

--
-- Table structure for table `marketplace`
--

CREATE TABLE `marketplace` (
  `id` int NOT NULL,
  `seller_id` int DEFAULT NULL,
  `item_name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `status` enum('ઉપલબ્ધ','વેચાયું') COLLATE utf8mb4_unicode_ci DEFAULT 'ઉપલબ્ધ',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `marketplace`
--

INSERT INTO `marketplace` (`id`, `seller_id`, `item_name`, `quantity`, `price`, `status`, `created_at`) VALUES
(1, 1, 'ઘઉં', '100 કિલો', 2500.00, 'ઉપલબ્ધ', '2026-10-22 13:07:11'),
(2, 2, 'કપાસ', '50 કિલો', 3500.00, 'ઉપલબ્ધ', '2026-10-22 13:07:11'),
(3, 3, 'ટામેટા', '20 કિલો', 400.00, 'ઉપલબ્ધ', '2026-10-22 13:07:11'),
(4, 4, 'બટાકા', '30 કિલો', 600.00, 'ઉપલબ્ધ', '2026-10-22 13:07:11'),
(5, 5, 'ડાંગર', '200 કિલો', 5000.00, 'ઉપલબ્ધ', '2026-10-22 13:07:11'),
(6, 6, 'શેરડી', '500 કિલો', 1500.00, 'ઉપલબ્ધ', '2026-10-22 13:07:11'),
(7, 7, 'મગફળી', '40 કિલો', 2000.00, 'ઉપલબ્ધ', '2026-10-22 13:07:11'),
(8, 8, 'તુવેર', '60 કિલો', 4500.00, 'ઉપલબ્ધ', '2026-10-22 13:07:11'),
(9, 9, 'બાજરી', '80 કિલો', 1800.00, 'ઉપલબ્ધ', '2026-10-22 13:07:11'),
(10, 10, 'એરંડા', '25 કિલો', 1200.00, 'ઉપલબ્ધ', '2026-10-22 13:07:11'),
(11, 11, 'જીરું', '10 કિલો', 3000.00, 'ઉપલબ્ધ', '2026-10-22 13:07:11');

-- --------------------------------------------------------

--
-- Table structure for table `market_rates`
--

CREATE TABLE `market_rates` (
  `id` int NOT NULL,
  `crop_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price_per_kg` decimal(10,2) DEFAULT NULL,
  `market_name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `market_rates`
--

INSERT INTO `market_rates` (`id`, `crop_name`, `price_per_kg`, `market_name`, `updated_at`) VALUES
(1, 'ઘઉં', 25.50, 'અમરેલી APMC', '2026-10-22 13:07:11'),
(2, 'કપાસ', 720.00, 'રાજકોટ APMC', '2026-10-22 13:07:11'),
(3, 'ટામેટા', 18.00, 'સુરત APMC', '2026-10-22 13:07:11'),
(4, 'બટાકા', 15.00, 'અમદાવાદ APMC', '2026-10-22 13:07:11'),
(5, 'ડાંગર', 32.00, 'ભાવનગર APMC', '2026-10-22 13:07:11'),
(6, 'શેરડી', 3.50, 'જામનગર APMC', '2026-10-22 13:07:11'),
(7, 'મગફળી', 55.00, 'જૂનાગઢ APMC', '2026-10-22 13:07:11'),
(8, 'તુવેર', 80.00, 'ગાંધીનગર APMC', '2026-10-22 13:07:11'),
(9, 'બાજરી', 22.00, 'વડોદરા APMC', '2026-10-22 13:07:11'),
(10, 'એરંડા', 60.00, 'આનંદ APMC', '2026-10-22 13:07:11'),
(11, 'જીરું', 300.00, 'ખેડા APMC', '2026-10-22 13:07:11');

-- --------------------------------------------------------

--
-- Table structure for table `notices`
--

CREATE TABLE `notices` (
  `id` int NOT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` text COLLATE utf8mb4_unicode_ci,
  `posted_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notices`
--

INSERT INTO `notices` (`id`, `title`, `content`, `posted_by`, `created_at`) VALUES
(1, 'ગ્રામ સભા બેઠક', 'આગામી રવિવારે સવારે 10 વાગ્યે ગ્રામ સભા યોજાશે.', 1, '2026-10-22 13:07:11'),
(2, 'રસીકરણ કાર્યક્રમ', 'તા. 25 થી 30 સુધી બાળકો માટે મફત રસીકરણ.', 1, '2026-10-22 13:07:11'),
(3, 'સફાઈ અભિયાન', 'ગામમાં સ્વચ્છતા અભિયાન શરૂ થશે.', 1, '2026-10-22 13:07:11'),
(4, 'પાણી સપ્લાય બંધ', 'મરામતના કારણે 2 દિવસ પાણી બંધ રહેશે.', 1, '2026-10-22 13:07:11'),
(5, 'નવી યોજના', 'પંચાયતમાં નવી સરકારી યોજના શરૂ થઈ છે.', 1, '2026-10-22 13:07:11'),
(6, 'લાઇટ બિલ ભરો', 'વીજળીના બિલ ભરવાની છેલ્લી તારીખ 15મી છે.', 1, '2026-10-22 13:07:11'),
(7, 'રસ્તા મરામત', 'મુખ્ય રસ્તાની મરામત શરૂ થશે.', 1, '2026-10-22 13:07:11'),
(8, 'આરોગ્ય કેમ્પ', 'મફત આરોગ્ય તપાસ કેમ્પ યોજાશે.', 1, '2026-10-22 13:07:11'),
(9, 'પશુ રસીકરણ', 'પશુઓ માટે મફત રસીકરણ શિબિર.', 1, '2026-10-22 13:07:11'),
(10, 'યુવા મેળો', 'ગામમાં યુવા મેળાનું આયોજન.', 1, '2026-10-22 13:07:11');

-- --------------------------------------------------------

--
-- Table structure for table `phc_info`
--

CREATE TABLE `phc_info` (
  `id` int NOT NULL,
  `center_name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `taluka` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `village` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doctor_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `timings` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `medicines_available` text COLLATE utf8mb4_unicode_ci,
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `phc_info`
--

INSERT INTO `phc_info` (`id`, `center_name`, `taluka`, `village`, `doctor_name`, `timings`, `medicines_available`, `phone`) VALUES
(1, 'PHC મોરવાડા', 'અમરેલી', 'મોરવાડા', 'ડૉ. શાહ', '9 AM - 5 PM', 'બધી દવાઓ', '9876500002'),
(2, 'PHC રાજકોટ', 'રાજકોટ', 'રાજકોટ', 'ડૉ. પટેલ', '8 AM - 4 PM', 'ઓઆરએસ, પેરાસિટામોલ', '9876500003'),
(3, 'PHC બારડોલી', 'સુરત', 'બારડોલી', 'ડૉ. મહેતા', '9 AM - 6 PM', 'એન્ટિબાયોટિક', '9876500004'),
(4, 'PHC બાવળા', 'અમદાવાદ', 'બાવળા', 'ડૉ. જોષી', '10 AM - 5 PM', 'ઇન્જેક્શન', '9876500005'),
(5, 'PHC સિહોર', 'ભાવનગર', 'સિહોર', 'ડૉ. ત્રિવેદી', '8 AM - 2 PM', 'ટીટી, પેરાસિટામોલ', '9876500006'),
(6, 'PHC ધ્રોલ', 'જામનગર', 'ધ્રોલ', 'ડૉ. વ્યાસ', '9 AM - 5 PM', 'બધી દવાઓ', '9876500007'),
(7, 'PHC કેશોદ', 'જૂનાગઢ', 'કેશોદ', 'ડૉ. ભટ્ટ', '9 AM - 4 PM', 'પ્રાથમિક સારવાર', '9876500008'),
(8, 'PHC કલોલ', 'ગાંધીનગર', 'કલોલ', 'ડૉ. પંડ્યા', '8 AM - 6 PM', 'ઓઆરએસ', '9876500009'),
(9, 'PHC પાદરા', 'વડોદરા', 'પાદરા', 'ડૉ. ઠાકર', '9 AM - 5 PM', 'એન્ટિબાયોટિક', '9876500010'),
(10, 'PHC ખંભાત', 'આનંદ', 'ખંભાત', 'ડૉ. રાવલ', '10 AM - 4 PM', 'બધી દવાઓ', '9876500011'),
(11, 'PHC નડિયાદ', 'ખેડા', 'નડિયાદ', 'ડૉ. દેસાઈ', '9 AM - 5 PM', 'ઇન્જેક્શન', '9876500012');

-- --------------------------------------------------------

--
-- Table structure for table `schemes`
--

CREATE TABLE `schemes` (
  `id` int NOT NULL,
  `scheme_name` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `eligibility` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schemes`
--

INSERT INTO `schemes` (`id`, `scheme_name`, `category`, `description`, `eligibility`) VALUES
(1, 'પીએમ-કિસાન', 'ખેતી', '₹6000 સહાય', 'નાના ખેડૂતો'),
(2, 'આયુષ્માન ભારત', 'આરોગ્ય', '₹5 લાખ સારવાર', 'ગરીબ પરિવાર'),
(3, 'ઉજ્જવલા યોજના', 'કલ્યાણ', 'મફત ગેસ કનેક્શન', 'BPL મહિલાઓ'),
(4, 'કિસાન ક્રેડિટ કાર્ડ', 'ખેતી', 'સસ્તા દરે લોન', 'ખેડૂતો'),
(5, 'વૃદ્ધાવસ્થા પેન્શન', 'કલ્યાણ', 'માસિક પેન્શન', 'વૃદ્ધો'),
(6, 'સુકન્યા સમૃદ્ધિ', 'કલ્યાણ', 'દીકરી માટે બચત', 'દીકરીના પિતા'),
(7, 'મુદ્રા લોન', 'વ્યાપાર', 'ધંધા માટે લોન', 'નાના વેપારી'),
(8, 'સ્વચ્છ ભારત', 'આરોગ્ય', 'શૌચાલય સહાય', 'BPL પરિવાર'),
(9, 'ફસલ વીમા', 'ખેતી', 'પાક વીમો', 'ખેડૂતો'),
(10, 'પ્રધાનમંત્રી આવાસ', 'કલ્યાણ', 'ઘર બનાવવા સહાય', 'ગરીબ પરિવાર'),
(11, 'શિક્ષા સહાય', 'શિક્ષણ', 'બાળકોના અભ્યાસ માટે', 'વિદ્યાર્થીઓ');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('નાગરિક','પંચાયત') COLLATE utf8mb4_unicode_ci DEFAULT 'નાગરિક',
  `district` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `taluka` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `village` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `phone`, `password`, `role`, `district`, `taluka`, `village`, `created_at`) VALUES
(1, 'રમેશ પટેલ', '9876543210', '123456', 'નાગરિક', 'અમરેલી', 'અમરેલી', 'મોરવાડા', '2026-10-22 13:07:11'),
(2, 'સીતા બહેન', '9876543211', '123456', 'નાગરિક', 'રાજકોટ', 'રાજકોટ', 'રાજકોટ', '2026-10-22 13:07:11'),
(3, 'DRASHTI BORAD', '9874563214', '123456', 'નાગરિક', 'અમરેલી', 'અમરેલી', 'મોરવાડા', '2026-10-22 13:07:11'),
(4, 'મીના બહેન', '9876543213', '123456', 'નાગરિક', 'અમદાવાદ', 'સાણંદ', 'બાવળા', '2026-10-22 13:07:11'),
(5, 'કિરીટ ભાઈ', '9876543214', '123456', 'નાગરિક', 'ભાવનગર', 'ભાવનગર', 'સિહોર', '2026-10-22 13:07:11'),
(6, 'પૂજા બહેન', '9876543215', '123456', 'નાગરિક', 'જામનગર', 'ધ્રોલ', 'ધ્રોલ', '2026-10-22 13:07:11'),
(7, 'અમિત ભાઈ', '9876543216', '123456', 'નાગરિક', 'જૂનાગઢ', 'કેશોદ', 'કેશોદ', '2026-10-22 13:07:11'),
(8, 'રીના બહેન', '9876543217', '123456', 'નાગરિક', 'ગાંધીનગર', 'કલોલ', 'કલોલ', '2026-10-22 13:07:11'),
(9, 'વિજય ભાઈ', '9876543218', '123456', 'નાગરિક', 'વડોદરા', 'પાદરા', 'પાદરા', '2026-10-22 13:07:11'),
(10, 'નીતા બહેન', '9876543219', '123456', 'નાગરિક', 'આનંદ', 'ખંભાત', 'ખંભાત', '2026-10-22 13:07:11'),
(11, 'મહેશ ભાઈ', '9876543220', '123456', 'નાગરિક', 'ખેડા', 'નડિયાદ', 'નડિયાદ', '2026-10-22 13:07:11'),
(12, 'દિનેશ ભાઈ', '9876543221', '123456', 'નાગરિક', 'મહેસાણા', 'વિસનગર', 'વિસનગર', '2026-10-22 13:07:11'),
(13, 'રાજુ ભાઈ', '9876543222', '123456', 'નાગરિક', 'બનાસકાંઠા', 'પાલનપુર', 'પાલનપુર', '2026-10-22 13:07:11'),
(14, '', '', '$2y$10$47AHS/uFfAM8vsusZnafsuSne790VWKj9LqynojDoe2WqSSZ/bUWG', 'નાગરિક', '', '', '', '2026-10-23 02:40:40');

-- --------------------------------------------------------

--
-- Table structure for table `vets`
--

CREATE TABLE `vets` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `taluka` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `village` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `area` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `specialization` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(15) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vets`
--

INSERT INTO `vets` (`id`, `name`, `taluka`, `village`, `area`, `specialization`, `phone`) VALUES
(1, 'ડૉ. પટેલ', 'અમરેલી', 'મોરવાડા', 'અમરેલી', 'પશુ રોગ નિષ્ણાત', '9876500001'),
(2, 'ડૉ. શાહ', 'રાજકોટ', 'રાજકોટ', 'રાજકોટ', 'ગાય-ભેંસ સારવાર', '9876500002'),
(3, 'ડૉ. દેસાઈ', 'સુરત', 'બારડોલી', 'સુરત', 'બકરી-ઘેટાં', '9876500003'),
(4, 'ડૉ. મહેતા', 'અમદાવાદ', 'બાવળા', 'અમદાવાદ', 'પશુ સર્જરી', '9876500004'),
(5, 'ડૉ. જોષી', 'ભાવનગર', 'સિહોર', 'ભાવનગર', 'પશુ આહાર', '9876500005'),
(6, 'ડૉ. ત્રિવેદી', 'જામનગર', 'ધ્રોલ', 'જામનગર', 'પશુ રોગ', '9876500006'),
(7, 'ડૉ. વ્યાસ', 'જૂનાગઢ', 'કેશોદ', 'જૂનાગઢ', 'પશુ સારવાર', '9876500007'),
(8, 'ડૉ. ભટ્ટ', 'ગાંધીનગર', 'કલોલ', 'ગાંધીનગર', 'પશુ નિષ્ણાત', '9876500008'),
(9, 'ડૉ. પંડ્યા', 'વડોદરા', 'પાદરા', 'વડોદરા', 'ગાય સારવાર', '9876500009'),
(10, 'ડૉ. ઠાકર', 'આનંદ', 'ખંભાત', 'આનંદ', 'ભેંસ સારવાર', '9876500010'),
(11, 'ડૉ. રાવલ', 'ખેડા', 'નડિયાદ', 'ખેડા', 'પશુ રોગ', '9876500011');

-- --------------------------------------------------------

--
-- Table structure for table `weather`
--

CREATE TABLE `weather` (
  `id` int NOT NULL,
  `district` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `forecast_date` date DEFAULT NULL,
  `temp_min` int DEFAULT NULL,
  `temp_max` int DEFAULT NULL,
  `weather_condition` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `weather_alert` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `humidity` int DEFAULT NULL,
  `wind_speed` int DEFAULT NULL,
  `rain_chance` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `weather`
--

INSERT INTO `weather` (`id`, `district`, `forecast_date`, `temp_min`, `temp_max`, `weather_condition`, `weather_alert`, `humidity`, `wind_speed`, `rain_chance`) VALUES
(1, 'અમરેલી', '2026-10-22', 24, 35, 'તડકો', 'ગરમી', 60, 10, 0),
(2, 'રાજકોટ', '2026-10-22', 23, 34, 'વાદળ', '', 65, 12, 10),
(3, 'સુરત', '2026-10-22', 26, 33, 'વરસાદ', 'ભારે વરસાદ', 85, 20, 80),
(4, 'અમદાવાદ', '2026-10-22', 25, 37, 'તડકો', '', 50, 15, 0),
(5, 'ભાવનગર', '2026-10-22', 24, 35, 'વાદળ', '', 70, 18, 20),
(6, 'જામનગર', '2026-10-22', 23, 34, 'તડકો', '', 55, 14, 5),
(7, 'જૂનાગઢ', '2026-10-22', 22, 33, 'તડકો', '', 60, 10, 0),
(8, 'ગાંધીનગર', '2026-10-22', 25, 36, 'વાદળ', '', 65, 12, 15),
(9, 'વડોદરા', '2026-10-22', 24, 35, 'તડકો', '', 55, 11, 0),
(10, 'આનંદ', '2026-10-22', 24, 34, 'વાદળ', '', 70, 16, 25),
(11, 'ખેડા', '2026-10-22', 25, 36, 'તડકો', '', 60, 13, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `agriculture`
--
ALTER TABLE `agriculture`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `budget`
--
ALTER TABLE `budget`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `certificates`
--
ALTER TABLE `certificates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `grievances`
--
ALTER TABLE `grievances`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `marketplace`
--
ALTER TABLE `marketplace`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `market_rates`
--
ALTER TABLE `market_rates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notices`
--
ALTER TABLE `notices`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `phc_info`
--
ALTER TABLE `phc_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `schemes`
--
ALTER TABLE `schemes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- Indexes for table `vets`
--
ALTER TABLE `vets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `weather`
--
ALTER TABLE `weather`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `agriculture`
--
ALTER TABLE `agriculture`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `budget`
--
ALTER TABLE `budget`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `certificates`
--
ALTER TABLE `certificates`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `grievances`
--
ALTER TABLE `grievances`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `marketplace`
--
ALTER TABLE `marketplace`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `market_rates`
--
ALTER TABLE `market_rates`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `notices`
--
ALTER TABLE `notices`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `phc_info`
--
ALTER TABLE `phc_info`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `schemes`
--
ALTER TABLE `schemes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `vets`
--
ALTER TABLE `vets`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `weather`
--
ALTER TABLE `weather`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
--
-- Database: `workshop`
--
CREATE DATABASE IF NOT EXISTS `workshop` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `workshop`;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `category_id` int DEFAULT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `discount` tinyint UNSIGNED NOT NULL DEFAULT '0',
  `final_price` decimal(10,2) GENERATED ALWAYS AS (round((`price` - ((`price` * ifnull(`discount`,0)) / 100)),2)) STORED,
  `stock` int DEFAULT '0',
  `description` text,
  `long_description` longtext,
  `image` varchar(255) DEFAULT NULL,
  `gallery_images` json DEFAULT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `category_id`, `brand`, `price`, `discount`, `stock`, `description`, `long_description`, `image`, `gallery_images`, `status`) VALUES
(1, 'Essence Mascara Lash Princess', 1, 'Essence', 9.99, 5, 99, 'The Essence Mascara Lash Princess is a popular mascara known for its volumizing and lengthening effects. Achieve dramatic lashes with this long-lasting and cruelty-free formula.', 'Buy Essence Mascara Lash Princess by Essence. Designed for modern online shoppers, this beauty item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_01.jpg', '[\"uploads/products/gallery/gallery_001.jpg,uploads/products/gallery/gallery_002.jpg,uploads/products/gallery/gallery_003.jpg,uploads/products/gallery/gallery_004.jpg,uploads/products/gallery/gallery_005.jpg\"]', 'Active'),
(2, 'Eyeshadow Palette with Mirror', 1, 'Glamour Beauty', 19.99, 18, 34, 'The Eyeshadow Palette with Mirror offers a versatile range of eyeshadow shades for creating stunning eye looks. With a built-in mirror, it\'s convenient for on-the-go makeup application.', 'Buy Eyeshadow Palette with Mirror by Glamour Beauty. Designed for modern online shoppers, this beauty item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_02.jpg', '[\"uploads/products/gallery/gallery_006.jpg,uploads/products/gallery/gallery_007.jpg,uploads/products/gallery/gallery_008.jpg,uploads/products/gallery/gallery_009.jpg,uploads/products/gallery/gallery_010.jpg,uploads/products/gallery/gallery_011.jpg\"]', 'Active'),
(3, 'Powder Canister', 1, 'Velvet Touch', 14.99, 10, 89, 'The Powder Canister is a finely milled setting powder designed to set makeup and control shine. With a lightweight and translucent formula, it provides a smooth and matte finish.', 'Buy Powder Canister by Velvet Touch. Designed for modern online shoppers, this beauty item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_03.jpg', '[\"uploads/products/gallery/gallery_012.jpg,uploads/products/gallery/gallery_013.jpg,uploads/products/gallery/gallery_014.jpg,uploads/products/gallery/gallery_015.jpg,uploads/products/gallery/gallery_016.jpg\"]', 'Active'),
(4, 'Red Lipstick', 1, 'Chic Cosmetics', 12.99, 0, 91, 'The Red Lipstick is a classic and bold choice for adding a pop of color to your lips. With a creamy and pigmented formula, it provides a vibrant and long-lasting finish.', 'Buy Red Lipstick by Chic Cosmetics. Designed for modern online shoppers, this beauty item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_04.jpg', '[\"uploads/products/gallery/gallery_017.jpg,uploads/products/gallery/gallery_018.jpg,uploads/products/gallery/gallery_019.jpg,uploads/products/gallery/gallery_020.jpg,uploads/products/gallery/gallery_021.jpg,uploads/products/gallery/gallery_022.jpg\"]', 'Active'),
(5, 'Red Nail Polish', 1, 'Nail Couture', 8.99, 5, 79, 'The Red Nail Polish offers a rich and glossy red hue for vibrant and polished nails. With a quick-drying formula, it provides a salon-quality finish at home.', 'Buy Red Nail Polish by Nail Couture. Designed for modern online shoppers, this beauty item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_05.jpg', '[\"uploads/products/gallery/gallery_023.jpg,uploads/products/gallery/gallery_024.jpg,uploads/products/gallery/gallery_025.jpg,uploads/products/gallery/gallery_026.jpg,uploads/products/gallery/gallery_027.jpg\"]', 'Active'),
(6, 'Calvin Klein CK One', 2, 'Calvin Klein', 49.99, 5, 29, 'CK One by Calvin Klein is a classic unisex fragrance, known for its fresh and clean scent. It\'s a versatile fragrance suitable for everyday wear.', 'Buy Calvin Klein CK One by Calvin Klein. Designed for modern online shoppers, this fragrances item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_06.jpg', '[\"uploads/products/gallery/gallery_028.jpg,uploads/products/gallery/gallery_029.jpg,uploads/products/gallery/gallery_030.jpg,uploads/products/gallery/gallery_031.jpg,uploads/products/gallery/gallery_032.jpg,uploads/products/gallery/gallery_033.jpg\"]', 'Active'),
(7, 'Chanel Coco Noir Eau De', 2, 'Chanel', 129.99, 17, 58, 'Coco Noir by Chanel is an elegant and mysterious fragrance, featuring notes of grapefruit, rose, and sandalwood. Perfect for evening occasions.', 'Buy Chanel Coco Noir Eau De by Chanel. Designed for modern online shoppers, this fragrances item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_07.jpg', '[\"uploads/products/gallery/gallery_034.jpg,uploads/products/gallery/gallery_035.jpg,uploads/products/gallery/gallery_036.jpg,uploads/products/gallery/gallery_037.jpg,uploads/products/gallery/gallery_038.jpg\"]', 'Active'),
(8, 'Dior J\'adore', 2, 'Dior', 89.99, 0, 98, 'J\'adore by Dior is a luxurious and floral fragrance, known for its blend of ylang-ylang, rose, and jasmine. It embodies femininity and sophistication.', 'Buy Dior J\'adore by Dior. Designed for modern online shoppers, this fragrances item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_08.jpg', '[\"uploads/products/gallery/gallery_039.jpg,uploads/products/gallery/gallery_040.jpg,uploads/products/gallery/gallery_041.jpg,uploads/products/gallery/gallery_042.jpg,uploads/products/gallery/gallery_043.jpg,uploads/products/gallery/gallery_044.jpg\"]', 'Active'),
(9, 'Dolce Shine Eau de', 2, 'Dolce & Gabbana', 69.99, 5, 4, 'Dolce Shine by Dolce & Gabbana is a vibrant and fruity fragrance, featuring notes of mango, jasmine, and blonde woods. It\'s a joyful and youthful scent.', 'Buy Dolce Shine Eau de by Dolce & Gabbana. Designed for modern online shoppers, this fragrances item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_09.jpg', '[\"uploads/products/gallery/gallery_045.jpg,uploads/products/gallery/gallery_046.jpg,uploads/products/gallery/gallery_047.jpg,uploads/products/gallery/gallery_048.jpg,uploads/products/gallery/gallery_049.jpg\"]', 'Active'),
(10, 'Gucci Bloom Eau de', 2, 'Gucci', 79.99, 14, 91, 'Gucci Bloom by Gucci is a floral and captivating fragrance, with notes of tuberose, jasmine, and Rangoon creeper. It\'s a modern and romantic scent.', 'Buy Gucci Bloom Eau de by Gucci. Designed for modern online shoppers, this fragrances item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_10.jpg', '[\"uploads/products/gallery/gallery_050.jpg,uploads/products/gallery/gallery_051.jpg,uploads/products/gallery/gallery_052.jpg,uploads/products/gallery/gallery_053.jpg,uploads/products/gallery/gallery_054.jpg,uploads/products/gallery/gallery_055.jpg\"]', 'Active'),
(11, 'Annibale Colombo Bed', 3, 'Annibale Colombo', 1899.99, 9, 88, 'The Annibale Colombo Bed is a luxurious and elegant bed frame, crafted with high-quality materials for a comfortable and stylish bedroom.', 'Buy Annibale Colombo Bed by Annibale Colombo. Designed for modern online shoppers, this furniture item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_11.jpg', '[\"uploads/products/gallery/gallery_056.jpg,uploads/products/gallery/gallery_057.jpg,uploads/products/gallery/gallery_058.jpg,uploads/products/gallery/gallery_059.jpg,uploads/products/gallery/gallery_060.jpg\"]', 'Active'),
(12, 'Annibale Colombo Sofa', 3, 'Annibale Colombo', 2499.99, 0, 60, 'The Annibale Colombo Sofa is a sophisticated and comfortable seating option, featuring exquisite design and premium upholstery for your living room.', 'Buy Annibale Colombo Sofa by Annibale Colombo. Designed for modern online shoppers, this furniture item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_12.jpg', '[\"uploads/products/gallery/gallery_061.jpg,uploads/products/gallery/gallery_062.jpg,uploads/products/gallery/gallery_063.jpg,uploads/products/gallery/gallery_064.jpg,uploads/products/gallery/gallery_065.jpg,uploads/products/gallery/gallery_066.jpg\"]', 'Active'),
(13, 'Bedside Table African Cherry', 3, 'Furniture Co.', 299.99, 19, 64, 'The Bedside Table in African Cherry is a stylish and functional addition to your bedroom, providing convenient storage space and a touch of elegance.', 'Buy Bedside Table African Cherry by Furniture Co.. Designed for modern online shoppers, this furniture item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_13.jpg', '[\"uploads/products/gallery/gallery_067.jpg,uploads/products/gallery/gallery_068.jpg,uploads/products/gallery/gallery_069.jpg,uploads/products/gallery/gallery_070.jpg,uploads/products/gallery/gallery_071.jpg\"]', 'Active'),
(14, 'Knoll Saarinen Executive Conference Chair', 3, 'Knoll', 499.99, 5, 26, 'The Knoll Saarinen Executive Conference Chair is a modern and ergonomic chair, perfect for your office or conference room with its timeless design.', 'Buy Knoll Saarinen Executive Conference Chair by Knoll. Designed for modern online shoppers, this furniture item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_14.jpg', '[\"uploads/products/gallery/gallery_072.jpg,uploads/products/gallery/gallery_073.jpg,uploads/products/gallery/gallery_074.jpg,uploads/products/gallery/gallery_075.jpg,uploads/products/gallery/gallery_076.jpg,uploads/products/gallery/gallery_077.jpg\"]', 'Active'),
(15, 'Wooden Bathroom Sink With Mirror', 3, 'Bath Trends', 799.99, 9, 7, 'The Wooden Bathroom Sink with Mirror is a unique and stylish addition to your bathroom, featuring a wooden sink countertop and a matching mirror.', 'Buy Wooden Bathroom Sink With Mirror by Bath Trends. Designed for modern online shoppers, this furniture item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_15.jpg', '[\"uploads/products/gallery/gallery_078.jpg,uploads/products/gallery/gallery_079.jpg,uploads/products/gallery/gallery_080.jpg,uploads/products/gallery/gallery_081.jpg,uploads/products/gallery/gallery_082.jpg\"]', 'Active'),
(16, 'Apple', 4, 'Generic', 1.99, 0, 8, 'Fresh and crisp apples, perfect for snacking or incorporating into various recipes.', 'Buy Apple by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_16.jpg', '[\"uploads/products/gallery/gallery_083.jpg,uploads/products/gallery/gallery_084.jpg,uploads/products/gallery/gallery_085.jpg,uploads/products/gallery/gallery_086.jpg,uploads/products/gallery/gallery_087.jpg,uploads/products/gallery/gallery_088.jpg\"]', 'Active'),
(17, 'Beef Steak', 4, 'Generic', 12.99, 10, 86, 'High-quality beef steak, great for grilling or cooking to your preferred level of doneness.', 'Buy Beef Steak by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_17.jpg', '[\"uploads/products/gallery/gallery_089.jpg,uploads/products/gallery/gallery_090.jpg,uploads/products/gallery/gallery_091.jpg,uploads/products/gallery/gallery_092.jpg,uploads/products/gallery/gallery_093.jpg\"]', 'Active'),
(18, 'Cat Food', 4, 'Generic', 8.99, 5, 46, 'Nutritious cat food formulated to meet the dietary needs of your feline friend.', 'Buy Cat Food by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_18.jpg', '[\"uploads/products/gallery/gallery_094.jpg,uploads/products/gallery/gallery_095.jpg,uploads/products/gallery/gallery_096.jpg,uploads/products/gallery/gallery_097.jpg,uploads/products/gallery/gallery_098.jpg,uploads/products/gallery/gallery_099.jpg\"]', 'Active'),
(19, 'Chicken Meat', 4, 'Generic', 9.99, 5, 97, 'Fresh and tender chicken meat, suitable for various culinary preparations.', 'Buy Chicken Meat by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_19.jpg', '[\"uploads/products/gallery/gallery_100.jpg,uploads/products/gallery/gallery_101.jpg,uploads/products/gallery/gallery_102.jpg,uploads/products/gallery/gallery_103.jpg,uploads/products/gallery/gallery_104.jpg\"]', 'Active'),
(20, 'Cooking Oil', 4, 'Generic', 4.99, 0, 10, 'Versatile cooking oil suitable for frying, sautéing, and various culinary applications.', 'Buy Cooking Oil by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_20.jpg', '[\"uploads/products/gallery/gallery_105.jpg,uploads/products/gallery/gallery_106.jpg,uploads/products/gallery/gallery_107.jpg,uploads/products/gallery/gallery_108.jpg,uploads/products/gallery/gallery_109.jpg,uploads/products/gallery/gallery_110.jpg\"]', 'Active'),
(21, 'Cucumber', 4, 'Generic', 1.49, 5, 84, 'Crisp and hydrating cucumbers, ideal for salads, snacks, or as a refreshing side.', 'Buy Cucumber by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_21.jpg', '[\"uploads/products/gallery/gallery_111.jpg,uploads/products/gallery/gallery_112.jpg,uploads/products/gallery/gallery_113.jpg,uploads/products/gallery/gallery_114.jpg,uploads/products/gallery/gallery_115.jpg\"]', 'Active'),
(22, 'Dog Food', 4, 'Generic', 10.99, 10, 71, 'Specially formulated dog food designed to provide essential nutrients for your canine companion.', 'Buy Dog Food by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_22.jpg', '[\"uploads/products/gallery/gallery_116.jpg,uploads/products/gallery/gallery_117.jpg,uploads/products/gallery/gallery_118.jpg,uploads/products/gallery/gallery_119.jpg,uploads/products/gallery/gallery_120.jpg,uploads/products/gallery/gallery_121.jpg\"]', 'Active'),
(23, 'Eggs', 4, 'Generic', 2.99, 5, 9, 'Fresh eggs, a versatile ingredient for baking, cooking, or breakfast.', 'Buy Eggs by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_23.jpg', '[\"uploads/products/gallery/gallery_122.jpg,uploads/products/gallery/gallery_123.jpg,uploads/products/gallery/gallery_124.jpg,uploads/products/gallery/gallery_125.jpg,uploads/products/gallery/gallery_126.jpg\"]', 'Active'),
(24, 'Fish Steak', 4, 'Generic', 14.99, 0, 74, 'Quality fish steak, suitable for grilling, baking, or pan-searing.', 'Buy Fish Steak by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_24.jpg', '[\"uploads/products/gallery/gallery_127.jpg,uploads/products/gallery/gallery_128.jpg,uploads/products/gallery/gallery_129.jpg,uploads/products/gallery/gallery_130.jpg,uploads/products/gallery/gallery_131.jpg,uploads/products/gallery/gallery_132.jpg\"]', 'Active'),
(25, 'Green Bell Pepper', 4, 'Generic', 1.29, 5, 33, 'Fresh and vibrant green bell pepper, perfect for adding color and flavor to your dishes.', 'Buy Green Bell Pepper by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_25.jpg', '[\"uploads/products/gallery/gallery_133.jpg,uploads/products/gallery/gallery_134.jpg,uploads/products/gallery/gallery_135.jpg,uploads/products/gallery/gallery_136.jpg,uploads/products/gallery/gallery_137.jpg\"]', 'Active'),
(26, 'Green Chili Pepper', 4, 'Generic', 0.99, 5, 3, 'Spicy green chili pepper, ideal for adding heat to your favorite recipes.', 'Buy Green Chili Pepper by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_26.jpg', '[\"uploads/products/gallery/gallery_138.jpg,uploads/products/gallery/gallery_139.jpg,uploads/products/gallery/gallery_140.jpg,uploads/products/gallery/gallery_141.jpg,uploads/products/gallery/gallery_142.jpg,uploads/products/gallery/gallery_143.jpg\"]', 'Active'),
(27, 'Honey Jar', 4, 'Generic', 6.99, 5, 34, 'Pure and natural honey in a convenient jar, perfect for sweetening beverages or drizzling over food.', 'Buy Honey Jar by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_27.jpg', '[\"uploads/products/gallery/gallery_144.jpg,uploads/products/gallery/gallery_145.jpg,uploads/products/gallery/gallery_146.jpg,uploads/products/gallery/gallery_147.jpg,uploads/products/gallery/gallery_148.jpg\"]', 'Active'),
(28, 'Ice Cream', 4, 'Generic', 5.49, 0, 27, 'Creamy and delicious ice cream, available in various flavors for a delightful treat.', 'Buy Ice Cream by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_28.jpg', '[\"uploads/products/gallery/gallery_149.jpg,uploads/products/gallery/gallery_150.jpg,uploads/products/gallery/gallery_151.jpg,uploads/products/gallery/gallery_152.jpg,uploads/products/gallery/gallery_153.jpg,uploads/products/gallery/gallery_154.jpg\"]', 'Active'),
(29, 'Juice', 4, 'Generic', 3.99, 5, 50, 'Refreshing fruit juice, packed with vitamins and great for staying hydrated.', 'Buy Juice by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_29.jpg', '[\"uploads/products/gallery/gallery_155.jpg,uploads/products/gallery/gallery_156.jpg,uploads/products/gallery/gallery_157.jpg,uploads/products/gallery/gallery_158.jpg,uploads/products/gallery/gallery_159.jpg\"]', 'Active'),
(30, 'Kiwi', 4, 'Generic', 2.49, 5, 99, 'Nutrient-rich kiwi, perfect for snacking or adding a tropical twist to your dishes.', 'Buy Kiwi by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_30.jpg', '[\"uploads/products/gallery/gallery_160.jpg,uploads/products/gallery/gallery_161.jpg,uploads/products/gallery/gallery_162.jpg,uploads/products/gallery/gallery_163.jpg,uploads/products/gallery/gallery_164.jpg,uploads/products/gallery/gallery_165.jpg\"]', 'Active'),
(31, 'Lemon', 4, 'Generic', 0.79, 5, 31, 'Zesty and tangy lemons, versatile for cooking, baking, or making refreshing beverages.', 'Buy Lemon by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_31.jpg', '[\"uploads/products/gallery/gallery_166.jpg,uploads/products/gallery/gallery_167.jpg,uploads/products/gallery/gallery_168.jpg,uploads/products/gallery/gallery_169.jpg,uploads/products/gallery/gallery_170.jpg\"]', 'Active'),
(32, 'Milk', 4, 'Generic', 3.49, 0, 27, 'Fresh and nutritious milk, a staple for various recipes and daily consumption.', 'Buy Milk by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_32.jpg', '[\"uploads/products/gallery/gallery_171.jpg,uploads/products/gallery/gallery_172.jpg,uploads/products/gallery/gallery_173.jpg,uploads/products/gallery/gallery_174.jpg,uploads/products/gallery/gallery_175.jpg,uploads/products/gallery/gallery_176.jpg\"]', 'Active'),
(33, 'Mulberry', 4, 'Generic', 4.99, 5, 99, 'Sweet and juicy mulberries, perfect for snacking or adding to desserts and cereals.', 'Buy Mulberry by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_33.jpg', '[\"uploads/products/gallery/gallery_177.jpg,uploads/products/gallery/gallery_178.jpg,uploads/products/gallery/gallery_179.jpg,uploads/products/gallery/gallery_180.jpg,uploads/products/gallery/gallery_181.jpg\"]', 'Active'),
(34, 'Nescafe Coffee', 4, 'Generic', 7.99, 5, 57, 'Quality coffee from Nescafe, available in various blends for a rich and satisfying cup.', 'Buy Nescafe Coffee by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_34.jpg', '[\"uploads/products/gallery/gallery_182.jpg,uploads/products/gallery/gallery_183.jpg,uploads/products/gallery/gallery_184.jpg,uploads/products/gallery/gallery_185.jpg,uploads/products/gallery/gallery_186.jpg,uploads/products/gallery/gallery_187.jpg\"]', 'Active'),
(35, 'Potatoes', 4, 'Generic', 2.29, 5, 13, 'Versatile and starchy potatoes, great for roasting, mashing, or as a side dish.', 'Buy Potatoes by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_35.jpg', '[\"uploads/products/gallery/gallery_188.jpg,uploads/products/gallery/gallery_189.jpg,uploads/products/gallery/gallery_190.jpg,uploads/products/gallery/gallery_191.jpg,uploads/products/gallery/gallery_192.jpg\"]', 'Active'),
(36, 'Protein Powder', 4, 'Generic', 19.99, 0, 80, 'Nutrient-packed protein powder, ideal for supplementing your diet with essential proteins.', 'Buy Protein Powder by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_36.jpg', '[\"uploads/products/gallery/gallery_193.jpg,uploads/products/gallery/gallery_194.jpg,uploads/products/gallery/gallery_195.jpg,uploads/products/gallery/gallery_196.jpg,uploads/products/gallery/gallery_197.jpg,uploads/products/gallery/gallery_198.jpg\"]', 'Active'),
(37, 'Red Onions', 4, 'Generic', 1.99, 5, 82, 'Flavorful and aromatic red onions, perfect for adding depth to your savory dishes.', 'Buy Red Onions by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_37.jpg', '[\"uploads/products/gallery/gallery_199.jpg,uploads/products/gallery/gallery_200.jpg,uploads/products/gallery/gallery_201.jpg,uploads/products/gallery/gallery_202.jpg,uploads/products/gallery/gallery_203.jpg\"]', 'Active'),
(38, 'Rice', 4, 'Generic', 5.99, 5, 59, 'High-quality rice, a staple for various cuisines and a versatile base for many dishes.', 'Buy Rice by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_38.jpg', '[\"uploads/products/gallery/gallery_204.jpg,uploads/products/gallery/gallery_205.jpg,uploads/products/gallery/gallery_206.jpg,uploads/products/gallery/gallery_207.jpg,uploads/products/gallery/gallery_208.jpg,uploads/products/gallery/gallery_209.jpg\"]', 'Active'),
(39, 'Soft Drinks', 4, 'Generic', 1.99, 5, 53, 'Assorted soft drinks in various flavors, perfect for refreshing beverages.', 'Buy Soft Drinks by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_39.jpg', '[\"uploads/products/gallery/gallery_210.jpg,uploads/products/gallery/gallery_211.jpg,uploads/products/gallery/gallery_212.jpg,uploads/products/gallery/gallery_213.jpg,uploads/products/gallery/gallery_214.jpg\"]', 'Active'),
(40, 'Strawberry', 4, 'Generic', 3.99, 0, 46, 'Sweet and succulent strawberries, great for snacking, desserts, or blending into smoothies.', 'Buy Strawberry by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_40.jpg', '[\"uploads/products/gallery/gallery_215.jpg,uploads/products/gallery/gallery_216.jpg,uploads/products/gallery/gallery_217.jpg,uploads/products/gallery/gallery_218.jpg,uploads/products/gallery/gallery_219.jpg,uploads/products/gallery/gallery_220.jpg\"]', 'Active'),
(41, 'Tissue Paper Box', 4, 'Generic', 2.49, 5, 86, 'Convenient tissue paper box for everyday use, providing soft and absorbent tissues.', 'Buy Tissue Paper Box by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_41.jpg', '[\"uploads/products/gallery/gallery_221.jpg,uploads/products/gallery/gallery_222.jpg,uploads/products/gallery/gallery_223.jpg,uploads/products/gallery/gallery_224.jpg,uploads/products/gallery/gallery_225.jpg\"]', 'Active'),
(42, 'Water', 4, 'Generic', 0.99, 5, 53, 'Pure and refreshing bottled water, essential for staying hydrated throughout the day.', 'Buy Water by Generic. Designed for modern online shoppers, this groceries item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_42.jpg', '[\"uploads/products/gallery/gallery_226.jpg,uploads/products/gallery/gallery_227.jpg,uploads/products/gallery/gallery_228.jpg,uploads/products/gallery/gallery_229.jpg,uploads/products/gallery/gallery_230.jpg,uploads/products/gallery/gallery_231.jpg\"]', 'Active'),
(43, 'Decoration Swing', 5, 'Generic', 59.99, 10, 47, 'The Decoration Swing is a charming addition to your home decor. Crafted with intricate details, it adds a touch of elegance and whimsy to any room.', 'Buy Decoration Swing by Generic. Designed for modern online shoppers, this home-decoration item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_43.jpg', '[\"uploads/products/gallery/gallery_232.jpg,uploads/products/gallery/gallery_233.jpg,uploads/products/gallery/gallery_234.jpg,uploads/products/gallery/gallery_235.jpg,uploads/products/gallery/gallery_236.jpg\"]', 'Active'),
(44, 'Family Tree Photo Frame', 5, 'Generic', 29.99, 0, 77, 'The Family Tree Photo Frame is a sentimental and stylish way to display your cherished family memories. With multiple photo slots, it tells the story of your loved ones.', 'Buy Family Tree Photo Frame by Generic. Designed for modern online shoppers, this home-decoration item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_44.jpg', '[\"uploads/products/gallery/gallery_237.jpg,uploads/products/gallery/gallery_238.jpg,uploads/products/gallery/gallery_239.jpg,uploads/products/gallery/gallery_240.jpg,uploads/products/gallery/gallery_241.jpg,uploads/products/gallery/gallery_242.jpg\"]', 'Active'),
(45, 'House Showpiece Plant', 5, 'Generic', 39.99, 7, 28, 'The House Showpiece Plant is an artificial plant that brings a touch of nature to your home without the need for maintenance. It adds greenery and style to any space.', 'Buy House Showpiece Plant by Generic. Designed for modern online shoppers, this home-decoration item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_45.jpg', '[\"uploads/products/gallery/gallery_243.jpg,uploads/products/gallery/gallery_244.jpg,uploads/products/gallery/gallery_245.jpg,uploads/products/gallery/gallery_246.jpg,uploads/products/gallery/gallery_247.jpg\"]', 'Active'),
(46, 'Plant Pot', 5, 'Generic', 14.99, 7, 59, 'The Plant Pot is a stylish container for your favorite plants. With a sleek design, it complements your indoor or outdoor garden, adding a modern touch to your plant display.', 'Buy Plant Pot by Generic. Designed for modern online shoppers, this home-decoration item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_46.jpg', '[\"uploads/products/gallery/gallery_248.jpg,uploads/products/gallery/gallery_249.jpg,uploads/products/gallery/gallery_250.jpg,uploads/products/gallery/gallery_251.jpg,uploads/products/gallery/gallery_252.jpg,uploads/products/gallery/gallery_253.jpg\"]', 'Active'),
(47, 'Table Lamp', 5, 'Generic', 49.99, 7, 9, 'The Table Lamp is a functional and decorative lighting solution for your living space. With a modern design, it provides both ambient and task lighting, enhancing the atmosphere.', 'Buy Table Lamp by Generic. Designed for modern online shoppers, this home-decoration item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_47.jpg', '[\"uploads/products/gallery/gallery_254.jpg,uploads/products/gallery/gallery_255.jpg,uploads/products/gallery/gallery_256.jpg,uploads/products/gallery/gallery_257.jpg,uploads/products/gallery/gallery_258.jpg\"]', 'Active'),
(48, 'Bamboo Spatula', 6, 'Generic', 7.99, 0, 37, 'The Bamboo Spatula is a versatile kitchen tool made from eco-friendly bamboo. Ideal for flipping, stirring, and serving various dishes.', 'Buy Bamboo Spatula by Generic. Designed for modern online shoppers, this kitchen-accessories item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_48.jpg', '[\"uploads/products/gallery/gallery_259.jpg,uploads/products/gallery/gallery_260.jpg,uploads/products/gallery/gallery_261.jpg,uploads/products/gallery/gallery_262.jpg,uploads/products/gallery/gallery_263.jpg,uploads/products/gallery/gallery_264.jpg\"]', 'Active'),
(49, 'Black Aluminium Cup', 6, 'Generic', 5.99, 5, 75, 'The Black Aluminium Cup is a stylish and durable cup suitable for both hot and cold beverages. Its sleek black design adds a modern touch to your drinkware collection.', 'Buy Black Aluminium Cup by Generic. Designed for modern online shoppers, this kitchen-accessories item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_49.jpg', '[\"uploads/products/gallery/gallery_265.jpg,uploads/products/gallery/gallery_266.jpg,uploads/products/gallery/gallery_267.jpg,uploads/products/gallery/gallery_268.jpg,uploads/products/gallery/gallery_269.jpg\"]', 'Active'),
(50, 'Black Whisk', 6, 'Generic', 9.99, 5, 73, 'The Black Whisk is a kitchen essential for whisking and beating ingredients. Its ergonomic handle and sleek design make it a practical and stylish tool.', 'Buy Black Whisk by Generic. Designed for modern online shoppers, this kitchen-accessories item offers reliable quality, practical value, and fast delivery support.', 'uploads/products/main/product_50.jpg', '[\"uploads/products/gallery/gallery_270.jpg,uploads/products/gallery/gallery_271.jpg,uploads/products/gallery/gallery_272.jpg,uploads/products/gallery/gallery_273.jpg,uploads/products/gallery/gallery_274.jpg,uploads/products/gallery/gallery_275.jpg\"]', 'Active'),
(51, 'Foundation', 1, 'Lakme', 450.00, 10, 90, 'All Shades of Your Skin', NULL, 'uploads/products/main/69bcd7ed8f736P1.png', '[\"uploads/products/gallery/69bcd7ed8f73cP1.png\"]', 'Active'),
(52, 'Compact', 1, 'Lakme', 400.00, 10, 75, 'All Shades of Your Skin', 'All Shades of Your Skin', 'uploads/products/main/69bcd8d6605bbP2.png', '[\"uploads/products/gallery/69bcd8d6605c0P2.png\"]', 'Active');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
