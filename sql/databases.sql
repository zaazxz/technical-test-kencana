-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.42 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.10.0.7000
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for testerinimah
CREATE DATABASE IF NOT EXISTS `testerinimah` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `testerinimah`;

-- Dumping structure for table testerinimah.merchants
CREATE TABLE IF NOT EXISTS `merchants` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `merchant_name` varchar(40) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` bigint NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

-- Dumping data for table testerinimah.merchants: ~2 rows (approximately)
DELETE FROM `merchants`;
INSERT INTO `merchants` (`id`, `user_id`, `merchant_name`, `created_at`, `created_by`, `updated_at`, `updated_by`) VALUES
	(1, 1, 'merchant 1', '2025-08-09 14:54:57', 1, '2025-08-09 14:54:57', 1),
	(2, 2, 'Merchant 2', '2025-08-09 14:54:57', 2, '2025-08-09 14:54:57', 2);

-- Dumping structure for table testerinimah.outlets
CREATE TABLE IF NOT EXISTS `outlets` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `merchant_id` bigint NOT NULL,
  `outlet_name` varchar(40) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` bigint NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

-- Dumping data for table testerinimah.outlets: ~3 rows (approximately)
DELETE FROM `outlets`;
INSERT INTO `outlets` (`id`, `merchant_id`, `outlet_name`, `created_at`, `created_by`, `updated_at`, `updated_by`) VALUES
	(1, 1, 'Outlet 1', '2025-08-09 14:54:59', 1, '2025-08-09 14:54:59', 1),
	(2, 2, 'Outlet 1', '2025-08-09 14:54:59', 2, '2025-08-09 14:54:59', 2),
	(3, 1, 'Outlet 2', '2025-08-09 14:54:59', 1, '2025-08-09 14:54:59', 1);

-- Dumping structure for table testerinimah.transactions
CREATE TABLE IF NOT EXISTS `transactions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `merchant_id` bigint NOT NULL,
  `outlet_id` bigint NOT NULL,
  `bill_total` double NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` bigint NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=latin1;

-- Dumping data for table testerinimah.transactions: ~22 rows (approximately)
DELETE FROM `transactions`;
INSERT INTO `transactions` (`id`, `merchant_id`, `outlet_id`, `bill_total`, `created_at`, `created_by`, `updated_at`, `updated_by`) VALUES
	(1, 1, 1, 2000, '2021-11-01 05:30:04', 1, '2021-11-01 05:30:04', 1),
	(2, 1, 1, 2500, '2021-11-01 10:20:14', 1, '2021-11-01 10:20:14', 1),
	(3, 1, 1, 4000, '2021-11-02 05:30:04', 1, '2021-11-02 05:30:04', 1),
	(4, 1, 1, 1000, '2021-11-04 05:30:04', 1, '2021-11-04 05:30:04', 1),
	(5, 1, 1, 7000, '2021-11-05 09:59:30', 1, '2021-11-05 09:59:30', 1),
	(6, 1, 3, 2000, '2021-11-02 11:30:04', 1, '2021-11-02 11:30:04', 1),
	(7, 1, 3, 2500, '2021-11-03 10:20:14', 1, '2021-11-03 10:20:14', 1),
	(8, 1, 3, 4000, '2021-11-04 05:30:04', 1, '2021-11-04 05:30:04', 1),
	(9, 1, 3, 1000, '2021-11-04 05:31:04', 1, '2021-11-04 05:31:04', 1),
	(10, 1, 3, 7000, '2021-11-05 09:59:30', 1, '2021-11-05 09:59:30', 1),
	(11, 2, 2, 2000, '2021-11-01 11:30:04', 2, '2021-11-01 11:30:04', 2),
	(12, 2, 2, 2500, '2021-11-02 10:20:14', 2, '2021-11-02 10:20:14', 2),
	(13, 2, 2, 4000, '2021-11-03 05:30:04', 2, '2021-11-03 05:30:04', 2),
	(14, 2, 2, 1000, '2021-11-04 05:31:04', 2, '2021-11-04 05:31:04', 2),
	(15, 2, 2, 7000, '2021-11-05 09:59:30', 2, '2021-11-05 09:59:30', 2),
	(16, 2, 2, 2000, '2021-11-05 11:30:04', 2, '2021-11-05 11:30:04', 2),
	(17, 2, 2, 2500, '2021-11-06 10:20:14', 2, '2021-11-06 10:20:14', 2),
	(18, 2, 2, 4000, '2021-11-07 05:30:04', 2, '2021-11-07 05:30:04', 2),
	(19, 2, 2, 1000, '2021-11-08 05:31:04', 2, '2021-11-08 05:31:04', 2),
	(20, 2, 2, 7000, '2021-11-09 09:59:30', 2, '2021-11-09 09:59:30', 2),
	(21, 2, 2, 1000, '2021-11-10 05:31:04', 2, '2021-11-10 05:31:04', 2),
	(22, 2, 2, 7000, '2021-11-11 09:59:30', 2, '2021-11-11 09:59:30', 2);

-- Dumping structure for table testerinimah.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(45) DEFAULT NULL,
  `user_name` varchar(45) DEFAULT NULL,
  `password` varchar(225) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` bigint NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_by` bigint NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

-- Dumping data for table testerinimah.users: ~2 rows (approximately)
DELETE FROM `users`;
INSERT INTO `users` (`id`, `name`, `user_name`, `password`, `created_at`, `created_by`, `updated_at`, `updated_by`) VALUES
	(1, 'Admin 1', 'admin1', 'e00cf25ad42683b3df678c61f42c6bda', '2025-08-09 14:54:56', 1, '2025-08-09 14:54:56', 1),
	(2, 'Admin 2', 'admin2', 'c84258e9c39059a89ab77d846ddab909', '2025-08-09 14:54:56', 2, '2025-08-09 14:54:56', 2);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
