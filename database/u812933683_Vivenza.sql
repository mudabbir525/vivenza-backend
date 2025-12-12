-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 12, 2025 at 12:21 AM
-- Server version: 11.8.3-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u812933683_Vivenza`
--

-- --------------------------------------------------------

--
-- Table structure for table `accommodations`
--

CREATE TABLE `accommodations` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `accommodations`
--

INSERT INTO `accommodations` (`id`, `title`, `description`, `image_path`, `sort_order`) VALUES
(1, 'Farmhouse Stay', 'Private, opulent villa-style lodging featuring one large hall and four air-conditioned bedrooms.', '../uploads/accommodations/68bfbea6c7365.jpeg', 1),
(2, 'Open Garden Area', 'Perfect venue for large events with beautiful landscaping that can accommodate up to 500 guests.', '../uploads/accommodations/68bfbece4bb30.jpeg', 2);

-- --------------------------------------------------------

--
-- Table structure for table `accommodation_features`
--

CREATE TABLE `accommodation_features` (
  `id` int(11) NOT NULL,
  `accommodation_id` int(11) NOT NULL,
  `feature` varchar(255) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `accommodation_features`
--

INSERT INTO `accommodation_features` (`id`, `accommodation_id`, `feature`, `sort_order`) VALUES
(193, 1, '3 Rooms + Attached Baths', 1),
(194, 1, 'Hall + Attached Bath', 2),
(195, 1, 'AC Snooker Game Hall', 3),
(196, 1, 'Multiple Lounges', 4),
(197, 1, 'Pool Area & Party Setup', 5),
(198, 2, 'Large Event Space', 1),
(199, 2, 'Beautifully Landscaped', 2),
(200, 2, 'Up to 500 Guests', 3),
(201, 2, 'Open-air Experience', 4);

-- --------------------------------------------------------

--
-- Table structure for table `additional_services`
--

CREATE TABLE `additional_services` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `key_name` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `additional_services`
--

INSERT INTO `additional_services` (`id`, `name`, `key_name`, `price`, `description`, `is_active`, `sort_order`) VALUES
(1, 'DJ Services', 'dj', 10000.00, 'Professional DJ with sound system', 1, 1),
(2, 'Bonfire', 'bonfire', 2500.00, 'Bonfire', 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `admin_sms_numbers`
--

CREATE TABLE `admin_sms_numbers` (
  `id` int(11) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `name` varchar(100) NOT NULL,
  `department` varchar(50) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_sms_numbers`
--

INSERT INTO `admin_sms_numbers` (`id`, `phone_number`, `name`, `department`, `is_active`, `created_at`, `updated_at`) VALUES
(3, '9121740296', 'Karthik', 'Management', 1, '2025-10-14 22:23:32', '2025-10-15 05:15:31'),
(4, '8008918888', 'Person 1', 'Management', 0, '2025-10-15 05:16:01', '2025-10-30 21:00:51'),
(5, '8008258888', 'Person 1', 'Management', 0, '2025-10-15 05:16:28', '2025-10-30 21:00:26'),
(6, '9700251327', 'Person 3', 'Management', 1, '2025-10-15 05:16:54', '2025-10-30 21:26:47'),
(7, '7893740296', 'Karthi', 'Management', 1, '2025-10-30 20:59:02', '2025-10-30 20:59:02'),
(8, '9866108637', 'Charan', 'Management', 1, '2025-10-30 20:59:20', '2025-10-30 20:59:20');

-- --------------------------------------------------------

--
-- Table structure for table `amenity_categories`
--

CREATE TABLE `amenity_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `priority` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `amenity_categories`
--

INSERT INTO `amenity_categories` (`id`, `name`, `priority`, `created_at`, `updated_at`) VALUES
(1, 'Essentials', 1, '2025-07-12 17:23:55', '2025-08-26 15:00:17'),
(2, 'Entertainment & Leisure', 2, '2025-07-12 17:23:55', '2025-08-26 15:00:28'),
(3, 'Kids & Family Friendly', 3, '2025-07-12 17:23:55', '2025-08-26 15:00:40'),
(4, 'Safety & Comfort', 5, '2025-07-12 17:23:55', '2025-08-30 12:12:50'),
(5, 'Event-Ready', 4, '2025-07-12 17:23:55', '2025-08-30 12:12:49');

-- --------------------------------------------------------

--
-- Table structure for table `amenity_items`
--

CREATE TABLE `amenity_items` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `priority` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `amenity_items`
--

INSERT INTO `amenity_items` (`id`, `category_id`, `name`, `priority`, `created_at`, `updated_at`) VALUES
(1, 1, 'Free Wi-Fi', 1, '2025-07-12 17:24:09', '2025-07-12 17:24:09'),
(2, 1, 'Air Conditioning', 2, '2025-07-12 17:24:09', '2025-08-26 15:01:26'),
(3, 1, 'Power Backup', 3, '2025-07-12 17:24:09', '2025-08-26 15:01:39'),
(4, 2, 'Swimming Pool', 2, '2025-07-12 17:24:09', '2025-08-26 15:02:54'),
(5, 2, 'Music System', 1, '2025-07-12 17:24:09', '2025-08-26 15:03:05'),
(6, 2, 'Carrom', 3, '2025-07-12 17:24:09', '2025-08-26 15:03:21'),
(7, 3, 'Kids Play Area', 1, '2025-07-12 17:24:09', '2025-08-26 15:04:16'),
(8, 3, 'Highchair', 2, '2025-07-12 17:24:09', '2025-08-26 15:04:35'),
(9, 3, 'Pack-n-Play', 3, '2025-07-12 17:24:09', '2025-08-26 15:04:49'),
(10, 4, 'CCTV', 1, '2025-07-12 17:24:09', '2025-08-26 15:06:49'),
(11, 4, 'Security Guard', 2, '2025-07-12 17:24:09', '2025-08-26 15:07:02'),
(12, 4, 'Wardrobe', 3, '2025-07-12 17:24:09', '2025-08-26 15:07:38'),
(13, 5, 'Garden Lawn', 1, '2025-07-12 17:24:09', '2025-08-26 15:05:33'),
(14, 5, 'Dining Area', 2, '2025-07-12 17:24:09', '2025-08-26 15:05:45'),
(15, 5, 'Sound System', 3, '2025-07-12 17:24:09', '2025-08-26 15:05:58'),
(18, 1, 'Geyser', 4, '2025-08-26 15:02:00', '2025-08-26 15:02:00'),
(19, 1, 'Refrigerator', 5, '2025-08-26 15:02:13', '2025-08-26 15:02:13'),
(20, 1, 'Heating/Cooling', 6, '2025-08-26 15:02:25', '2025-08-26 15:02:25'),
(21, 2, 'Board Games', 4, '2025-08-26 15:03:33', '2025-08-26 15:03:33'),
(22, 2, 'Bonfire', 5, '2025-08-26 15:03:44', '2025-08-26 15:03:44'),
(23, 2, 'Barbeque', 6, '2025-08-26 15:03:54', '2025-08-26 15:03:54'),
(24, 3, 'Pet Friendly', 4, '2025-08-26 15:05:05', '2025-08-26 15:05:05'),
(25, 3, 'Outdoor Games', 5, '2025-08-26 15:05:18', '2025-08-26 15:05:18'),
(26, 5, 'Fully-stocked Kitchen', 4, '2025-08-26 15:06:11', '2025-08-26 15:06:11'),
(27, 4, 'Towels', 4, '2025-08-26 15:10:21', '2025-08-26 15:10:21'),
(28, 4, 'Soap', 5, '2025-08-26 15:10:35', '2025-08-26 15:10:35'),
(29, 4, 'Gas Stove', 6, '2025-08-26 15:10:48', '2025-08-26 15:10:48'),
(30, 4, 'Television', 7, '2025-08-26 15:11:00', '2025-08-26 15:11:00'),
(31, 4, 'Bathtub', 8, '2025-08-26 15:11:12', '2025-08-26 15:11:12'),
(32, 4, 'Walking Trails', 9, '2025-08-26 15:11:24', '2025-08-26 15:11:24'),
(33, 4, 'Welcome Basket', 10, '2025-08-26 15:11:37', '2025-08-26 15:11:37'),
(34, 4, 'Washer/Dryer', 11, '2025-08-26 15:11:54', '2025-08-26 15:11:54');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `booking_id` varchar(50) NOT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `customer_email` varchar(255) DEFAULT NULL,
  `customer_phone` varchar(20) DEFAULT NULL,
  `package_id` int(11) NOT NULL,
  `duration_type` enum('12_hours','24_hours') NOT NULL,
  `check_in_date` date NOT NULL,
  `check_out_date` date NOT NULL,
  `guest_count` int(11) NOT NULL,
  `base_price` decimal(10,2) NOT NULL,
  `additional_services_cost` decimal(10,2) DEFAULT 0.00,
  `food_cost` decimal(10,2) DEFAULT 0.00,
  `extra_guest_charges` decimal(10,2) DEFAULT 0.00,
  `coupon_code` varchar(50) DEFAULT NULL,
  `coupon_discount` decimal(10,2) DEFAULT 0.00,
  `total_cost` decimal(10,2) NOT NULL,
  `payment_status` enum('pending','paid','failed','refunded') DEFAULT 'pending',
  `payment_id` varchar(255) DEFAULT NULL,
  `razorpay_order_id` varchar(255) DEFAULT NULL,
  `razorpay_payment_id` varchar(255) DEFAULT NULL,
  `booking_status` enum('confirmed','cancelled','completed') DEFAULT 'confirmed',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `booking_id`, `customer_name`, `customer_email`, `customer_phone`, `package_id`, `duration_type`, `check_in_date`, `check_out_date`, `guest_count`, `base_price`, `additional_services_cost`, `food_cost`, `extra_guest_charges`, `coupon_code`, `coupon_discount`, `total_cost`, `payment_status`, `payment_id`, `razorpay_order_id`, `razorpay_payment_id`, `booking_status`, `created_at`, `updated_at`) VALUES
(145, 'BK20251031025503871', 'Karthik Banoth', 'banothkarthik8@gmail.com', '9121740296', 5, '24_hours', '2025-11-18', '2025-11-19', 10, 1.00, 0.00, 0.00, 0.00, NULL, 0.00, 1.00, 'paid', 'pay_RZpdxSGekCxvVS', 'order_RZpdoXJNrdosH3', 'pay_RZpdxSGekCxvVS', 'confirmed', '2025-10-30 21:25:03', '2025-10-30 21:26:05'),
(146, 'BK20251031025727554', 'Karthik Banoth', 'banothkarthik8@gmail.com', '9121740296', 5, '24_hours', '2025-11-19', '2025-11-20', 10, 1.00, 0.00, 0.00, 0.00, NULL, 0.00, 1.00, 'paid', 'pay_RZpgOesSz5HNOy', 'order_RZpgLaFu8flaYi', 'pay_RZpgOesSz5HNOy', 'confirmed', '2025-10-30 21:27:27', '2025-10-30 21:28:02'),
(147, 'BK20251210155910050', 'Karthik Banoth', 'banothkarthik8@gmail.com', '9121740296', 1, '24_hours', '2025-12-17', '2025-12-19', 23, 60000.00, 0.00, 0.00, 0.00, NULL, 0.00, 60000.00, 'paid', 'pay_RpsN9TsbPbZMsP', 'order_RpsMvjvEivT0OR', 'pay_RpsN9TsbPbZMsP', 'confirmed', '2025-12-10 10:29:10', '2025-12-10 10:29:39');

-- --------------------------------------------------------

--
-- Table structure for table `booking_additional_services`
--

CREATE TABLE `booking_additional_services` (
  `id` int(11) NOT NULL,
  `booking_id` varchar(50) NOT NULL,
  `service_id` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `booking_food_services`
--

CREATE TABLE `booking_food_services` (
  `id` int(11) NOT NULL,
  `booking_id` varchar(50) NOT NULL,
  `meal_date` date NOT NULL,
  `category_id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `cuisine_type_id` int(11) DEFAULT NULL,
  `guest_count` int(11) NOT NULL,
  `price_per_person` decimal(10,2) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `selected_items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`selected_items`)),
  `selected_item_names` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `booking_packages`
--

CREATE TABLE `booking_packages` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `weekday_price` decimal(10,2) NOT NULL,
  `weekend_price` decimal(10,2) NOT NULL,
  `min_guests` int(11) NOT NULL,
  `max_guests` int(11) NOT NULL,
  `extra_per_guest` decimal(10,2) DEFAULT 500.00,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `booking_packages`
--

INSERT INTO `booking_packages` (`id`, `name`, `weekday_price`, `weekend_price`, `min_guests`, `max_guests`, `extra_per_guest`, `sort_order`) VALUES
(1, 'Farmhouse package ', 30000.00, 35000.00, 10, 25, 500.00, 1),
(5, 'Full Farmhouse Stay', 50000.00, 55000.00, 10, 50, 500.00, 2);

-- --------------------------------------------------------

--
-- Table structure for table `business_details`
--

CREATE TABLE `business_details` (
  `id` int(11) NOT NULL,
  `mobile_number` varchar(20) DEFAULT NULL,
  `whatsapp_number` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address_long` text DEFAULT NULL,
  `address_short` varchar(255) DEFAULT NULL,
  `facebook_link` varchar(255) DEFAULT NULL,
  `instagram_link` varchar(255) DEFAULT NULL,
  `twitter_link` varchar(255) DEFAULT NULL,
  `google_map_link` text DEFAULT NULL,
  `business_hours` text DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `business_details`
--

INSERT INTO `business_details` (`id`, `mobile_number`, `whatsapp_number`, `email`, `address_long`, `address_short`, `facebook_link`, `instagram_link`, `twitter_link`, `google_map_link`, `business_hours`, `updated_at`) VALUES
(1, '9697798888', '9697798888', 'mahaspice@gsrhospitality.com', 'SY NUMBER: 108, near Mirja Farms\nMurthuzaguda, Moinabad\nTelangana – 501504', '108, Murthuzaguda,Moinabad', 'https://facebook.com/yourbusiness', 'https://instagram.com/yourbusiness', 'https://twitter.com/yourbusiness', 'https://goo.gl/maps/yourlocation', 'Monday - Sunday: 9:00 AM - 6:00 PM', '2025-09-14 09:11:02');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `slug` varchar(100) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `priority_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `slug`, `is_active`, `created_at`, `updated_at`, `priority_order`) VALUES
(1, 'Events', 'Memorable moments and celebrations', 'events', 1, '2025-07-11 12:47:51', '2025-07-14 00:28:09', 2),
(2, 'Garden', 'Lush greenery', 'garden', 1, '2025-07-11 12:48:59', '2025-07-13 23:28:31', 3),
(3, 'Farmhouse', 'Charming views and features', 'farmhouse', 1, '2025-07-11 12:48:59', '2025-07-14 00:28:09', 1);

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `discount_type` enum('percentage','fixed') NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `max_discount` decimal(10,2) DEFAULT NULL,
  `min_order_value` decimal(10,2) DEFAULT NULL,
  `valid_from` datetime NOT NULL,
  `valid_until` datetime NOT NULL,
  `usage_limit` int(11) DEFAULT NULL,
  `usage_count` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `description`, `discount_type`, `discount_value`, `max_discount`, `min_order_value`, `valid_from`, `valid_until`, `usage_limit`, `usage_count`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'VIVENZA20', 'Get 20% off on all orders above ₹1000', 'percentage', 20.00, 500.00, 1000.00, '2025-08-11 00:00:00', '2025-09-11 23:59:59', 100, 0, 1, '2025-08-11 18:00:00', '2025-08-11 18:00:00'),
(2, 'WELCOME200', 'Welcome bonus - Flat ₹200 off', 'fixed', 200.00, NULL, 800.00, '2025-08-11 00:00:00', '2025-12-31 23:59:59', 50, 0, 1, '2025-08-11 18:00:00', '2025-08-11 18:00:00'),
(6, 'VIV1', NULL, 'fixed', 20001.00, NULL, 500.00, '2025-08-31 23:18:00', '2025-10-10 00:00:00', 500, 0, 1, '2025-08-31 17:51:22', '2025-10-07 09:57:19'),
(7, 'VIV99', NULL, 'percentage', 90.00, 40000.00, 1000.00, '2025-09-01 03:00:00', '2025-12-05 15:01:00', 500, 0, 1, '2025-08-31 21:31:06', '2025-11-09 16:52:27');

-- --------------------------------------------------------

--
-- Table structure for table `date_blocks`
--

CREATE TABLE `date_blocks` (
  `id` int(11) NOT NULL,
  `blocked_date` date NOT NULL,
  `block_type` enum('booking','maintenance','admin','seasonal') NOT NULL DEFAULT 'booking',
  `reason` varchar(255) DEFAULT NULL,
  `booking_id` varchar(50) DEFAULT NULL,
  `blocked_by` enum('system','admin') NOT NULL DEFAULT 'system',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `date_blocks`
--

INSERT INTO `date_blocks` (`id`, `blocked_date`, `block_type`, `reason`, `booking_id`, `blocked_by`, `is_active`, `created_at`, `updated_at`) VALUES
(133, '2025-11-18', 'booking', 'Booked', 'BK20251031025503871', 'system', 1, '2025-10-30 21:26:05', '2025-10-30 21:26:05'),
(134, '2025-11-19', 'booking', 'Booked', 'BK20251031025727554', 'system', 1, '2025-10-30 21:28:02', '2025-10-30 21:28:02'),
(135, '2025-12-17', 'booking', 'Booked', 'BK20251210155910050', 'system', 1, '2025-12-10 10:29:39', '2025-12-10 10:29:39'),
(136, '2025-12-18', 'booking', 'Booked', 'BK20251210155910050', 'system', 1, '2025-12-10 10:29:39', '2025-12-10 10:29:39');

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image_path` varchar(500) NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `display_order` int(11) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `title`, `description`, `image_path`, `status`, `display_order`, `created_at`, `updated_at`) VALUES
(2, 'Corporate Retreats', 'An ideal setting for team building, conferences, and business meetings.', '../uploads/events/68adcb729f75c.webp', 'active', 2, '2025-07-12 07:39:12', '2025-08-26 14:57:54'),
(3, 'Birthday Celebrations', 'Celebrate your special day in style with our versatile event spaces.', '../uploads/events/68adcb7cc754d.webp', 'active', 3, '2025-07-12 07:39:12', '2025-08-26 14:58:04'),
(4, 'Private Parties', 'From bachelor parties to family reunions, we cater to all your celebration needs.', '../uploads/events/68adcb87a25db.webp', 'active', 4, '2025-07-12 07:39:12', '2025-08-26 14:58:15'),
(10, 'Weddings', 'Create magical memories in our stunning outdoor venue, perfect for ceremonies and receptions.', '../uploads/events/68adcb66286dc.webp', 'active', 1, '2025-07-12 08:51:55', '2025-08-26 14:57:42');

-- --------------------------------------------------------

--
-- Table structure for table `event_categories`
--

CREATE TABLE `event_categories` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_categories`
--

INSERT INTO `event_categories` (`id`, `title`, `description`, `image_path`, `sort_order`) VALUES
(1, 'Celebrations & Social Gatherings', 'Birthday parties, anniversaries, reunions and more', '../uploads/events/68adbe7f33248.webp', 1),
(2, 'Corporate & Formal Events', 'Professional gatherings with premium amenities', '../uploads/events/68ad9c8a71cf0.jpg', 2),
(3, 'Weddings & Related Events', 'Make your special day unforgettable', '../uploads/events/68ad9ca474462.jpeg', 3),
(4, 'Wellness & Retreats', 'Rejuvenate in our peaceful environment', '../uploads/events/68adbe9551488.webp', 4),
(5, 'Cultural & Community Events', 'Celebrate diversity and traditions', '../uploads/events/68ad9cd12dd93.webp', 5),
(6, 'Workshops & Learning', 'Creative and educational experiences', '../uploads/events/68ad9d539714c.webp', 6);

-- --------------------------------------------------------

--
-- Table structure for table `event_items`
--

CREATE TABLE `event_items` (
  `id` int(11) NOT NULL,
  `event_category_id` int(11) NOT NULL,
  `item` varchar(255) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_items`
--

INSERT INTO `event_items` (`id`, `event_category_id`, `item`, `sort_order`) VALUES
(79, 3, 'Weddings', 1),
(80, 3, 'Engagement Ceremonies', 2),
(81, 3, 'Haldi, Mehndi & Sangeet', 3),
(82, 3, 'Pre-Wedding Photoshoots', 4),
(83, 3, 'Reception Parties', 5),
(84, 5, 'Festivals (Holi, Diwali, Christmas)', 1),
(85, 5, 'Theme Nights', 2),
(86, 5, 'Community Picnics', 3),
(87, 5, 'Seasonal Markets or Fairs', 4),
(92, 6, 'Art & Craft Workshops', 1),
(93, 6, 'Cooking/Baking Classes', 2),
(94, 6, 'Gardening Demos', 3),
(95, 6, 'Photography Workshops', 4),
(96, 1, 'Birthday Parties (Kids, Teens, Adults)', 1),
(97, 1, 'Anniversary Celebrations', 2),
(98, 1, 'Retirement Parties', 3),
(99, 1, 'Kitty Parties', 4),
(100, 1, 'Baby Showers', 5),
(101, 1, 'Bridal Showers', 6),
(102, 4, 'Yoga Retreats', 1),
(103, 4, 'Meditation Camps', 2),
(104, 4, 'Detox & Wellness Retreats', 3),
(105, 4, 'Spiritual Gatherings', 4),
(106, 2, 'Corporate Offsites', 1),
(107, 2, 'Team-Building Retreats', 2),
(108, 2, 'Product Launches', 3),
(109, 2, 'Networking Mixers', 4),
(110, 2, 'Board Meetings with a View', 5);

-- --------------------------------------------------------

--
-- Table structure for table `food_categories`
--

CREATE TABLE `food_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `key_name` varchar(100) NOT NULL,
  `display_time` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `color` varchar(20) DEFAULT 'gray',
  `is_active` tinyint(1) DEFAULT 1,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `food_categories`
--

INSERT INTO `food_categories` (`id`, `name`, `key_name`, `display_time`, `description`, `color`, `is_active`, `sort_order`) VALUES
(1, 'Breakfast', 'breakfast', '8:30 AM', 'Traditional South & North Indian options with complementary tea/coffee', 'orange', 0, 1),
(2, 'Lunch', 'lunch', '1:00 PM', 'Vegetarian & non-vegetarian options with complementary beverages', 'green', 0, 2),
(3, 'Snacks', 'snacks', '5:00 PM', 'Evening snacks and refreshments', 'blue', 0, 3),
(4, 'Dinner', 'dinner', '8:00 PM', 'Premium cuisine options with elegant dining experience', 'purple', 0, 4);

-- --------------------------------------------------------

--
-- Table structure for table `food_cuisine_types`
--

CREATE TABLE `food_cuisine_types` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `key_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `food_cuisine_types`
--

INSERT INTO `food_cuisine_types` (`id`, `name`, `key_name`, `description`, `is_active`) VALUES
(1, 'Vegetarian', 'vegetarian', 'Pure vegetarian cuisine options', 1),
(2, 'Non-Vegetarian', 'nonVegetarian', 'Delicious meat and seafood options', 1);

-- --------------------------------------------------------

--
-- Table structure for table `food_items`
--

CREATE TABLE `food_items` (
  `id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `item_category` varchar(100) DEFAULT 'items',
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `sort_order` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `food_items`
--

INSERT INTO `food_items` (`id`, `package_id`, `item_category`, `name`, `description`, `is_active`, `sort_order`) VALUES
(1, 1, 'items', 'Idli with Sambar', 'Steamed rice cakes with lentil soup', 1, 1),
(2, 1, 'items', 'Plain Dosa', 'Thin crispy rice pancake', 1, 2),
(3, 1, 'items', 'Upma', 'Savory semolina porridge', 1, 3),
(4, 1, 'items', 'Poha', 'Flattened rice with spices and vegetables', 1, 4),
(5, 2, 'items', 'Masala Dosa', 'Crispy pancake with spiced potato filling', 1, 1),
(6, 2, 'items', 'Vada Sambar', 'Savory lentil donuts with sambar', 1, 2),
(7, 2, 'items', 'Rava Idli', 'Semolina steamed cakes', 1, 3),
(8, 2, 'items', 'Pongal', 'Rice and lentil porridge with ghee', 1, 4),
(9, 2, 'items', 'Uttapam', 'Thick pancake with vegetables', 1, 5),
(10, 3, 'items', 'Chettinad Egg Dosa', 'Crispy dosa with spiced egg topping', 1, 1),
(11, 3, 'items', 'Appam with Stew', 'Fermented rice hoppers with vegetable stew', 1, 2),
(12, 3, 'items', 'Pesarattu', 'Mung bean pancakes', 1, 3),
(13, 3, 'items', 'Aloo Paratha', 'Stuffed potato flatbread', 1, 4),
(14, 3, 'items', 'Puttu with Kadala Curry', 'Steamed rice cake with chickpea curry', 1, 5),
(15, 3, 'items', 'Fresh Fruit Platter', 'Assortment of seasonal fruits', 1, 6),
(16, 4, 'starters', 'Paneer Tikka', 'Marinated cottage cheese grilled to perfection', 1, 1),
(17, 4, 'starters', 'Veg Spring Rolls', 'Crispy rolls filled with vegetables', 1, 2),
(18, 4, 'mainCourse', 'Paneer Butter Masala', 'Cottage cheese in tomato gravy', 1, 3),
(19, 4, 'mainCourse', 'Dal Makhani', 'Creamy black lentils', 1, 4),
(20, 4, 'mainCourse', 'Veg Biryani', 'Fragrant rice with vegetables', 1, 5),
(21, 4, 'desserts', 'Gulab Jamun', 'Sweet milk dumplings', 1, 6),
(22, 4, 'desserts', 'Rice Kheer', 'Rice pudding with nuts', 1, 7),
(23, 5, 'starters', 'Dahi Ke Kebab', 'Yogurt-based soft kebabs', 1, 1),
(24, 5, 'starters', 'Stuffed Mushrooms', 'Mushrooms with herb filling', 1, 2),
(25, 5, 'mainCourse', 'Malai Kofta', 'Potato dumplings in creamy sauce', 1, 3),
(26, 5, 'mainCourse', 'Kadai Paneer', 'Paneer in spiced bell pepper gravy', 1, 4),
(27, 5, 'mainCourse', 'Vegetable Jalfrezi', 'Mixed vegetables in tangy sauce', 1, 5),
(28, 5, 'desserts', 'Rasmalai', 'Cheese patties in sweet milk', 1, 6),
(29, 5, 'desserts', 'Kulfi', 'Traditional Indian ice cream', 1, 7),
(30, 6, 'starters', 'Tandoori Broccoli', 'Marinated broccoli from clay oven', 1, 1),
(31, 6, 'starters', 'Avocado Papdi Chaat', 'Crispy crackers with avocado topping', 1, 2),
(32, 6, 'mainCourse', 'Paneer Lababdar', 'Cottage cheese in rich gravy', 1, 3),
(33, 6, 'mainCourse', 'Quinoa Biryani', 'Quinoa with aromatic spices', 1, 4),
(34, 6, 'mainCourse', 'Kashmiri Dum Aloo', 'Baby potatoes in yogurt gravy', 1, 5),
(35, 6, 'desserts', 'Pista Kulfi', 'Pistachio ice cream', 1, 6),
(36, 6, 'desserts', 'Saffron Phirni', 'Rice pudding with saffron', 1, 7),
(37, 6, 'desserts', 'Apple Jalebi with Ice Cream', 'Apple fritters with ice cream', 1, 8),
(38, 7, 'starters', 'Chicken Tikka', 'Marinated chicken pieces grilled', 1, 1),
(39, 7, 'starters', 'Fish Amritsari', 'Battered and fried fish', 1, 2),
(40, 7, 'mainCourse', 'Butter Chicken', 'Chicken in tomato butter sauce', 1, 3),
(41, 7, 'mainCourse', 'Mutton Curry', 'Traditional mutton curry', 1, 4),
(42, 7, 'mainCourse', 'Chicken Biryani', 'Rice cooked with chicken', 1, 5),
(43, 7, 'desserts', 'Gulab Jamun', 'Sweet milk dumplings', 1, 6),
(44, 7, 'desserts', 'Rice Kheer', 'Rice pudding with nuts', 1, 7),
(45, 8, 'starters', 'Tandoori Prawns', 'Prawns marinated and grilled', 1, 1),
(46, 8, 'starters', 'Mutton Seekh Kebab', 'Minced mutton skewers', 1, 2),
(47, 8, 'mainCourse', 'Rogan Josh', 'Kashmiri mutton curry', 1, 3),
(48, 8, 'mainCourse', 'Chicken Chettinad', 'Spicy South Indian chicken', 1, 4),
(49, 8, 'mainCourse', 'Hyderabadi Dum Biryani', 'Layered rice with meat', 1, 5),
(50, 8, 'desserts', 'Rasmalai', 'Cheese patties in sweet milk', 1, 6),
(51, 8, 'desserts', 'Gajar Ka Halwa', 'Carrot pudding with nuts', 1, 7),
(52, 9, 'starters', 'Lamb Chops', 'Grilled marinated lamb chops', 1, 1),
(53, 9, 'starters', 'Prawn Tempura', 'Battered and fried prawns', 1, 2),
(54, 9, 'mainCourse', 'Butter Garlic Lobster', 'Lobster in garlic butter', 1, 3),
(55, 9, 'mainCourse', 'Nalli Nihari', 'Slow-cooked lamb shanks', 1, 4),
(56, 9, 'mainCourse', 'Kashmiri Lamb Biryani', 'Fragrant rice with lamb', 1, 5),
(57, 9, 'desserts', 'Baklava', 'Layered pastry with nuts', 1, 6),
(58, 9, 'desserts', 'Crème Brûlée', 'Custard with caramelized top', 1, 7),
(59, 10, 'items', 'Mini Pizza Bites', 'Small bite-sized pizzas with assorted toppings', 1, 1),
(60, 10, 'items', 'Vegetable Cutlets', 'Crispy fried vegetable patties', 1, 2),
(61, 10, 'items', 'Paneer Pakora', 'Battered fried paneer pieces', 1, 3),
(62, 10, 'items', 'French Fries', 'Golden crispy fries', 1, 4),
(63, 11, 'items', 'Cheese Nachos', 'Crispy nachos with melted cheese', 1, 1),
(64, 11, 'items', 'Veg Sandwich', 'Assorted veggie sandwich', 1, 2),
(65, 11, 'items', 'Hara Bhara Kabab', 'Spinach and pea patties', 1, 3),
(66, 11, 'items', 'Spring Rolls', 'Crispy rolls stuffed with vegetables', 1, 4),
(67, 12, 'items', 'Stuffed Paneer Tikka', 'Grilled paneer with spicy filling', 1, 1),
(68, 12, 'items', 'Corn Fritters', 'Crispy corn bites', 1, 2),
(69, 12, 'items', 'Mini Veg Burgers', 'Small burgers with veg patty', 1, 3),
(70, 12, 'items', 'Garlic Breadsticks', 'Toasted bread with garlic butter', 1, 4),
(71, 13, 'items', 'Chicken Sliders', 'Mini chicken burgers with cheese', 1, 1),
(72, 13, 'items', 'Fish Fingers', 'Crispy breaded fish sticks', 1, 2),
(73, 13, 'items', 'Chicken Nuggets', 'Deep fried chicken bites', 1, 3),
(74, 13, 'items', 'Egg Puff Pastry', 'Flaky pastry with egg filling', 1, 4),
(75, 14, 'items', 'Spicy Chicken Wings', 'Fried wings with hot sauce', 1, 1),
(76, 14, 'items', 'Mini Meatballs', 'Seasoned meatballs with dip', 1, 2),
(77, 14, 'items', 'Prawn Crackers', 'Crispy prawn flavored crackers', 1, 3),
(78, 14, 'items', 'Chicken Kathi Roll', 'Rolled flatbread with chicken filling', 1, 4),
(79, 15, 'items', 'Turkey Sandwich Bites', 'Mini turkey sandwich pieces', 1, 1),
(80, 15, 'items', 'BBQ Chicken Drumsticks', 'Barbecued chicken legs', 1, 2),
(81, 15, 'items', 'Mini Fish Tacos', 'Soft tacos with fish filling', 1, 3),
(82, 15, 'items', 'Chicken Samosa', 'Pastry filled with chicken mince', 1, 4),
(83, 16, 'starters', 'Paneer Malai Tikka', 'Paneer marinated with cream and grilled', 1, 1),
(84, 16, 'mainCourse', 'Vegetable Handi', 'Mixed vegetables in curry', 1, 2),
(85, 16, 'mainCourse', 'Jeera Rice', 'Fragrant cumin rice', 1, 3),
(86, 16, 'desserts', 'Moong Dal Halwa', 'Sweet lentil dessert', 1, 4),
(87, 17, 'starters', 'Stuffed Capsicum', 'Bell peppers with spiced stuffing', 1, 1),
(88, 17, 'mainCourse', 'Chole Bhature', 'Spicy chickpeas with fried bread', 1, 2),
(89, 17, 'mainCourse', 'Veg Fried Rice', 'Rice stir fried with vegetables', 1, 3),
(90, 17, 'desserts', 'Rabri', 'Thickened sweetened milk', 1, 4),
(91, 18, 'starters', 'Veg Seekh Kabab', 'Spiced minced vegetable skewers', 1, 1),
(92, 18, 'mainCourse', 'Palak Paneer', 'Spinach with paneer cubes', 1, 2),
(93, 18, 'mainCourse', 'Veg Pulao', 'Rice with spices and vegetables', 1, 3),
(94, 18, 'desserts', 'Rasgulla', 'Spongy cheese balls in syrup', 1, 4),
(95, 19, 'starters', 'Tandoori Chicken', 'Clay oven roasted chicken', 1, 1),
(96, 19, 'mainCourse', 'Chicken Curry', 'Spicy chicken curry', 1, 2),
(97, 19, 'mainCourse', 'Egg Biryani', 'Rice cooked with eggs and spices', 1, 3),
(98, 19, 'desserts', 'Phirni', 'Rice pudding with saffron and nuts', 1, 4),
(99, 20, 'starters', 'Mutton Sheekh Roll', 'Grilled minced mutton rolls', 1, 1),
(100, 20, 'mainCourse', 'Fish Tikka Masala', 'Grilled fish in spicy gravy', 1, 2),
(101, 20, 'mainCourse', 'Chicken Fried Rice', 'Rice stir fried with chicken and eggs', 1, 3),
(102, 20, 'desserts', 'Falooda', 'Cold dessert with vermicelli and ice cream', 1, 4),
(103, 21, 'starters', 'Grilled Prawns', 'Prawns grilled with spices', 1, 1),
(104, 21, 'mainCourse', 'Chicken Handi', 'Chicken cooked in handi style curry', 1, 2),
(105, 21, 'mainCourse', 'Mutton Biryani', 'Rice layered with spiced mutton', 1, 3),
(106, 21, 'desserts', 'Shahi Firni', 'Rich milk pudding with dry fruits', 1, 4),
(153, 2, 'items', 'Vada', 'Deep-fried savory lentil fritter', 0, 6);

-- --------------------------------------------------------

--
-- Table structure for table `food_packages`
--

CREATE TABLE `food_packages` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `cuisine_type_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `key_name` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL,
  `selection_limits` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`selection_limits`)),
  `is_active` tinyint(1) DEFAULT 1,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `food_packages`
--

INSERT INTO `food_packages` (`id`, `category_id`, `cuisine_type_id`, `name`, `key_name`, `price`, `description`, `selection_limits`, `is_active`, `sort_order`) VALUES
(1, 1, NULL, 'Silver Breakfast', 'silver', 400.00, 'Essential South Indian breakfast menu. Tea & Coffee etc. are complementary.', '{\"items\":2}', 1, 1),
(2, 1, NULL, 'Gold Breakfast', 'gold', 600.00, 'Premium breakfast selection with more variety. Tea & Coffee etc. are complementary.', '{\"items\":3}', 1, 2),
(3, 1, NULL, 'Diamond Breakfast', 'diamond', 8.00, 'Gourmet breakfast with special items and fresh juices. Tea & Coffee etc. are complementary.', '{\"items\":4}', 1, 3),
(4, 2, 1, 'Silver Package', 'silver', 1000.00, 'Essential vegetarian menu with quality ingredients', '{\"starters\":2,\"mainCourse\":2,\"desserts\":1}', 1, 1),
(5, 2, 1, 'Gold Package', 'gold', 1500.00, 'Premium vegetarian dishes with enhanced flavors', '{\"starters\":2,\"mainCourse\":2,\"desserts\":2}', 1, 2),
(6, 2, 1, 'Diamond Package', 'diamond', 20.00, 'Gourmet vegetarian cuisine with signature specialties', '{\"starters\":4,\"mainCourse\":4,\"desserts\":3}', 1, 3),
(7, 2, 2, 'Silver Package', 'silver', 1200.00, 'Classic non-vegetarian favorites', '{\"starters\": 2, \"mainCourse\": 2, \"desserts\": 1}', 1, 1),
(8, 2, 2, 'Gold Package', 'gold', 1800.00, 'Premium non-vegetarian selection with specialty dishes', '{\"starters\": 3, \"mainCourse\": 3, \"desserts\": 2}', 1, 2),
(9, 2, 2, 'Diamond Package', 'diamond', 2500.00, 'Gourmet non-vegetarian feast with signature specialties', '{\"starters\":4,\"mainCourse\":4,\"desserts\":3}', 1, 3),
(10, 3, 1, 'Silver Snacks', 'silver', 300.00, 'Light vegetarian snacks and beverages', '{\"items\": 2}', 1, 1),
(11, 3, 1, 'Gold Snacks', 'gold', 450.00, 'Premium vegetarian snacks with variety', '{\"items\": 3}', 1, 2),
(12, 3, 1, 'Diamond Snacks', 'diamond', 600.00, 'Gourmet vegetarian snacks and refreshments', '{\"items\":5}', 1, 3),
(13, 3, 2, 'Silver Snacks', 'silver', 400.00, 'Light non-vegetarian snacks and beverages', '{\"items\": 3}', 1, 1),
(14, 3, 2, 'Gold Snacks', 'gold', 550.00, 'Premium non-vegetarian snacks with variety', '{\"items\": 4}', 1, 2),
(15, 3, 2, 'Diamond Snacks', 'diamond', 7.00, 'Gourmet non-vegetarian snacks and refreshments', '{\"items\":5}', 1, 3),
(16, 4, 1, 'Silver Package', 'silver', 1000.00, 'Essential vegetarian menu with quality ingredients', '{\"starters\": 2, \"mainCourse\": 2, \"desserts\": 1}', 1, 1),
(17, 4, 1, 'Gold Package', 'gold', 1500.00, 'Premium vegetarian dishes with enhanced flavors', '{\"starters\": 3, \"mainCourse\": 3, \"desserts\": 2}', 1, 2),
(18, 4, 1, 'Diamond Package', 'diamond', 2000.00, 'Gourmet vegetarian cuisine with signature specialties', '{\"starters\": 4, \"mainCourse\": 4, \"desserts\": 3}', 1, 3),
(19, 4, 2, 'Silver Package', 'silver', 1200.00, 'Classic non-vegetarian favorites', '{\"starters\": 2, \"mainCourse\": 2, \"desserts\": 1}', 1, 1),
(20, 4, 2, 'Gold Package', 'gold', 1800.00, 'Premium non-vegetarian selection with specialty dishes', '{\"starters\": 3, \"mainCourse\": 3, \"desserts\": 2}', 1, 2),
(21, 4, 2, 'Diamond Package', 'diamond', 25.00, 'Gourmet non-vegetarian feast with signature specialties', '{\"starters\":4,\"mainCourse\":4,\"desserts\":3}', 1, 3);

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `image_name` varchar(255) NOT NULL,
  `category_id` int(11) NOT NULL,
  `path` varchar(500) NOT NULL,
  `file_key` varchar(255) NOT NULL,
  `file_size` int(11) DEFAULT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `dimensions` varchar(20) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gallery`
--

INSERT INTO `gallery` (`id`, `image_name`, `category_id`, `path`, `file_key`, `file_size`, `file_type`, `dimensions`, `is_active`, `created_at`, `updated_at`) VALUES
(18, 'Vivenza Game Lounge', 3, 'uploads/gallery/original/68adc4deba61e_1756218590.jpeg', '68adc4deba61e_1756218590', 51741, 'image/jpeg', '1152x560', 1, '2025-08-26 14:29:50', '2025-08-26 14:29:50'),
(19, 'Farmhouse with Lawn', 3, 'uploads/gallery/original/68adc5b58b8dc_1756218805.jpeg', '68adc5b58b8dc_1756218805', 112460, 'image/jpeg', '1152x560', 1, '2025-08-26 14:33:25', '2025-08-26 14:33:25'),
(20, 'Vivenza Green Corner', 3, 'uploads/gallery/original/68adc5ee53f37_1756218862.jpeg', '68adc5ee53f37_1756218862', 96241, 'image/jpeg', '1152x560', 1, '2025-08-26 14:34:22', '2025-08-26 14:34:22'),
(21, 'Vivenza Swimming Pool', 3, 'uploads/gallery/original/68adc614b0ac3_1756218900.jpeg', '68adc614b0ac3_1756218900', 100712, 'image/jpeg', '1152x864', 1, '2025-08-26 14:35:00', '2025-08-26 14:35:00'),
(22, 'Vivenza Night View', 3, 'uploads/gallery/original/68be6c1d24a20_1757309981.jpeg', '68be6c1d24a20_1757309981', 122797, 'image/jpeg', '1280x582', 1, '2025-08-26 14:35:43', '2025-09-08 05:39:41'),
(23, 'Farmhouse Event Setup', 1, 'uploads/gallery/original/68adc68326bba_1756219011.jpeg', '68adc68326bba_1756219011', 131909, 'image/jpeg', '1152x560', 1, '2025-08-26 14:36:51', '2025-08-26 14:36:51'),
(24, 'Farmhouse Wedding Arch', 1, 'uploads/gallery/original/68adc6c8e8a6c_1756219080.jpeg', '68adc6c8e8a6c_1756219080', 167930, 'image/jpeg', '1152x560', 1, '2025-08-26 14:38:01', '2025-08-26 14:38:01'),
(25, 'Farmhouse Serenity Garden', 1, 'uploads/gallery/original/68adc707885b9_1756219143.jpeg', '68adc707885b9_1756219143', 132895, 'image/jpeg', '1152x560', 1, '2025-08-26 14:39:03', '2025-08-26 14:39:03'),
(26, 'Freshwater Pool', 1, 'uploads/gallery/original/68adc74a28665_1756219210.jpeg', '68adc74a28665_1756219210', 116860, 'image/jpeg', '1152x560', 1, '2025-08-26 14:40:10', '2025-08-26 14:40:10'),
(27, 'Floral Garden Platform', 1, 'uploads/gallery/original/68adc79953c00_1756219289.jpeg', '68adc79953c00_1756219289', 123376, 'image/jpeg', '1152x560', 1, '2025-08-26 14:41:29', '2025-08-26 14:41:29'),
(28, 'Farmhouse Garden Night', 2, 'uploads/gallery/original/68adc887c435b_1756219527.jpeg', '68adc887c435b_1756219527', 70304, 'image/jpeg', '1152x560', 1, '2025-08-26 14:45:27', '2025-08-26 14:45:27'),
(29, 'Farmhouse Garden Area', 2, 'uploads/gallery/original/68adc98f554ac_1756219791.jpeg', '68adc98f554ac_1756219791', 126732, 'image/jpeg', '1152x560', 1, '2025-08-26 14:49:51', '2025-08-26 14:49:51'),
(30, 'Farmhouse Outdoor Evening', 2, 'uploads/gallery/original/68adc9c50ce4e_1756219845.jpeg', '68adc9c50ce4e_1756219845', 50043, 'image/jpeg', '1152x560', 1, '2025-08-26 14:50:45', '2025-08-26 14:50:45'),
(31, 'Dining Space', 2, 'uploads/gallery/original/68adc9d31826f_1756219859.jpeg', '68adc9d31826f_1756219859', 43988, 'image/jpeg', '1152x560', 1, '2025-08-26 14:50:59', '2025-08-26 14:54:15'),
(32, 'Casual Lounge', 2, 'uploads/gallery/original/68adc9de27910_1756219870.jpeg', '68adc9de27910_1756219870', 48617, 'image/jpeg', '1152x560', 1, '2025-08-26 14:51:10', '2025-08-26 14:53:20'),
(33, 'Dining Lounge Area', 2, 'uploads/gallery/original/68adc9e8e0ba4_1756219880.jpeg', '68adc9e8e0ba4_1756219880', 51574, 'image/jpeg', '1152x560', 1, '2025-08-26 14:51:20', '2025-08-26 14:53:48'),
(35, 'Event', 1, 'uploads/gallery/original/68be6ae2b3ae5_1757309666.jpeg', '68be6ae2b3ae5_1757309666', 141173, 'image/jpeg', '1280x582', 1, '2025-09-08 05:34:26', '2025-09-08 05:34:26'),
(37, 'Event', 2, 'uploads/gallery/original/68be6b240c3fa_1757309732.jpeg', '68be6b240c3fa_1757309732', 180652, 'image/jpeg', '1280x582', 1, '2025-09-08 05:35:32', '2025-09-08 05:35:32'),
(38, 'Event', 3, 'uploads/gallery/original/68be6b433a2de_1757309763.jpeg', '68be6b433a2de_1757309763', 163145, 'image/jpeg', '1280x582', 1, '2025-09-08 05:36:03', '2025-09-08 05:36:03'),
(39, 'Event', 1, 'uploads/gallery/original/68be6b7f8f31c_1757309823.jpeg', '68be6b7f8f31c_1757309823', 147732, 'image/jpeg', '1280x582', 1, '2025-09-08 05:37:03', '2025-09-08 05:37:03'),
(40, 'event', 3, 'uploads/gallery/original/68be6bafe8d73_1757309871.jpeg', '68be6bafe8d73_1757309871', 137456, 'image/jpeg', '1280x582', 1, '2025-09-08 05:37:52', '2025-09-08 05:37:52');

-- --------------------------------------------------------

--
-- Table structure for table `hero_slides`
--

CREATE TABLE `hero_slides` (
  `id` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `subtitle` varchar(512) NOT NULL,
  `primary_button` varchar(100) NOT NULL,
  `secondary_button` varchar(100) NOT NULL,
  `primary_button_link` varchar(255) NOT NULL,
  `secondary_button_link` varchar(255) NOT NULL,
  `display_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hero_slides`
--

INSERT INTO `hero_slides` (`id`, `image`, `title`, `subtitle`, `primary_button`, `secondary_button`, `primary_button_link`, `secondary_button_link`, `display_order`, `created_at`, `updated_at`) VALUES
(8, 'hero_68ad9718642b5.png', 'Welcome to Vivenza', 'Experience luxury and elegance at Telangana\'s most premium farmhouse', 'Contact us', 'Gallery', 'https://www.vivenza.co.in/contact', 'https://www.vivenza.co.in/gallery', 1, '2025-08-26 11:14:32', '2025-09-09 05:15:15'),
(9, 'hero_68ad9988b2987.jpeg', 'Luxury Redefined', 'Immerse yourself in world-class amenities and breathtaking natural beauty', 'Amenities', 'Events', 'https://www.vivenza.co.in/amenities', 'https://www.vivenza.co.in/events', 2, '2025-08-26 11:24:56', '2025-09-09 05:18:04'),
(10, 'hero_68ad9a8db6c9f.jpeg', 'Perfect Getaway', 'Create unforgettable memories with family and friends in our exclusive retreat', 'Plan Your Event', 'See Amenities', 'https://www.vivenza.co.in/events', 'https://www.vivenza.co.in/amenities', 3, '2025-08-26 11:29:17', '2025-09-09 05:16:40'),
(11, 'hero_68ad9b014668e.jpeg', 'Peaceful Paradise', 'Escape the city chaos and reconnect with nature in our serene farmhouse', 'Book Now', 'Contact Us', 'https://www.vivenza.co.in/booking', 'https://www.vivenza.co.in/contact', 4, '2025-08-26 11:31:13', '2025-09-09 05:17:09');

-- --------------------------------------------------------

--
-- Table structure for table `login_otps`
--

CREATE TABLE `login_otps` (
  `id` int(11) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `otp` varchar(6) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `login_otps`
--

INSERT INTO `login_otps` (`id`, `phone`, `otp`, `created_at`) VALUES
(53, '7981713542', '791208', '2025-09-18 04:35:23'),
(59, '8008258888', '777611', '2025-09-29 08:15:49'),
(84, '9121470296', '185079', '2025-10-03 09:10:14'),
(137, '8008918888', '289566', '2025-10-23 12:26:11');

-- --------------------------------------------------------

--
-- Table structure for table `login_users`
--

CREATE TABLE `login_users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `identity_type` enum('aadhaar','pan','driving_license','passport') DEFAULT NULL,
  `identity_document` varchar(500) DEFAULT NULL,
  `identity_verified` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `login_users`
--

INSERT INTO `login_users` (`id`, `name`, `phone`, `email`, `address`, `created_at`, `identity_type`, `identity_document`, `identity_verified`) VALUES
(10, 'MAHA', '9697798888', 'mahaspice@gsrhospitality.com', 'hyderabad', '2025-09-29 08:17:15', NULL, NULL, 0),
(22, 'Karthik Banoth', '9121740296', 'banothkarthik8@gmail.com', '18-81/171', '2025-10-09 21:54:19', 'aadhaar', 'uploads/identity/identity_9121740296_1760046859.pdf', 0),
(25, 'sohail', '8328497607', 'sohailmudabbir@gmail.com', 's1-njds ,vyiudbah', '2025-11-09 16:50:23', 'pan', 'uploads/identity/identity_8328497607_1762707023.jpeg', 0);

-- --------------------------------------------------------

--
-- Table structure for table `otp_verification`
--

CREATE TABLE `otp_verification` (
  `id` int(11) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `otp` varchar(6) NOT NULL,
  `created_at` datetime NOT NULL,
  `verified` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `weekday_price` varchar(50) NOT NULL,
  `weekend_price` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`id`, `name`, `weekday_price`, `weekend_price`, `description`, `sort_order`) VALUES
(1, 'Full Farmhouse Stay', '50000', '55000', 'Access to all 4 bedrooms, halls, and amenities', 1),
(5, 'Full Farmhouse Stay(Including Garden Area)', '50000', '55000', 'Access to all 4 bedrooms, halls, and amenities', 2);

-- --------------------------------------------------------

--
-- Table structure for table `package_features`
--

CREATE TABLE `package_features` (
  `id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `feature` text NOT NULL,
  `sort_order` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `package_features`
--

INSERT INTO `package_features` (`id`, `package_id`, `feature`, `sort_order`) VALUES
(45, 1, 'All 4 AC bedrooms', 1),
(46, 1, '4 spacious halls', 2),
(47, 1, 'Swimming pool access', 3),
(48, 1, 'Garden area access', 4),
(49, 1, '24/7 security', 5),
(50, 5, 'All 4 AC bedrooms', 1),
(51, 5, 'Swimming pool access', 2),
(52, 5, '4 spacious halls', 3),
(53, 5, '24/7 security', 4);

-- --------------------------------------------------------

--
-- Table structure for table `pricing_categories`
--

CREATE TABLE `pricing_categories` (
  `id` int(11) NOT NULL,
  `package_title` varchar(100) NOT NULL,
  `fullday_price` decimal(10,2) NOT NULL,
  `requirements` text DEFAULT NULL,
  `min_guests` int(11) NOT NULL,
  `max_guests` int(11) NOT NULL,
  `extra_per_guest` decimal(10,2) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pricing_categories`
--

INSERT INTO `pricing_categories` (`id`, `package_title`, `fullday_price`, `requirements`, `min_guests`, `max_guests`, `extra_per_guest`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'Weekdays (Mon-Thurs)', 30000.00, '✅ 1 Room + Hall + Attached Bath\n✅ AC Snooker Game Hall\n✅ Lawn, Parking, Power Backup\n✅ Pool Area & Party Setup\n✅ 4 Rooms + Attached Baths', 10, 25, 1000.00, 1, '2025-07-13 21:39:19', '2025-10-24 06:42:33'),
(2, 'Weekends (Fri-Sun)', 35000.00, '✅ 1 Room + Hall + Attached Bath\n✅ AC Snooker Game Hall\n✅ Lawn, Parking, Power Backup\n✅ Pool Area & Party Setup\n✅ 4 Rooms + Attached Baths', 10, 25, 1000.00, 2, '2025-07-13 21:39:19', '2025-10-24 06:42:22'),
(3, 'Full FarmHouse Stay Weekdays (Mon-Thurs)', 50000.00, '✅ Lush green lawns\n✅ Spacious Lawn & Outdoor Spaces\n✅ Spacious indoor hall\n✅ Private poolside area\n✅ Ample parking space\n✅ Full Farmhouse Stay', 50, 500, 1000.00, 3, '2025-07-13 21:39:19', '2025-09-09 05:29:10'),
(4, 'Full FarmHouse Stay Weekends (Fri-Sun)', 55000.00, '✅ Lush green lawns\n✅ Spacious Lawn & Outdoor Spaces\n✅ Spacious indoor hall\n✅ Private poolside area\n✅ Ample parking space\n✅ Full Farmhouse Stay', 50, 500, 500.00, 4, '2025-07-13 21:39:19', '2025-09-09 05:29:45');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accommodations`
--
ALTER TABLE `accommodations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `accommodation_features`
--
ALTER TABLE `accommodation_features`
  ADD PRIMARY KEY (`id`),
  ADD KEY `accommodation_id` (`accommodation_id`);

--
-- Indexes for table `additional_services`
--
ALTER TABLE `additional_services`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `key_name` (`key_name`);

--
-- Indexes for table `admin_sms_numbers`
--
ALTER TABLE `admin_sms_numbers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone_number` (`phone_number`);

--
-- Indexes for table `amenity_categories`
--
ALTER TABLE `amenity_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `amenity_items`
--
ALTER TABLE `amenity_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `booking_id` (`booking_id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `booking_additional_services`
--
ALTER TABLE `booking_additional_services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `booking_food_services`
--
ALTER TABLE `booking_food_services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `package_id` (`package_id`),
  ADD KEY `cuisine_type_id` (`cuisine_type_id`);

--
-- Indexes for table `booking_packages`
--
ALTER TABLE `booking_packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `business_details`
--
ALTER TABLE `business_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `date_blocks`
--
ALTER TABLE `date_blocks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_date_booking` (`blocked_date`,`booking_id`),
  ADD KEY `idx_blocked_date` (`blocked_date`),
  ADD KEY `idx_block_type` (`block_type`),
  ADD KEY `idx_booking_id` (`booking_id`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `event_categories`
--
ALTER TABLE `event_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `event_items`
--
ALTER TABLE `event_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_category_id` (`event_category_id`);

--
-- Indexes for table `food_categories`
--
ALTER TABLE `food_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `key_name` (`key_name`);

--
-- Indexes for table `food_cuisine_types`
--
ALTER TABLE `food_cuisine_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `key_name` (`key_name`);

--
-- Indexes for table `food_items`
--
ALTER TABLE `food_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `food_packages`
--
ALTER TABLE `food_packages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `cuisine_type_id` (`cuisine_type_id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `file_key` (`file_key`),
  ADD KEY `idx_category` (`category_id`),
  ADD KEY `idx_active` (`is_active`),
  ADD KEY `idx_created` (`created_at`);

--
-- Indexes for table `hero_slides`
--
ALTER TABLE `hero_slides`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `login_otps`
--
ALTER TABLE `login_otps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_phone_otp` (`phone`,`otp`);

--
-- Indexes for table `login_users`
--
ALTER TABLE `login_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- Indexes for table `otp_verification`
--
ALTER TABLE `otp_verification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `phone` (`phone`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `package_features`
--
ALTER TABLE `package_features`
  ADD PRIMARY KEY (`id`),
  ADD KEY `package_id` (`package_id`);

--
-- Indexes for table `pricing_categories`
--
ALTER TABLE `pricing_categories`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accommodations`
--
ALTER TABLE `accommodations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `accommodation_features`
--
ALTER TABLE `accommodation_features`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=202;

--
-- AUTO_INCREMENT for table `additional_services`
--
ALTER TABLE `additional_services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `admin_sms_numbers`
--
ALTER TABLE `admin_sms_numbers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `amenity_categories`
--
ALTER TABLE `amenity_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `amenity_items`
--
ALTER TABLE `amenity_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=148;

--
-- AUTO_INCREMENT for table `booking_additional_services`
--
ALTER TABLE `booking_additional_services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=143;

--
-- AUTO_INCREMENT for table `booking_food_services`
--
ALTER TABLE `booking_food_services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `booking_packages`
--
ALTER TABLE `booking_packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `business_details`
--
ALTER TABLE `business_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `date_blocks`
--
ALTER TABLE `date_blocks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=137;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `event_categories`
--
ALTER TABLE `event_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `event_items`
--
ALTER TABLE `event_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=111;

--
-- AUTO_INCREMENT for table `food_categories`
--
ALTER TABLE `food_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `food_cuisine_types`
--
ALTER TABLE `food_cuisine_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `food_items`
--
ALTER TABLE `food_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=168;

--
-- AUTO_INCREMENT for table `food_packages`
--
ALTER TABLE `food_packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `hero_slides`
--
ALTER TABLE `hero_slides`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `login_otps`
--
ALTER TABLE `login_otps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=143;

--
-- AUTO_INCREMENT for table `login_users`
--
ALTER TABLE `login_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `otp_verification`
--
ALTER TABLE `otp_verification`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `package_features`
--
ALTER TABLE `package_features`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `pricing_categories`
--
ALTER TABLE `pricing_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `accommodation_features`
--
ALTER TABLE `accommodation_features`
  ADD CONSTRAINT `accommodation_features_ibfk_1` FOREIGN KEY (`accommodation_id`) REFERENCES `accommodations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `amenity_items`
--
ALTER TABLE `amenity_items`
  ADD CONSTRAINT `amenity_items_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `amenity_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `booking_packages` (`id`);

--
-- Constraints for table `booking_additional_services`
--
ALTER TABLE `booking_additional_services`
  ADD CONSTRAINT `booking_additional_services_ibfk_1` FOREIGN KEY (`service_id`) REFERENCES `additional_services` (`id`);

--
-- Constraints for table `booking_food_services`
--
ALTER TABLE `booking_food_services`
  ADD CONSTRAINT `booking_food_services_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `food_categories` (`id`),
  ADD CONSTRAINT `booking_food_services_ibfk_2` FOREIGN KEY (`package_id`) REFERENCES `food_packages` (`id`),
  ADD CONSTRAINT `booking_food_services_ibfk_3` FOREIGN KEY (`cuisine_type_id`) REFERENCES `food_cuisine_types` (`id`);

--
-- Constraints for table `date_blocks`
--
ALTER TABLE `date_blocks`
  ADD CONSTRAINT `date_blocks_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`) ON DELETE CASCADE;

--
-- Constraints for table `event_items`
--
ALTER TABLE `event_items`
  ADD CONSTRAINT `event_items_ibfk_1` FOREIGN KEY (`event_category_id`) REFERENCES `event_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `food_packages`
--
ALTER TABLE `food_packages`
  ADD CONSTRAINT `food_packages_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `food_categories` (`id`),
  ADD CONSTRAINT `food_packages_ibfk_2` FOREIGN KEY (`cuisine_type_id`) REFERENCES `food_cuisine_types` (`id`);

--
-- Constraints for table `gallery`
--
ALTER TABLE `gallery`
  ADD CONSTRAINT `gallery_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `package_features`
--
ALTER TABLE `package_features`
  ADD CONSTRAINT `package_features_ibfk_1` FOREIGN KEY (`package_id`) REFERENCES `packages` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
