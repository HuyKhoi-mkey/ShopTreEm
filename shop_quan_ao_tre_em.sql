-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 22, 2024 at 04:39 AM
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
(31, 28, 1, 'SIZE_3', 1, '150000.00'),
(32, 28, 2, 'SIZE_3', 1, '250000.00');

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
(1, 'Đồ Bé Trai'),
(2, 'Đồ Bé Gái'),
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
(28, 5, '2024-12-21 21:49:30', '400000.00', 'DA_GIAO', 'giao nhanh không tôi bôm hàng đẹ', 'COD');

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
(2, 'user1', '123456', 'Nguyễn Văn A', 'user1@example.com', '0987654321', '123 Đường ABC, Quận 1, TP.HCM', 'KHACH_HANG'),
(3, 'user2', '123456', 'Trần Thị B', 'user2@example.com', '0909123456', '456 Đường XYZ, Quận 2, TP.HCM', 'KHACH_HANG'),
(4, 'Khoi', '123456', 'Nguyễn Huy Khởi', 'Khoi016555@gmail.com', '0123456789', 'TDP 4 Đoài, thị trấn Yên Lạc, Yên Lạc, Vĩnh PHúc', 'KHACH_HANG'),
(5, 'Aloi ', '123456', 'Giàng A Lôi', 'Aloi@gmail.com', '01234655665', 'Hà Nội xịn\r\n', 'KHACH_HANG');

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
(1, 'Đồ bộ', 'đẹp', '150000.00', 50, '/images/products/1734782255229_m_1563443633.jpg', 1, 'SIZE_3'),
(2, 'Đồ bé trai đẹp', 'Quần jean basic cho bé, co giãn tốt', '250000.00', 30, '/images/products/1734782288782_m_1563443624.jpg', 1, 'SIZE_3'),
(3, 'Váy công chúa hồng ', 'Váy công chúa nhiều màu sắc', '300000.00', 20, '/images/products/1734782313013_m_1563443778.jpg', 3, 'SIZE_3'),
(4, 'Váy công chúa trắng ', 'Váy đẹp', '100000.00', 40, '/images/products/1734782214922_m_1563443769.jpg', 3, 'SIZE_1'),
(5, 'Áo khoác denim', 'Áo khoác denim phong cách', '280000.00', 25, '/images/products/1734782331196_product3.jpg', 2, 'SIZE_4'),
(6, 'Quần short kaki', 'Quần short kaki thoáng mát', '180000.00', 35, '/images/products/1734782348270_1563246897.jpg', 1, 'SIZE_2'),
(7, 'Bộ đồ thời trang bé gái ', 'Đồ bộ cá tính ', '220000.00', 30, '/images/products/1734782364046_m_1563443977.jpg', 2, 'SIZE_3'),
(8, 'Nón bucket', 'Nón bucket thời trang', '120000.00', 45, '/images/products/1734841743417_nonbucket.jpg', 4, 'SIZE_1'),
(9, 'Váy hoa xanh', 'Váy hoa xanh nhẹ nhàng, nữ tính.', '1000000.00', 121, '/images/products/1734841890473_1734779778892_m_1563443021.jpg', 3, 'SIZE_3'),
(10, 'Túi đeo chéo cho bé gái ', 'Túi đeo chéo phong cách, dễ thương, tiện lợi ', '500000.00', 80, '/images/products/1734842069456_tuibegai.jpg', 4, 'SIZE_3'),
(11, 'Đồ bộ phong cách ', 'Đồ bộ cá tính ', '150000.00', 150, '/images/products/1734842163874_1734779764332_m_1563443126.jpg', 2, 'SIZE_3'),
(12, 'Áo thun chất ', 'Áo thun cotton co giãn 4 chiều ', '500000.00', 102, '/images/products/1734842277418_ao1.jpg', 1, 'SIZE_3');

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
('SIZE_2', 'Size 2', '6-8 tuổi\r\n'),
('SIZE_3', 'Size 3', '8-10 tuổi\r\n'),
('SIZE_4', 'Size 4', '11-13 tuổi');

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
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `danh_muc`
--
ALTER TABLE `danh_muc`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `don_hang`
--
ALTER TABLE `don_hang`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `nguoi_dung`
--
ALTER TABLE `nguoi_dung`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `san_pham`
--
ALTER TABLE `san_pham`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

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
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
