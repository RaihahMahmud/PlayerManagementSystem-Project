-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 13, 2025 at 06:06 PM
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
-- Database: `playermanagementsystem`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `person_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `username`, `password_hash`, `person_id`) VALUES
(4, 'admin', '$2y$12$0H6/xHFNXjl3oII7Z7IZHel.SsbkzW6arVCRXF0OBzSeacOHpLfBu', 1);

-- --------------------------------------------------------

--
-- Table structure for table `match_table`
--

CREATE TABLE `match_table` (
  `match_id` int(11) NOT NULL,
  `match_date` date NOT NULL,
  `match_location` varchar(100) DEFAULT NULL,
  `match_status` enum('Scheduled','Completed','Cancelled') DEFAULT 'Scheduled'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `match_table`
--

INSERT INTO `match_table` (`match_id`, `match_date`, `match_location`, `match_status`) VALUES
(1, '2025-04-15', 'Camp Nou', 'Completed'),
(2, '2025-04-22', 'Santiago Bernabeu', 'Completed'),
(3, '2025-04-29', 'Wanda Metropolitano', 'Completed'),
(10, '2025-06-17', 'Estadio Mestalla', 'Scheduled'),
(11, '2025-06-24', 'Anfield', 'Scheduled'),
(12, '2025-07-01', 'Old Trafford', 'Scheduled'),
(15, '2025-07-22', 'Wanda Metropolitano', 'Scheduled'),
(18, '2025-08-12', 'Old Trafford', 'Scheduled'),
(24, '2025-09-23', 'Old Trafford', 'Scheduled'),
(25, '2025-09-30', 'Camp Nou', 'Scheduled'),
(27, '2025-10-14', 'Wanda Metropolitano', 'Scheduled'),
(31, '2025-11-11', 'Camp Nou', 'Scheduled'),
(33, '2025-11-25', 'Wanda Metropolitano', 'Scheduled'),
(34, '2025-12-02', 'Estadio Mestalla', 'Scheduled'),
(36, '2025-12-16', 'Old Trafford', 'Scheduled'),
(43, '2026-02-03', 'Camp Nou', 'Scheduled'),
(44, '2026-02-10', 'Santiago Bernabeu', 'Scheduled'),
(45, '2026-02-17', 'Wanda Metropolitano', 'Scheduled'),
(46, '2026-02-24', 'Estadio Mestalla', 'Scheduled'),
(49, '2026-03-17', 'Camp Nou', 'Scheduled'),
(52, '2025-10-23', 'club Brugge', 'Completed'),
(54, '2025-04-16', 'camp noue', 'Scheduled'),
(57, '2025-04-24', 'dhaka stadium', 'Scheduled'),
(60, '2024-12-31', 'stadium de carte', 'Completed'),
(61, '2024-11-13', 'stadium', 'Completed');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `payment_id` int(11) NOT NULL,
  `player_id` int(11) DEFAULT NULL,
  `payment_date` date NOT NULL,
  `bonus` decimal(10,2) DEFAULT 0.00,
  `salary` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`payment_id`, `player_id`, `payment_date`, `bonus`, `salary`) VALUES
(1, 1, '2025-04-01', 500000.00, 0),
(2, 2, '2025-04-01', 300000.00, 0),
(3, 3, '2025-04-01', 200000.00, 0),
(4, 4, '2025-04-01', 250000.00, 0),
(5, 5, '2025-04-01', 150000.00, 0),
(6, 1, '2014-02-23', 40000.00, 0),
(7, 2, '2024-12-22', 34355.00, 0),
(8, 3, '2024-04-23', 20000.00, 0),
(9, 10, '2024-03-23', 100000.00, 0),
(10, 10, '2024-06-19', 12.00, 0),
(11, 11, '2025-11-11', 33333.00, 0),
(12, 12, '2025-05-13', 12345.04, 0),
(13, 1, '2025-04-17', 10000000.00, 0),
(14, 3, '2025-04-10', 665.00, 0),
(16, 2, '2025-04-19', 12000.00, 0);

-- --------------------------------------------------------

--
-- Table structure for table `person`
--

CREATE TABLE `person` (
  `person_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `mid_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) NOT NULL,
  `contact_number` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `street` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `person`
--

INSERT INTO `person` (`person_id`, `first_name`, `mid_name`, `last_name`, `contact_number`, `email`, `address`, `city`, `state`, `street`) VALUES
(1, 'Lionel', NULL, 'Messi', '123-456-7890', 'messi@fcbarcelona.com', '123 Camp Nou St', 'Barcelona', 'Catalonia', 'Avinguda Diagonal'),
(2, 'Robert', NULL, 'Lewandowski', '987-654-3210', 'lewandowski@fcbarcelona.com', '456 Blaugrana Rd', 'Barcelona', 'Catalonia', 'Carrer de Sant Joan'),
(3, 'Pedri', NULL, 'Gonzalez', '555-123-4567', 'pedri@fcbarcelona.com', '789 Cule Ave', 'Barcelona', 'Catalonia', 'Passeig de Gracia'),
(4, 'Frenkie', NULL, 'de Jong', '444-555-6666', 'dejong@fcbarcelona.com', '321 Midfield Ln', 'Barcelona', 'Catalonia', 'Rambla de Catalunya'),
(5, 'Marc-Andre', NULL, 'ter Stegen', '333-777-8888', 'terstegen@fcbarcelona.com', '654 Goalie St', 'Barcelona', 'Catalonia', 'Carrer de Provença'),
(6, 'Admin', NULL, 'User', NULL, 'admin@example.com', NULL, NULL, NULL, NULL),
(8, 'Admin', NULL, 'User', NULL, '2ndadmin@example.com', NULL, NULL, NULL, NULL),
(11, 'Admin', NULL, 'User', NULL, 'admin1@example.com', NULL, NULL, NULL, NULL),
(19, 'admin', NULL, 'user', NULL, 'admin1@gmail.com\r\n', NULL, NULL, NULL, NULL),
(20, 'messi', NULL, 'andres', NULL, 'messi@gmail.com', NULL, NULL, NULL, NULL),
(21, 'pao ', NULL, 'cubarsi', NULL, 'pao@gmail.com', NULL, NULL, NULL, NULL),
(22, 'xxx', NULL, 'xxx', NULL, 'xxx@gmail.com', NULL, NULL, NULL, NULL),
(23, 'xx', NULL, 'xx', NULL, 'xx@gmail.com', NULL, NULL, NULL, NULL),
(24, 'Ronaldo', NULL, 'Cristiano', NULL, 'CR@gmail.com', NULL, NULL, NULL, NULL),
(25, '1', NULL, '1', NULL, 'x@gmail.com', NULL, NULL, NULL, NULL),
(26, 'ragen', NULL, 'D', NULL, 'ragen@gmail.com', NULL, NULL, NULL, NULL),
(27, 'carlos', NULL, 'sorous', NULL, 'carl@gmail.com', NULL, NULL, NULL, NULL),
(28, 'Mohammed ', NULL, 'Salah', NULL, 'MO@gmail.com', NULL, NULL, NULL, NULL),
(29, 'hamza', NULL, 'chy', NULL, 'hamza@gmail.com', NULL, NULL, NULL, NULL),
(30, 'pedrinho', NULL, 'gonzalez', NULL, 'perdo@gmail.com', NULL, NULL, NULL, NULL),
(31, 'fr', NULL, 'ff', NULL, 'f@gmail.com', NULL, NULL, NULL, NULL),
(32, '1234', NULL, '-5678', NULL, '12@gmail.com', NULL, NULL, NULL, NULL),
(33, 'tashfiq mahmud', NULL, 'niloy', NULL, 'tashfiq.niloy@gmail.com', NULL, NULL, NULL, NULL),
(34, 'carl', NULL, 'david', NULL, 'cd@gmail.com', NULL, NULL, NULL, NULL),
(37, 'mad', NULL, 'ddd', NULL, 'mdd@gmail.com', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `person_contact_number`
--

CREATE TABLE `person_contact_number` (
  `person_id` int(11) NOT NULL,
  `contact_number` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `person_contact_number`
--

INSERT INTO `person_contact_number` (`person_id`, `contact_number`) VALUES
(1, '123-456-7890'),
(2, '987-654-3210'),
(3, '555-123-4567'),
(4, '444-555-6666'),
(5, '333-777-8888');

-- --------------------------------------------------------

--
-- Table structure for table `player`
--

CREATE TABLE `player` (
  `player_id` int(11) NOT NULL,
  `player_age` int(11) NOT NULL,
  `person_id` int(11) DEFAULT NULL,
  `role` varchar(50) DEFAULT NULL,
  `salary` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `player`
--

INSERT INTO `player` (`player_id`, `player_age`, `person_id`, `role`, `salary`) VALUES
(1, 37, 1, 'Forward', 75000000.00),
(2, 36, 2, 'Striker', 30000000.00),
(3, 22, 3, 'Midfielder', 10000000.00),
(4, 27, 4, 'Midfielder', 15000000.00),
(5, 31, 5, 'Goalkeeper', 12000000.00),
(6, 36, 20, 'starter', NULL),
(7, 20, 21, 'Central-Midfielder', NULL),
(8, 22, 22, 'dm', NULL),
(9, 22, 23, 'starter', NULL),
(10, 40, 24, 'Forward', NULL),
(11, 23, 25, 'x', NULL),
(12, 22, 26, 'Goalkeeper', NULL),
(13, 30, 27, 'defender', NULL),
(14, 30, 28, 'Winger', NULL),
(15, 27, 29, 'Defensive Mid', NULL),
(16, 22, 30, 'midfielder', NULL),
(17, 22, 31, 'df', NULL),
(18, 30, 32, 'striker', NULL),
(19, 24, 33, 'dm', NULL),
(20, 22, 34, 'cm', NULL),
(21, 22, 37, 'starter', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `playerperformance`
--

CREATE TABLE `playerperformance` (
  `performance_id` int(11) NOT NULL,
  `player_id` int(11) DEFAULT NULL,
  `match_id` int(11) DEFAULT NULL,
  `goal_scored` int(11) DEFAULT 0,
  `time_played` int(11) DEFAULT NULL,
  `assist` int(11) DEFAULT 0,
  `shots_on_target` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `playerperformance`
--

INSERT INTO `playerperformance` (`performance_id`, `player_id`, `match_id`, `goal_scored`, `time_played`, `assist`, `shots_on_target`) VALUES
(1, 1, 1, 2, 100, 2, 2),
(2, 10, 11, 2, 92, 2, 2),
(3, 10, 22, 3, 90, 0, 3),
(5, 7, 1, 3, 60, 1, 3),
(6, 11, 59, 2, 80, 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `score`
--

CREATE TABLE `score` (
  `score_id` int(11) NOT NULL,
  `player_id` int(11) DEFAULT NULL,
  `match_id` int(11) NOT NULL,
  `team_id` int(11) NOT NULL,
  `opponent_name` varchar(100) NOT NULL,
  `team_score` int(11) NOT NULL,
  `opponent_score` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `score`
--

INSERT INTO `score` (`score_id`, `player_id`, `match_id`, `team_id`, `opponent_name`, `team_score`, `opponent_score`) VALUES
(3, 12, 59, 12, 'FC ABRSw', 4, 2),
(4, 16, 60, 3, 'Fc Barkhans', 5, 4),
(6, 16, 34, 4, 'Valencia', 4, 2),
(7, 16, 34, 4, 'FC ABRS2', 5, 3);

-- --------------------------------------------------------

--
-- Table structure for table `team`
--

CREATE TABLE `team` (
  `team_id` int(11) NOT NULL,
  `team_name` varchar(50) NOT NULL,
  `match_id` int(11) DEFAULT NULL,
  `team_captain_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `team`
--

INSERT INTO `team` (`team_id`, `team_name`, `match_id`, `team_captain_id`) VALUES
(3, 'spartans FC', 50, 11),
(6, 'xxx', 26, 15),
(18, 'FC CHELSEA', 2, 1),
(20, 'leeds united', 10, 18),
(27, 'sff FC', 2, 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `person_id` (`person_id`);

--
-- Indexes for table `match_table`
--
ALTER TABLE `match_table`
  ADD PRIMARY KEY (`match_id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `player_id` (`player_id`);

--
-- Indexes for table `person`
--
ALTER TABLE `person`
  ADD PRIMARY KEY (`person_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `person_contact_number`
--
ALTER TABLE `person_contact_number`
  ADD PRIMARY KEY (`person_id`,`contact_number`);

--
-- Indexes for table `player`
--
ALTER TABLE `player`
  ADD PRIMARY KEY (`player_id`),
  ADD KEY `person_id` (`person_id`);

--
-- Indexes for table `playerperformance`
--
ALTER TABLE `playerperformance`
  ADD PRIMARY KEY (`performance_id`),
  ADD KEY `player_id` (`player_id`),
  ADD KEY `match_id` (`match_id`);

--
-- Indexes for table `score`
--
ALTER TABLE `score`
  ADD PRIMARY KEY (`score_id`),
  ADD KEY `player_id` (`player_id`),
  ADD KEY `match_id` (`match_id`),
  ADD KEY `team_id` (`team_id`);

--
-- Indexes for table `team`
--
ALTER TABLE `team`
  ADD PRIMARY KEY (`team_id`),
  ADD KEY `match_id` (`match_id`),
  ADD KEY `team_captain_id` (`team_captain_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `match_table`
--
ALTER TABLE `match_table`
  MODIFY `match_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `person`
--
ALTER TABLE `person`
  MODIFY `person_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `player`
--
ALTER TABLE `player`
  MODIFY `player_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `playerperformance`
--
ALTER TABLE `playerperformance`
  MODIFY `performance_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `score`
--
ALTER TABLE `score`
  MODIFY `score_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `team`
--
ALTER TABLE `team`
  MODIFY `team_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `admin_ibfk_1` FOREIGN KEY (`person_id`) REFERENCES `person` (`person_id`) ON DELETE SET NULL;

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE;

--
-- Constraints for table `person_contact_number`
--
ALTER TABLE `person_contact_number`
  ADD CONSTRAINT `person_contact_number_ibfk_1` FOREIGN KEY (`person_id`) REFERENCES `person` (`person_id`) ON DELETE CASCADE;

--
-- Constraints for table `player`
--
ALTER TABLE `player`
  ADD CONSTRAINT `player_ibfk_1` FOREIGN KEY (`person_id`) REFERENCES `person` (`person_id`) ON DELETE CASCADE;

--
-- Constraints for table `playerperformance`
--
ALTER TABLE `playerperformance`
  ADD CONSTRAINT `playerperformance_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `playerperformance_ibfk_2` FOREIGN KEY (`match_id`) REFERENCES `match_table` (`match_id`) ON DELETE CASCADE;

--
-- Constraints for table `score`
--
ALTER TABLE `score`
  ADD CONSTRAINT `score_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `player` (`player_id`),
  ADD CONSTRAINT `score_ibfk_2` FOREIGN KEY (`match_id`) REFERENCES `match_table` (`match_id`),
  ADD CONSTRAINT `score_ibfk_3` FOREIGN KEY (`team_id`) REFERENCES `team` (`team_id`);

--
-- Constraints for table `team`
--
ALTER TABLE `team`
  ADD CONSTRAINT `team_ibfk_1` FOREIGN KEY (`match_id`) REFERENCES `match_table` (`match_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `team_ibfk_2` FOREIGN KEY (`team_captain_id`) REFERENCES `player` (`player_id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
