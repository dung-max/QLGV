-- phpMyAdmin SQL Dump
-- version 4.5.1
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2016 at 06:16 AM
-- Server version: 10.1.16-MariaDB
-- PHP Version: 7.0.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `qlgv`
--

-- --------------------------------------------------------

--
-- Table structure for table `db_bangdiem`
--

CREATE TABLE `db_bangdiem` (
  `ID_BD` int(11) NOT NULL,
  `Mon_id` int(11) DEFAULT NULL,
  `HS_id` int(11) DEFAULT NULL,
  `Lop_id` int(11) DEFAULT NULL,
  `Diem` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `db_bangdiem`
--

INSERT INTO `db_bangdiem` (`ID_BD`, `Mon_id`, `HS_id`, `Lop_id`, `Diem`) VALUES
(1, 1, 1, 1, 7),
(2, 1, 2, 1, 7),
(3, 1, 3, 1, 7),
(4, 1, 4, 1, 7),
(5, 1, 5, 1, 7),
(6, 1, 6, 1, 7),
(7, 1, 7, 1, 7),
(8, 1, 8, 1, 7),
(9, 1, 9, 1, 7),
(10, 1, 10, 1, 7),
(11, 1, 11, 1, 7),
(12, 1, 1, 5, 10),
(13, 1, 1, 5, 9),
(14, 1, 14, 5, 7),
(15, 1, 15, 5, 7),
(16, 1, 16, 5, 7),
(17, 1, 17, 5, 7),
(18, 1, 18, 5, 7),
(19, 1, 19, 5, 7),
(20, 1, 20, 5, 7),
(21, 1, 21, 5, 7),
(22, 2, 1, 1, 7),
(23, 2, 2, 1, 7),
(24, 2, 3, 1, 7),
(25, 2, 4, 1, 7),
(26, 2, 5, 1, 7),
(27, 2, 6, 1, 7),
(28, 2, 7, 1, 7),
(29, 2, 8, 1, 7),
(30, 2, 9, 1, 7),
(31, 2, 10, 1, 7),
(32, 2, 11, 1, 7),
(33, 2, 12, 5, 7),
(34, 2, 2, 5, 10),
(35, 2, 14, 5, 7),
(36, 2, 15, 5, 7),
(37, 2, 2, 5, 8),
(38, 2, 17, 5, 7),
(39, 2, 18, 5, 10),
(40, 2, 19, 5, 7),
(41, 2, 20, 5, 7),
(42, 2, 21, 5, 7),
(43, 1, 1, 5, 8),
(44, 2, 2, 5, 8),
(45, 2, 2, 5, 8),
(46, 2, 2, 5, 8);

-- --------------------------------------------------------

--
-- Table structure for table `db_ds_lop`
--

CREATE TABLE `db_ds_lop` (
  `Lop_id` int(11) NOT NULL,
  `GV_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `db_ds_lop`
--

INSERT INTO `db_ds_lop` (`Lop_id`, `GV_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 2),
(7, 2),
(8, 2),
(9, 2),
(11, 3),
(12, 3),
(13, 3),
(14, 3),
(15, 3);

-- --------------------------------------------------------

--
-- Table structure for table `db_ds_mon`
--

CREATE TABLE `db_ds_mon` (
  `Mon_id` int(11) NOT NULL,
  `GV_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `db_ds_mon`
--

INSERT INTO `db_ds_mon` (`Mon_id`, `GV_id`) VALUES
(1, 1),
(2, 2),
(3, 3);

-- --------------------------------------------------------

--
-- Table structure for table `db_giaovien`
--

CREATE TABLE `db_giaovien` (
  `ID_GV` int(11) NOT NULL,
  `Ten_GV` varchar(50) CHARACTER SET utf8 DEFAULT NULL,
  `SDT` varchar(11) CHARACTER SET utf8 DEFAULT NULL,
  `DiaChi` varchar(50) CHARACTER SET utf8 DEFAULT NULL,
  `TaiKhoan` varchar(50) CHARACTER SET utf8 DEFAULT NULL,
  `MatKhau` varchar(50) CHARACTER SET utf8 DEFAULT NULL,
  `CapDo` tinyint(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `db_giaovien`
--

INSERT INTO `db_giaovien` (`ID_GV`, `Ten_GV`, `SDT`, `DiaChi`, `TaiKhoan`, `MatKhau`, `CapDo`) VALUES
(1, 'Lê Mạnh Tường', '0984359190', 'Cần Thơ', 'admin', 'admin', 1),
(2, 'Nguyễn Hoài Bảo', '12312312311', 'Cần Thơ', 'user2', 'user2', 2),
(3, 'Trần Thanh Danh', '222222222', 'Cần Thơ', 'user3', 'user3', 2),
(4, 'Trần Thị Diệu Hiền', '222222222', 'Cần Thơ', 'user4', 'user4', 2),
(8, 'Tráº§n thÃºy an', '11111111', '11111111', 'admin2', 'admin2', 2),
(9, 'Tráº§n thÃºy an', '12323', '12323', 'abc', '123456', 2);

-- --------------------------------------------------------

--
-- Table structure for table `db_hocsinh`
--

CREATE TABLE `db_hocsinh` (
  `ID_HS` int(11) NOT NULL,
  `Ten_HS` varchar(50) CHARACTER SET utf8 DEFAULT NULL,
  `NgaySinh` datetime DEFAULT NULL,
  `DiaChi` varchar(50) CHARACTER SET utf8 DEFAULT NULL,
  `DiemTB` float DEFAULT NULL,
  `Lop_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `db_hocsinh`
--

INSERT INTO `db_hocsinh` (`ID_HS`, `Ten_HS`, `NgaySinh`, `DiaChi`, `DiemTB`, `Lop_id`) VALUES
(1, 'Trần Văn 1', '1990-01-01 00:00:00', 'Cần Thơ', 8, 1),
(2, 'Trần Văn 2', '1990-01-01 00:00:00', 'Cần Thơ', 8, 1),
(3, 'Trần Văn 3', '1990-01-01 00:00:00', 'Cần Thơ', 8, 1),
(4, 'Trần Văn 4', '1990-01-01 00:00:00', 'Cần Thơ', 8, 1),
(5, 'Trần Văn 5', '1990-01-01 00:00:00', 'Cần Thơ', 8, 1),
(6, 'Trần Văn 6', '1990-01-01 00:00:00', 'Cần Thơ', 8, 1),
(7, 'Trần Văn 7', '1990-01-01 00:00:00', 'Cần Thơ', 8, 1),
(8, 'Trần Văn 8', '1990-01-01 00:00:00', 'Cần Thơ', 8, 1),
(9, 'Trần Văn 9', '1990-01-01 00:00:00', 'Cần Thơ', 8, 1),
(10, 'Trần Văn 10', '1990-01-01 00:00:00', 'Cần Thơ', 8, 1),
(11, 'Trần Văn 11', '1990-01-01 00:00:00', 'Cần Thơ', 8, 2),
(12, 'Trần Văn 12', '1990-01-01 00:00:00', 'Cần Thơ', 8, 2),
(13, 'Trần Văn 13', '1990-01-01 00:00:00', 'Cần Thơ', 8, 2),
(14, 'Trần Văn 14', '1990-01-01 00:00:00', 'Cần Thơ', 8, 2),
(15, 'Trần Văn 15', '1990-01-01 00:00:00', 'Cần Thơ', 8, 2),
(16, 'Trần Văn 16', '1990-01-01 00:00:00', 'Cần Thơ', 8, 2),
(17, 'Trần Văn 17', '1990-01-01 00:00:00', 'Cần Thơ', 8, 2),
(18, 'Trần Văn 18', '1990-01-01 00:00:00', 'Cần Thơ', 8, 2),
(19, 'Trần Văn 19', '1990-01-01 00:00:00', 'Cần Thơ', 8, 2),
(20, 'Trần Văn 20', '1990-01-01 00:00:00', 'Cần Thơ', 8, 2),
(21, 'Trần Văn 21', '1990-01-01 00:00:00', 'Cần Thơ', 8, 3),
(22, 'Trần Văn 22', '1990-01-01 00:00:00', 'Cần Thơ', 8, 3),
(23, 'Trần Văn 23', '1990-01-01 00:00:00', 'Cần Thơ', 8, 3),
(24, 'Trần Văn 24', '1990-01-01 00:00:00', 'Cần Thơ', 8, 3),
(25, 'Trần Văn 25', '1990-01-01 00:00:00', 'Cần Thơ', 8, 3),
(26, 'Trần Văn 26', '1990-01-01 00:00:00', 'Cần Thơ', 8, 3),
(27, 'Trần Văn 27', '1990-01-01 00:00:00', 'Cần Thơ', 8, 3),
(28, 'Trần Văn 28', '1990-01-01 00:00:00', 'Cần Thơ', 8, 3),
(29, 'Trần Văn 29', '1990-01-01 00:00:00', 'Cần Thơ', 8, 3),
(30, 'Trần Văn 30', '1990-01-01 00:00:00', 'Cần Thơ', 8, 3),
(31, 'Trần Văn 31', '1990-01-01 00:00:00', 'Cần Thơ', 8, 3),
(32, 'Trần Văn 32', '1990-01-01 00:00:00', 'Cần Thơ', 8, 3);

-- --------------------------------------------------------

--
-- Table structure for table `db_lop`
--

CREATE TABLE `db_lop` (
  `ID_Lop` int(11) NOT NULL,
  `Ten_Lop` varchar(50) CHARACTER SET utf8 DEFAULT NULL,
  `SiSo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `db_lop`
--

INSERT INTO `db_lop` (`ID_Lop`, `Ten_Lop`, `SiSo`) VALUES
(2, '10B', 440),
(3, '10C', 40),
(4, '10D', 40),
(5, '10E', 40),
(6, '11A', 40),
(8, '11C', 40),
(9, '11D', 40),
(10, '11E', 40),
(11, '12A', 40),
(12, '12B', 40),
(13, '12C', 40),
(14, '12D', 40),
(15, '12E', 40),
(16, '10A', 45),
(17, '10F', 440);

-- --------------------------------------------------------

--
-- Table structure for table `db_monhoc`
--

CREATE TABLE `db_monhoc` (
  `ID_Mon` int(11) NOT NULL,
  `Ten_Mon` varchar(50) CHARACTER SET utf8 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `db_monhoc`
--

INSERT INTO `db_monhoc` (`ID_Mon`, `Ten_Mon`) VALUES
(1, 'Toán'),
(2, 'Vật Lý'),
(3, 'Hóa Học'),
(4, 'Sinh Học'),
(5, 'Văn Học'),
(6, 'Lịch Sử'),
(7, 'Địa lý'),
(8, 'Anh Văn'),
(9, 'Tin Học'),
(10, 'CÃ´ng Nghá»');

-- --------------------------------------------------------

--
-- Table structure for table `db_tkb`
--

CREATE TABLE `db_tkb` (
  `ID_TKB` int(11) NOT NULL,
  `NgayDay` varchar(20) CHARACTER SET utf8 DEFAULT NULL,
  `Mon_id` int(11) DEFAULT NULL,
  `Buoi_day` varchar(5) DEFAULT NULL,
  `GV_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `db_tkb`
--

INSERT INTO `db_tkb` (`ID_TKB`, `NgayDay`, `Mon_id`, `Buoi_day`, `GV_id`) VALUES
(14, '4', 1, 'C', 1),
(15, '3', 1, 'C', 1),
(16, '2', 1, 'S', 1),
(17, '5', 1, 'C', 1),
(18, '6', 1, 'S', 1),
(19, '2', 1, 'S', 1),
(20, '3', 1, 'C', 1),
(21, '4', 1, 'S', 1),
(22, '5', 1, 'C', 1),
(23, '6', 1, 'S', 1),
(24, '7', 1, 'C', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `db_bangdiem`
--
ALTER TABLE `db_bangdiem`
  ADD PRIMARY KEY (`ID_BD`);

--
-- Indexes for table `db_ds_lop`
--
ALTER TABLE `db_ds_lop`
  ADD PRIMARY KEY (`Lop_id`,`GV_id`);

--
-- Indexes for table `db_ds_mon`
--
ALTER TABLE `db_ds_mon`
  ADD PRIMARY KEY (`Mon_id`,`GV_id`);

--
-- Indexes for table `db_giaovien`
--
ALTER TABLE `db_giaovien`
  ADD PRIMARY KEY (`ID_GV`);

--
-- Indexes for table `db_hocsinh`
--
ALTER TABLE `db_hocsinh`
  ADD PRIMARY KEY (`ID_HS`);

--
-- Indexes for table `db_lop`
--
ALTER TABLE `db_lop`
  ADD PRIMARY KEY (`ID_Lop`);

--
-- Indexes for table `db_monhoc`
--
ALTER TABLE `db_monhoc`
  ADD PRIMARY KEY (`ID_Mon`);

--
-- Indexes for table `db_tkb`
--
ALTER TABLE `db_tkb`
  ADD PRIMARY KEY (`ID_TKB`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `db_bangdiem`
--
ALTER TABLE `db_bangdiem`
  MODIFY `ID_BD` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;
--
-- AUTO_INCREMENT for table `db_giaovien`
--
ALTER TABLE `db_giaovien`
  MODIFY `ID_GV` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
--
-- AUTO_INCREMENT for table `db_hocsinh`
--
ALTER TABLE `db_hocsinh`
  MODIFY `ID_HS` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;
--
-- AUTO_INCREMENT for table `db_lop`
--
ALTER TABLE `db_lop`
  MODIFY `ID_Lop` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;
--
-- AUTO_INCREMENT for table `db_monhoc`
--
ALTER TABLE `db_monhoc`
  MODIFY `ID_Mon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
--
-- AUTO_INCREMENT for table `db_tkb`
--
ALTER TABLE `db_tkb`
  MODIFY `ID_TKB` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
