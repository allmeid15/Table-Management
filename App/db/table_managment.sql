-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 11, 2025 at 10:03 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `table_managment`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Ushqim'),
(2, 'Pije'),
(3, 'Embelsire');

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `price` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `table_id` bigint UNSIGNED DEFAULT NULL,
  `status` enum('open','closed') NOT NULL DEFAULT 'open',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `table_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'open', '2025-06-19 08:04:16', '2025-06-19 08:04:16'),
(2, 1, 1, 'open', '2025-06-21 06:36:24', '2025-06-21 06:36:24'),
(3, 1, NULL, 'open', '2025-06-21 07:01:28', '2025-06-21 07:01:28'),
(4, 1, 1, 'open', '2025-06-21 09:28:55', '2025-06-21 09:28:55'),
(5, 1, 1, 'open', '2025-06-21 10:36:55', '2025-06-21 10:36:55'),
(6, 1, 1, 'open', '2025-06-21 11:23:49', '2025-06-21 11:23:49'),
(7, 1, 4, 'closed', '2025-06-21 11:33:02', '2025-06-24 11:42:13'),
(8, 1, 4, 'closed', '2025-06-21 11:37:06', '2025-06-25 10:08:20'),
(9, 1, 3, 'open', '2025-06-21 11:43:28', '2025-06-21 11:43:28'),
(10, 1, 3, 'open', '2025-06-21 11:43:32', '2025-06-21 11:43:32'),
(11, 1, 3, 'open', '2025-06-21 11:45:38', '2025-06-21 11:45:38'),
(12, 1, 3, 'open', '2025-06-21 11:47:22', '2025-06-21 11:47:22'),
(13, 1, 4, 'closed', '2025-06-21 11:47:36', '2025-06-25 10:08:27'),
(14, 1, 4, 'open', '2025-06-21 11:47:43', '2025-06-21 11:47:43'),
(15, 1, 4, 'open', '2025-06-21 11:48:36', '2025-06-21 11:48:36'),
(16, 1, 4, 'open', '2025-06-21 11:48:46', '2025-06-21 11:48:46'),
(17, 1, 4, 'open', '2025-06-21 11:49:32', '2025-06-21 11:49:32'),
(18, 1, 4, 'open', '2025-06-21 11:49:41', '2025-06-21 11:49:41'),
(19, 1, 4, 'open', '2025-06-21 11:50:43', '2025-06-21 11:50:43'),
(20, 1, 4, 'open', '2025-06-21 11:50:48', '2025-06-21 11:50:48'),
(21, 1, 4, 'open', '2025-06-21 11:51:07', '2025-06-21 11:51:07'),
(22, 1, 4, 'open', '2025-06-21 11:51:18', '2025-06-21 11:51:18'),
(23, 1, 4, 'open', '2025-06-21 11:53:30', '2025-06-21 11:53:30'),
(24, 1, 4, 'open', '2025-06-21 11:53:58', '2025-06-21 11:53:58'),
(25, 1, 4, 'open', '2025-06-21 11:55:35', '2025-06-21 11:55:35'),
(26, 1, 3, 'open', '2025-06-21 11:55:42', '2025-06-21 11:55:42'),
(27, 1, 4, 'open', '2025-06-21 11:55:54', '2025-06-21 11:55:54'),
(28, 1, 4, 'open', '2025-06-21 11:56:02', '2025-06-21 11:56:02'),
(29, 1, 4, 'open', '2025-06-21 11:56:20', '2025-06-21 11:56:20'),
(30, 1, 4, 'open', '2025-06-21 11:57:12', '2025-06-21 11:57:12'),
(31, 1, 4, 'open', '2025-06-21 11:58:05', '2025-06-21 11:58:05'),
(32, 1, 4, 'open', '2025-06-21 11:59:51', '2025-06-21 11:59:51'),
(33, 1, 4, 'open', '2025-06-21 12:01:56', '2025-06-21 12:01:56'),
(34, 1, 4, 'open', '2025-06-21 12:02:07', '2025-06-21 12:02:07'),
(35, 1, 4, 'open', '2025-06-21 12:02:34', '2025-06-21 12:02:34'),
(36, 1, 5, 'closed', '2025-06-22 05:58:48', '2025-06-25 15:03:34'),
(37, 1, 4, 'open', '2025-06-22 06:12:58', '2025-06-22 06:12:58'),
(38, 1, 2, 'open', '2025-06-23 05:57:05', '2025-06-23 05:57:05'),
(39, 1, 1, 'closed', '2025-06-23 06:02:39', '2025-06-23 06:02:39'),
(40, 1, 2, 'closed', '2025-06-23 06:05:20', '2025-06-23 06:05:20'),
(41, 1, 2, 'closed', '2025-06-23 06:57:47', '2025-06-23 06:57:47'),
(42, 1, 5, 'closed', '2025-06-23 06:58:22', '2025-06-23 06:58:22'),
(43, 1, 5, 'closed', '2025-06-23 07:00:55', '2025-06-25 15:03:55'),
(44, 1, 4, 'open', '2025-06-23 07:01:31', '2025-06-23 07:01:31'),
(45, 1, 3, 'open', '2025-06-23 07:25:57', '2025-06-23 07:25:57'),
(46, 1, 2, 'closed', '2025-06-23 07:26:39', '2025-06-23 07:26:39'),
(47, 1, 1, 'open', '2025-06-23 07:27:54', '2025-06-23 07:27:54'),
(48, 1, 1, 'closed', '2025-06-23 07:28:07', '2025-06-23 07:28:07'),
(49, 1, 1, 'open', '2025-06-23 07:29:19', '2025-06-23 07:29:19'),
(50, 1, 2, 'open', '2025-06-23 07:38:03', '2025-06-23 07:38:03'),
(51, 1, 2, 'closed', '2025-06-23 07:38:26', '2025-06-23 07:38:26'),
(52, 1, 1, 'closed', '2025-06-23 07:39:30', '2025-06-23 07:39:30'),
(53, 1, 1, 'closed', '2025-06-23 07:41:41', '2025-06-23 07:41:41'),
(54, 1, 1, 'closed', '2025-06-23 07:44:46', '2025-06-23 07:44:46'),
(55, 1, 1, 'open', '2025-06-23 07:52:20', '2025-06-23 07:52:20'),
(56, 1, 5, 'open', '2025-06-23 08:08:46', '2025-06-23 08:08:46'),
(57, 1, 5, 'open', '2025-06-23 08:11:38', '2025-06-23 08:11:38'),
(58, 1, 2, 'open', '2025-06-23 08:13:51', '2025-06-23 08:13:51'),
(59, 1, 2, 'open', '2025-06-23 08:16:14', '2025-06-23 08:16:14'),
(60, 1, 1, 'open', '2025-06-23 08:18:22', '2025-06-23 08:18:22'),
(61, 1, 5, 'open', '2025-06-23 08:32:30', '2025-06-23 08:32:30'),
(62, 1, 5, 'open', '2025-06-23 08:33:03', '2025-06-23 08:33:03'),
(63, 1, 5, 'open', '2025-06-23 08:38:01', '2025-06-23 08:38:01'),
(64, 1, 5, 'open', '2025-06-23 08:40:25', '2025-06-23 08:40:25'),
(65, 1, 5, 'open', '2025-06-23 08:54:08', '2025-06-23 08:54:08'),
(66, 1, 5, 'open', '2025-06-23 08:55:03', '2025-06-23 08:55:03'),
(67, 1, 3, 'open', '2025-06-23 08:55:33', '2025-06-23 08:55:33'),
(68, 1, 4, 'open', '2025-06-23 08:57:02', '2025-06-23 08:57:02'),
(69, 1, 5, 'open', '2025-06-23 09:24:56', '2025-06-23 09:24:56'),
(70, 1, 5, 'open', '2025-06-23 09:30:43', '2025-06-23 09:30:43'),
(71, 1, 5, 'closed', '2025-06-23 09:39:11', '2025-06-23 09:39:11'),
(72, 1, 5, 'open', '2025-06-23 09:42:22', '2025-06-23 09:42:22'),
(73, 1, 5, 'open', '2025-06-23 09:47:21', '2025-06-23 09:47:21'),
(74, 1, 5, 'open', '2025-06-23 09:54:11', '2025-06-23 09:54:11'),
(75, 1, 5, 'open', '2025-06-23 10:00:34', '2025-06-23 10:00:34'),
(76, 1, 5, 'open', '2025-06-23 10:03:31', '2025-06-23 10:03:31'),
(77, 1, 5, 'closed', '2025-06-23 10:03:55', '2025-06-23 10:03:55'),
(78, 1, 5, 'open', '2025-06-23 10:09:47', '2025-06-23 10:09:47'),
(79, 1, 3, 'open', '2025-06-23 10:10:08', '2025-06-23 10:10:08'),
(80, 1, 2, 'closed', '2025-06-23 10:12:02', '2025-06-23 10:12:02'),
(81, 1, 5, 'open', '2025-06-23 10:20:16', '2025-06-23 10:20:16'),
(82, 1, 6, 'open', '2025-06-23 20:14:16', '2025-06-23 20:14:16'),
(83, 2, 1, 'closed', '2025-06-24 05:47:42', '2025-06-24 05:47:42'),
(84, 2, 4, 'open', '2025-06-24 07:40:17', '2025-06-24 07:40:17'),
(85, 2, 2, 'open', '2025-06-24 09:36:10', '2025-06-24 09:36:10'),
(86, 2, 1, 'open', '2025-06-24 09:37:17', '2025-06-24 09:37:17'),
(87, 2, 1, 'closed', '2025-06-24 09:37:19', '2025-06-24 09:37:19'),
(88, 2, 6, 'open', '2025-06-24 10:22:30', '2025-06-24 10:22:30'),
(89, 2, 3, 'closed', '2025-06-24 11:15:54', '2025-06-24 11:16:17'),
(90, 2, 3, 'closed', '2025-06-24 11:18:24', '2025-06-24 11:18:36'),
(91, 2, 3, 'open', '2025-06-24 11:21:47', '2025-06-24 11:21:47'),
(92, 2, 5, 'open', '2025-06-24 11:29:57', '2025-06-24 11:29:57'),
(93, 1, 7, 'closed', '2025-06-24 11:34:01', '2025-06-24 11:34:09'),
(94, 1, 7, 'closed', '2025-06-24 11:37:18', '2025-06-25 07:39:23'),
(95, 5, 5, 'closed', '2025-06-24 11:50:35', '2025-06-24 11:50:49'),
(96, 5, 5, 'closed', '2025-06-24 11:51:59', '2025-06-24 11:52:10'),
(97, 5, 6, 'closed', '2025-06-24 13:39:45', '2025-06-24 13:39:58'),
(98, 5, 6, 'closed', '2025-06-24 13:40:38', '2025-06-24 13:48:33'),
(99, 5, 3, 'closed', '2025-06-24 13:50:13', '2025-06-24 13:50:38'),
(100, 5, 2, 'closed', '2025-06-24 13:56:40', '2025-06-24 13:57:03'),
(101, 5, 2, 'closed', '2025-06-24 13:57:09', '2025-06-24 13:57:23'),
(102, 5, 1, 'closed', '2025-06-24 14:01:25', '2025-06-24 14:01:33'),
(103, 5, 1, 'closed', '2025-06-24 14:01:43', '2025-06-24 14:01:50'),
(104, 5, 4, 'closed', '2025-06-24 14:32:01', '2025-06-24 14:32:54'),
(105, 5, 6, 'open', '2025-06-24 15:16:35', '2025-06-24 15:16:35'),
(106, 1, 8, 'closed', '2025-06-25 07:36:10', '2025-06-25 07:36:12'),
(107, 1, 8, 'open', '2025-06-25 07:38:29', '2025-06-25 07:38:29'),
(108, 1, 7, 'closed', '2025-06-25 07:39:34', '2025-06-25 07:39:42'),
(109, 2, 7, 'closed', '2025-06-25 07:40:04', '2025-06-25 15:04:41'),
(110, 1, 7, 'open', '2025-06-25 15:26:50', '2025-06-25 15:26:50'),
(111, 2, 7, 'closed', '2025-06-25 15:30:24', '2025-06-25 15:30:47');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED DEFAULT NULL,
  `quantity` int UNSIGNED NOT NULL,
  `price` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 1, 2, 4.00),
(2, 1, 2, 1, 4.00),
(3, 1, 1, 2, 4.00),
(4, 1, 2, 1, 4.00),
(5, 1, 1, 2, 4.00),
(6, 1, 2, 1, 4.00),
(7, 1, 1, 2, 4.00),
(8, 1, 2, 1, 4.00),
(9, 1, 1, 2, 4.00),
(10, 1, 2, 1, 4.00),
(11, 2, 1, 2, 4.00),
(12, 2, 2, 1, 4.00),
(13, 4, 1, 1, 4.00),
(14, 4, 2, 2, 4.00),
(15, 5, 1, 2, 4.00),
(16, 5, 2, 1, 4.00),
(17, 5, 6, 2, 1.00),
(18, 6, 2, 2, 4.00),
(19, 6, NULL, 1, 2.00),
(20, 7, 5, 2, 1.00),
(21, 8, NULL, 2, 2.00),
(22, 8, 4, 1, 2.00),
(23, 9, 2, 2, 4.00),
(24, 10, 2, 2, 4.00),
(25, 11, 2, 2, 4.00),
(26, 12, 2, 2, 4.00),
(27, 13, NULL, 1, 2.00),
(28, 14, 5, 3, 1.00),
(29, 15, 4, 1, 2.00),
(30, 16, 2, 1, 4.00),
(31, 17, 2, 1, 4.00),
(32, 18, 6, 1, 1.00),
(33, 19, 4, 1, 2.00),
(34, 20, NULL, 1, 2.00),
(35, 21, 2, 1, 4.00),
(36, 22, 4, 1, 2.00),
(37, 23, 1, 1, 4.00),
(38, 24, 1, 1, 4.00),
(39, 25, 1, 1, 4.00),
(40, 26, 2, 1, 4.00),
(41, 27, 2, 2, 4.00),
(42, 28, 1, 1, 4.00),
(43, 29, NULL, 1, 2.00),
(44, 30, 4, 1, 2.00),
(45, 31, 1, 1, 4.00),
(46, 32, 6, 1, 1.00),
(47, 33, 4, 1, 2.00),
(48, 34, 2, 1, 4.00),
(49, 34, 6, 1, 1.00),
(50, 35, 5, 1, 1.00),
(51, 35, 6, 1, 1.00),
(52, 1, 5, 1, 1.00),
(53, 1, 4, 1, 2.00),
(54, 1, 6, 1, 1.00),
(55, 38, 1, 2, 4.00),
(56, 38, 2, 1, 4.00),
(57, 1, NULL, 2, 2.00),
(58, 42, 5, 2, 1.00),
(59, 42, 6, 1, 1.00),
(60, 46, NULL, 2, 2.00),
(61, 48, NULL, 2, 2.00),
(62, 48, 5, 1, 1.00),
(63, 51, 4, 2, 2.00),
(64, 52, 4, 2, 2.00),
(65, 52, 6, 1, 1.00),
(66, 53, 5, 2, 1.00),
(67, 54, 4, 2, 2.00),
(68, 65, 6, 2, 1.00),
(69, 66, 5, 2, 1.00),
(70, 66, 6, 1, 1.00),
(71, 67, 2, 2, 4.00),
(72, 67, 5, 2, 1.00),
(73, 67, 4, 2, 2.00),
(74, 67, NULL, 2, 2.00),
(75, 67, 6, 2, 1.00),
(76, 68, 5, 2, 1.00),
(77, 68, NULL, 1, 2.00),
(78, 68, 4, 1, 2.00),
(79, 68, 6, 1, 1.00),
(80, 69, 4, 1, 2.00),
(81, 69, 5, 1, 1.00),
(82, 69, 6, 1, 1.00),
(83, 70, 4, 1, 2.00),
(84, 70, 5, 2, 1.00),
(85, 71, 6, 2, 1.00),
(86, 71, 5, 1, 1.00),
(87, 72, 5, 1, 1.00),
(88, 72, 4, 2, 2.00),
(89, 73, 4, 1, 2.00),
(90, 73, NULL, 2, 2.00),
(91, 74, 6, 2, 1.00),
(92, 75, NULL, 2, 2.00),
(93, 75, 5, 1, 1.00),
(94, 76, 6, 2, 1.00),
(95, 77, 4, 2, 2.00),
(96, 78, 4, 1, 2.00),
(97, 78, 5, 1, 1.00),
(98, 78, 6, 1, 1.00),
(99, 79, 2, 2, 4.00),
(100, 79, 4, 1, 2.00),
(101, 79, 5, 1, 1.00),
(102, 79, 6, 2, 1.00),
(103, 80, 1, 2, 4.00),
(104, 80, 2, 1, 4.00),
(105, 81, 5, 1, 1.00),
(106, 81, 4, 1, 2.00),
(107, 83, 1, 2, 4.00),
(108, 83, 2, 1, 4.00),
(109, 83, 1, 2, 4.00),
(110, 83, 2, 1, 4.00),
(111, 83, 1, 2, 4.00),
(112, 83, 2, 1, 4.00),
(113, 83, 1, 2, 4.00),
(114, 83, 2, 1, 4.00),
(115, 83, 1, 2, 4.00),
(116, 83, 2, 1, 4.00),
(117, 83, 5, 1, 1.00),
(118, 83, 4, 1, 2.00),
(119, 83, 6, 1, 1.00),
(120, 83, NULL, 2, 2.00),
(121, 83, 5, 2, 1.00),
(122, 83, 6, 1, 1.00),
(123, 84, 5, 2, 1.00),
(124, 84, 5, 2, 1.00),
(125, 84, NULL, 2, 2.00),
(126, 85, 4, 3, 2.00),
(127, 85, 5, 6, 1.00),
(128, 86, 5, 5, 1.00),
(129, 86, 6, 2, 1.00),
(130, 87, 5, 2, 1.00),
(131, 87, 6, 1, 1.00),
(132, 86, NULL, 1, 2.00),
(133, 86, 4, 1, 2.00),
(134, 88, 6, 2, 1.00),
(135, 88, 5, 1, 1.00),
(136, 89, 5, 4, 1.00),
(137, 89, 6, 2, 1.00),
(138, 89, 5, 4, 1.00),
(139, 89, 6, 2, 1.00),
(140, 89, 5, 2, 1.00),
(141, 89, 2, 1, 4.00),
(142, 90, 5, 1, 1.00),
(143, 90, 6, 2, 1.00),
(144, 90, 5, 1, 1.00),
(145, 90, 6, 2, 1.00),
(146, 90, 5, 2, 1.00),
(147, 90, 6, 1, 1.00),
(148, 91, 4, 1, 2.00),
(149, 91, 5, 2, 1.00),
(150, 92, NULL, 1, 2.00),
(151, 92, 4, 3, 2.00),
(152, 93, 5, 1, 1.00),
(153, 93, NULL, 1, 2.00),
(154, 93, 1, 1, 4.00),
(155, 93, 5, 1, 1.00),
(156, 93, NULL, 1, 2.00),
(157, 93, 1, 1, 4.00),
(158, 93, 5, 1, 1.00),
(159, 93, 4, 1, 2.00),
(160, 7, 5, 2, 1.00),
(161, 7, NULL, 1, 2.00),
(162, 7, 4, 1, 2.00),
(163, 7, 6, 1, 1.00),
(164, 95, 6, 1, 1.00),
(165, 95, 5, 1, 1.00),
(166, 95, 6, 1, 1.00),
(167, 95, 5, 1, 1.00),
(168, 96, 5, 2, 1.00),
(169, 96, 5, 2, 1.00),
(170, 97, NULL, 1, 2.00),
(171, 97, 4, 1, 2.00),
(172, 97, 5, 1, 1.00),
(173, 97, 5, 1, 1.00),
(174, 97, 6, 2, 1.00),
(175, 98, 5, 3, 1.00),
(176, 98, 4, 1, 2.00),
(177, 99, 6, 1, 1.00),
(178, 99, 5, 1, 1.00),
(179, 100, NULL, 1, 2.00),
(180, 100, NULL, 1, 2.00),
(181, 101, 5, 3, 1.00),
(182, 101, 6, 2, 1.00),
(183, 101, 5, 3, 1.00),
(184, 101, 6, 2, 1.00),
(185, 101, 6, 1, 1.00),
(186, 102, 4, 1, 2.00),
(187, 102, 5, 1, 1.00),
(188, 102, 4, 1, 2.00),
(189, 102, 5, 1, 1.00),
(190, 102, 6, 1, 1.00),
(191, 103, 6, 2, 1.00),
(192, 103, 6, 2, 1.00),
(193, 103, 5, 1, 1.00),
(194, 104, 1, 2, 4.00),
(195, 104, 2, 1, 4.00),
(196, 104, 1, 2, 4.00),
(197, 104, 2, 1, 4.00),
(198, 105, 5, 3, 1.00),
(199, 105, 6, 1, 1.00),
(200, 106, 5, 1, 1.00),
(201, 106, 4, 3, 2.00),
(202, 106, 7, 1, 2.00),
(203, 106, 5, 1, 1.00),
(204, 106, 4, 3, 2.00),
(205, 106, 7, 1, 2.00),
(206, 108, 6, 1, 1.00),
(207, 108, 6, 1, 1.00),
(208, 8, 5, 2, 1.00),
(209, 8, NULL, 1, 2.00),
(210, 8, 4, 1, 2.00),
(211, 8, 6, 1, 1.00),
(212, 8, 4, 2, 2.00),
(213, 14, 6, 2, 1.00),
(214, 36, 5, 1, 1.00),
(215, 36, 4, 1, 2.00),
(216, 36, 2, 1, 4.00),
(217, 43, 5, 2, 1.00),
(218, 43, 6, 1, 1.00),
(219, 109, 4, 2, 2.00),
(220, 109, 5, 1, 1.00),
(221, 111, 1, 1, 5.00),
(222, 111, 2, 2, 4.00),
(223, 111, 4, 1, 2.00),
(224, 111, 1, 1, 5.00),
(225, 111, 2, 2, 4.00),
(226, 111, 4, 1, 2.00);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(30) NOT NULL,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `price` decimal(5,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `category_id`, `price`) VALUES
(1, 'Pizza Salami', 1, 5.00),
(2, 'Pleskavice', 1, 4.00),
(4, 'Indianke', 3, 2.00),
(5, 'Limunade', 2, 1.00),
(6, 'Boronice', 2, 1.00),
(7, 'Marlenka', 3, 2.00);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`) VALUES
(1, 'admin'),
(2, 'kamarier'),
(3, 'klient');

-- --------------------------------------------------------

--
-- Table structure for table `tables`
--

CREATE TABLE `tables` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(30) NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `status` enum('available','occupied','reserved') NOT NULL DEFAULT 'available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tables`
--

INSERT INTO `tables` (`id`, `name`, `user_id`, `order_id`, `status`) VALUES
(1, 'Table 1', 1, 1, 'available'),
(2, 'Table 2', 1, 2, 'available'),
(3, 'Table 3', 1, 2, 'available'),
(4, 'Table 55', 1, 4, 'available'),
(5, 'tavoline', 1, 3, 'available'),
(6, '23', 2, 5, 'available'),
(7, '11', 1, 12, 'available'),
(8, '12', 1, 12, 'occupied');

-- --------------------------------------------------------

--
-- Table structure for table `table_user`
--

CREATE TABLE `table_user` (
  `table_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `first_name` varchar(30) NOT NULL,
  `last_name` varchar(30) NOT NULL,
  `role_id` bigint UNSIGNED DEFAULT NULL,
  `city` varchar(30) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `username` varchar(10) DEFAULT NULL,
  `code` varchar(8) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `role_id`, `city`, `address`, `phone`, `password`, `username`, `code`, `created_at`, `updated_at`) VALUES
(1, 'Almeid ', 'Bajrami ', 1, 'Mitrovica ', ' Emin Duraku ', '049112122', 'projekti ', 'ado ', '11111', '2025-06-19 06:52:23', '2025-06-20 10:30:09'),
(2, 'Ylli ', 'Selmani ', 2, 'Mitrovice', 'Bajr', '+38349111222', 'projekt', 'ylli', '22222', '2025-06-20 06:49:25', '2025-06-20 06:49:25'),
(3, 'Premtim ', 'Haxha ', 3, 'Mitrovica ', 'Tavnik ', '+38349111233', 'projekt', 'Premta ', '33333', '2025-06-20 06:51:09', '2025-06-20 06:51:09'),
(5, 'Jeton ', 'Hajzeri ', 2, 'Mitrovica ', 'Amina ', '+38349111555', 'projekt', 'Jeton', '22221', '2025-06-20 06:52:39', '2025-06-20 06:52:39'),
(6, 'Labinot ', 'Hajzeri', 2, 'Mitrovice ', 'Kqiq ', '+38349111522', 'projekt', 'Labi ', '22220', '2025-06-20 06:53:18', '2025-06-20 06:53:18');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoices_order_id_foreign` (`order_id`),
  ADD KEY `invoices_user_id_foreign` (`user_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_table_id_foreign` (`table_id`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_details_order_id_foreign` (`order_id`),
  ADD KEY `order_details_product_id_foreign` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Indexes for table `tables`
--
ALTER TABLE `tables`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tables_user_id_foreign` (`user_id`),
  ADD KEY `tables_order_id_foreign` (`order_id`);

--
-- Indexes for table `table_user`
--
ALTER TABLE `table_user`
  ADD KEY `table_user_table_id_foreign` (`table_id`),
  ADD KEY `table_user_user_id_foreign` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=227;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tables`
--
ALTER TABLE `tables`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `invoices_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_table_id_foreign` FOREIGN KEY (`table_id`) REFERENCES `tables` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `tables`
--
ALTER TABLE `tables`
  ADD CONSTRAINT `tables_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tables_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `table_user`
--
ALTER TABLE `table_user`
  ADD CONSTRAINT `table_user_table_id_foreign` FOREIGN KEY (`table_id`) REFERENCES `tables` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `table_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
