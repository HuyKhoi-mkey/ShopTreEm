-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost:3307
-- Thời gian đã tạo: Th12 21, 2024 lúc 12:38 PM
-- Phiên bản máy phục vụ: 8.0.30
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `shop_quan_ao_tre_em`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chi_tiet_don_hang`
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
-- Đang đổ dữ liệu cho bảng `chi_tiet_don_hang`
--

INSERT INTO `chi_tiet_don_hang` (`id`, `don_hang_id`, `san_pham_id`, `size_id`, `so_luong`, `don_gia`) VALUES
(1, 4, 1, 'SIZE_1', 3, 150000.00),
(2, 4, 3, 'SIZE_2', 1, 300000.00),
(3, 5, 2, 'SIZE_2', 1, 250000.00),
(4, 5, 4, 'SIZE_1', 2, 115000.00),
(5, 6, 5, 'SIZE_4', 2, 280000.00),
(6, 6, 3, 'SIZE_2', 1, 360000.00),
(7, 7, 1, 'SIZE_1', 2, 150000.00),
(8, 7, 2, 'SIZE_2', 1, 350000.00),
(9, 8, 4, 'SIZE_1', 3, 180000.00),
(10, 9, 5, 'SIZE_4', 2, 415000.00),
(11, 10, 2, 'SIZE_2', 2, 345000.00),
(12, 11, 3, 'SIZE_3', 2, 390000.00),
(13, 12, 1, 'SIZE_1', 2, 275000.00),
(14, 14, 2, 'SIZE_2', 1, 250000.00),
(15, 15, 2, 'SIZE_2', 1, 250000.00),
(16, 16, 1, 'SIZE_1', 1, 150000.00),
(17, 17, 2, 'SIZE_2', 1, 250000.00),
(18, 18, 5, 'SIZE_4', 1, 280000.00),
(19, 19, 2, 'SIZE_3', 1, 250000.00),
(20, 20, 3, 'SIZE_3', 1, 300000.00),
(21, 21, 3, 'SIZE_3', 3, 300000.00),
(22, 21, 3, 'SIZE_3', 3, 300000.00),
(23, 22, 3, 'SIZE_3', 1, 300000.00),
(24, 23, 7, 'SIZE_3', 1, 220000.00),
(25, 23, 1, 'SIZE_3', 2, 150000.00),
(26, 24, 9, 'SIZE_1', 1, 1000000.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danh_muc`
--

CREATE TABLE `danh_muc` (
  `id` bigint NOT NULL,
  `ten_danh_muc` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `danh_muc`
--

INSERT INTO `danh_muc` (`id`, `ten_danh_muc`) VALUES
(1, 'Đồ Bé trai'),
(2, 'Đồ Bé Gái'),
(3, 'Váy'),
(4, 'Phụ kiện');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `don_hang`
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
-- Đang đổ dữ liệu cho bảng `don_hang`
--

INSERT INTO `don_hang` (`id`, `nguoi_dung_id`, `ngay_dat`, `tong_tien`, `trang_thai`, `ghi_chu`, `phuong_thuc_thanh_toan`) VALUES
(1, 2, '2024-03-20 10:00:00', 450000.00, 'CHO_XAC_NHAN', NULL, NULL),
(2, 2, '2024-03-19 15:30:00', 300000.00, 'DA_HUY', NULL, NULL),
(3, 3, '2024-03-18 09:15:00', 520000.00, 'DANG_GIAO', NULL, NULL),
(4, 2, '2024-03-01 08:00:00', 750000.00, 'DA_GIAO', NULL, NULL),
(5, 3, '2024-03-05 14:20:00', 480000.00, 'DA_GIAO', NULL, NULL),
(6, 2, '2024-02-15 11:30:00', 920000.00, 'DA_GIAO', NULL, NULL),
(7, 3, '2024-02-20 16:45:00', 650000.00, 'DA_GIAO', NULL, NULL),
(8, 2, '2024-01-10 09:00:00', 540000.00, 'DA_GIAO', NULL, NULL),
(9, 3, '2024-01-25 13:15:00', 830000.00, 'DA_GIAO', NULL, NULL),
(10, 2, '2023-12-15 10:30:00', 690000.00, 'DA_GIAO', NULL, NULL),
(11, 3, '2023-11-20 15:45:00', 780000.00, 'DA_GIAO', NULL, NULL),
(12, 2, '2023-10-05 11:20:00', 550000.00, 'DA_GIAO', NULL, NULL),
(13, 2, '2024-03-17 14:00:00', 280000.00, 'DA_HUY', NULL, NULL),
(14, 2, '2024-12-21 18:43:53', 250000.00, 'CHO_XAC_NHAN', NULL, NULL),
(15, 2, '2024-12-21 18:44:20', 250000.00, 'CHO_XAC_NHAN', NULL, NULL),
(16, 2, '2024-12-21 18:45:20', 150000.00, 'DA_HUY', NULL, NULL),
(17, 2, '2024-12-21 18:46:19', 250000.00, 'CHO_XAC_NHAN', '', 'COD'),
(18, 2, '2024-12-21 18:48:18', 280000.00, 'CHO_XAC_NHAN', '', 'BANKING'),
(19, 2, '2024-12-21 19:00:01', 250000.00, 'DA_HUY', '', 'COD'),
(20, 2, '2024-12-21 19:07:43', 300000.00, 'DA_HUY', '1', 'COD'),
(21, 2, '2024-12-21 19:09:22', 1800000.00, 'DA_HUY', 'ấdf', 'COD'),
(22, 2, '2024-12-21 19:10:57', 300000.00, 'DA_GIAO', '', 'COD'),
(23, 2, '2024-12-21 19:36:01', 520000.00, 'DA_HUY', '', 'BANKING'),
(24, 2, '2024-12-21 19:37:39', 1000000.00, 'CHO_XAC_NHAN', 'a', 'COD');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nguoi_dung`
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
-- Đang đổ dữ liệu cho bảng `nguoi_dung`
--

INSERT INTO `nguoi_dung` (`id`, `username`, `password`, `full_name`, `email`, `phone`, `address`, `role`) VALUES
(1, 'admin', '123456', 'Admin', 'admin@example.com', '0123456789', 'Địa chỉ admin', 'ADMIN'),
(2, 'user1', '123456', 'Nguyễn Văn A', 'user1@example.com', '0987654321', '123 Đường ABC, Quận 1, TP.HCM', 'KHACH_HANG'),
(3, 'user2', '123456', 'Trần Thị B', 'user2@example.com', '0909123456', '456 Đường XYZ, Quận 2, TP.HCM', 'KHACH_HANG');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `san_pham`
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
-- Đang đổ dữ liệu cho bảng `san_pham`
--

INSERT INTO `san_pham` (`id`, `ten_san_pham`, `mo_ta`, `gia`, `so_luong`, `hinh_anh`, `danh_muc_id`, `size_id`) VALUES
(1, 'Đồ bộ', 'đẹp', 150000.00, 50, '/images/products/1734782255229_m_1563443633.jpg', 1, 'SIZE_3'),
(2, 'đồ bé nam đẹp', 'Quần jean basic cho bé, co giãn tốt', 250000.00, 30, '/images/products/1734782288782_m_1563443624.jpg', 1, 'SIZE_3'),
(3, 'Váy công chúa', 'Váy công chúa nhiều màu sắc', 300000.00, 20, '/images/products/1734782313013_m_1563443778.jpg', 3, 'SIZE_3'),
(4, 'Váy', 'Váy đẹp', 100000.00, 40, '/images/products/1734782214922_m_1563443769.jpg', 3, 'SIZE_1'),
(5, 'Áo khoác denim', 'Áo khoác denim phong cách', 280000.00, 25, '/images/products/1734782331196_product3.jpg', 2, 'SIZE_4'),
(6, 'Quần short kaki', 'Quần short kaki thoáng mát', 180000.00, 35, '/images/products/1734782348270_1563246897.jpg', 1, 'SIZE_2'),
(7, 'Váy hoa nhí', 'Váy hoa nh xinh xắn', 220000.00, 30, '/images/products/1734782364046_m_1563443977.jpg', 2, 'SIZE_3'),
(8, 'Nón bucket', 'Nón bucket thời trang', 120000.00, 45, '/images/products/1734782384949_1563413763.jpg', 2, 'SIZE_1'),
(9, 'demo', '13123', 1000000.00, 121, '/images/products/1734783292519_product3.jpg', 2, 'SIZE_1');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `size`
--

CREATE TABLE `size` (
  `id` varchar(20) NOT NULL,
  `ten_size` varchar(255) DEFAULT NULL,
  `kich_thuoc` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Đang đổ dữ liệu cho bảng `size`
--

INSERT INTO `size` (`id`, `ten_size`, `kich_thuoc`) VALUES
('SIZE_1', 'Size 1', '70-75cm'),
('SIZE_2', 'Size 2', '75-80cm'),
('SIZE_3', 'Size 3', '80-85cm'),
('SIZE_4', 'Size 4', '85-90cm');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `chi_tiet_don_hang`
--
ALTER TABLE `chi_tiet_don_hang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `don_hang_id` (`don_hang_id`),
  ADD KEY `san_pham_id` (`san_pham_id`),
  ADD KEY `size_id` (`size_id`);

--
-- Chỉ mục cho bảng `danh_muc`
--
ALTER TABLE `danh_muc`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `don_hang`
--
ALTER TABLE `don_hang`
  ADD PRIMARY KEY (`id`),
  ADD KEY `nguoi_dung_id` (`nguoi_dung_id`);

--
-- Chỉ mục cho bảng `nguoi_dung`
--
ALTER TABLE `nguoi_dung`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Chỉ mục cho bảng `san_pham`
--
ALTER TABLE `san_pham`
  ADD PRIMARY KEY (`id`),
  ADD KEY `danh_muc_id` (`danh_muc_id`),
  ADD KEY `size_id` (`size_id`);

--
-- Chỉ mục cho bảng `size`
--
ALTER TABLE `size`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `chi_tiet_don_hang`
--
ALTER TABLE `chi_tiet_don_hang`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT cho bảng `danh_muc`
--
ALTER TABLE `danh_muc`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `don_hang`
--
ALTER TABLE `don_hang`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT cho bảng `nguoi_dung`
--
ALTER TABLE `nguoi_dung`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `san_pham`
--
ALTER TABLE `san_pham`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `chi_tiet_don_hang`
--
ALTER TABLE `chi_tiet_don_hang`
  ADD CONSTRAINT `chi_tiet_don_hang_ibfk_1` FOREIGN KEY (`don_hang_id`) REFERENCES `don_hang` (`id`),
  ADD CONSTRAINT `chi_tiet_don_hang_ibfk_2` FOREIGN KEY (`san_pham_id`) REFERENCES `san_pham` (`id`),
  ADD CONSTRAINT `chi_tiet_don_hang_ibfk_3` FOREIGN KEY (`size_id`) REFERENCES `size` (`id`);

--
-- Các ràng buộc cho bảng `don_hang`
--
ALTER TABLE `don_hang`
  ADD CONSTRAINT `don_hang_ibfk_1` FOREIGN KEY (`nguoi_dung_id`) REFERENCES `nguoi_dung` (`id`);

--
-- Các ràng buộc cho bảng `san_pham`
--
ALTER TABLE `san_pham`
  ADD CONSTRAINT `san_pham_ibfk_1` FOREIGN KEY (`danh_muc_id`) REFERENCES `danh_muc` (`id`),
  ADD CONSTRAINT `san_pham_ibfk_2` FOREIGN KEY (`size_id`) REFERENCES `size` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
