-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 23, 2024 at 08:29 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `shop_quan_ao_tre_em`
--

-- --------------------------------------------------------

--
-- Table structure for table `chi_tiet_don_hang`
--

CREATE TABLE `chi_tiet_don_hang` (
  `id` bigint NOT NULL,
  `don_hang_id` bigint DEFAULT NULL,
  `san_pham_id` bigint DEFAULT NULL,
  `size_id` varchar(20) DEFAULT NULL,
  `so_luong` int DEFAULT NULL,
  `don_gia` decimal(38,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `chi_tiet_don_hang`
--

INSERT INTO `chi_tiet_don_hang` (`id`, `don_hang_id`, `san_pham_id`, `size_id`, `so_luong`, `don_gia`) VALUES
(17, 16, 11, 'SIZE_3', 15, '150000.00');

-- --------------------------------------------------------

--
-- Table structure for table `danh_muc`
--

CREATE TABLE `danh_muc` (
  `id` bigint NOT NULL,
  `ten_danh_muc` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `danh_muc`
--

INSERT INTO `danh_muc` (`id`, `ten_danh_muc`) VALUES
(1, 'Áo'),
(2, 'Quần'),
(3, 'Váy'),
(4, 'Phụ kiện');

-- --------------------------------------------------------

--
-- Table structure for table `don_hang`
--

CREATE TABLE `don_hang` (
  `id` bigint NOT NULL,
  `nguoi_dung_id` bigint DEFAULT NULL,
  `ngay_dat` datetime DEFAULT CURRENT_TIMESTAMP,
  `tong_tien` decimal(38,2) DEFAULT NULL,
  `trang_thai` varchar(50) DEFAULT 'CHO_XAC_NHAN',
  `ghi_chu` varchar(255) DEFAULT NULL,
  `phuong_thuc_thanh_toan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `don_hang`
--

INSERT INTO `don_hang` (`id`, `nguoi_dung_id`, `ngay_dat`, `tong_tien`, `trang_thai`, `ghi_chu`, `phuong_thuc_thanh_toan`) VALUES
(16, 4, '2024-12-23 15:28:03', '2250000.00', 'DA_GIAO', 'Giao nhanh không tôi boom hàng ', 'COD');

-- --------------------------------------------------------

--
-- Table structure for table `nguoi_dung`
--

CREATE TABLE `nguoi_dung` (
  `id` bigint NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` text,
  `role` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `nguoi_dung`
--

INSERT INTO `nguoi_dung` (`id`, `username`, `password`, `full_name`, `email`, `phone`, `address`, `role`) VALUES
(1, 'admin', '123456', 'Admin', 'admin@example.com', '0123456789', 'Địa chỉ admin', 'ADMIN'),
(4, 'Aloi ', '123456', 'Giàng À Lôi', 'Aloi@gmail.com', '0123456781', 'Hà Nội Xịn ', 'KHACH_HANG');

-- --------------------------------------------------------

--
-- Table structure for table `san_pham`
--

CREATE TABLE `san_pham` (
  `id` bigint NOT NULL,
  `ten_san_pham` varchar(255) NOT NULL,
  `mo_ta` varchar(255) DEFAULT NULL,
  `gia` decimal(38,2) DEFAULT NULL,
  `so_luong` int NOT NULL,
  `hinh_anh` varchar(255) DEFAULT NULL,
  `danh_muc_id` bigint DEFAULT NULL,
  `size_id` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `san_pham`
--

INSERT INTO `san_pham` (`id`, `ten_san_pham`, `mo_ta`, `gia`, `so_luong`, `hinh_anh`, `danh_muc_id`, `size_id`) VALUES
(1, 'Áo thun trơn trắng ', 'Áo thun cotton  thoáng mát ', '150000.00', 50, '/images/products/1734937786978_1734779799722_m_1563443822.jpg', 1, 'SIZE_4'),
(2, 'Bộ quần áo kaki cho bé trai (vàng)', 'Quần áo kaki giữu form tốt, thòi trang', '250000.00', 30, '/images/products/1734938177898_1734779736730_1563416558.jpg', 2, 'SIZE_4'),
(3, 'Váy công chúa (trắng)', 'Váy công chúa dễ thương, hiền dịu.', '300000.00', 20, '/images/products/1734938255629_1734779752917_m_1563443769.jpg', 3, 'SIZE_3'),
(4, 'Đồ bộ học tiết chữ V cho bé trai', 'Bộ quần áo thun chữ V thoáng mát, cotton co dãn 4 chiều', '300000.00', 40, '/images/products/1734938391948_1734782348270_1563246897.jpg', 1, 'SIZE_4'),
(5, 'Áo khoác denim cho bé gái ', 'Áo khoác denim phong cách', '280000.00', 25, '/images/products/1734938422744_1734840192320_1734782331196_product3.jpg', 1, 'SIZE_4'),
(6, 'Quần short kaki cho bé', 'Quần short kaki thoáng mát', '180000.00', 35, '/images/products/1734938440534_1734779430718_product2.jpg', 2, 'SIZE_2'),
(7, 'Váy hoa nhí', 'Váy hoa nh xinh xắn', '220000.00', 30, '/images/products/1734938463141_1734779778892_m_1563443021.jpg', 3, 'SIZE_3'),
(8, 'Nón bucket', 'Nón bucket thời trang', '120000.00', 45, '/images/products/1734938474900_nonbucket.jpg', 4, 'SIZE_1'),
(9, 'Váy công chúa (hồng)', 'Váy công chúa dễ thương.', '250000.00', 232, '/images/products/1734938523384_1734782313013_m_1563443778.jpg', 3, 'SIZE_1'),
(10, 'Áo thun chất ', 'áo thun cotton thoáng mát ', '1000000.00', 100000, '/images/products/1734938531846_1734842277418_ao1.jpg', 1, 'SIZE_1'),
(11, 'Túi đeo chéo cá tính cho bé trai', 'Túi đeo chéo chất đa năng, tiện dụng.', '150000.00', 100, '/images/products/1734938584266_1734841359433_tuideocheochobe.jpg', 4, 'SIZE_4'),
(12, 'Túi đeo chéo nữ tính cho bé gái ', 'Túi đeo chéo dễ thương ', '250000.00', 80, '/images/products/1734938614496_tuibegai.jpg', 4, 'SIZE_3');

-- --------------------------------------------------------

--
-- Table structure for table `san_pham_size`
--

CREATE TABLE `san_pham_size` (
  `id` bigint NOT NULL,
  `san_pham_id` bigint NOT NULL,
  `size_id` varchar(20) NOT NULL,
  `so_luong` int NOT NULL DEFAULT '0',
  `gia` decimal(38,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `san_pham_size`
--

INSERT INTO `san_pham_size` (`id`, `san_pham_id`, `size_id`, `so_luong`, `gia`) VALUES
(1, 1, 'SIZE_1', 10, '150000.00'),
(2, 1, 'SIZE_2', 10, '150000.00'),
(3, 1, 'SIZE_3', 10, '150000.00'),
(4, 1, 'SIZE_4', 20, '150000.00'),
(5, 2, 'SIZE_1', 10, '250000.00'),
(6, 2, 'SIZE_2', 5, '250000.00'),
(7, 2, 'SIZE_3', 5, '250000.00'),
(8, 2, 'SIZE_4', 10, '250000.00'),
(9, 3, 'SIZE_1', 5, '300000.00'),
(10, 3, 'SIZE_2', 5, '300000.00'),
(11, 3, 'SIZE_3', 5, '300000.00'),
(12, 3, 'SIZE_4', 5, '300000.00'),
(13, 4, 'SIZE_1', 10, '300000.00'),
(14, 4, 'SIZE_2', 10, '300000.00'),
(15, 4, 'SIZE_3', 10, '300000.00'),
(16, 4, 'SIZE_4', 10, '300000.00'),
(17, 5, 'SIZE_1', 10, '280000.00'),
(18, 5, 'SIZE_2', 5, '280000.00'),
(19, 5, 'SIZE_3', 5, '280000.00'),
(20, 5, 'SIZE_4', 5, '280000.00'),
(21, 6, 'SIZE_1', 10, '180000.00'),
(22, 6, 'SIZE_2', 10, '180000.00'),
(23, 6, 'SIZE_3', 10, '180000.00'),
(24, 6, 'SIZE_4', 5, '180000.00'),
(25, 7, 'SIZE_1', 10, '220000.00'),
(26, 7, 'SIZE_2', 5, '220000.00'),
(27, 7, 'SIZE_3', 10, '220000.00'),
(28, 7, 'SIZE_4', 5, '220000.00'),
(29, 8, 'SIZE_1', 10, '120000.00'),
(30, 8, 'SIZE_2', 10, '120000.00'),
(31, 8, 'SIZE_3', 10, '120000.00'),
(32, 8, 'SIZE_4', 15, '120000.00'),
(33, 9, 'SIZE_1', 100, '250000.00'),
(34, 9, 'SIZE_2', 50, '250000.00'),
(35, 9, 'SIZE_3', 50, '250000.00'),
(36, 9, 'SIZE_4', 32, '250000.00'),
(37, 10, 'SIZE_1', 50000, '1000000.00'),
(38, 10, 'SIZE_2', 20000, '1000000.00'),
(39, 10, 'SIZE_3', 20000, '1000000.00'),
(40, 10, 'SIZE_4', 10000, '1000000.00'),
(41, 11, 'SIZE_1', 50, '150000.00'),
(42, 11, 'SIZE_2', 20, '150000.00'),
(43, 11, 'SIZE_3', 20, '150000.00'),
(44, 11, 'SIZE_4', 10, '150000.00'),
(45, 12, 'SIZE_1', 40, '250000.00'),
(46, 12, 'SIZE_2', 10, '250000.00'),
(47, 12, 'SIZE_3', 20, '250000.00'),
(48, 12, 'SIZE_4', 10, '250000.00');

-- --------------------------------------------------------

--
-- Table structure for table `size`
--

CREATE TABLE `size` (
  `id` varchar(20) NOT NULL,
  `ten_size` varchar(255) DEFAULT NULL,
  `kich_thuoc` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `size`
--

INSERT INTO `size` (`id`, `ten_size`, `kich_thuoc`) VALUES
('SIZE_1', 'Size 1', '3-5 tuổi'),
('SIZE_2', 'Size 2', '5-7 tuổi'),
('SIZE_3', 'Size 3', '7-9 tuổi'),
('SIZE_4', 'Size 4', '9-11 tuổi ');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `chi_tiet_don_hang`
--
ALTER TABLE `chi_tiet_don_hang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `don_hang_id` (`don_hang_id`),
  ADD KEY `san_pham_id` (`san_pham_id`),
  ADD KEY `size_id` (`size_id`);

--
-- Indexes for table `danh_muc`
--
ALTER TABLE `danh_muc`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `don_hang`
--
ALTER TABLE `don_hang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `nguoi_dung_id` (`nguoi_dung_id`);

--
-- Indexes for table `nguoi_dung`
--
ALTER TABLE `nguoi_dung`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `san_pham`
--
ALTER TABLE `san_pham`
  ADD PRIMARY KEY (`id`),
  ADD KEY `danh_muc_id` (`danh_muc_id`),
  ADD KEY `size_id` (`size_id`);

--
-- Indexes for table `san_pham_size`
--
ALTER TABLE `san_pham_size`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_san_pham_size` (`san_pham_id`,`size_id`),
  ADD KEY `size_id` (`size_id`);

--
-- Indexes for table `size`
--
ALTER TABLE `size`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `chi_tiet_don_hang`
--
ALTER TABLE `chi_tiet_don_hang`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `danh_muc`
--
ALTER TABLE `danh_muc`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `don_hang`
--
ALTER TABLE `don_hang`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `nguoi_dung`
--
ALTER TABLE `nguoi_dung`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `san_pham`
--
ALTER TABLE `san_pham`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `san_pham_size`
--
ALTER TABLE `san_pham_size`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `chi_tiet_don_hang`
--
ALTER TABLE `chi_tiet_don_hang`
  ADD CONSTRAINT `chi_tiet_don_hang_ibfk_1` FOREIGN KEY (`don_hang_id`) REFERENCES `don_hang` (`id`),
  ADD CONSTRAINT `chi_tiet_don_hang_ibfk_2` FOREIGN KEY (`san_pham_id`) REFERENCES `san_pham` (`id`),
  ADD CONSTRAINT `chi_tiet_don_hang_ibfk_3` FOREIGN KEY (`size_id`) REFERENCES `size` (`id`);

--
-- Constraints for table `don_hang`
--
ALTER TABLE `don_hang`
  ADD CONSTRAINT `don_hang_ibfk_1` FOREIGN KEY (`nguoi_dung_id`) REFERENCES `nguoi_dung` (`id`);

--
-- Constraints for table `san_pham`
--
ALTER TABLE `san_pham`
  ADD CONSTRAINT `san_pham_ibfk_1` FOREIGN KEY (`danh_muc_id`) REFERENCES `danh_muc` (`id`),
  ADD CONSTRAINT `san_pham_ibfk_2` FOREIGN KEY (`size_id`) REFERENCES `size` (`id`);

--
-- Constraints for table `san_pham_size`
--
ALTER TABLE `san_pham_size`
  ADD CONSTRAINT `san_pham_size_ibfk_1` FOREIGN KEY (`san_pham_id`) REFERENCES `san_pham` (`id`),
  ADD CONSTRAINT `san_pham_size_ibfk_2` FOREIGN KEY (`size_id`) REFERENCES `size` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
