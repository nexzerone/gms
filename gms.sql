-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: db:3306
-- Generation Time: Nov 01, 2025 at 08:32 AM
-- Server version: 5.7.44
-- PHP Version: 8.2.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `gms`
--

-- --------------------------------------------------------

--
-- Table structure for table `back_order_list`
--

CREATE TABLE `back_order_list` (
  `id` int(30) NOT NULL,
  `receiving_id` int(30) NOT NULL,
  `po_id` int(30) NOT NULL,
  `bo_code` varchar(50) DEFAULT NULL,
  `supplier_id` int(30) NOT NULL,
  `amount` float DEFAULT NULL,
  `discount_perc` float NOT NULL DEFAULT '0',
  `discount` float NOT NULL DEFAULT '0',
  `tax_perc` float NOT NULL DEFAULT '0',
  `tax` float NOT NULL DEFAULT '0',
  `remarks` text,
  `status` tinyint(4) NOT NULL DEFAULT '0' COMMENT '0 = pending, 1 = partially received, 2 =received',
  `date_created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `bo_items`
--

CREATE TABLE `bo_items` (
  `bo_id` int(30) NOT NULL,
  `item_id` int(30) NOT NULL,
  `quantity` int(30) NOT NULL,
  `price` float NOT NULL DEFAULT '0',
  `unit` varchar(50) DEFAULT NULL,
  `total` float NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `gold_transactions`
--

CREATE TABLE `gold_transactions` (
  `txn_id` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `txn_type` enum('IN','OUT') NOT NULL,
  `gross_weight` float NOT NULL,
  `pure_weight` float NOT NULL,
  `remarks` text,
  `open_balance` float DEFAULT NULL,
  `close_balance` float DEFAULT NULL,
  `is_deleted` int(11) NOT NULL DEFAULT '0',
  `status` enum('1','2','3','4') NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `txn_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `last_updated` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `gold_transactions`
--

INSERT INTO `gold_transactions` (`txn_id`, `supplier_id`, `txn_type`, `gross_weight`, `pure_weight`, `remarks`, `open_balance`, `close_balance`, `is_deleted`, `status`, `parent_id`, `txn_date`, `last_updated`) VALUES
(32, 3, 'IN', 65, 54.103, 'test', 0, -54.103, 0, '4', NULL, '2025-10-30 13:30:23', '2025-10-30 13:35:40'),
(33, 3, 'OUT', 52.103, 50.103, NULL, -54.103, -4, 0, '1', 32, '2025-10-30 13:32:35', '2025-10-30 13:32:35'),
(34, 3, 'OUT', 4, 2, NULL, -4, -2, 1, '1', 32, '2025-10-30 13:33:03', '2025-10-30 13:33:11'),
(35, 3, 'OUT', 2.103, 0.103, NULL, -4, -3.897, 1, '1', 32, '2025-10-30 13:33:41', '2025-10-30 13:34:28'),
(36, 3, 'OUT', 4, 2, NULL, -4, -2, 0, '1', 32, '2025-10-30 13:35:02', '2025-10-30 13:35:02'),
(37, 3, 'OUT', 4, 2, NULL, -2, 0, 0, '1', 32, '2025-10-30 13:35:40', '2025-10-30 13:35:40');

-- --------------------------------------------------------

--
-- Table structure for table `gold_transaction_items`
--

CREATE TABLE `gold_transaction_items` (
  `id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `txn_id` int(11) NOT NULL,
  `pcs` int(11) NOT NULL,
  `raw_weight` decimal(10,2) NOT NULL,
  `waste` decimal(10,2) DEFAULT '0.00',
  `touch` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `gold_transaction_items`
--

INSERT INTO `gold_transaction_items` (`id`, `item_id`, `txn_id`, `pcs`, `raw_weight`, `waste`, `touch`) VALUES
(239, 1, 32, 2, 10.00, 2.00, 91.70),
(240, 2, 32, 2, 20.00, 2.00, 91.70),
(241, 3002, 32, 2, 29.00, 2.00, 91.70);

-- --------------------------------------------------------

--
-- Table structure for table `item_list`
--

CREATE TABLE `item_list` (
  `id` int(30) NOT NULL,
  `name` text NOT NULL,
  `description` text NOT NULL,
  `supplier_id` int(30) DEFAULT NULL,
  `cost` float NOT NULL DEFAULT '0',
  `purchase_cost` float NOT NULL DEFAULT '0',
  `selling_price` float NOT NULL DEFAULT '0',
  `mrp` float NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `date_created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `item_list`
--

INSERT INTO `item_list` (`id`, `name`, `description`, `supplier_id`, `cost`, `purchase_cost`, `selling_price`, `mrp`, `status`, `date_created`, `date_updated`) VALUES
(1, 'Necklace', 'Necklace', 3, 120, 100, 0, 210, 1, '2023-04-09 06:24:44', '2025-08-30 15:39:07'),
(2, 'Bangles', 'Family pack', 4, 10, 5, 0, 21, 1, '2024-07-15 14:53:40', '2025-08-30 15:39:45'),
(3001, 'Rings', 'tst', 3, 220, 200, 0, 6, 1, '2025-07-10 16:47:36', '2025-08-30 15:39:57'),
(3002, 'Anklets', 'item22', 3, 10, 9, 0, 11, 1, '2025-07-13 14:54:49', '2025-10-04 04:43:19'),
(3003, 'Earrings', 'item5', 3, 30, 15, 0, 21, 1, '2025-07-13 14:55:04', '2025-08-30 15:40:31'),
(3004, 'Toe Rings.', 'testitem1 desc', 3, 10, 9, 0, 11, 1, '2025-07-21 05:34:24', '2025-08-30 15:41:10'),
(3005, 'Bracelets', 'test', 3, 0.917, 0.917, 0, 0.917, 1, '2025-08-23 06:58:49', '2025-08-30 15:41:46'),
(3006, 'tst5', 'dfd', NULL, 0, 0, 0, 0, 1, '2025-10-04 03:07:37', '2025-10-04 03:07:37'),
(3008, 'test111', 'tst', NULL, 0, 0, 0, 0, 1, '2025-10-04 03:10:51', '2025-10-04 03:10:51'),
(3009, 'itemedit1', 'fdd', NULL, 0, 0, 0, 0, 1, '2025-10-04 04:43:50', '2025-10-04 04:44:13');

-- --------------------------------------------------------

--
-- Table structure for table `po_items`
--

CREATE TABLE `po_items` (
  `po_id` int(30) NOT NULL,
  `item_id` int(30) NOT NULL,
  `gweight` float NOT NULL,
  `gwaste` float NOT NULL,
  `touch` float NOT NULL,
  `quantity` int(30) DEFAULT NULL,
  `price` float NOT NULL DEFAULT '0',
  `unit` varchar(50) DEFAULT NULL,
  `total` float NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `po_items`
--

INSERT INTO `po_items` (`po_id`, `item_id`, `gweight`, `gwaste`, `touch`, `quantity`, `price`, `unit`, `total`) VALUES
(2, 3005, 200, 3.121, 91.7, NULL, 0, NULL, 0),
(3, 3005, 20, 3.121, 91.7, NULL, 0, NULL, 0),
(3, 3001, 10, 3.121, 91.7, NULL, 0, NULL, 0),
(4, 3005, 101, 3.121, 91.7, NULL, 0, NULL, 0),
(4, 1, 100, 3.121, 91.7, NULL, 0, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `purchase_order_list`
--

CREATE TABLE `purchase_order_list` (
  `id` int(30) NOT NULL,
  `po_code` varchar(50) DEFAULT NULL,
  `supplier_id` int(30) DEFAULT NULL,
  `amount` float DEFAULT NULL,
  `discount_perc` float NOT NULL DEFAULT '0',
  `discount` float NOT NULL DEFAULT '0',
  `tax_perc` float NOT NULL DEFAULT '0',
  `tax` float NOT NULL DEFAULT '0',
  `remarks` text,
  `status` tinyint(4) NOT NULL DEFAULT '0' COMMENT '0 = pending, 1 = partially received, 2 =received',
  `date_created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `purchase_order_list`
--

INSERT INTO `purchase_order_list` (`id`, `po_code`, `supplier_id`, `amount`, `discount_perc`, `discount`, `tax_perc`, `tax`, `remarks`, `status`, `date_created`, `date_updated`) VALUES
(1, NULL, 3, NULL, 0, 0, 0, 0, NULL, 0, '2025-08-24 04:52:26', '2025-08-24 04:52:26'),
(2, NULL, 3, NULL, 0, 0, 0, 0, NULL, 0, '2025-08-24 04:52:57', '2025-08-24 04:52:57'),
(3, NULL, 3, NULL, 0, 0, 0, 0, NULL, 0, '2025-08-24 04:53:50', '2025-08-24 04:53:50'),
(4, NULL, 3, NULL, 0, 0, 0, 0, NULL, 0, '2025-08-24 09:58:59', '2025-08-24 09:58:59');

-- --------------------------------------------------------

--
-- Table structure for table `receiving_list`
--

CREATE TABLE `receiving_list` (
  `id` int(30) NOT NULL,
  `form_id` int(30) NOT NULL,
  `from_order` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1=PO ,2 = BO',
  `amount` float NOT NULL DEFAULT '0',
  `discount_perc` float NOT NULL DEFAULT '0',
  `discount` float NOT NULL DEFAULT '0',
  `tax_perc` float NOT NULL DEFAULT '0',
  `tax` float NOT NULL DEFAULT '0',
  `stock_ids` text,
  `remarks` text,
  `date_created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `receiving_list`
--

INSERT INTO `receiving_list` (`id`, `form_id`, `from_order`, `amount`, `discount_perc`, `discount`, `tax_perc`, `tax`, `stock_ids`, `remarks`, `date_created`, `date_updated`) VALUES
(262, 215, 1, 234.977, 1, 2.3735, 1, 2.35, '571,572', '', '2025-08-17 03:24:16', '2025-08-17 03:24:16'),
(263, 18, 2, 14.9985, 1, 0.1515, 1, 0.15, '579,580', '', '2025-08-17 16:13:19', '2025-08-17 16:13:19'),
(264, 216, 1, 500, 0, 0, 0, 0, '581,582', '', '2025-08-23 06:53:10', '2025-08-23 06:53:10'),
(265, 217, 1, 90.78, 0, 0, 0, 0, '583', '', '2025-08-23 07:01:44', '2025-08-23 07:01:44'),
(266, 218, 1, 0.919908, 1, 0.009292, 1, 0.0092, '584', '', '2025-08-23 07:11:25', '2025-08-23 07:11:25'),
(267, 220, 1, 90.92, 0, 0, 0, 0, '585', '', '2025-08-23 11:14:04', '2025-08-23 11:14:04');

-- --------------------------------------------------------

--
-- Table structure for table `recieving_items`
--

CREATE TABLE `recieving_items` (
  `id` int(30) NOT NULL,
  `recieving_id` int(30) NOT NULL,
  `item_id` int(30) NOT NULL,
  `gwight` int(30) NOT NULL,
  `waste` float NOT NULL DEFAULT '0',
  `touch` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `recieving_items`
--

INSERT INTO `recieving_items` (`id`, `recieving_id`, `item_id`, `gwight`, `waste`, `touch`) VALUES
(2, 2, 1, 1, 1, '1');

-- --------------------------------------------------------

--
-- Table structure for table `recieving_order_list`
--

CREATE TABLE `recieving_order_list` (
  `id` int(30) NOT NULL,
  `supplier_id` int(30) NOT NULL,
  `total_weight` float NOT NULL,
  `pure_weight` float NOT NULL DEFAULT '0',
  `remarks` text NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT '0' COMMENT '0 = pending, 1 = partially received, 2 = received',
  `date_created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `recieving_order_list`
--

INSERT INTO `recieving_order_list` (`id`, `supplier_id`, `total_weight`, `pure_weight`, `remarks`, `status`, `date_created`, `date_updated`) VALUES
(2, 1, 1, 1, 'dfd', 2, '2025-08-24 08:01:39', '2025-08-24 08:01:39');

-- --------------------------------------------------------

--
-- Table structure for table `return_list`
--

CREATE TABLE `return_list` (
  `id` int(30) NOT NULL,
  `return_code` varchar(50) DEFAULT NULL,
  `supplier_id` int(30) NOT NULL,
  `amount` float NOT NULL DEFAULT '0',
  `remarks` text,
  `stock_ids` text,
  `date_created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `return_list`
--

INSERT INTO `return_list` (`id`, `return_code`, `supplier_id`, `amount`, `remarks`, `stock_ids`, `date_created`, `date_updated`) VALUES
(1, NULL, 3, 1, 'dd', '1', '2025-08-23 07:45:24', '2025-08-23 07:45:24');

-- --------------------------------------------------------

--
-- Table structure for table `sales_list`
--

CREATE TABLE `sales_list` (
  `id` int(30) NOT NULL,
  `sales_code` varchar(50) DEFAULT NULL,
  `client` text,
  `discount_perc` float DEFAULT NULL,
  `discount` float DEFAULT NULL,
  `tax_perc` float DEFAULT NULL,
  `tax` float DEFAULT NULL,
  `amount` float NOT NULL DEFAULT '0',
  `remarks` text,
  `stock_ids` text,
  `date_created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `sales_list`
--

INSERT INTO `sales_list` (`id`, `sales_code`, `client`, `discount_perc`, `discount`, `tax_perc`, `tax`, `amount`, `remarks`, `stock_ids`, `date_created`, `date_updated`) VALUES
(11, NULL, 'test', 1, 0.303, 1, 0.3, 30, '', '573,574', '2025-08-17 03:25:43', '2025-08-17 03:25:43'),
(12, NULL, 'test', 1, 3.03, 1, 3, 299.97, '', '575,576', '2025-08-17 03:36:35', '2025-08-17 03:36:35'),
(13, NULL, 'test', 1, 0.0606, 1, 0.06, 6, '', '577,578', '2025-08-17 03:47:19', '2025-08-17 03:47:19');

-- --------------------------------------------------------

--
-- Table structure for table `stock_list`
--

CREATE TABLE `stock_list` (
  `id` int(30) NOT NULL,
  `item_id` int(30) NOT NULL,
  `quantity` int(30) NOT NULL,
  `unit` varchar(250) DEFAULT NULL,
  `purchase_cost` float NOT NULL,
  `price` float NOT NULL DEFAULT '0',
  `total` float NOT NULL DEFAULT '0',
  `type` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1=IN , 2=OUT',
  `date_created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `stock_list`
--

INSERT INTO `stock_list` (`id`, `item_id`, `quantity`, `unit`, `purchase_cost`, `price`, `total`, `type`, `date_created`) VALUES
(571, 1, 9, 'kg', 5, 5, 45, 1, '2025-08-17 03:24:16'),
(572, 3001, 19, 'kg', 10, 10, 190, 1, '2025-08-17 03:24:16'),
(573, 1, 1, NULL, 5, 10, 10, 2, '2025-08-17 03:25:43'),
(574, 3001, 1, NULL, 10, 20, 20, 2, '2025-08-17 03:25:43'),
(575, 1, 1, NULL, 50, 100, 100, 2, '2025-08-17 03:36:35'),
(576, 3001, 1, NULL, 100, 200, 200, 2, '2025-08-17 03:36:35'),
(577, 1, 1, NULL, 1, 2, 2, 2, '2025-08-17 03:47:19'),
(578, 3001, 1, NULL, 2, 4, 4, 2, '2025-08-17 03:47:19'),
(579, 1, 1, 'kg', 5, 5, 5, 1, '2025-08-17 16:13:19'),
(580, 3001, 1, 'kg', 10, 10, 10, 1, '2025-08-17 16:13:19'),
(581, 1, 1, 'kg', 100, 100, 100, 1, '2025-08-23 06:53:10'),
(582, 3001, 2, 'kg', 200, 200, 400, 1, '2025-08-23 06:53:10'),
(583, 3005, 99, 'kg', 0.917, 0.917, 90.783, 1, '2025-08-23 07:01:44'),
(584, 3005, 1, 'kg', 0.917, 0.917, 0.917, 1, '2025-08-23 07:11:25'),
(585, 3005, 99, 'kg', 0.917, 0.917, 90.783, 1, '2025-08-23 11:14:04');

-- --------------------------------------------------------

--
-- Table structure for table `supplier_list`
--

CREATE TABLE `supplier_list` (
  `id` int(30) NOT NULL,
  `name` text NOT NULL,
  `address` text NOT NULL,
  `cperson` text NOT NULL,
  `contact` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `date_created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_updated` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `supplier_list`
--

INSERT INTO `supplier_list` (`id`, `name`, `address`, `cperson`, `contact`, `status`, `date_created`, `date_updated`) VALUES
(3, 'supplier 1', 'supplier 1', 'c1', '8122366138', 1, '2025-07-07 03:24:55', '2025-07-07 03:24:55'),
(4, 'supplier 2', 'supplier 2', 'c2', '8122366138', 1, '2025-07-07 03:25:11', '2025-07-07 03:25:11'),
(5, 'vrj', 'kovai', 'ragu', '8122366138', 1, '2025-09-27 14:39:24', '2025-09-27 14:39:24'),
(6, 'bm', 'kovai', 'sivakuamar', '9000`', 1, '2025-09-27 14:39:56', '2025-09-27 14:39:56'),
(7, 'test', 'test', 'test', '81223661', 1, '2025-10-04 02:41:48', '2025-10-04 02:41:48'),
(8, 'test11', 'test', 'test', '81223661', 1, '2025-10-04 02:46:25', '2025-10-04 02:46:25');

-- --------------------------------------------------------

--
-- Table structure for table `system_info`
--

CREATE TABLE `system_info` (
  `id` int(30) NOT NULL,
  `meta_field` text NOT NULL,
  `meta_value` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `system_info`
--

INSERT INTO `system_info` (`id`, `meta_field`, `meta_value`) VALUES
(1, 'name', 'KaviKumaran Jewellery'),
(6, 'short_name', 'IMS'),
(11, 'logo', 'uploads/logo-1761828620.png'),
(13, 'user_avatar', 'uploads/user_avatar.jpg'),
(14, 'cover', 'uploads/cover-1761828620.png'),
(15, 'content', 'Array');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(50) NOT NULL,
  `firstname` varchar(250) NOT NULL,
  `middlename` text,
  `lastname` varchar(250) NOT NULL,
  `username` text NOT NULL,
  `password` text NOT NULL,
  `avatar` text,
  `last_login` datetime DEFAULT NULL,
  `type` tinyint(1) NOT NULL DEFAULT '0',
  `date_added` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `date_updated` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `firstname`, `middlename`, `lastname`, `username`, `password`, `avatar`, `last_login`, `type`, `date_added`, `date_updated`) VALUES
(1, 'Adminstrator', NULL, 'Admin', 'admin', '0192023a7bbd73250516f069df18b500', 'uploads/avatar-1.png?v=1635556826', NULL, 1, '2021-01-20 14:02:37', '2021-10-30 09:20:26'),
(10, 'John1', NULL, 'Smith1', 'jsmith1', '39ce7e2a8573b41ce73b5ba41617f8f7', 'uploads/avatar-10.png?v=1761498461', NULL, 1, '2021-11-03 14:21:28', '2025-10-26 17:07:41'),
(11, 'Claire11', NULL, 'Blake11', 'cblake11', 'cd74fae0a3adf459f73bbf187607ccea', 'uploads/avatar-11.png?v=1761498628', NULL, 1, '2021-11-03 14:22:46', '2025-10-26 17:10:28'),
(12, 'abinaya111', NULL, 'abinaya111', 'abinaya111', 'e6e6eba34bbc1c531c518c5646c41e11', 'uploads/avatar-12.png?v=1761498659', NULL, 1, '2025-07-21 05:36:10', '2025-10-26 17:10:59'),
(13, 'test', NULL, 'test', 'test', '098f6bcd4621d373cade4e832627b4f6', NULL, NULL, 1, '2025-08-17 15:43:48', '2025-10-26 17:09:33'),
(14, 'test11', NULL, 'test11', 'test11', '098f6bcd4621d373cade4e832627b4f6', NULL, NULL, 1, '2025-08-17 15:44:02', '2025-08-17 15:44:19'),
(15, 'test', NULL, 'test', 'test1111', '098f6bcd4621d373cade4e832627b4f6', NULL, NULL, 1, '2025-08-17 16:05:14', NULL),
(16, 'testuser5', NULL, 'testuser5', 'testuser5', '16de10fc1a6e97be104b98149c59be61', NULL, NULL, 1, '2025-10-04 04:45:51', NULL),
(17, 'testuser52', NULL, 'testuser5', 'testuser52', '16de10fc1a6e97be104b98149c59be61', NULL, NULL, 1, '2025-10-04 04:45:59', NULL),
(18, 'testuser521', NULL, 'testuser51', 'testuser521', '16de10fc1a6e97be104b98149c59be61', NULL, NULL, 1, '2025-10-04 04:46:10', NULL),
(19, 'test11111', NULL, 'test11111', 'test11111', 'db1a1e9dd00f696b90fa3b2125d48b40', NULL, NULL, 1, '2025-10-24 18:01:58', NULL),
(21, 'sachinten', NULL, 'kar', 'sachintest', '6a06b2ce148a38886b1604895456b5d1', 'uploads/avatar-21.png?v=1761498396', NULL, 1, '2025-10-26 16:56:50', '2025-10-26 17:06:36');

-- --------------------------------------------------------

--
-- Table structure for table `user_meta`
--

CREATE TABLE `user_meta` (
  `user_id` int(30) NOT NULL,
  `meta_field` text NOT NULL,
  `meta_value` text NOT NULL,
  `date_created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `back_order_list`
--
ALTER TABLE `back_order_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supplier_id` (`supplier_id`),
  ADD KEY `po_id` (`po_id`),
  ADD KEY `receiving_id` (`receiving_id`);

--
-- Indexes for table `bo_items`
--
ALTER TABLE `bo_items`
  ADD KEY `item_id` (`item_id`),
  ADD KEY `bo_id` (`bo_id`);

--
-- Indexes for table `gold_transactions`
--
ALTER TABLE `gold_transactions`
  ADD PRIMARY KEY (`txn_id`),
  ADD KEY `customer_id` (`supplier_id`);

--
-- Indexes for table `gold_transaction_items`
--
ALTER TABLE `gold_transaction_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `txn_id` (`txn_id`);

--
-- Indexes for table `item_list`
--
ALTER TABLE `item_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `po_items`
--
ALTER TABLE `po_items`
  ADD KEY `po_id` (`po_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `purchase_order_list`
--
ALTER TABLE `purchase_order_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `receiving_list`
--
ALTER TABLE `receiving_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `recieving_items`
--
ALTER TABLE `recieving_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `recieving_id` (`recieving_id`);

--
-- Indexes for table `recieving_order_list`
--
ALTER TABLE `recieving_order_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `return_list`
--
ALTER TABLE `return_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `sales_list`
--
ALTER TABLE `sales_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stock_list`
--
ALTER TABLE `stock_list`
  ADD PRIMARY KEY (`id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `supplier_list`
--
ALTER TABLE `supplier_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `system_info`
--
ALTER TABLE `system_info`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_meta`
--
ALTER TABLE `user_meta`
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `back_order_list`
--
ALTER TABLE `back_order_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gold_transactions`
--
ALTER TABLE `gold_transactions`
  MODIFY `txn_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `gold_transaction_items`
--
ALTER TABLE `gold_transaction_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=242;

--
-- AUTO_INCREMENT for table `item_list`
--
ALTER TABLE `item_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3010;

--
-- AUTO_INCREMENT for table `purchase_order_list`
--
ALTER TABLE `purchase_order_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `receiving_list`
--
ALTER TABLE `receiving_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=268;

--
-- AUTO_INCREMENT for table `recieving_items`
--
ALTER TABLE `recieving_items`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `recieving_order_list`
--
ALTER TABLE `recieving_order_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `return_list`
--
ALTER TABLE `return_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `sales_list`
--
ALTER TABLE `sales_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `stock_list`
--
ALTER TABLE `stock_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=586;

--
-- AUTO_INCREMENT for table `supplier_list`
--
ALTER TABLE `supplier_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `system_info`
--
ALTER TABLE `system_info`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(50) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `back_order_list`
--
ALTER TABLE `back_order_list`
  ADD CONSTRAINT `back_order_list_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `supplier_list` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `back_order_list_ibfk_2` FOREIGN KEY (`po_id`) REFERENCES `purchase_order_list` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `back_order_list_ibfk_3` FOREIGN KEY (`receiving_id`) REFERENCES `receiving_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bo_items`
--
ALTER TABLE `bo_items`
  ADD CONSTRAINT `bo_items_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `item_list` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bo_items_ibfk_2` FOREIGN KEY (`bo_id`) REFERENCES `back_order_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `gold_transaction_items`
--
ALTER TABLE `gold_transaction_items`
  ADD CONSTRAINT `gold_transaction_items_ibfk_1` FOREIGN KEY (`txn_id`) REFERENCES `gold_transactions` (`txn_id`) ON DELETE CASCADE;

--
-- Constraints for table `item_list`
--
ALTER TABLE `item_list`
  ADD CONSTRAINT `item_list_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `supplier_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `po_items`
--
ALTER TABLE `po_items`
  ADD CONSTRAINT `po_items_ibfk_1` FOREIGN KEY (`po_id`) REFERENCES `purchase_order_list` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `po_items_ibfk_2` FOREIGN KEY (`item_id`) REFERENCES `item_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchase_order_list`
--
ALTER TABLE `purchase_order_list`
  ADD CONSTRAINT `purchase_order_list_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `supplier_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `recieving_items`
--
ALTER TABLE `recieving_items`
  ADD CONSTRAINT `recieving_items_ibfk_1` FOREIGN KEY (`recieving_id`) REFERENCES `recieving_order_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `return_list`
--
ALTER TABLE `return_list`
  ADD CONSTRAINT `return_list_ibfk_1` FOREIGN KEY (`supplier_id`) REFERENCES `supplier_list` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `stock_list`
--
ALTER TABLE `stock_list`
  ADD CONSTRAINT `stock_list_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `item_list` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
