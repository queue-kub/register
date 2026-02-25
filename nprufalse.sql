-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 25, 2026 at 10:58 AM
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
-- Database: `nprufalse`
--

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `Course_ID` varchar(255) NOT NULL,
  `Course_name` varchar(50) NOT NULL,
  `Course_credit` int(11) NOT NULL,
  `Program_ID` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`Course_ID`, `Course_name`, `Course_credit`, `Program_ID`) VALUES
('7152403', 'Statistical and Empirical Methods for Computer', 3, 'CS01'),
('7153107', 'Database Administration and Management', 3, 'CS01'),
('7153210', 'Web Services Technology', 3, 'CS01'),
('7153314', 'Component-Based Software Development', 3, 'CS01');

-- --------------------------------------------------------

--
-- Table structure for table `program`
--

CREATE TABLE `program` (
  `Program_ID` varchar(255) NOT NULL,
  `Program_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `program`
--

INSERT INTO `program` (`Program_ID`, `Program_name`) VALUES
('CS01', 'Computer Science');

-- --------------------------------------------------------

--
-- Table structure for table `register`
--

CREATE TABLE `register` (
  `Regis_ID` varchar(255) NOT NULL,
  `Regis_dateTime` date NOT NULL,
  `Term` int(11) NOT NULL,
  `Years` int(11) NOT NULL,
  `Student_ID` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `register`
--

INSERT INTO `register` (`Regis_ID`, `Regis_dateTime`, `Term`, `Years`, `Student_ID`) VALUES
('R64-001', '2021-06-14', 1, 2564, '644244001');

-- --------------------------------------------------------

--
-- Table structure for table `register_detail`
--

CREATE TABLE `register_detail` (
  `Regis_ID` varchar(255) NOT NULL,
  `Course_ID` varchar(255) NOT NULL,
  `Grade` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `register_detail`
--

INSERT INTO `register_detail` (`Regis_ID`, `Course_ID`, `Grade`) VALUES
('R64-001', '7152403', 'D+'),
('R64-001', '7153107', 'A'),
('R64-001', '7153210', 'D'),
('R64-001', '7153314', 'C+');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `Student_ID` varchar(255) NOT NULL,
  `Student_Fristname` varchar(50) NOT NULL,
  `Student_Lastname` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`Student_ID`, `Student_Fristname`, `Student_Lastname`) VALUES
('644244001', 'สมชาย', 'ใจดี');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`Course_ID`),
  ADD KEY `Program_ID` (`Program_ID`);

--
-- Indexes for table `program`
--
ALTER TABLE `program`
  ADD PRIMARY KEY (`Program_ID`);

--
-- Indexes for table `register`
--
ALTER TABLE `register`
  ADD PRIMARY KEY (`Regis_ID`),
  ADD KEY `Student_ID` (`Student_ID`);

--
-- Indexes for table `register_detail`
--
ALTER TABLE `register_detail`
  ADD PRIMARY KEY (`Regis_ID`,`Course_ID`),
  ADD KEY `Course_ID` (`Course_ID`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`Student_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `course`
--
ALTER TABLE `course`
  ADD CONSTRAINT `course_ibfk_1` FOREIGN KEY (`Program_ID`) REFERENCES `program` (`Program_ID`);

--
-- Constraints for table `register`
--
ALTER TABLE `register`
  ADD CONSTRAINT `register_ibfk_1` FOREIGN KEY (`Student_ID`) REFERENCES `student` (`Student_ID`),
  ADD CONSTRAINT `register_ibfk_2` FOREIGN KEY (`Regis_ID`) REFERENCES `register_detail` (`Regis_ID`);

--
-- Constraints for table `register_detail`
--
ALTER TABLE `register_detail`
  ADD CONSTRAINT `register_detail_ibfk_2` FOREIGN KEY (`Course_ID`) REFERENCES `course` (`Course_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
