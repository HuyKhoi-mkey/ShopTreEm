-- Xóa database cũ nếu tồn tại
DROP DATABASE IF EXISTS shop_quan_ao_tre_em;

-- Tạo database mới
CREATE DATABASE shop_quan_ao_tre_em;
USE shop_quan_ao_tre_em;

-- Tạo bảng người dùng
CREATE TABLE nguoi_dung (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    phone VARCHAR(20),
    address TEXT,
    role VARCHAR(20) DEFAULT 'KHACH_HANG'
);

-- Tạo bảng danh mục
CREATE TABLE danh_muc (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    ten_danh_muc VARCHAR(255) NOT NULL
);

-- Tạo bảng size
CREATE TABLE size (
    id VARCHAR(20) PRIMARY KEY,
    ten_size VARCHAR(50) NOT NULL,
    kich_thuoc VARCHAR(50) NOT NULL
);

-- Thêm dữ liệu cho bảng size
INSERT INTO size (id, ten_size, kich_thuoc) VALUES
('SIZE_1', 'Size 1', '70-75cm'),
('SIZE_2', 'Size 2', '75-80cm'),
('SIZE_3', 'Size 3', '80-85cm'),
('SIZE_4', 'Size 4', '85-90cm');

-- Tạo bảng sản phẩm
CREATE TABLE san_pham (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    ten_san_pham VARCHAR(255) NOT NULL,
    mo_ta TEXT,
    gia DECIMAL(10,0) NOT NULL,
    so_luong INT NOT NULL,
    hinh_anh VARCHAR(255),
    danh_muc_id BIGINT,
    size_id VARCHAR(20),
    FOREIGN KEY (danh_muc_id) REFERENCES danh_muc(id),
    FOREIGN KEY (size_id) REFERENCES size(id)
);

-- Tạo bảng đơn hàng
CREATE TABLE don_hang (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    nguoi_dung_id BIGINT,
    ngay_dat DATETIME DEFAULT CURRENT_TIMESTAMP,
    tong_tien DECIMAL(10,0),
    trang_thai VARCHAR(50) DEFAULT 'CHO_XAC_NHAN',
    ghi_chu TEXT,
    phuong_thuc_thanh_toan VARCHAR(50),
    FOREIGN KEY (nguoi_dung_id) REFERENCES nguoi_dung(id)
);

-- Tạo bảng chi tiết đơn hàng
CREATE TABLE chi_tiet_don_hang (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    don_hang_id BIGINT,
    san_pham_id BIGINT,
    size_id VARCHAR(20),
    so_luong INT,
    don_gia DECIMAL(10,0),
    FOREIGN KEY (don_hang_id) REFERENCES don_hang(id),
    FOREIGN KEY (san_pham_id) REFERENCES san_pham(id),
    FOREIGN KEY (size_id) REFERENCES size(id)
);

-- Tạo bảng san_pham_size để lưu kích thước cho từng sản phẩm
CREATE TABLE san_pham_size (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    san_pham_id BIGINT NOT NULL,
    size_id VARCHAR(20) NOT NULL,
    so_luong INT NOT NULL DEFAULT 0,
    gia DECIMAL(10, 0) NOT NULL,
    FOREIGN KEY (san_pham_id) REFERENCES san_pham(id),
    FOREIGN KEY (size_id) REFERENCES size(id),
    UNIQUE KEY unique_san_pham_size (san_pham_id, size_id)
);

-- Thêm dữ liệu mẫu cho danh_muc
INSERT INTO danh_muc (ten_danh_muc) VALUES 
('Áo'),
('Quần'),
('Váy'),
('Phụ kiện');

-- Thêm dữ liệu mẫu cho san_pham
INSERT INTO san_pham (ten_san_pham, mo_ta, gia, so_luong, hinh_anh, danh_muc_id, size_id) VALUES 
('Áo thun Mickey', 'Áo thun cotton in hình Mickey dễ thương', 150000, 50, 'sp_01.jpg', 1, 'SIZE_1'),
('Quần jean basic', 'Quần jean basic cho bé, co giãn tốt', 250000, 30, 'sp_02.jpg', 2, 'SIZE_2'),
('Váy công chúa', 'Váy công chúa nhiều màu sắc', 300000, 20, 'sp_03.jpg', 3, 'SIZE_3'),
('Mũ len', 'Mũ len ấm áp nhiều màu', 100000, 40, 'sp_04.jpg', 4, 'SIZE_1'),
('Áo khoác denim', 'Áo khoác denim phong cách', 280000, 25, 'sp_05.jpg', 1, 'SIZE_4'),
('Quần short kaki', 'Quần short kaki thoáng mát', 180000, 35, 'sp_06.jpg', 2, 'SIZE_2'),
('Váy hoa nhí', 'Váy hoa nh xinh xắn', 220000, 30, 'sp_07.jpg', 3, 'SIZE_3'),
('Nón bucket', 'Nón bucket thời trang', 120000, 45, 'sp_08.jpg', 4, 'SIZE_1');

-- Thêm dữ liệu mẫu cho san_pham_size
INSERT INTO san_pham_size (san_pham_id, size_id, so_luong, gia) VALUES
-- Sản phẩm 1
(1, 'SIZE_1', 10, 150000),
(1, 'SIZE_2', 8, 160000),
(1, 'SIZE_3', 5, 170000),
-- Sản phẩm 2
(2, 'SIZE_2', 12, 350000),
(2, 'SIZE_3', 7, 360000),
(2, 'SIZE_4', 6, 370000),
-- Sản phẩm 3
(3, 'SIZE_1', 15, 250000),
(3, 'SIZE_2', 10, 260000),
(3, 'SIZE_3', 8, 270000);

-- Thêm dữ liệu mẫu cho nguoi_dung (mật khẩu không mã hóa)
INSERT INTO nguoi_dung (username, password, full_name, email, phone, address, role) VALUES 
('admin', '123456', 'Admin', 'admin@example.com', '0123456789', 'Địa chỉ admin', 'ADMIN'),
('user1', '123456', 'Nguyễn Văn A', 'user1@example.com', '0987654321', '123 Đường ABC, Quận 1, TP.HCM', 'KHACH_HANG'),
('user2', '123456', 'Trần Thị B', 'user2@example.com', '0909123456', '456 Đường XYZ, Quận 2, TP.HCM', 'KHACH_HANG');

-- Thêm dữ liệu mẫu cho don_hang với các trạng thái khác nhau
INSERT INTO don_hang (nguoi_dung_id, ngay_dat, tong_tien, trang_thai) VALUES 
-- Đơn hàng chờ xác nhận
(2, '2024-03-20 10:00:00', 450000, 'CHO_XAC_NHAN'),
-- Đơn hàng đã xác nhận
(2, '2024-03-19 15:30:00', 300000, 'DA_XAC_NHAN'),
-- Đơn hàng đang giao
(3, '2024-03-18 09:15:00', 520000, 'DANG_GIAO'),
-- Thêm các đơn hàng đã giao để tính doanh thu
(2, '2024-03-01 08:00:00', 750000, 'DA_GIAO'),
(3, '2024-03-05 14:20:00', 480000, 'DA_GIAO'),
(2, '2024-02-15 11:30:00', 920000, 'DA_GIAO'),
(3, '2024-02-20 16:45:00', 650000, 'DA_GIAO'),
(2, '2024-01-10 09:00:00', 540000, 'DA_GIAO'),
(3, '2024-01-25 13:15:00', 830000, 'DA_GIAO'),
-- Đơn hàng năm trước
(2, '2023-12-15 10:30:00', 690000, 'DA_GIAO'),
(3, '2023-11-20 15:45:00', 780000, 'DA_GIAO'),
(2, '2023-10-05 11:20:00', 550000, 'DA_GIAO'),
-- Đơn hàng đã hủy
(2, '2024-03-17 14:00:00', 280000, 'DA_HUY');

-- Thêm chi tiết cho các đơn hàng đã giao
INSERT INTO chi_tiet_don_hang (don_hang_id, san_pham_id, size_id, so_luong, don_gia) VALUES 
-- Chi tiết đơn hàng tháng 3/2024
(4, 1, 'SIZE_1', 3, 150000),  -- Đơn 750000
(4, 3, 'SIZE_2', 1, 300000),
(5, 2, 'SIZE_2', 1, 250000),  -- Đơn 480000
(5, 4, 'SIZE_1', 2, 115000),
-- Chi tiết đơn hàng tháng 2/2024
(6, 5, 'SIZE_4', 2, 280000),  -- Đơn 920000
(6, 3, 'SIZE_2', 1, 360000),
(7, 1, 'SIZE_1', 2, 150000),  -- Đơn 650000
(7, 2, 'SIZE_2', 1, 350000),
-- Chi tiết đơn hàng tháng 1/2024
(8, 4, 'SIZE_1', 3, 180000),  -- Đơn 540000
(9, 5, 'SIZE_4', 2, 415000),  -- Đơn 830000
-- Chi tiết đơn hàng năm 2023
(10, 2, 'SIZE_2', 2, 345000), -- Đơn 690000
(11, 3, 'SIZE_3', 2, 390000), -- Đơn 780000
(12, 1, 'SIZE_1', 2, 275000); -- Đơn 550000 