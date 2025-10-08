-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3308
-- Generation Time: Jun 05, 2025 at 08:44 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `gltp_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbladminmenus`
--

CREATE TABLE `tbladminmenus` (
  `MenuID` int(10) NOT NULL,
  `MenuName` varchar(30) NOT NULL,
  `Actions` varchar(100) NOT NULL,
  `Levels` int(10) NOT NULL,
  `Parent` int(10) NOT NULL,
  `MenuOrder` int(10) NOT NULL,
  `itemTaget` varchar(50) NOT NULL,
  `IDName` varchar(50) NOT NULL,
  `Icon` varchar(50) NOT NULL,
  `Role` varchar(50) NOT NULL,
  `IsActive` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tblbooking`
--

CREATE TABLE `tblbooking` (
  `ID` int(11) NOT NULL,
  `Motel_ID` int(11) NOT NULL,
  `User_ID` int(11) NOT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  `Create_At` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tblcategory`
--

CREATE TABLE `tblcategory` (
  `ID` int(10) NOT NULL,
  `Category` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblcategory`
--

INSERT INTO `tblcategory` (`ID`, `Category`) VALUES
(1, 'Khép kín'),
(2, 'Không khép kín');

-- --------------------------------------------------------

--
-- Table structure for table `tblcomment`
--

CREATE TABLE `tblcomment` (
  `ID` int(11) NOT NULL,
  `Motel_ID` int(11) NOT NULL,
  `User_ID` int(11) NOT NULL,
  `Comment` text NOT NULL,
  `Create_At` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblcomment`
--

INSERT INTO `tblcomment` (`ID`, `Motel_ID`, `User_ID`, `Comment`, `Create_At`) VALUES
(4, 22, 13, 'ko hay', '2025-05-24 18:05:43'),
(5, 22, 19, 'còn phòng không nhỉ', '2025-05-24 20:08:29'),
(7, 22, 13, 'còn lửa ko ạ', '2025-05-25 16:05:40'),
(8, 35, 13, 'các bạn liên hệ: sđt 076546789', '2025-05-26 11:19:16'),
(11, 29, 20, 'xin giảm giá ạ', '2025-05-26 13:13:12'),
(12, 20, 26, 'Phòng giá bao nhiêu ạ', '2025-05-26 19:09:11'),
(13, 36, 20, 'ko', '2025-05-26 19:12:49');

-- --------------------------------------------------------

--
-- Table structure for table `tbldistricts`
--

CREATE TABLE `tbldistricts` (
  `ID` int(10) NOT NULL,
  `Name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbldistricts`
--

INSERT INTO `tbldistricts` (`ID`, `Name`) VALUES
(1, 'Phường Bến Thủy'),
(2, 'Phường Trung Đô'),
(3, 'Phường Lê Duẩn');

-- --------------------------------------------------------

--
-- Table structure for table `tblimage`
--

CREATE TABLE `tblimage` (
  `img_ID` int(11) NOT NULL,
  `User_ID` int(11) NOT NULL,
  `ImgPath` varchar(250) NOT NULL,
  `UploadDate` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tblmotel`
--

CREATE TABLE `tblmotel` (
  `ID` int(10) NOT NULL,
  `Title` varchar(100) NOT NULL,
  `Description` text NOT NULL,
  `Price` int(15) NOT NULL,
  `Area` varchar(50) NOT NULL,
  `Count_View` int(11) NOT NULL,
  `Address` varchar(250) NOT NULL,
  `LatIng` varchar(255) NOT NULL,
  `img` varchar(255) NOT NULL,
  `User_ID` int(10) NOT NULL,
  `Category_ID` int(10) NOT NULL,
  `Districts_ID` int(10) NOT NULL,
  `Utilities` varchar(255) NOT NULL,
  `Create_AT` date NOT NULL DEFAULT current_timestamp(),
  `Phone` varchar(20) NOT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblmotel`
--

INSERT INTO `tblmotel` (`ID`, `Title`, `Description`, `Price`, `Area`, `Count_View`, `Address`, `LatIng`, `img`, `User_ID`, `Category_ID`, `Districts_ID`, `Utilities`, `Create_AT`, `Phone`, `status`) VALUES
(8, 'Cho thuê phòng trọ giá rẻ', 'Phòng mới xây, an ninh tốt, tại 89 Trần Phú', 1800000, '10', 1, '89 Trần Phú', '0876.8298.8914', 'bg4.jpg', 13, 2, 2, 'Giường, tủ quần áo, nóng lạnh,...', '2025-03-31', '097767570', '2'),
(9, 'Phòng trọ tiện nghi đầy đủ', 'Phòng rộng rãi, có gác lửng, ở số 67 Lê Hồng Phong', 3000000, '10', 1, '67 Lê Hồng Phong', '0876.8298.8915', 'bg5.jpg', 13, 2, 2, 'Điều hòa, wifi miễn phí, giường tầng,...', '2025-03-31', '097767571', '1'),
(10, 'Tìm 1 bạn nữ ở ghép', 'Phòng sạch sẽ, ở trung tâm thành phố tại 12 Phan Chu Trinh', 2200000, '9', 1, '12 Phan Chu Trinh', '0876.8298.8916', 'bg6.jpg', 20, 2, 1, 'Wifi, nóng lạnh, điều hòa, tủ lạnh,...', '2025-03-31', '097767572', '1'),
(12, 'Cho thuê phòng trọ giá rẻ bạch liêu', 'Phòng trọ mới giá rẻ', 1400000, '10', 0, '58 Lê Lợi', '0876.8298.8913', 'bg4.jpg', 13, 2, 2, 'Dầy đủ tiện ích', '2025-04-14', '0123456789', '1'),
(17, ' Căn Hộ Mini Full Nội Thất – Vào Ở Ngay!', 'Căn hộ mini thiết kế hiện đại, đầy đủ tiện nghi: máy lạnh, máy giặt, tủ lạnh, bếp từ. Giờ giấc tự do, có thang máy, bảo vệ 24/7.', 1200000, '12', 1, '243 Phan Chu Trinh', '192.983.123', 'bg4.jpg	', 20, 2, 3, 'full chức năng', '2025-04-20', '098689788', '1'),
(20, 'Phòng Trọ Theo Giờ – Riêng Tư, Sạch Sẽ', 'Cho thuê phòng theo giờ/ngày, đầy đủ tiện nghi, không gian riêng tư. Giá chỉ từ 50k/giờ – 200k/ngày. Gần trung tâm, dễ tìm, đặt phòng nhanh chóng.', 1000000, '12', 2, '36 Lý Thường Kiệt', '09875678678', 'null', 13, 1, 1, 'có điều hòa', '2025-05-05', '09876089566789', '1'),
(21, 'Tìm bạn nam CNTT chung phòng lâu dài', 'phòng đẹp sạch sẽ thoáng mát', 1200000, '12', 8, 'Vinh120B Hai Bà Trưng', '09876578', 'uploads/1748059278_31.jpg', 20, 1, 3, 'full', '2025-05-24', '09876543456', '1'),
(22, 'Phòng Trọ Gần Chợ, Tiện Ích Xung Quanh Đầy Đủ', 'Phòng trọ thoáng mát, khu dân cư an ninh, gần chợ, siêu thị, bệnh viện và bến xe buýt. Thích hợp cho sinh viên và người đi làm. Diện tích 20–25m², giá từ 1.500.000đ.', 1500000, '12', 33, 'Vinh77 Nguyễn Thị Minh Khai', '09876578', 'uploads/1748059355_31.jpg', 13, 1, 1, 'Đaayd đủ chức năng', '2025-05-24', '09876543456', '0'),
(29, 'Ký Túc Xá Cao Cấp – Giường Tầng Riêng Tư, Giá Bình Dân', 'KTX hiện đại, có rèm riêng tư, máy lạnh, Wi-Fi tốc độ cao, khu sinh hoạt chung sạch sẽ. Giá chỉ từ 700.000đ/tháng. Bảo vệ 24/7, không lo an ninh.', 700000, '11', 3, '153C Phan Đình Phùng', '567897654', 'assets/images/1748060221_72.jpg', 13, 1, 2, 'Tủ lạnh, điều hòa, tv, nóng lạnh,...', '2025-05-24', '0897658976', '1'),
(30, 'Phòng Trọ Có Gác Lửng – Rộng Rãi, Thoáng Mát', 'Phòng 25m² có gác lửng ngủ riêng, không gian sinh hoạt tách biệt. Có cửa sổ lớn đón ánh sáng tự nhiên, khu vực yên tĩnh. Giá thuê chỉ 2 triệu/tháng.', 2000000, '11', 2, '310 Phố Huế', '567898765456', 'assets/images/1748060464_51.jpg', 13, 1, 2, 'Tủ lạnh, điều hòa, tv, nóng lạnh,...', '2025-05-24', '0987564678', '1'),
(31, ' Phòng trọ mới xây, nội thất mới 100%', 'Phòng mới xây, lát gạch men cao cấp, WC riêng trong phòng, có sẵn điều hòa và tủ quần áo. Ưu tiên người thuê ở lâu dài. Giá ưu đãi 2.200.000đ/tháng.', 2200000, '11', 3, '128 Đinh Tiên Hoàng', '567898765456', 'assets/images/1748060525_51.jpg', 20, 1, 1, 'Tủ lạnh, điều hòa, tv, nóng lạnh,...', '2025-05-24', '0987564678', '1'),
(32, 'Phòng Trọ An Ninh Tuyệt Đối – Có Camera Giám Sát', 'Khu nhà trọ lắp đặt hệ thống camera toàn khu, có bảo vệ trực đêm. Phù hợp sinh viên nữ, người đi làm cần môi trường an toàn. Giá thuê chỉ 1.800.000đ/tháng.', 1800000, '11', 2, '65 Nguyễn Trãi', '567898765456', 'assets/images/1748060596_51.jpg', 13, 1, 1, 'Tủ lạnh, điều hòa, tv, nóng lạnh,...', '2025-05-24', '0987564678', '1'),
(33, 'Phòng Trọ Có Máy Giặt – Tiện Nghi Như Nhà Riêng', 'Mỗi phòng đều có máy giặt riêng, sân phơi rộng, phù hợp người bận rộn. Phòng 28m², có WC khép kín, Wi-Fi tốc độ cao. Giá thuê: 2.300.000đ/tháng.', 2300000, '11', 2, '22A Tôn Đức Thắng', '567898765456', 'assets/images/1748060668_51.jpg', 20, 1, 2, 'Tủ lạnh, điều hòa, tv, nóng lạnh,...', '2025-05-24', '0987564678', '1'),
(34, 'Phòng Trọ Gần Khu Công Nghiệp – Đi Bộ 5 Phút', 'Phòng trọ sạch sẽ, yên tĩnh, ngay gần KCN XYZ. Đi làm thuận tiện, không tốn xăng xe. Diện tích 18m², giá chỉ từ 1.200.000đ/tháng. Có chỗ nấu ăn.', 1200000, '12', 28, '301B Võ Văn Tần', '08976577', 'assets/images/1748060858_84.jpg', 13, 1, 1, 'Tủ lạnh, điều hòa, tv, nóng lạnh,...', '2025-05-24', '09876545678', '1'),
(35, 'Phòng trọ giá rẻ cho sinh viên.', 'Nhiều tiện nghi đầy đủ nội thất', 2000000, '12', 11, '174 Nguyễn Du', '123.23.23', 'assets/images/1748233042_1.jpg', 20, 1, 2, 'Tủ lạnh, điều hòa, tv, nóng lạnh,...', '2025-05-26', '098765665', '0'),
(36, 'Tìm người ở phòng trọ', 'phòng trọ thoáng mát, sạch sẽ', 1000000, '12', 3, '174 Nguyễn Du', '12345678', 'assets/images/1748261491_9.jpg', 20, 2, 2, 'điều hòa, tủ lạnh', '2025-05-26', '09876545678', '0'),
(39, 'Phòng trọ giá rẻ cho sinh viên', 'Sạch sẽ', 100000, '12', 0, 'Nghệ An', '0987656789', 'assets/images/1749105811_5.jpg', 20, 1, 1, 'full', '2025-06-05', '0987654688', '2');

-- --------------------------------------------------------

--
-- Table structure for table `tblmotelimg`
--

CREATE TABLE `tblmotelimg` (
  `ImgID` int(11) NOT NULL,
  `Motel_ID` int(11) NOT NULL,
  `ImgPath` varchar(250) NOT NULL,
  `UploadDate` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tblmotelimg`
--

INSERT INTO `tblmotelimg` (`ImgID`, `Motel_ID`, `ImgPath`, `UploadDate`) VALUES
(7, 8, 'assets/images/10.jpg', '2025-05-24 10:58:53'),
(8, 8, 'assets/images/2.jpg', '2025-05-24 10:58:53'),
(9, 8, 'assets/images/1.jpg', '2025-05-24 10:58:53'),
(15, 29, 'assets/images/9.jpg', '2025-05-24 11:17:01'),
(16, 30, 'assets/images/8.jpg', '2025-05-24 11:21:04'),
(17, 31, 'assets/images/7.jpg', '2025-05-24 11:22:05'),
(18, 32, 'assets/images/6.jpg', '2025-05-24 11:23:16'),
(19, 33, 'assets/images/5.jpg', '2025-05-24 11:24:28'),
(20, 34, 'assets/images/3.jpg', '2025-05-24 11:27:38'),
(21, 34, 'assets/images/4.jpg', '2025-05-24 11:27:38'),
(24, 35, 'assets/images/1748233042_1.jpg', '2025-05-26 11:17:22'),
(25, 35, 'assets/images/1748233042_2.jpg', '2025-05-26 11:17:22'),
(26, 35, 'assets/images/1748233042_3.jpg', '2025-05-26 11:17:22'),
(27, 35, 'assets/images/1748233042_4.jpg', '2025-05-26 11:17:22'),
(28, 34, 'assets/images/1748235414_8.jpg', '2025-05-26 11:56:54'),
(29, 33, 'assets/images/1748239337_17.jpg', '2025-05-26 13:02:17'),
(30, 33, 'assets/images/1748239337_18.jpg', '2025-05-26 13:02:17'),
(31, 31, 'assets/images/1748239352_19.jpg', '2025-05-26 13:02:32'),
(32, 31, 'assets/images/1748239352_20.jpg', '2025-05-26 13:02:32'),
(36, 21, 'assets/images/1748239379_17.jpg', '2025-05-26 13:02:59'),
(37, 21, 'assets/images/1748239379_18.jpg', '2025-05-26 13:02:59'),
(38, 17, 'assets/images/1748239393_9.jpg', '2025-05-26 13:03:13'),
(39, 17, 'assets/images/1748239393_10.jpg', '2025-05-26 13:03:13'),
(40, 17, 'assets/images/1748239393_11.jpg', '2025-05-26 13:03:13'),
(41, 17, 'assets/images/1748239393_12.jpg', '2025-05-26 13:03:13'),
(46, 10, 'assets/images/1748239449_17.jpg', '2025-05-26 13:04:09'),
(47, 10, 'assets/images/1748239449_18.jpg', '2025-05-26 13:04:09'),
(48, 10, 'assets/images/1748239449_19.jpg', '2025-05-26 13:04:09'),
(49, 29, 'assets/images/1748260598_7.jpg', '2025-05-26 18:56:38'),
(50, 29, 'assets/images/1748260598_8.jpg', '2025-05-26 18:56:38'),
(51, 22, 'assets/images/1748260621_1.jpg', '2025-05-26 18:57:01'),
(52, 22, 'assets/images/1748260621_2.jpg', '2025-05-26 18:57:01'),
(53, 22, 'assets/images/1748260621_5.jpg', '2025-05-26 18:57:01'),
(54, 22, 'assets/images/1748260621_6.jpg', '2025-05-26 18:57:01'),
(55, 20, 'assets/images/1748260635_17.jpg', '2025-05-26 18:57:15'),
(56, 20, 'assets/images/1748260635_18.jpg', '2025-05-26 18:57:15'),
(57, 20, 'assets/images/1748260635_19.jpg', '2025-05-26 18:57:15'),
(58, 20, 'assets/images/1748260635_20.jpg', '2025-05-26 18:57:15'),
(59, 12, 'assets/images/1748260670_11.jpg', '2025-05-26 18:57:50'),
(60, 12, 'assets/images/1748260670_12.jpg', '2025-05-26 18:57:50'),
(61, 12, 'assets/images/1748260670_15.jpg', '2025-05-26 18:57:50'),
(62, 12, 'assets/images/1748260670_16.jpg', '2025-05-26 18:57:50'),
(63, 9, 'assets/images/1748260685_6.jpg', '2025-05-26 18:58:05'),
(64, 9, 'assets/images/1748260685_7.jpg', '2025-05-26 18:58:05'),
(65, 9, 'assets/images/1748260685_8.jpg', '2025-05-26 18:58:05'),
(66, 36, 'assets/images/1748261491_9.jpg', '2025-05-26 19:11:32'),
(67, 36, 'assets/images/1748261491_10.jpg', '2025-05-26 19:11:32'),
(68, 36, 'assets/images/1748261491_11.jpg', '2025-05-26 19:11:32'),
(69, 36, 'assets/images/1748261491_12.jpg', '2025-05-26 19:11:32'),
(79, 39, 'assets/images/1749105811_5.jpg', '2025-06-05 13:43:31'),
(80, 39, 'assets/images/1749105811_6.jpg', '2025-06-05 13:43:31'),
(81, 39, 'assets/images/1749105811_7.jpg', '2025-06-05 13:43:31'),
(82, 39, 'assets/images/1749105811_8.jpg', '2025-06-05 13:43:31');

-- --------------------------------------------------------

--
-- Table structure for table `tbluser`
--

CREATE TABLE `tbluser` (
  `ID` int(10) NOT NULL,
  `Name` varchar(50) NOT NULL,
  `UserName` varchar(50) NOT NULL,
  `Email` varchar(50) NOT NULL,
  `PassWord` varchar(255) NOT NULL,
  `Role` varchar(50) NOT NULL,
  `Phone` varchar(20) NOT NULL,
  `Avatar` varchar(250) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbluser`
--

INSERT INTO `tbluser` (`ID`, `Name`, `UserName`, `Email`, `PassWord`, `Role`, `Phone`, `Avatar`) VALUES
(13, 'Phan Hà Vi', 'havi', 'p@gmail.com', '$2y$10$XwDyOf66e1OLrT3mD7cqSub9FieZ5gUIlIplAGf02UmEnAemv0rBe', 'Chủ trọ', '0987678778', '1748083691_21.jpg'),
(15, 'Nguyễn Thị Huyền', 'huyen', 'hai@gmail.com', '$2y$10$qJk0hcqKflxWn2Vyg35cOO.dFLsC92KprfhOgjC7TtLNrqUC2tVUu', 'Người tìm trọ', '089766767', '1748082689_bg10.jpg'),
(17, 'Trần Vân Anh', 'anh', 'anh@gmail.com', '$2y$10$XaiOOwG4SffIm9xF1lpwr.TuCmKLd7Lad6x.2Ft4GZJV3Mai3CPCy', 'Người tìm trọ', '098989889', '1748091622_31.jpg'),
(19, 'Nguyên Thị Phương', 'phuong', 'p@gmail.com', '$2y$10$Pmi/Z651o3rkzeVmWUVFPug6bdNr71i680o521ZkYie8ApoepakF2', 'Người tìm trọ', '0989387487', 'bg6.jpg'),
(20, 'Nguyễn Văn Thương', 'thuong', 'thuong@gmail.com', '$2y$10$Lh7yVJJLx65JgygzofmcTOMySU0tksB2ZCTOuB/eGhmpD6sE1SfQe', 'Chủ trọ', '0987654589', '1748237351_22.jpg'),
(21, 'Trần Thị Yên Ly', 'ly', 'ly@gmail.com', '$2y$10$T23uUCuoaq1KVW8EYygocekbxuzTlMRu.8HWD8NE581CPXvS0V076', 'Người thuê trọ', '0987656788', '1748237471_11.jpg'),
(23, 'Nguyễn Thanh Hằng', 'hangwf', 'hang@gmail.com', '$2y$10$1kpbkkjmvS.OfayQrJWXEujdpazJC6lD3y9A2L8UTC1nsiaYXNZD6', 'Admin', '0987654467', '1748237550_74.jpg'),
(26, 'Nguyễn Văn Giaps', 'giaps', 'giapyorick1@gmail.com', '$2y$10$5K4nn84nalJ4H9Zk/qypQ.8DLWRrKzgvCXUTqceguGUsR7nwGHJca', 'Admin', '0569706557', '1748261221_50.jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `tbladminmenus`
--
ALTER TABLE `tbladminmenus`
  ADD PRIMARY KEY (`MenuID`);

--
-- Indexes for table `tblbooking`
--
ALTER TABLE `tblbooking`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `Motel_ID` (`Motel_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `tblcategory`
--
ALTER TABLE `tblcategory`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblcomment`
--
ALTER TABLE `tblcomment`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `Motel_ID` (`Motel_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `tbldistricts`
--
ALTER TABLE `tbldistricts`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblimage`
--
ALTER TABLE `tblimage`
  ADD PRIMARY KEY (`img_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `tblmotel`
--
ALTER TABLE `tblmotel`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `Category_ID` (`Category_ID`),
  ADD KEY `Districts_ID` (`Districts_ID`),
  ADD KEY `User_ID` (`User_ID`);

--
-- Indexes for table `tblmotelimg`
--
ALTER TABLE `tblmotelimg`
  ADD PRIMARY KEY (`ImgID`),
  ADD KEY `Motel_ID` (`Motel_ID`);

--
-- Indexes for table `tbluser`
--
ALTER TABLE `tbluser`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `UserName` (`UserName`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbladminmenus`
--
ALTER TABLE `tbladminmenus`
  MODIFY `MenuID` int(10) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tblbooking`
--
ALTER TABLE `tblbooking`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblcategory`
--
ALTER TABLE `tblcategory`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tblcomment`
--
ALTER TABLE `tblcomment`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbldistricts`
--
ALTER TABLE `tbldistricts`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblimage`
--
ALTER TABLE `tblimage`
  MODIFY `img_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tblmotel`
--
ALTER TABLE `tblmotel`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `tblmotelimg`
--
ALTER TABLE `tblmotelimg`
  MODIFY `ImgID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=83;

--
-- AUTO_INCREMENT for table `tbluser`
--
ALTER TABLE `tbluser`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD CONSTRAINT `password_resets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `tbluser` (`ID`);

--
-- Constraints for table `tblbooking`
--
ALTER TABLE `tblbooking`
  ADD CONSTRAINT `tblbooking_ibfk_1` FOREIGN KEY (`Motel_ID`) REFERENCES `tblmotel` (`ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `tblbooking_ibfk_2` FOREIGN KEY (`User_ID`) REFERENCES `tbluser` (`ID`) ON DELETE CASCADE;

--
-- Constraints for table `tblcomment`
--
ALTER TABLE `tblcomment`
  ADD CONSTRAINT `tblcomment_ibfk_1` FOREIGN KEY (`Motel_ID`) REFERENCES `tblmotel` (`ID`) ON DELETE CASCADE,
  ADD CONSTRAINT `tblcomment_ibfk_2` FOREIGN KEY (`User_ID`) REFERENCES `tbluser` (`ID`) ON DELETE CASCADE;

--
-- Constraints for table `tblimage`
--
ALTER TABLE `tblimage`
  ADD CONSTRAINT `tblimage_ibfk_1` FOREIGN KEY (`User_ID`) REFERENCES `tbluser` (`ID`);

--
-- Constraints for table `tblmotel`
--
ALTER TABLE `tblmotel`
  ADD CONSTRAINT `tblmotel_ibfk_1` FOREIGN KEY (`Category_ID`) REFERENCES `tblcategory` (`ID`),
  ADD CONSTRAINT `tblmotel_ibfk_2` FOREIGN KEY (`Districts_ID`) REFERENCES `tbldistricts` (`ID`),
  ADD CONSTRAINT `tblmotel_ibfk_3` FOREIGN KEY (`User_ID`) REFERENCES `tbluser` (`ID`);

--
-- Constraints for table `tblmotelimg`
--
ALTER TABLE `tblmotelimg`
  ADD CONSTRAINT `tblmotelimg_ibfk_1` FOREIGN KEY (`Motel_ID`) REFERENCES `tblmotel` (`ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
