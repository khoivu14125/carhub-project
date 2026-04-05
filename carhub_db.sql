-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 05, 2026 at 09:20 AM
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
-- Database: `carhub_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(50) NOT NULL,
  `entity_id` int(11) DEFAULT NULL,
  `actor_id` int(11) DEFAULT NULL,
  `actor_role` varchar(20) DEFAULT NULL,
  `actor_name` varchar(255) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `action`, `entity_type`, `entity_id`, `actor_id`, `actor_role`, `actor_name`, `details`, `ip_address`, `created_at`) VALUES
(1, 'LOGIN', 'USER', 4, NULL, NULL, NULL, '{\"email\":\"nguyenkhoi14125@gmail.com\",\"method\":\"google\"}', '::1', '2026-04-05 06:58:23'),
(2, 'CAR_UPDATE', 'CAR', 6, 4, 'seller', 'john', '{\"brand\":\"Mercedes-Benz\",\"model\":\"C300 AMG\",\"year\":\"2022\",\"price\":\"1570000000\"}', '::1', '2026-04-05 06:58:44'),
(3, 'LOGIN', 'USER', 3, NULL, NULL, NULL, '{\"email\":\"dangkhoi14125@gmail.com\",\"method\":\"google\"}', '::1', '2026-04-05 06:59:00'),
(4, 'LOGIN', 'USER', 3, NULL, NULL, NULL, '{\"email\":\"dangkhoi14125@gmail.com\",\"method\":\"google\"}', '::1', '2026-04-05 07:13:59');

-- --------------------------------------------------------

--
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `id` int(11) NOT NULL,
  `brand` varchar(100) NOT NULL,
  `model_name` varchar(100) NOT NULL,
  `year` int(11) NOT NULL,
  `price` bigint(20) DEFAULT NULL,
  `specs` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `images` text DEFAULT NULL,
  `seller_id` int(11) DEFAULT NULL,
  `status` enum('pending','approved','rejected','sold') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`id`, `brand`, `model_name`, `year`, `price`, `specs`, `description`, `images`, `seller_id`, `status`, `created_at`) VALUES
(1, 'Porsche', 'Taycan Turbo GT', 2020, 3200000000, '', '', 'https://res.cloudinary.com/dtzfgob4p/image/upload/v1773469842/carhub_assets/shieadeudnejdf5c52gb.jpg,https://res.cloudinary.com/dtzfgob4p/image/upload/v1773469842/carhub_assets/d12fagegmzubt2vewhp7.jpg,https://res.cloudinary.com/dtzfgob4p/image/upload/v1773469908/carhub_assets/f6dlbslj3qrgs7mtgjjv.jpg,https://res.cloudinary.com/dtzfgob4p/image/upload/v1773469908/carhub_assets/ua3fr5euqvoamxrvtd4h.jpg,https://res.cloudinary.com/dtzfgob4p/image/upload/v1773469908/carhub_assets/ashp14aj5uj4lkgmsjmo.jpg', 1, 'approved', '2026-03-10 07:06:07'),
(6, 'Mercedes-Benz', 'C300 AMG', 2022, 1570000000, '- Động cơ: 2.0L Turbo\r\n- Công suất: 258 mã lực\r\n- Hộp số: Tự động 9 cấp (9G-TRONIC)\r\n- Dẫn động: Cầu sau (RWD)\r\n- Mức tiêu hao nhiên liệu: ~6.9L/100km\r\n\r\nTrang bị:\r\n- Màn hình kép 12.3 inch\r\n- Hệ thống âm thanh Burmester\r\n- Cửa sổ trời toàn cảnh\r\n- Camera 360\r\n- Ghế da chỉnh điện + nhớ vị trí\r\n\r\nTình trạng:\r\n- Xe cá nhân, không kinh doanh\r\n- Bảo dưỡng hãng đầy đủ\r\n- Không tai nạn, không ngập nước', '', 'https://res.cloudinary.com/dtzfgob4p/image/upload/v1775363264/carhub/cars/ytdk87pehvlphrtkbllg.jpg,https://res.cloudinary.com/dtzfgob4p/image/upload/v1775363263/carhub/cars/rrbm14snve2jarew7tpm.webp,https://res.cloudinary.com/dtzfgob4p/image/upload/v1775363265/carhub/cars/tjkddfflppmqjkui1sge.webp,https://res.cloudinary.com/dtzfgob4p/image/upload/v1775363265/carhub/cars/aojrgn0w7xkp400ginxa.webp', 4, 'approved', '2026-04-05 04:27:45'),
(7, 'VinFast', 'VF8 Plus', 2023, 1120000000, '- Động cơ: Điện\r\n- Công suất: ~402 mã lực\r\n- Dẫn động: AWD\r\n- Pin: ~82 kWh\r\n- Quãng đường: ~400km/lần sạc\r\n\r\nTrang bị:\r\n- Màn hình 15.6 inch\r\n- ADAS (hỗ trợ lái nâng cao)\r\n- Camera 360\r\n- Điều khiển bằng giọng nói\r\n\r\nTình trạng:\r\n- Xe mới 95%\r\n- Pin còn tốt\r\n- Bảo hành hãng', '', 'https://res.cloudinary.com/dtzfgob4p/image/upload/v1775363788/carhub/cars/yjsc6wczlvgprjqlkyut.jpg', 4, 'rejected', '2026-04-05 04:36:28');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `car_id` int(11) DEFAULT NULL,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deposits`
--

CREATE TABLE `deposits` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL COMMENT 'Đơn hàng liên kết',
  `buyer_id` int(11) NOT NULL COMMENT 'Người đặt cọc',
  `amount` bigint(20) NOT NULL DEFAULT 50000000 COMMENT 'Số tiền đặt cọc - cố định 50 triệu',
  `transaction_id` varchar(255) DEFAULT NULL COMMENT 'Mã giao dịch từ Sepay',
  `transfer_content` varchar(255) DEFAULT NULL COMMENT 'Nội dung chuyển khoản',
  `transfer_from` varchar(255) DEFAULT NULL COMMENT 'Tài khoản chuyển',
  `bank_code` varchar(20) DEFAULT NULL COMMENT 'Mã ngân hàng',
  `status` enum('pending','verified','rejected','refunded') NOT NULL DEFAULT 'pending' COMMENT 'Trạng thái',
  `payment_method` varchar(50) DEFAULT 'sepay_qr' COMMENT 'Phương thức thanh toán',
  `verified_by` int(11) DEFAULT NULL COMMENT 'Admin xác minh',
  `verified_at` datetime DEFAULT NULL COMMENT 'Thời gian xác minh',
  `notes` text DEFAULT NULL COMMENT 'Ghi chú',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `deposits`
--

INSERT INTO `deposits` (`id`, `order_id`, `buyer_id`, `amount`, `transaction_id`, `transfer_content`, `transfer_from`, `bank_code`, `status`, `payment_method`, `verified_by`, `verified_at`, `notes`, `created_at`, `updated_at`) VALUES
(1, NULL, 2, 50000000, 'CARHUB17753195969034561', 'CARHUB2', NULL, NULL, 'pending', 'sepay_qr', NULL, NULL, NULL, '2026-04-04 16:19:56', '2026-04-04 16:19:56'),
(2, NULL, 2, 50000000, 'CARHUB17753196379240852', 'CARHUB2', NULL, NULL, 'pending', 'sepay_qr', NULL, NULL, NULL, '2026-04-04 16:20:37', '2026-04-04 16:20:37');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `buyer_id` int(11) DEFAULT NULL,
  `car_id` int(11) DEFAULT NULL,
  `total_amount` decimal(15,2) NOT NULL,
  `deposit_amount` decimal(15,2) DEFAULT 0.00,
  `remaining_amount` decimal(15,2) DEFAULT 0.00,
  `full_name` varchar(255) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `address` text NOT NULL,
  `order_status` enum('pending','processing','confirmed','shipping','delivered','cancelled') NOT NULL DEFAULT 'pending',
  `paymentMethod` enum('momo','zalopay') NOT NULL,
  `paymentType` varchar(50) DEFAULT 'deposit_10_percent',
  `paymentStatus` enum('unpaid','paid','failed') DEFAULT 'unpaid',
  `transactionId` varchar(255) DEFAULT NULL,
  `paymentDate` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `buyer_id`, `car_id`, `total_amount`, `deposit_amount`, `remaining_amount`, `full_name`, `phone_number`, `address`, `order_status`, `paymentMethod`, `paymentType`, `paymentStatus`, `transactionId`, `paymentDate`, `created_at`) VALUES
(84, 2, 1, 3200000000.00, 50000000.00, 3150000000.00, 'Kaison', '0123456789', 'Tháp C4 - Chung cư Picity, 9A, Đường Thạnh Xuân 13, Khu phố 55, Phường Thới An, Thuận An, Ho Chi Minh City, 71515, Vietnam', 'pending', 'momo', 'deposit_fixed_50m', 'paid', 'FAKE_TXN_1775154663580_84', '2026-04-03 01:31:03', '2026-04-02 18:31:00'),
(85, 2, 1, 3200000000.00, 50000000.00, 3150000000.00, 'Kaison', '0123456789', 'Tháp C4 - Chung cư Picity, 9A, Đường Thạnh Xuân 13, Khu phố 55, Phường Thới An, Thuận An, Ho Chi Minh City, 71515, Vietnam', 'pending', 'zalopay', 'deposit_fixed_50m', 'paid', 'FAKE_TXN_1775158630103_85', '2026-04-03 02:37:10', '2026-04-02 19:37:06'),
(86, 2, 1, 3200000000.00, 50000000.00, 3150000000.00, 'Kaison', '0123456789', 'Tháp C4 - Chung cư Picity, 9A, Đường Thạnh Xuân 13, Khu phố 55, Phường Thới An, Thuận An, Ho Chi Minh City, 71515, Vietnam', 'confirmed', 'momo', 'deposit_fixed_50m', 'paid', 'FAKE_TXN_1775165879374_86', '2026-04-03 04:37:59', '2026-04-02 21:37:55'),
(87, 6, 1, 3200000000.00, 50000000.00, 3150000000.00, 'Khôi Vũ', '0868106085', '24a, Nguyễn Văn Tố, Phường Phú Thọ Hòa, Ho Chi Minh City, 72012, Vietnam', 'pending', 'zalopay', 'deposit_10_percent', 'unpaid', NULL, NULL, '2026-04-04 12:25:03'),
(88, 6, 1, 3200000000.00, 50000000.00, 3150000000.00, 'Khôi Vũ', '0868106085', '24a, Nguyễn Văn Tố, Phường Phú Thọ Hòa, Ho Chi Minh City, 72012, Vietnam', 'pending', 'zalopay', 'deposit_10_percent', 'unpaid', NULL, NULL, '2026-04-04 14:54:56'),
(89, 6, 1, 3200000000.00, 50000000.00, 3150000000.00, 'Khôi Vũ', '0868106085', '24a, Nguyễn Văn Tố, Phường Phú Thọ Hòa, Ho Chi Minh City, 72012, Vietnam', 'pending', 'zalopay', 'deposit_10_percent', 'unpaid', NULL, NULL, '2026-04-04 14:55:55'),
(90, 6, 1, 3200000000.00, 50000000.00, 3150000000.00, 'Khôi Vũ', '0868106085', '24a, Nguyễn Văn Tố, Phường Phú Thọ Hòa, Ho Chi Minh City, 72012, Vietnam', 'pending', 'zalopay', 'deposit_10_percent', 'unpaid', NULL, NULL, '2026-04-04 14:58:02'),
(91, 6, 1, 3200000000.00, 50000000.00, 3150000000.00, 'Khôi Vũ', '0868106085', '24a, Nguyễn Văn Tố, Phường Phú Thọ Hòa, Ho Chi Minh City, 72012, Vietnam', 'pending', 'zalopay', 'deposit_10_percent', 'unpaid', NULL, NULL, '2026-04-04 15:00:59'),
(92, 6, 1, 3200000000.00, 50000000.00, 3150000000.00, 'Khôi Vũ', '0868106085', '24a, Nguyễn Văn Tố, Phường Phú Thọ Hòa, Ho Chi Minh City, 72012, Vietnam', 'pending', 'zalopay', 'deposit_10_percent', 'unpaid', NULL, NULL, '2026-04-04 15:01:16'),
(93, 6, 1, 3200000000.00, 50000000.00, 3150000000.00, 'Khôi Vũ', '0868106085', '24a, Nguyễn Văn Tố, Phường Phú Thọ Hòa, Ho Chi Minh City, 72012, Vietnam', 'pending', 'zalopay', 'deposit_10_percent', 'unpaid', NULL, NULL, '2026-04-04 15:12:44'),
(94, 6, 1, 3200000000.00, 50000000.00, 3150000000.00, 'Khôi Vũ', '0868106085', '24a, Nguyễn Văn Tố, Phường Phú Thọ Hòa, Ho Chi Minh City, 72012, Vietnam', 'pending', 'zalopay', 'deposit_10_percent', 'unpaid', NULL, NULL, '2026-04-04 15:20:16'),
(95, 6, 1, 3200000000.00, 50000000.00, 3150000000.00, 'Khôi Vũ', '0868106085', '24a, Nguyễn Văn Tố, Phường Phú Thọ Hòa, Ho Chi Minh City, 72012, Vietnam', 'pending', 'zalopay', 'deposit_10_percent', 'unpaid', NULL, NULL, '2026-04-04 15:20:40'),
(97, 2, 6, 1580000000.00, 50000000.00, 1530000000.00, 'Kaison', '0213456789', 'Tháp C4 - Chung cư Picity, 9A, Đường Thạnh Xuân 13, Khu phố 55, Phường Thới An, Thuận An, Ho Chi Minh City, 71515, Vietnam', 'cancelled', 'zalopay', 'deposit_fixed_50m', 'failed', 'FAKE_TXN_1775364608336_97', '2026-04-05 11:50:08', '2026-04-05 04:50:03'),
(98, 2, 6, 1580000000.00, 50000000.00, 1530000000.00, 'Kaison', '0123456789', 'Tháp C4 - Chung cư Picity, 9A, Đường Thạnh Xuân 13, Phường Thới An, Thuận An, 71500, Vietnam', 'cancelled', 'zalopay', 'deposit_fixed_50m', 'failed', 'FAKE_TXN_1775369441371_98', '2026-04-05 13:10:41', '2026-04-05 06:10:37');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL,
  `price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `car_id`, `price`, `created_at`) VALUES
(84, 84, 1, 3200000000.00, '2026-04-02 18:31:00'),
(85, 85, 1, 3200000000.00, '2026-04-02 19:37:06'),
(86, 86, 1, 3200000000.00, '2026-04-02 21:37:55'),
(87, 87, 1, 3200000000.00, '2026-04-04 12:25:03'),
(88, 88, 1, 3200000000.00, '2026-04-04 14:54:56'),
(89, 89, 1, 3200000000.00, '2026-04-04 14:55:55'),
(90, 90, 1, 3200000000.00, '2026-04-04 14:58:02'),
(91, 91, 1, 3200000000.00, '2026-04-04 15:00:59'),
(92, 92, 1, 3200000000.00, '2026-04-04 15:01:16'),
(93, 93, 1, 3200000000.00, '2026-04-04 15:12:44'),
(94, 94, 1, 3200000000.00, '2026-04-04 15:20:16'),
(95, 95, 1, 3200000000.00, '2026-04-04 15:20:40'),
(97, 97, 6, 1580000000.00, '2026-04-05 04:50:03'),
(98, 98, 6, 1580000000.00, '2026-04-05 06:10:37');

-- --------------------------------------------------------

--
-- Table structure for table `revenue_stats`
--

CREATE TABLE `revenue_stats` (
  `id` int(11) NOT NULL,
  `stat_date` date DEFAULT NULL,
  `total_orders` int(11) DEFAULT 0,
  `total_revenue` decimal(15,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(11) NOT NULL,
  `buyer_id` int(11) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `rating` tinyint(1) NOT NULL CHECK (`rating` between 1 and 5),
  `comment` text DEFAULT NULL,
  `seller_response` text DEFAULT NULL,
  `seller_response_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','seller','buyer') DEFAULT 'buyer',
  `phone` varchar(20) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `login_attempts` int(10) UNSIGNED DEFAULT 0,
  `locked_until` datetime DEFAULT NULL,
  `reset_password_token` varchar(255) DEFAULT NULL,
  `reset_password_expire` bigint(20) DEFAULT NULL,
  `login_otp` varchar(10) DEFAULT NULL,
  `login_otp_expire` bigint(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `otp_code` varchar(6) DEFAULT NULL,
  `otp_expire` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `phone`, `avatar`, `address`, `login_attempts`, `locked_until`, `reset_password_token`, `reset_password_expire`, `login_otp`, `login_otp_expire`, `created_at`, `otp_code`, `otp_expire`) VALUES
(1, 'Hoang Anh', 'anhhhh253@gmail.com', '$2b$10$N9JWDs.VteZExX9UUT8CVO4QxFik6kNAD/ah8TxH5vuWY0mSm.hL.', 'seller', '0123456789', NULL, 'Porsche Sài Gòn, Đường D2, Khu phố 6, Phường Tân Thuận, Ho Chi Minh City, 72800, Vietnam', 0, NULL, NULL, NULL, NULL, NULL, '2026-03-07 08:44:55', NULL, NULL),
(2, 'Kaison', 'kaison@gmail.com', '$2b$10$3HuS2TM2WuSWsdo2MiuUjuMvxz7u8SV27k.YrXzTHDg5EFGTFT/gS', 'buyer', '0123456789', NULL, 'Tháp C4 - Chung cư Picity, 9A, Đường Thạnh Xuân 13, Phường Thới An, Thuận An, 71500, Vietnam', 0, NULL, NULL, NULL, NULL, NULL, '2026-03-07 08:46:33', NULL, NULL),
(3, 'System Admin', 'dangkhoi14125@gmail.com', '$2b$10$bxD37gCy/VYCTfxz.5ea8eM4g9PQ8G0tlqOE08C.HHwlwNPr/WIqu', 'admin', NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-03-07 08:57:59', '465315', 1775364203922),
(4, 'john', 'nguyenkhoi14125@gmail.com', '$2b$10$E0yFZ2xfcUWvJ1XTIb7vbOpGqcqbQkfZok8X1kxSbZ5JY0RwIocve', 'seller', NULL, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, '2026-04-04 08:56:00', NULL, NULL),
(6, 'Khôi Vũ', 'dangkhoi14126@gmail.com', '$2b$10$EIr4AWylHLwOwu7VSIfi.eu39AkuBTsEe3l0SqwHt12QDXlzk/Wt.', 'buyer', '0868106085', NULL, '24a, Nguyễn Văn Tố, Phường Phú Thọ Hòa, Ho Chi Minh City, 72012, Vietnam', 0, NULL, NULL, NULL, NULL, NULL, '2026-04-04 10:42:00', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `viewingrequests`
--

CREATE TABLE `viewingrequests` (
  `id` int(11) NOT NULL,
  `car_id` int(11) NOT NULL,
  `seller_id` int(11) NOT NULL,
  `buyer_id` int(11) DEFAULT NULL,
  `full_name` varchar(255) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `preferred_time` datetime NOT NULL,
  `message` text DEFAULT NULL,
  `status` enum('pending','confirmed','rejected') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `viewingrequests`
--

INSERT INTO `viewingrequests` (`id`, `car_id`, `seller_id`, `buyer_id`, `full_name`, `phone_number`, `preferred_time`, `message`, `status`, `created_at`) VALUES
(1, 1, 1, 2, 'Kaison', '0123456789', '2026-03-25 11:00:00', '', 'confirmed', '2026-03-26 16:36:40'),
(2, 1, 1, 2, 'Kaison', '0123456789', '2026-04-04 10:00:00', '', 'pending', '2026-04-02 20:07:44');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_entity` (`entity_type`,`entity_id`),
  ADD KEY `idx_actor` (`actor_id`),
  ADD KEY `idx_created` (`created_at`);

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`),
  ADD KEY `seller_id` (`seller_id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `car_id` (`car_id`);

--
-- Indexes for table `deposits`
--
ALTER TABLE `deposits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `buyer_id` (`buyer_id`),
  ADD KEY `status` (`status`),
  ADD KEY `transaction_id` (`transaction_id`),
  ADD KEY `created_at` (`created_at`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `buyer_id` (`buyer_id`),
  ADD KEY `car_id` (`car_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_order_items_order` (`order_id`),
  ADD KEY `fk_order_items_car` (`car_id`);

--
-- Indexes for table `revenue_stats`
--
ALTER TABLE `revenue_stats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `stat_date` (`stat_date`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `buyer_id` (`buyer_id`),
  ADD KEY `seller_id` (`seller_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_users_locked_until` (`locked_until`);

--
-- Indexes for table `viewingrequests`
--
ALTER TABLE `viewingrequests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `car_id` (`car_id`),
  ADD KEY `seller_id` (`seller_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `cars`
--
ALTER TABLE `cars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `deposits`
--
ALTER TABLE `deposits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT for table `revenue_stats`
--
ALTER TABLE `revenue_stats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `viewingrequests`
--
ALTER TABLE `viewingrequests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cars`
--
ALTER TABLE `cars`
  ADD CONSTRAINT `cars_ibfk_1` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_car` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_ibfk_3` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `viewingrequests`
--
ALTER TABLE `viewingrequests`
  ADD CONSTRAINT `viewingrequests_ibfk_1` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`),
  ADD CONSTRAINT `viewingrequests_ibfk_2` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
