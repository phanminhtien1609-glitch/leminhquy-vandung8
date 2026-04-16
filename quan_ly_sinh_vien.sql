-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1:3307
-- Thời gian đã tạo: Th4 16, 2026 lúc 04:47 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `quan_ly_sinh_vien`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lop`
--

CREATE TABLE `lop` (
  `id` int(11) NOT NULL,
  `ten` varchar(100) DEFAULT NULL,
  `quantity` smallint(6) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `lop`
--

INSERT INTO `lop` (`id`, `ten`, `quantity`, `created_at`) VALUES
(1, 'CNTT1', 30, '2026-04-16 02:46:45'),
(2, 'CNTT2', 25, '2026-04-16 02:46:45'),
(3, 'CNTT3', 20, '2026-04-16 02:46:45');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `mon_hoc`
--

CREATE TABLE `mon_hoc` (
  `id` int(11) NOT NULL,
  `ten_mon` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `mon_hoc`
--

INSERT INTO `mon_hoc` (`id`, `ten_mon`) VALUES
(1, 'Toan'),
(2, 'Ly'),
(3, 'Hoa');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sinh_vien`
--

CREATE TABLE `sinh_vien` (
  `id` int(11) NOT NULL,
  `ho_ten` varchar(255) DEFAULT NULL,
  `ngay_sinh` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `email` varchar(255) DEFAULT NULL,
  `mon_hoc_id` int(11) DEFAULT NULL,
  `lop_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `sinh_vien`
--

INSERT INTO `sinh_vien` (`id`, `ho_ten`, `ngay_sinh`, `created_at`, `email`, `mon_hoc_id`, `lop_id`) VALUES
(2, 'Tran Thi B', '2003-02-02', '2026-04-16 02:46:45', 'b@gmail.com', 2, 1),
(3, 'Le Van C', '2003-03-03', '2026-04-16 02:46:45', 'c@gmail.com', 3, 2),
(4, 'Pham Thi D', '2003-04-04', '2026-04-16 02:46:45', 'd@gmail.com', 1, 2),
(5, 'Hoang Van E', '2003-05-05', '2026-04-16 02:46:45', 'e@gmail.com', 2, 3),
(6, 'Nguyen Thi F', '2003-06-06', '2026-04-16 02:46:45', 'f@gmail.com', 3, 3),
(7, 'Tran Van G', '2003-07-07', '2026-04-16 02:46:45', 'g@gmail.com', 1, 1),
(8, 'Le Thi H', '2003-08-08', '2026-04-16 02:46:45', 'h@gmail.com', 2, 2),
(9, 'Pham Van I', '2003-09-09', '2026-04-16 02:46:45', 'i@gmail.com', 3, 3),
(10, 'Hoang Thi J', '2003-10-10', '2026-04-16 02:46:45', 'j@gmail.com', 1, 1),
(11, 'Nguyen Van K', '2003-11-11', '2026-04-16 02:46:45', 'k@gmail.com', 2, 2),
(12, 'Tran Thi L', '2003-12-12', '2026-04-16 02:46:45', 'l@gmail.com', 3, 3),
(13, 'Le Van M', '2003-01-13', '2026-04-16 02:46:45', 'm@gmail.com', 1, 1),
(14, 'Pham Thi N', '2003-02-14', '2026-04-16 02:46:45', 'n@gmail.com', 2, 2),
(15, 'Hoang Van O', '2003-03-15', '2026-04-16 02:46:45', 'o@gmail.com', 3, 3),
(16, 'Nguyen Thi P', '2003-04-16', '2026-04-16 02:46:45', 'p@gmail.com', 1, 1),
(17, 'Tran Van Q', '2003-05-17', '2026-04-16 02:46:45', 'q@gmail.com', 2, 2),
(18, 'Le Thi R', '2003-06-18', '2026-04-16 02:46:45', 'r@gmail.com', 3, 3),
(19, 'Pham Van S', '2003-07-19', '2026-04-16 02:46:45', 's@gmail.com', 1, 1),
(20, 'Hoang Thi T', '2003-08-20', '2026-04-16 02:46:45', 't@gmail.com', 2, 2);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `lop`
--
ALTER TABLE `lop`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `mon_hoc`
--
ALTER TABLE `mon_hoc`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `sinh_vien`
--
ALTER TABLE `sinh_vien`
  ADD PRIMARY KEY (`id`),
  ADD KEY `mon_hoc_id` (`mon_hoc_id`),
  ADD KEY `lop_id` (`lop_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `lop`
--
ALTER TABLE `lop`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `mon_hoc`
--
ALTER TABLE `mon_hoc`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `sinh_vien`
--
ALTER TABLE `sinh_vien`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `sinh_vien`
--
ALTER TABLE `sinh_vien`
  ADD CONSTRAINT `sinh_vien_ibfk_1` FOREIGN KEY (`mon_hoc_id`) REFERENCES `mon_hoc` (`id`),
  ADD CONSTRAINT `sinh_vien_ibfk_2` FOREIGN KEY (`lop_id`) REFERENCES `lop` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
