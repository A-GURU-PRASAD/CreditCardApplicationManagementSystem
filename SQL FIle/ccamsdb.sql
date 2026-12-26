-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 01, 2022 at 07:25 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 7.4.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ccamsdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbladmin`
--

CREATE TABLE `tbladmin` (
  `ID` int(11) NOT NULL,
  `AdminName` varchar(120) DEFAULT NULL,
  `AdminuserName` varchar(20) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Email` varchar(120) DEFAULT NULL,
  `Password` varchar(120) DEFAULT NULL,
  `AdminRegdate` timestamp NULL DEFAULT current_timestamp(),
  `UserType` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbladmin`
--

INSERT INTO `tbladmin` (`ID`, `AdminName`, `AdminuserName`, `MobileNumber`, `Email`, `Password`, `AdminRegdate`, `UserType`) VALUES
(2, 'Admin', 'admin', 1234596321, 'admin@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '2021-04-19 18:30:00', 1),
(3, 'Anuj kumar', 'subadmin', 1111111111, 'ak@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '2021-06-18 12:52:23', 0),
(7, 'John Doe', 'johndeo12', 1425695847, 'johndeo12@gmail.com', 'f925916e2754e5e03f75dd58a5733251', '2022-11-01 17:53:55', 0);

-- --------------------------------------------------------

--
-- Table structure for table `tblapplication`
--

CREATE TABLE `tblapplication` (
  `ID` int(5) NOT NULL,
  `ApplicationNumber` varchar(250) DEFAULT NULL,
  `FullName` varchar(250) DEFAULT NULL,
  `Email` varchar(250) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `FatherName` varchar(250) DEFAULT NULL,
  `Address` mediumtext DEFAULT NULL,
  `State` varchar(250) DEFAULT NULL,
  `City` varchar(250) DEFAULT NULL,
  `Pincode` int(10) DEFAULT NULL,
  `Occupationtype` varchar(250) DEFAULT NULL,
  `MonthlyIncome` decimal(10,0) DEFAULT NULL,
  `Pancard` varchar(250) DEFAULT NULL,
  `Addressproof` varchar(250) DEFAULT NULL,
  `ApplicationDate` timestamp NULL DEFAULT current_timestamp(),
  `Status` varchar(250) DEFAULT NULL,
  `Remark` varchar(250) DEFAULT NULL,
  `MaximumLimit` decimal(10,0) DEFAULT NULL,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tblapplication`
--

INSERT INTO `tblapplication` (`ID`, `ApplicationNumber`, `FullName`, `Email`, `MobileNumber`, `FatherName`, `Address`, `State`, `City`, `Pincode`, `Occupationtype`, `MonthlyIncome`, `Pancard`, `Addressproof`, `ApplicationDate`, `Status`, `Remark`, `MaximumLimit`, `UpdationDate`) VALUES
(1, '202842534', 'Gunjan', 'gunjan@gmail.com', 7897979798, 'Harri Shankar Tiwari', 'H-1778, Manogli Sector-7', 'UP', 'Allahabad', 221001, 'Salaried', '25000', '2c86e2aa7eb4cb4db70379e28fab9b521667028522.pdf', 'cff8ad28cf40ebf4fbdd383fe546098d1667028522.jpg', '2022-10-29 07:28:42', 'Accepted', 'credit card application has been accepted', '100000', '2022-11-01 17:40:35'),
(2, '612296799', 'Kunal Rohtagi', 'kunal@gmail.com', 9877987987, 'Kesav Nath Singh', 'J&K Block H.No-678, Laxmi Nagar New Delhi', 'Delhi', 'New Delhi', 110001, 'Business', '35000', 'c26be60cfd1ba40772b5ac48b95ab19b1667028663.png', '2c86e2aa7eb4cb4db70379e28fab9b521667028663.pdf', '2022-10-29 07:31:03', 'Accepted', 'accepted', '50000', '2022-11-01 17:40:53'),
(3, '862573576', 'Test123', 'test@gmail.com', 9879797979, 'testtest', 'yu-900,gyyi', 'up', 'Allahabad', 12646666, 'Government Employee', '56000', '2c86e2aa7eb4cb4db70379e28fab9b521667284791.pdf', '2c86e2aa7eb4cb4db70379e28fab9b521667284791.pdf', '2022-11-01 06:39:51', 'Accepted', 'Accepted', '250000', '2022-11-01 17:41:09'),
(4, '422860041', 'TestTest', 'test124@gmial.com', 9879798798, 'Test', 'h-098, kjuanlib', 'Delhi', 'new Delhi', 110001, 'Others', '45000', '2c86e2aa7eb4cb4db70379e28fab9b521667284866.pdf', '2c86e2aa7eb4cb4db70379e28fab9b521667284866.pdf', '2022-11-01 06:41:06', 'Rejected', 'Rejected', '0', '2022-11-01 06:58:07'),
(5, '567944808', 'Rahul Singh', 'rksingh121@gmail.com', 1425362514, 'Baldev Singh', 'A 21321 XYZ Street new Dlhi ', 'Delhi', 'New Delhi', 110091, 'Salaried', '30000', '2c86e2aa7eb4cb4db70379e28fab9b521667325131.pdf', '2c86e2aa7eb4cb4db70379e28fab9b521667325131.pdf', '2022-11-01 17:52:11', 'Accepted', 'Credit Approved', '120000', '2022-11-01 17:53:16');

-- --------------------------------------------------------

--
-- Table structure for table `tblpage`
--

CREATE TABLE `tblpage` (
  `ID` int(10) NOT NULL,
  `PageType` varchar(200) DEFAULT NULL,
  `PageTitle` varchar(200) DEFAULT NULL,
  `PageDescription` mediumtext DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `tblpage`
--

INSERT INTO `tblpage` (`ID`, `PageType`, `PageTitle`, `PageDescription`, `Email`, `MobileNumber`, `UpdationDate`) VALUES
(1, 'aboutus', 'About us', 'A credit card is a type of credit facility, provided by banks that allow customers to borrow funds within a pre-approved credit limit. It enables customers to make purchase transactions on goods and services. The credit card limit is determined by the credit card issuer based on factors such as income and credit score, which also decides the credit limit. \r\n\r\nThe credit card information includes the credit card number, cardholder’s name, expiration date, signature, CVC code, etc. The best part about a credit card is that it is not linked to a bank account. So, whenever you swipe your credit card, the amount is deducted from your credit card limit, not your bank account. You can use it to pay for food, and clothes, take care of medical expenses, travel expenses, and other lifestyle products and emergency services. ', NULL, NULL, '2022-11-01 17:44:45'),
(2, 'contactus', 'Contact Us', '#890 CFG Apartment, Mayur Vihar, Delhi-India.', 'ccamsinfo@test.in', 1234567890, '2022-11-01 17:55:18');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbladmin`
--
ALTER TABLE `tbladmin`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblapplication`
--
ALTER TABLE `tblapplication`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `tblpage`
--
ALTER TABLE `tblpage`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbladmin`
--
ALTER TABLE `tbladmin`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tblapplication`
--
ALTER TABLE `tblapplication`
  MODIFY `ID` int(5) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tblpage`
--
ALTER TABLE `tblpage`
  MODIFY `ID` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
