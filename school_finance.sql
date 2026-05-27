-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 27, 2026 at 05:36 PM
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
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) NOT NULL DEFAULT '',
  `user` varchar(255) NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `query` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) NOT NULL,
  `col_name` varchar(64) NOT NULL,
  `col_type` varchar(64) NOT NULL,
  `col_length` text DEFAULT NULL,
  `col_collation` varchar(64) NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) DEFAULT '',
  `col_default` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `column_name` varchar(64) NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '',
  `transformation` varchar(255) NOT NULL DEFAULT '',
  `transformation_options` varchar(255) NOT NULL DEFAULT '',
  `input_transformation` varchar(255) NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) NOT NULL,
  `settings_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `export_type` varchar(10) NOT NULL,
  `template_name` varchar(64) NOT NULL,
  `template_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db` varchar(64) NOT NULL DEFAULT '',
  `table` varchar(64) NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) NOT NULL,
  `item_name` varchar(64) NOT NULL,
  `item_type` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) NOT NULL,
  `tables` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data for table `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"school_finance\",\"table\":\"expenses\"},{\"db\":\"school_finance\",\"table\":\"employees\"},{\"db\":\"school_finance\",\"table\":\"students\"},{\"db\":\"school_finance\",\"table\":\"grades\"},{\"db\":\"school_finance\",\"table\":\"incomes\"},{\"db\":\"school_finance\",\"table\":\"payrolls\"},{\"db\":\"school_finance\",\"table\":\"suppliers\"},{\"db\":\"saiarogyam\",\"table\":\"transactions\"}]');

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) NOT NULL DEFAULT '',
  `master_table` varchar(64) NOT NULL DEFAULT '',
  `master_field` varchar(64) NOT NULL DEFAULT '',
  `foreign_db` varchar(64) NOT NULL DEFAULT '',
  `foreign_table` varchar(64) NOT NULL DEFAULT '',
  `foreign_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL DEFAULT '',
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `search_name` varchar(64) NOT NULL DEFAULT '',
  `search_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) NOT NULL DEFAULT '',
  `table_name` varchar(64) NOT NULL DEFAULT '',
  `display_field` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) NOT NULL,
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `prefs` text NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) NOT NULL,
  `table_name` varchar(64) NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text NOT NULL,
  `schema_sql` text DEFAULT NULL,
  `data_sql` longtext DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data for table `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2026-05-27 14:23:10', '{\"Console\\/Mode\":\"collapse\"}');

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) NOT NULL,
  `tab` varchar(64) NOT NULL,
  `allowed` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) NOT NULL,
  `usergroup` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indexes for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indexes for table `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indexes for table `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indexes for table `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indexes for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indexes for table `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indexes for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indexes for table `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indexes for table `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indexes for table `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indexes for table `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indexes for table `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indexes for table `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indexes for table `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `saiarogyam`
--
CREATE DATABASE IF NOT EXISTS `saiarogyam` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `saiarogyam`;

-- --------------------------------------------------------

--
-- Table structure for table `ambulance`
--

CREATE TABLE `ambulance` (
  `ambulance_id` int(11) NOT NULL,
  `vehicle_number` varchar(100) NOT NULL,
  `vehicle_model` varchar(100) NOT NULL,
  `year_mode` varchar(50) NOT NULL,
  `driver_name` varchar(100) NOT NULL,
  `driver_contact` varchar(50) NOT NULL,
  `driver_license` varchar(50) NOT NULL,
  `vehicle_type` varchar(100) NOT NULL,
  `ambulance_remark` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `anethesia_doctors`
--

CREATE TABLE `anethesia_doctors` (
  `anesthesiadr_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `department` varchar(100) DEFAULT NULL,
  `registration_no` varchar(100) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  `name` varchar(50) NOT NULL,
  `fees` int(11) NOT NULL DEFAULT 200,
  `is_deleted` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `anethesia_doctors`
--

INSERT INTO `anethesia_doctors` (`anesthesiadr_id`, `user_id`, `department`, `registration_no`, `phone`, `name`, `fees`, `is_deleted`) VALUES
(1, 0, 'Paediatric', 'C/3767', '7008681658', 'DR RAKESH SANTOSH KUMAR PAL', 200, 0),
(2, 0, 'Anesthesia', 'C/3767', '7008681658', 'DR RAKESH SANTOSH KUMAR PAL', 200, 0),
(3, 0, 'Anesthesia', 'C/4481', '9876543210', 'DR SUMAN DAS', 500, 0),
(4, 0, 'Anesthesia', 'C/5123', '9123456780', 'DR PRIYA SEN', 800, 0),
(5, 0, 'Anesthesia', 'C/6234', '8012345678', 'DR ARINDAM ROY', 650, 0),
(6, 0, 'Anesthesia', 'C/7345', '7890123456', 'DR DEBASISH MUKHERJEE', 700, 0),
(7, 0, 'Anesthesia', 'C/8456', '9012345678', 'DR NAYANIKA GHOSH', 550, 0),
(8, 0, 'Anesthesia', 'C/9567', '8901234567', 'DR SOUVIK CHATTERJEE', 750, 0);

-- --------------------------------------------------------

--
-- Table structure for table `bill_packages`
--

CREATE TABLE `bill_packages` (
  `package_id` int(11) NOT NULL,
  `package_name` varchar(255) NOT NULL,
  `package_amount` decimal(10,2) NOT NULL,
  `sponser` varchar(50) NOT NULL,
  `department_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bill_packages`
--

INSERT INTO `bill_packages` (`package_id`, `package_name`, `package_amount`, `sponser`, `department_name`, `created_at`, `updated_at`) VALUES
(254, 'Chronic PD catheter Insertion - MG0100A', 4700.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:27:42', '2025-04-17 01:27:42'),
(256, 'Pulmonary Thromboembolism  ( Including  thrombolytic  Therapy) - MG0105A', 28800.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:31:59', '2025-04-17 01:31:59'),
(257, 'Diffuse alveolar Hemorrhage Associated with SLE/Vasculitis/GP Syndrome - MG0106A', 156400.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:32:49', '2025-04-17 01:32:49'),
(258, 'Severe/Refractory Vasculitis - MG0107A', 86300.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:33:40', '2025-04-17 01:33:40'),
(259, 'Acute liver failure/Fulminant Hepatitis - MG0108A', 57500.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:35:20', '2025-04-17 01:35:20'),
(260, 'Medical/ neuro rehablitation - MG0120A', 28800.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:39:26', '2025-04-17 01:39:26'),
(262, 'Medical/ neuro rehablitation - MG0120B', 40300.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:41:23', '2025-04-17 01:41:23'),
(264, 'Medical/ neuro rehablitation - MG0120C', 17300.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:42:56', '2025-04-17 01:42:56'),
(266, 'Medical/ neuro rehablitation - MG0120D', 8100.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:46:35', '2025-04-17 01:46:35'),
(268, 'Medical/ neuro rehablitation - MG0120E', 8100.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:47:58', '2025-04-17 01:47:58'),
(270, 'Medical/ neuro rehablitation - MG0120F', 8100.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:50:10', '2025-04-17 01:50:10'),
(272, 'Medical/ neuro rehablitation - MG0120G', 8100.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:51:32', '2025-04-17 01:51:32'),
(274, 'Severe Anemia  (Thalassemia) - MG0121A', 3200.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:54:43', '2025-04-17 01:54:43'),
(275, 'Severe Anemia  (Thalassemia) - MG0121B', 2600.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:56:20', '2025-04-17 01:56:20'),
(276, 'Severe Anemia  (Thalassemia) - MG0121C', 3000.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:57:02', '2025-04-17 01:57:02'),
(277, 'Severe Anemia  (Thalassemia) - MG0121D', 2900.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:57:39', '2025-04-17 01:57:39'),
(278, 'Severe Anemia  (Thalassemia) - MG0121E', 2300.00, 'Gopabandhu', 'General Medicine', '2025-04-17 01:58:24', '2025-04-17 01:58:24'),
(279, 'Severe Anemia  (Thalassemia) - MG0121F', 2700.00, 'Gopabandhu', 'General Medicine', '2025-04-17 02:01:37', '2025-04-17 02:01:37'),
(286, 'PCR-ID001A', 1500.00, 'Gopabandhu', 'GENERAL MEDICINE', '2025-04-29 05:42:23', '2025-04-29 05:42:23'),
(287, 'PCR-ID001B', 3000.00, 'Gopabandhu', 'GENERAL MEDICINE', '2025-04-29 05:43:07', '2025-04-29 05:43:07'),
(288, 'PCR-ID001B', 3000.00, 'Gopabandhu', 'GENERAL MEDICINE', '2025-04-29 05:47:42', '2025-04-29 05:47:42'),
(289, 'Pericardiocentesis-MC019A', 17200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 05:52:49', '2025-04-29 05:52:49'),
(290, 'Management of bleeding malignant head and neck / inguinal lesions -PM002A', 50000.00, 'AYUSHMAN BHARAT', 'GENERAL SURGERY', '2025-04-29 05:57:39', '2025-04-29 05:57:39'),
(292, 'Palliative Care-PM005A', 50000.00, 'AYUSHMAN BHARAT', 'GENERAL SURGERY', '2025-04-29 06:02:29', '2025-04-29 06:02:29'),
(293, 'Excision of Bursa-SB065A', 3600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 06:05:16', '2025-04-29 06:05:16'),
(294, 'GA / EUA-SE040A', 3600.00, 'AYUSHMAN BHARAT', 'GENERAL SURGERY', '2025-04-29 06:06:41', '2025-04-29 06:06:41'),
(295, 'Oesophagectomy-SG001A', 142000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 06:08:20', '2025-04-29 06:08:20'),
(296, 'Operations for Replacement-SG002A', 69500.00, 'AYUSHMAN BHARAT', 'GENERAL SURGERY', '2025-04-29 06:16:19', '2025-04-29 06:16:19'),
(297, 'Gastrectomy-SG003A', 71000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 06:18:41', '2025-04-29 06:18:41'),
(298, 'Gastrectomy-SG003B', 71000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 06:19:58', '2025-04-29 06:19:58'),
(299, 'Gastrectomy-SG003C', 49500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 06:21:16', '2025-04-29 06:21:16'),
(300, 'Gastrectomy-SG003D', 49500.00, 'AYUSHMAN BHARAT', 'GENERAL SURGERY', '2025-04-29 06:22:40', '2025-04-29 06:22:40'),
(301, 'Salpingoophorectomy-SC030A', 28400.00, 'Gopabandhu', 'O & G', '2025-04-29 06:22:59', '2025-04-29 06:22:59'),
(302, 'Gastrectomy-SG003E', 92300.00, 'AYUSHMAN BHARAT', 'GENERAL SURGERY', '2025-04-29 06:23:47', '2025-04-29 06:23:47'),
(303, 'Gastrectomy-SG003F', 92300.00, 'AYUSHMAN BHARAT', 'GENERAL SURGERY', '2025-04-29 06:24:37', '2025-04-29 06:24:37'),
(304, 'Operative Gastrostomy - SG004A', 28400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 06:54:31', '2025-04-29 06:54:31'),
(305, 'Vagotomy-SG005A', 36500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 06:55:34', '2025-04-29 06:55:34'),
(306, 'Vagotomy-SG005B', 36500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 06:56:30', '2025-04-29 06:56:30'),
(307, 'Operation for Bleeding Peptic Ulcer-SG006A', 31900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 06:58:04', '2025-04-29 06:58:04'),
(308, 'Operation for Gastric / Duodenal Perforation-SG007A', 26400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 06:59:09', '2025-04-29 06:59:09'),
(309, 'Operation for Gastric / Duodenal Perforation-SG007B', 26400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:00:09', '2025-04-29 07:00:09'),
(310, 'Pyloroplasty-SG008A', 23500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:01:13', '2025-04-29 07:01:13'),
(311, 'Pyloromyotomy-SG009A', 42600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:02:36', '2025-04-29 07:02:36'),
(312, 'Subtotal Colectomy-SG0106A', 40900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:03:40', '2025-04-29 07:03:40'),
(313, 'Subtotal Colectomy-SG0106B', 40900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:04:41', '2025-04-29 07:04:41'),
(314, 'ERCP-SG0109A', 17600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:05:31', '2025-04-29 07:05:31'),
(315, 'Gastrojejunostomy-SG010A', 35100.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:06:30', '2025-04-29 07:06:30'),
(316, 'Brachial sinus excision-SG0110A', 23400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:10:53', '2025-04-29 07:10:53'),
(317, 'Epididymal Excision under GA-SG0111A', 2400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:12:08', '2025-04-29 07:12:08'),
(318, 'Mesentric cyst excision-SG0112A', 23400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:12:52', '2025-04-29 07:12:52'),
(319, 'Mole Excision-SG0113A', 2400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:13:43', '2025-04-29 07:13:43'),
(320, 'Neurofibroma Excision under LA-SG0114A', 2400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:14:36', '2025-04-29 07:14:36'),
(321, 'Ingrowing Toe Nail-SG0115A', 2400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:15:12', '2025-04-29 07:15:12'),
(322, 'Splenorenal Anastomosis-SG0116A', 81900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:15:59', '2025-04-29 07:15:59'),
(323, 'Replacement Surgery -SG0117A', 58500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:17:12', '2025-04-29 07:17:12'),
(324, 'Choledochoduodenostomy-SG0118A', 41000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:17:50', '2025-04-29 07:17:50'),
(325, 'Hepatico Jejunostom-SG0119A', 52700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:19:09', '2025-04-29 07:19:09'),
(326, 'Surgical Management -SG011A', 26400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:19:54', '2025-04-29 07:19:54'),
(327, 'Surgical Management -SG011B', 26400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:20:41', '2025-04-29 07:20:41'),
(329, 'Surgical Management-SG011C', 30800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:22:08', '2025-04-29 07:22:08'),
(330, 'Surgical Management-SG011D', 30800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:22:42', '2025-04-29 07:22:42'),
(331, 'I Stage- Sub Total Colectomy + Ileostomy + J - Pouch-SG0120A', 93600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:25:56', '2025-04-29 07:25:56'),
(332, ' Pancreatic Necrosectomy-SG0121A', 70200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:26:55', '2025-04-29 07:26:55'),
(333, 'Distal Pancreatectomy + SplenectomySG0122A', 70200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:28:30', '2025-04-29 07:28:30'),
(334, 'Heller Myotomy (Lap./Open)-SG0123A', 31500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:29:39', '2025-04-29 07:29:39'),
(335, 'I Stage-Sub Total Colectomy + Ileostomy-SG0124A', 46800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:30:30', '2025-04-29 07:30:30'),
(336, 'Feeding Jejunostomy-SG012A', 17600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:31:12', '2025-04-29 07:31:12'),
(337, 'Ileostomy-SG013A', 19400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:31:56', '2025-04-29 07:31:56'),
(338, 'Congenital Atresia & Stenosis-SG014A', 42600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:32:49', '2025-04-29 07:32:49'),
(339, 'Operation for Duplication of IntestineSG015A', 28800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:33:59', '2025-04-29 07:33:59'),
(340, 'Diverticulectomy-SG016A', 29300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:34:34', '2025-04-29 07:34:34'),
(341, 'Diverticulectomy-SG016B', 19800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:35:27', '2025-04-29 07:35:27'),
(342, 'Appendicectomy-SG017A', 23400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:36:14', '2025-04-29 07:36:14'),
(343, 'Appendicectomy-SG017B', 23400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:41:59', '2025-04-29 07:41:59'),
(344, 'Appendicular Perforation-SG018A', 23400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:42:47', '2025-04-29 07:42:47'),
(346, 'Operative drainage of Appendicular Abscess-SG019A', 17600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:46:37', '2025-04-29 07:46:37'),
(347, 'Total Colectomy-SG020A', 54900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:47:15', '2025-04-29 07:47:15'),
(348, 'Total Colectomy-SG020B', 54900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:47:51', '2025-04-29 07:47:51'),
(349, 'Hemi colectomy-SG021A', 40000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:48:25', '2025-04-29 07:48:25'),
(350, 'Hemi colectomy-SG021B', 40000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:48:52', '2025-04-29 07:48:52'),
(351, 'Hemi colectomy-SG021C', 40000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:49:23', '2025-04-29 07:49:23'),
(352, 'Hemi colectomy-SG021D', 40000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:50:24', '2025-04-29 07:50:24'),
(353, 'Operative Management -SG022A', 37300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:51:05', '2025-04-29 07:51:05'),
(354, 'Colostomy-SG023A', 23400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:51:35', '2025-04-29 07:51:35'),
(355, 'Closure of stoma-SG024A', 19600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:52:11', '2025-04-29 07:52:11'),
(356, 'Sigmoid Resection-G025A', 27000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:52:40', '2025-04-29 07:52:40'),
(357, 'Rectal Prolapse-SG026A', 22000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:53:21', '2025-04-29 07:53:21'),
(358, 'Abdominal Procedure for Rectal Prolapse-SG027A', 23700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:54:11', '2025-04-29 07:54:11'),
(359, 'Abdominal Procedure for Rectal Prolapse-SG027B', 23700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:54:44', '2025-04-29 07:54:44'),
(360, 'Rectal Polyp Excision-SG028A', 11700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:55:30', '2025-04-29 07:55:30'),
(361, 'Anterior Resection of rectum-SG029A', 58500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:56:16', '2025-04-29 07:56:16'),
(362, 'Anterior Resection of rectum-SG029B', 58500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:56:53', '2025-04-29 07:56:53'),
(363, 'Resection Anastomosis-SG030A', 31200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:57:28', '2025-04-29 07:57:28'),
(364, 'Resection Anastomosis-SG030B', 29300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:58:00', '2025-04-29 07:58:00'),
(365, 'Procedure for Fissure in Ano-SG031A', 11700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:58:44', '2025-04-29 07:58:44'),
(366, 'Haemorroidectomy-SG032A', 15000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:59:29', '2025-04-29 07:59:29'),
(367, 'Haemorroidectomy-SG032B', 15000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 07:59:52', '2025-04-29 07:59:52'),
(368, 'Management of Pilonidal Sinus-SG033A', 6600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:00:31', '2025-04-29 08:00:31'),
(369, 'Exicision of Sinus and Curettage-SG034A', 5900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:01:00', '2025-04-29 08:01:00'),
(370, 'Exploratory Laparotomy-SG035A', 13800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:01:32', '2025-04-29 08:01:32'),
(371, 'Closure of Burst Abdomen-SG036A', 17600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:02:17', '2025-04-29 08:02:17'),
(372, 'Hepatic Resection-SG037A', 43900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:03:00', '2025-04-29 08:03:00'),
(373, 'Hepatic Resection-SG037B', 43900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:03:33', '2025-04-29 08:03:33'),
(374, 'Abdominal Hydatid Cyst - SG038A', 23100.00, 'Gopabandhu', 'GENERAL MEDICINE', '2025-04-29 08:04:40', '2025-04-29 08:04:40'),
(375, 'Cholecystectomy-SG039A', 36400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:05:38', '2025-04-29 08:05:38'),
(376, 'Cholecystectomy-SG039B', 36400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:27:18', '2025-04-29 08:27:18'),
(377, 'Cholecystectomy-SG039C', 36400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:28:06', '2025-04-29 08:28:06'),
(378, 'Cholecystectomy-SG039D', 36400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:28:55', '2025-04-29 08:28:55'),
(379, 'Operative Cholecystostomy-SG040A', 13200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:29:36', '2025-04-29 08:29:36'),
(380, 'Operative Cholecystostomy-SG040B', 13200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:31:46', '2025-04-29 08:31:46'),
(382, 'Operation of Choledochal Cyst-SG041A', 37100.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:32:56', '2025-04-29 08:32:56'),
(383, 'Splenectomy-SG042A', 40000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:33:31', '2025-04-29 08:33:31'),
(384, 'Bypass - Inoperable Pancreas-SG043A', 71000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:36:03', '2025-04-29 08:36:03'),
(385, 'Distal Pancreatectomy-SG044A', 50600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:37:21', '2025-04-29 08:37:21'),
(386, 'Whipple\'s-SG045A', 142000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:38:11', '2025-04-29 08:38:11'),
(387, 'Porto Caval Anastomosis-SG046A', 56800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:39:30', '2025-04-29 08:39:30'),
(388, 'Mesenteric Caval Anastomosis-SG047A', 55200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:40:04', '2025-04-29 08:40:04'),
(389, 'Mesenteric Cyst – Excision-SG048A', 24200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:40:37', '2025-04-29 08:40:37'),
(390, 'Retroperitoneal Tumor – Excision-SG049A', 44600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:42:00', '2025-04-29 08:42:00'),
(391, 'Groin Hernia Repair-SG050A', 23400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:42:34', '2025-04-29 08:42:34'),
(392, 'Groin Hernia Repair-SG050B', 23402.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:43:16', '2025-04-29 08:43:16'),
(393, 'Groin Hernia Repair-SG050C', 23400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:43:53', '2025-04-29 08:43:53'),
(394, 'Groin Hernia Repair-SG050D', 23800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:44:16', '2025-04-29 08:44:16'),
(395, 'Groin Hernia Repair-SG050E', 26800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:44:55', '2025-04-29 08:44:55'),
(396, 'Hernia - Ventral-SG051A', 23400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:46:21', '2025-04-29 08:46:21'),
(397, 'Hernia - Ventral-SG051B', 29300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:47:00', '2025-04-29 08:47:00'),
(398, 'Hernia - Ventral-SG051C', 29300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:47:34', '2025-04-29 08:47:34'),
(399, 'Hernia - Ventral-SG051D', 29300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:49:12', '2025-04-29 08:49:12'),
(400, 'Repair of Incisional Hernia-SG052A', 23700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:49:37', '2025-04-29 08:49:37'),
(401, 'Hiatus Hernia Repair / FundoplicationSG53A', 30800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:50:03', '2025-04-29 08:50:03'),
(402, 'Hiatus Hernia Repair / FundoplicationSG53B', 30800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:50:39', '2025-04-29 08:50:39'),
(403, 'Hiatus Hernia Repair / FundoplicationSG53C', 30800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:51:01', '2025-04-29 08:51:01'),
(404, 'Excision of cyst / Sebaceous-SG054A', 3100.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:51:48', '2025-04-29 08:51:48'),
(405, 'Excision of cyst / Sebaceous-SG054B', 7000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:52:16', '2025-04-29 08:52:16'),
(406, 'Excision Filarial Scrotum-SG055A', 9400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:52:55', '2025-04-29 08:52:55'),
(407, 'Operation for Hydrocele -SG056A', 11700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:53:25', '2025-04-29 08:53:25'),
(409, 'Operation for Hydrocele -SG056B', 17600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:54:02', '2025-04-29 08:54:02'),
(411, 'Epididymal Cyst / Nodule Excision-SG057B', 6200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:56:02', '2025-04-29 08:56:02'),
(412, 'Epididymal Cyst / Nodule Excision-SG057A', 6200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:56:29', '2025-04-29 08:56:29'),
(413, 'Vasovasostomy-SG058A', 14100.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:57:19', '2025-04-29 08:57:19'),
(415, 'Orchidectomy-SG059A', 14100.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:57:53', '2025-04-29 08:57:53'),
(416, 'Inguinal Node (dissection) - U/L-SG060A', 23100.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:58:50', '2025-04-29 08:58:50'),
(417, 'Estlander Operation (lip)-SG061A', 21000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 08:59:29', '2025-04-29 08:59:29'),
(418, 'Operation for Carcinoma Lip-SG062A', 28500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 09:00:37', '2025-04-29 09:00:37'),
(419, 'Operation for Carcinoma Lip-SG062B', 42600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 09:39:52', '2025-04-29 09:39:52'),
(420, 'Operation for Carcinoma Lip-SG062C', 42600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 09:40:17', '2025-04-29 09:40:17'),
(421, 'inclusive of Histopathology-SG063A', 23700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 09:41:02', '2025-04-29 09:41:02'),
(422, 'Excision of Growth-SG064A', 44500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 09:43:50', '2025-04-29 09:43:50'),
(423, 'Microlaryngoscopic Surgery-SG065A', 21700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 09:44:33', '2025-04-29 09:44:33'),
(424, 'Submandibular Mass Excision-SG066A', 28400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 09:45:21', '2025-04-29 09:45:21'),
(425, 'Radical Neck Dissection-SG067A', 38300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:02:58', '2025-04-29 10:02:58'),
(426, 'Surgical removal of Branchial Cyst/Sinus-SG068A', 23400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:03:32', '2025-04-29 10:03:32'),
(427, 'Carotid Body tumour - Excision-SG069A', 42600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:04:10', '2025-04-29 10:04:10'),
(428, 'Thyroidectomy-SG070A', 30700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:05:11', '2025-04-29 10:05:11'),
(429, 'Thyroidectomy-SG070B', 30800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:05:33', '2025-04-29 10:05:33'),
(430, 'Thyroidectomy-SG070C', 49600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:06:07', '2025-04-29 10:06:07'),
(431, 'Parathyroid Adenoma / Carcinoma-SG071A', 29300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:06:45', '2025-04-29 10:06:45'),
(432, 'Thymectomy-SG072A', 68200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:07:25', '2025-04-29 10:07:25'),
(433, 'Sympathectomy-SG073A', 23500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:08:02', '2025-04-29 10:08:02'),
(434, 'Sympathectomy-SG073B', 41000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:08:26', '2025-04-29 10:08:26'),
(435, 'Breast Lump Excision (Benign)-SG074A', 11700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:08:51', '2025-04-29 10:08:51'),
(436, 'Mastectomy-SG075A', 29300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:09:37', '2025-04-29 10:09:37'),
(437, 'Mastectomy-SG075B', 37300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:10:02', '2025-04-29 10:10:02'),
(438, 'Excision Mammary Fistula-SG076A', 14500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:10:34', '2025-04-29 10:10:34'),
(439, 'Intercostal drainage Only-SG077A', 6500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:10:55', '2025-04-29 10:10:55'),
(440, 'Rib Resection & Drainage-SG078A', 23400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:11:23', '2025-04-29 10:11:23'),
(441, 'Thoracoplasty-SG079A', 30000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:11:51', '2025-04-29 10:11:51'),
(442, 'Decortication (Pleurectomy)-SG080A', 38700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:13:14', '2025-04-29 10:13:14'),
(443, 'Lobectomy-SG081A', 38400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:13:57', '2025-04-29 10:13:57'),
(444, 'Lobectomy-SG081B', 38400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:14:19', '2025-04-29 10:14:19'),
(445, 'Thoracoscopic Segmental Resection-SG082A', 45300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:14:52', '2025-04-29 10:14:52'),
(446, 'Lung Hydatid Cyst removal-SG083A', 30800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:15:23', '2025-04-29 10:15:23'),
(447, 'Incision & Drainage of Abscess-SG084A', 5900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:15:55', '2025-04-29 10:15:55'),
(448, 'Lipoma / Cyst / other cutaneous-SG085A', 5900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:17:37', '2025-04-29 10:17:37'),
(449, 'Lipoma / Cyst / other cutaneous-SG085B', 5900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:18:06', '2025-04-29 10:18:06'),
(450, 'Lipoma / Cyst / other cutaneous-SG085C', 5900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:18:31', '2025-04-29 10:18:31'),
(451, 'Debridement of Ulcer-SG086A', 5900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:19:00', '2025-04-29 10:19:00'),
(452, 'Flap Reconstructive Surgery-SG087A', 41000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:19:30', '2025-04-29 10:19:30'),
(453, 'Free Grafts - Wolfe Grafts-SG088A', 35500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:20:02', '2025-04-29 10:20:02'),
(454, 'Tissue Reconstruction Flap-SG089A', 40000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:20:30', '2025-04-29 10:20:30'),
(455, 'Split thickness skin grafts-SG090A', 21300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:21:40', '2025-04-29 10:21:40'),
(456, 'Split thickness skin grafts-SG090B', 20600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:22:10', '2025-04-29 10:22:10'),
(457, 'Split thickness skin grafts-SG090C', 23200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:22:40', '2025-04-29 10:22:40'),
(458, 'Skin Flaps - Rotation Flaps-SG0091A', 32700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:23:34', '2025-04-29 10:23:34'),
(459, 'Tendon Transfer-SG092A', 28400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:24:02', '2025-04-29 10:24:02'),
(460, ' Subcutaneous Tissues In Lymphoedema-SG093A', 17600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:25:04', '2025-04-29 10:25:04'),
(461, 'AV Fistula without prosthesis-SG094A', 21600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:25:37', '2025-04-29 10:25:37'),
(462, 'Management of Varicose Veins-SG095A', 19400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:26:09', '2025-04-29 10:26:09'),
(463, 'Management of Varicose Veins-SG095B', 5900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:26:39', '2025-04-29 10:26:39'),
(464, 'Biopsy-SG096A', 5900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:27:05', '2025-04-29 10:27:05'),
(465, 'Biopsy-SG096B', 3100.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:27:39', '2025-04-29 10:27:39'),
(466, 'Biopsy-SG096C', 2900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:30:36', '2025-04-29 10:30:36'),
(467, 'Biopsy-SG096E', 2900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:31:37', '2025-04-29 10:31:37'),
(468, 'Stoma Management-SG097A', 6400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:32:31', '2025-04-29 10:32:31'),
(469, 'Stoma Management-SG097B', 6400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:32:47', '2025-04-29 10:32:47'),
(470, 'Foreign Body Removal-SG098A', 8200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:33:15', '2025-04-29 10:33:15'),
(471, 'Necrotising fasciitis / Fournier Gangrene-SG099A', 16000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:35:30', '2025-04-29 10:35:30'),
(473, 'inclusive of sigmoidoscopy / colonoscopy-SG100A', 28400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:36:51', '2025-04-29 10:36:51'),
(474, 'Caecopexy-SG101A', 28400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:37:23', '2025-04-29 10:37:23'),
(475, 'Repair of Renal Artery Stenosis-SG102A', 86300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:37:55', '2025-04-29 10:37:55'),
(476, 'ERCP-SG103A', 28400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:38:39', '2025-04-29 10:38:39'),
(477, 'Circumcision-SG104A', 11700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:39:03', '2025-04-29 10:39:03'),
(478, 'PTBD-SG105A', 28700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:39:47', '2025-04-29 10:39:47'),
(479, 'Operation for Hydrocele (U/L)-SG056B', 17600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:40:26', '2025-04-29 10:40:26'),
(490, 'neck abscess drainage/ Post trauma neck-SG028B', 23900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:46:47', '2025-04-29 10:46:47'),
(496, 'Parotidectomy-SL021B', 27900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:58:11', '2025-04-29 10:58:11'),
(497, 'Parotidectomy-SL021A', 33000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:58:58', '2025-04-29 10:58:58'),
(498, 'Tracheostomy / Tracheotomy-SL026A', 32800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 10:59:58', '2025-04-29 10:59:58'),
(500, 'Tracheostomy / Tracheotomy-SL026B', 32800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:01:18', '2025-04-29 11:01:18'),
(501, 'Neck dissection-SL027A', 26700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:09:01', '2025-04-29 11:09:01'),
(502, 'Neck dissection-SL027B', 26700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:09:30', '2025-04-29 11:09:30'),
(503, 'Neck dissection-SL027C', 26700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:09:53', '2025-04-29 11:09:53'),
(504, 'Neck dissection-SL027D', 26700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:10:19', '2025-04-29 11:10:19'),
(505, '	neck abscess drainage/ Post trauma neck-SL028A', 19700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:12:14', '2025-04-29 11:12:14'),
(506, '	Conservative Management of Head Injury-ST001A', 1300.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:14:05', '2025-04-29 11:14:05'),
(507, 'Conservative Management of Head Injury-ST001B', 5900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:15:30', '2025-04-29 11:15:30'),
(508, 'including implants-ST002A', 44100.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:17:59', '2025-04-29 11:17:59'),
(509, 'Craniotomy and evacuation of Haematoma-ST003A', 85200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:19:34', '2025-04-29 11:19:34'),
(510, 'Craniotomy and evacuation of Haematoma-ST003B', 85200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:21:15', '2025-04-29 11:21:15'),
(511, 'Craniotomy and evacuation of Haematoma-ST003C', 106500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:25:08', '2025-04-29 11:25:08'),
(512, 'Craniotomy and evacuation of Haematoma-ST003D', 106500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:26:41', '2025-04-29 11:26:41'),
(513, 'Management of Chest injury-ST004A', 35100.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:27:37', '2025-04-29 11:27:37'),
(514, 'Management of Chest injury-ST004B', 52700.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:28:18', '2025-04-29 11:28:18'),
(515, 'Management of Visceral injury-ST005A', 42600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:29:30', '2025-04-29 11:29:30'),
(516, 'Management of Visceral injury-ST005B', 63900.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:29:59', '2025-04-29 11:29:59'),
(517, 'Internal fixation of Pelviacetabular fracture-ST006A', 46800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:30:56', '2025-04-29 11:30:56'),
(518, 'Internal fixation with Flap cover Surgery -ST007A', 46800.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:31:50', '2025-04-29 11:31:50'),
(519, 'reconstructive surgery-ST008A', 42600.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:32:51', '2025-04-29 11:32:51'),
(521, 'Management of Nerve Plexus / Tendon injuries-ST009A', 14200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:34:15', '2025-04-29 11:34:15'),
(522, 'Management of Nerve Plexus / Tendon injuries-ST009B', 14200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:34:43', '2025-04-29 11:34:43'),
(523, 'Management of Nerve Plexus / Tendon injuries-ST009C', 58500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:35:10', '2025-04-29 11:35:10'),
(524, 'Management of Nerve Plexus / Tendon injuries-ST009D', 58500.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:36:00', '2025-04-29 11:36:00'),
(525, 'Management of Nerve Plexus / Tendon injuries-ST009E', 23400.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:36:20', '2025-04-29 11:36:20'),
(526, 'Plexus injury along with Vascular injury repair / graft-ST010A', 14200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:36:59', '2025-04-29 11:36:59'),
(527, 'Plexus injury along with Vascular injury repair / graft-ST010B', 85200.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:37:24', '2025-04-29 11:37:24'),
(528, 'Haemorroidectomy-HD062ODA', 15000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:39:13', '2025-04-29 11:39:13'),
(529, 'Haemorroidectomy-HD063ODA', 15000.00, 'Gopabandhu', 'GENERAL SURGERY', '2025-04-29 11:40:11', '2025-04-29 11:40:11'),
(530, 'Salpingoophorectomy-SC030A', 28400.00, 'Gopabandhu', 'O & G', '2025-05-27 07:26:36', '2025-05-27 07:26:36'),
(531, 'Salpingoophorectomy-SC030B', 28400.00, 'Gopabandhu', 'O & G', '2025-05-27 07:30:01', '2025-05-27 07:30:01'),
(532, 'Abdominal Myomectomy-SO006A', 29300.00, 'Gopabandhu', 'O & G', '2025-05-27 07:31:52', '2025-05-27 07:31:52'),
(533, 'Hysteroscopic polypectomy-SO009A', 12300.00, 'Gopabandhu', 'O & G', '2025-05-27 07:36:35', '2025-05-27 07:36:35'),
(537, ' CAESAREAN DELIVERY (SO002A)', 15000.00, 'AYUSHMAN BHARAT', 'O & G', '2026-02-07 14:25:12', '2026-03-01 12:38:46'),
(540, 'gopabandhu package', 10000.00, 'GOPABANDHU', 'GENERAL MEDICINE', '2026-02-13 13:07:43', '2026-02-13 13:07:43'),
(541, 'BIOPSY CERVICAL ENDOMETRIAL EA/ECC VULGAR POLYPECTOMY', 5900.00, 'AYUSHMAN BHARAT', 'O & G', '2026-02-26 15:56:52', '2026-02-26 15:56:52'),
(542, 'BREAST LUMP EXCISION  (SG074A)', 5900.00, 'AYUSHMAN BHARAT', 'GENERAL SURGERY', '2026-02-28 13:45:04', '2026-02-28 13:45:53'),
(543, 'BREAST LUMP EXCISION ', 5900.00, 'AYUSHMAN BHARAT', 'GENERAL SURGERY', '2026-02-28 13:45:04', '2026-02-28 13:45:04');

-- --------------------------------------------------------

--
-- Table structure for table `bill_payments`
--

CREATE TABLE `bill_payments` (
  `id` int(11) NOT NULL,
  `bill_id` int(11) NOT NULL,
  `amount` float NOT NULL,
  `payment_method` enum('CASH','UPI','CARD') NOT NULL,
  `transaction_id` varchar(255) DEFAULT NULL,
  `payment_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bill_payments`
--

INSERT INTO `bill_payments` (`id`, `bill_id`, `amount`, `payment_method`, `transaction_id`, `payment_date`) VALUES
(1, 186, 500, 'CASH', NULL, '2026-04-21 20:17:55'),
(2, 187, 600, 'UPI', NULL, '2026-04-21 20:20:41'),
(3, 189, 500, 'CASH', NULL, '2026-04-21 20:27:38'),
(4, 190, 1000, 'UPI', NULL, '2026-04-21 20:30:02'),
(5, 191, 500, 'CARD', NULL, '2026-04-22 10:55:56'),
(6, 1, 900, 'UPI', NULL, '2026-04-22 11:53:49'),
(7, 3, 100, 'CASH', NULL, '2026-04-22 12:51:56'),
(8, 4, 100, 'CASH', NULL, '2026-04-22 17:28:06');

-- --------------------------------------------------------

--
-- Table structure for table `bl_advance_payments`
--

CREATE TABLE `bl_advance_payments` (
  `payment_id` int(11) NOT NULL,
  `billing_id` int(11) NOT NULL,
  `advance_amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bl_billing`
--

CREATE TABLE `bl_billing` (
  `billing_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `parent_billing_id` int(11) DEFAULT NULL,
  `title` varchar(10) NOT NULL,
  `patient_type` varchar(50) DEFAULT NULL,
  `bill_type` varchar(50) DEFAULT NULL,
  `bill_category` varchar(100) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `advance_paid` decimal(10,2) DEFAULT 0.00,
  `additional_charges` decimal(10,2) NOT NULL,
  `package_amount` decimal(10,2) NOT NULL,
  `package_adjustment` decimal(10,2) NOT NULL DEFAULT 0.00,
  `adjusted_total` decimal(10,2) GENERATED ALWAYS AS (`total_amount` + `package_adjustment`) STORED,
  `department` varchar(10) NOT NULL,
  `description` int(11) NOT NULL,
  `billing_date` date NOT NULL,
  `billing_time` varchar(10) NOT NULL,
  `tax` decimal(10,2) DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT 0.00,
  `final_amount` decimal(10,2) DEFAULT NULL,
  `paymentMethod` varchar(50) DEFAULT NULL,
  `incentive_amount` decimal(10,0) NOT NULL,
  `bill_status` enum('PENDING','SUCCESS') NOT NULL DEFAULT 'PENDING',
  `out_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `UPI_Id` varchar(255) DEFAULT NULL,
  `settle_dt` date DEFAULT NULL,
  `bill_no` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bl_billing`
--

INSERT INTO `bl_billing` (`billing_id`, `patient_id`, `parent_billing_id`, `title`, `patient_type`, `bill_type`, `bill_category`, `total_amount`, `advance_paid`, `additional_charges`, `package_amount`, `package_adjustment`, `department`, `description`, `billing_date`, `billing_time`, `tax`, `discount`, `final_amount`, `paymentMethod`, `incentive_amount`, `bill_status`, `out_time`, `UPI_Id`, `settle_dt`, `bill_no`, `created_at`) VALUES
(1, 1, NULL, 'OPD Bill', NULL, 'MAIN', NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-17', '21:47:18', 0.00, 0.00, 500.00, 'CASH', 0, 'SUCCESS', '2026-05-17 16:17:18', '', NULL, 'OPD/2026/000001', '2026-05-17 16:17:18'),
(2, 1, NULL, 'Additional', NULL, NULL, NULL, 100.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-17', '', 0.00, 0.00, 100.00, 'CASH', 0, 'SUCCESS', '2026-05-17 16:17:40', '', '2026-05-17', 'OPD/2026/0517/000002', '2026-05-17 16:17:40'),
(3, 1, NULL, 'Additional', NULL, NULL, NULL, 200.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-17', '', 0.00, 0.00, 200.00, 'CASH', 0, 'SUCCESS', '2026-05-17 16:24:05', '', NULL, 'OPD/2026/0517/000002', '2026-05-17 16:24:05'),
(4, 2, NULL, 'OPD Bill', NULL, 'MAIN', NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-17', '21:57:41', 0.00, 0.00, 500.00, 'CARD', 0, 'SUCCESS', '2026-05-17 16:27:41', '', NULL, 'OPD/2026/000518', '2026-05-17 16:27:41'),
(5, 3, NULL, 'OPD Bill', NULL, 'MAIN', NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-17', '22:00:04', 0.00, 0.00, 500.00, 'CASH', 0, 'SUCCESS', '2026-05-17 16:30:04', '', NULL, 'OPD/2026/000519', '2026-05-17 16:30:04'),
(7, 5, NULL, 'IPD Bill', NULL, 'MAIN', NULL, 1500.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-11', '', 0.00, 0.00, 1500.00, 'CASH', 0, 'SUCCESS', '2026-05-17 16:39:40', '', NULL, 'IPD/2026/000001', '2026-05-17 16:39:40'),
(8, 5, NULL, 'Additional', NULL, NULL, NULL, 100.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-17', '', 0.00, 0.00, 100.00, 'UPI', 0, 'SUCCESS', '2026-05-17 16:40:44', '', NULL, 'IPD/2026/0517/000001', '2026-05-17 16:40:44'),
(9, 6, NULL, 'IPD Bill', NULL, 'MAIN', NULL, 69500.00, 0.00, 0.00, 69500.00, 0.00, 'IPD', 0, '2026-05-17', '', 0.00, 0.00, 69500.00, 'AYUSHMAN BHARAT', 0, 'SUCCESS', '2026-05-17 16:43:39', '', '2026-05-18', 'BL-255', '2026-05-17 16:43:39'),
(11, 6, 9, 'IPD Bill', '', 'ADDITIONAL', 'ADDITIONAL_CHARGE', 100.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-18', '10:59:35', 0.00, 0.00, 100.00, 'CASH', 0, 'SUCCESS', '2026-05-18 05:29:35', '', NULL, 'ADD202605182062', '2026-05-18 05:29:35'),
(16, 7, NULL, 'OPD Bill', NULL, 'MAIN', NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-18', '11:46:26', 0.00, 0.00, 500.00, 'CASH', 0, 'SUCCESS', '2026-05-18 06:16:26', '', NULL, 'OPD/2026/000521', '2026-05-18 06:16:26'),
(17, 7, NULL, 'IPD Bill', 'IPD', 'MAIN', 'IPD', 69500.00, 0.00, 0.00, 69500.00, 0.00, 'IPD', 0, '2026-05-18', '11:52 AM', 0.00, 0.00, 69500.00, 'AYUSHMAN BHARAT', 0, 'SUCCESS', '2026-05-18 06:25:06', '', NULL, 'BL-256', '2026-05-18 06:25:06'),
(18, 7, 17, 'IPD Bill', 'IPD', 'ADDITIONAL', 'ADDITIONAL_CHARGE', 100.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-18', '12:31:25', 0.00, 0.00, 100.00, 'CASH', 0, 'SUCCESS', '2026-05-18 07:01:25', '', '2026-05-18', 'ADD202605186624', '2026-05-18 07:01:25'),
(20, 7, 18, 'IPD Bill', 'IPD', 'ADDITIONAL', 'ADDITIONAL_CHARGE', 200.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-18', '13:23:28', 0.00, 0.00, 200.00, 'CASH', 0, 'SUCCESS', '2026-05-18 07:53:28', '', NULL, 'ADD202605187402', '2026-05-18 07:53:28'),
(21, 7, 20, 'IPD Bill', 'IPD', 'ADDITIONAL', 'ADDITIONAL_CHARGE', 3500.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-18', '13:24:59', 0.00, 0.00, 3500.00, 'CASH', 0, 'SUCCESS', '2026-05-18 07:54:59', '', NULL, 'ADD202605184462', '2026-05-18 07:54:59'),
(22, 11, NULL, 'OPD Bill', NULL, 'MAIN', NULL, 3200.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-18', '13:51:09', 0.00, 0.00, 3200.00, 'CASH', 0, 'SUCCESS', '2026-05-18 08:21:09', '', NULL, 'OPD/2026/000522', '2026-05-18 08:21:09'),
(23, 11, 0, 'IPD Bill', 'IPD', 'MAIN', 'IPD', 1830.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-18', '01:51 PM', 0.00, 0.00, 900.00, 'CARD', 0, 'SUCCESS', '2026-05-18 08:22:08', '', NULL, 'IPD/2026/000518', '2026-05-18 08:22:08'),
(24, 12, NULL, 'IPD Bill', NULL, NULL, NULL, 81900.00, 0.00, 0.00, 81900.00, 0.00, 'IPD', 0, '2026-05-18', '', 0.00, 0.00, 81900.00, 'GJAY', 0, 'SUCCESS', '2026-05-18 10:02:01', '', NULL, 'BL-257', '2026-05-18 10:02:01'),
(25, 13, NULL, 'IPD Bill', NULL, NULL, NULL, 57500.00, 0.00, 0.00, 57500.00, 0.00, 'IPD', 0, '2026-05-19', '', 0.00, 0.00, 57500.00, 'GJAY', 0, 'SUCCESS', '2026-05-19 06:07:09', '', NULL, 'BL-258', '2026-05-19 06:07:09'),
(28, 17, NULL, 'IPD Bill', NULL, NULL, NULL, 69500.00, 0.00, 0.00, 69500.00, 0.00, 'IPD', 0, '2026-05-19', '', 0.00, 0.00, 69500.00, 'AYUSHMAN BHARAT', 0, 'SUCCESS', '2026-05-19 07:04:51', '', NULL, 'BL-259', '2026-05-19 07:04:51'),
(29, 18, NULL, 'IPD Bill', NULL, NULL, NULL, 900.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-19', '', 0.00, 0.00, 900.00, 'CARD', 0, 'SUCCESS', '2026-05-19 09:00:44', '', NULL, 'IPD/2026/000519', '2026-05-19 09:00:44'),
(30, 18, NULL, 'Additional', NULL, NULL, NULL, 400.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-19', '', 0.00, 0.00, 400.00, 'CARD', 0, 'SUCCESS', '2026-05-19 09:01:25', '', NULL, 'IPD/2026/0519/000004', '2026-05-19 09:01:25'),
(31, 19, NULL, 'OPD Bill', NULL, NULL, NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-20', '09:11:57', 0.00, 0.00, 500.00, 'CARD', 0, 'SUCCESS', '2026-05-20 03:41:57', '', NULL, 'OPD/2026/000523', '2026-05-20 03:41:57'),
(32, 17, 28, 'IPD Bill', '', 'ADDITIONAL', 'ADDITIONAL_CHARGE', 100.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-20', '09:51:59', 0.00, 0.00, 100.00, 'CASH', 0, 'SUCCESS', '2026-05-20 04:21:59', '', NULL, 'ADD202605203141', '2026-05-20 04:21:59'),
(33, 20, NULL, 'OPD Bill', NULL, NULL, NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-20', '10:07:43', 0.00, 0.00, 500.00, 'UPI', 0, 'SUCCESS', '2026-05-20 04:37:43', '', NULL, 'OPD/2026/000524', '2026-05-20 04:37:43'),
(34, 21, NULL, 'IPD Bill', NULL, NULL, NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-20', '', 0.00, 0.00, 500.00, 'CARD', 0, 'SUCCESS', '2026-05-20 05:02:11', '', NULL, 'IPD/2026/000520', '2026-05-20 05:02:11'),
(35, 22, NULL, 'OPD Bill', NULL, 'MAIN', NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-20', '13:40:05', 0.00, 0.00, 500.00, 'CASH', 0, 'SUCCESS', '2026-05-20 08:10:05', '', NULL, 'OPD/2026/000525', '2026-05-20 08:10:05'),
(36, 22, 35, 'IPD Bill', 'IPD', 'MAIN', 'IPD', 900.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-20', '01:44 PM', 0.00, 0.00, 900.00, 'CASH', 0, 'SUCCESS', '2026-05-20 08:15:29', '', NULL, 'IPD/2026/000521', '2026-05-20 08:15:29'),
(37, 23, NULL, 'OPD Bill', NULL, NULL, NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-21', '11:50:11', 0.00, 0.00, 500.00, 'UPI', 0, 'SUCCESS', '2026-05-21 06:20:11', '', NULL, 'OPD/2026/000526', '2026-05-21 06:20:11'),
(38, 24, NULL, 'OPD Bill', NULL, NULL, NULL, 800.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-21', '12:20:26', 0.00, 0.00, 800.00, 'CARD', 0, 'SUCCESS', '2026-05-21 06:50:26', '', NULL, 'OPD/2026/000527', '2026-05-21 06:50:26'),
(39, 25, NULL, 'OPD Bill', NULL, NULL, NULL, 1200.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-21', '12:48:18', 0.00, 0.00, 1200.00, 'CARD', 0, 'SUCCESS', '2026-05-21 07:18:18', '', NULL, 'OPD/2026/000528', '2026-05-21 07:18:18'),
(40, 26, NULL, 'IPD Bill', 'IPD', NULL, NULL, 69500.00, 0.00, 0.00, 69500.00, 0.00, 'IPD', 0, '2026-05-21', '', 0.00, 0.00, 69500.00, 'INSURANCE', 0, 'SUCCESS', '2026-05-21 07:58:43', '', NULL, 'BL-260', '2026-05-21 07:58:43'),
(41, 26, 40, 'IPD Bill', 'IPD', 'ADDITIONAL', 'ADDITIONAL_CHARGE', 300.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-21', '13:44:04', 0.00, 0.00, 300.00, 'UPI', 0, 'SUCCESS', '2026-05-21 08:14:04', '', NULL, 'ADD202605211525', '2026-05-21 08:14:04'),
(42, 26, 40, 'Additional', NULL, 'ADDITIONAL', 'ADDITIONAL_CHARGE', 600.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-21', '', 0.00, 0.00, 600.00, 'UPI', 0, 'SUCCESS', '2026-05-21 08:15:05', '', NULL, 'IPD/2026/0521/000003', '2026-05-21 08:15:05'),
(43, 24, NULL, 'Additional', NULL, NULL, NULL, 1500.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-21', '', NULL, 0.00, 1500.00, NULL, 0, 'PENDING', '2026-05-21 10:19:16', '', NULL, 'OPD/2026/0521/000004', '2026-05-21 10:19:16'),
(44, 27, NULL, 'IPD Bill', NULL, NULL, NULL, 69500.00, 0.00, 0.00, 69500.00, 0.00, 'IPD', 0, '2026-05-22', '', 0.00, 0.00, 69500.00, 'Insurance', 0, 'SUCCESS', '2026-05-22 05:34:44', '', NULL, 'BL-261', '2026-05-22 05:34:44'),
(45, 22, 36, 'Additional', NULL, NULL, NULL, 100.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-22', '', 0.00, 0.00, 100.00, 'CASH', 0, 'SUCCESS', '2026-05-22 05:40:22', '', NULL, 'OPD/2026/0522/000001', '2026-05-22 05:40:22'),
(46, 22, 36, 'Additional', NULL, 'ADDITIONAL', 'ADDITIONAL_CHARGE', 200.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-22', '', 0.00, 0.00, 200.00, 'CASH', 0, 'SUCCESS', '2026-05-22 05:45:37', NULL, NULL, 'OPD/2026/0522/000002', '2026-05-22 05:45:37'),
(47, 28, NULL, 'OPD Bill', NULL, 'MAIN', NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-22', '11:24:22', 0.00, 0.00, 500.00, 'CASH', 0, 'SUCCESS', '2026-05-22 05:54:22', '', NULL, 'OPD/2026/000523', '2026-05-22 05:54:22'),
(48, 28, 47, 'Additional', NULL, 'ADDITIONAL', 'ADDITIONAL_CHARGE', 100.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-22', '', 0.00, 0.00, 100.00, 'CARD', 0, 'SUCCESS', '2026-05-22 05:55:18', NULL, NULL, 'OPD/2026/0522/000002', '2026-05-22 05:55:18'),
(51, 28, 48, 'Additional', NULL, 'ADDITIONAL', 'ADDITIONAL_CHARGE', 100.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-22', '', 0.00, 0.00, 100.00, 'CASH', 0, 'SUCCESS', '2026-05-22 06:06:06', NULL, NULL, 'OPD/2026/0522/000004', '2026-05-22 06:06:06'),
(52, 29, NULL, 'OPD Bill', NULL, 'MAIN', NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-22', '12:05:55', 0.00, 0.00, 500.00, 'UPI', 0, 'SUCCESS', '2026-05-22 06:35:55', '', NULL, 'OPD/2026/000523', '2026-05-22 06:35:55'),
(53, 29, 52, 'Additional', NULL, 'ADDITIONAL', 'ADDITIONAL_CHARGE', 200.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-22', '', 0.00, 0.00, 200.00, 'CASH', 0, 'SUCCESS', '2026-05-22 06:36:13', NULL, NULL, 'OPD/2026/0522/000003', '2026-05-22 06:36:13'),
(54, 30, NULL, 'IPD Bill', 'IPD', 'MAIN', 'IPD', 2700.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-22', '', 0.00, 0.00, 2700.00, 'CARD', 0, 'SUCCESS', '2026-05-22 08:04:21', '', NULL, 'IPD/2026/000522', '2026-05-22 08:04:21'),
(55, 30, 54, 'Additional', NULL, 'ADDITIONAL', 'ADDITIONAL_CHARGE', 200.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-22', '', 0.00, 0.00, 200.00, 'CASH', 0, 'SUCCESS', '2026-05-22 08:06:35', NULL, NULL, 'IPD/2026/0522/000003', '2026-05-22 08:06:35'),
(56, 22, 46, 'Additional', NULL, 'ADDITIONAL', 'ADDITIONAL_CHARGE', 100.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-22', '', 0.00, 0.00, 100.00, 'CASH', 0, 'SUCCESS', '2026-05-22 10:01:38', NULL, NULL, 'OPD/2026/0522/000007', '2026-05-22 10:01:38'),
(57, 29, NULL, 'IPD Bill', 'IPD', 'MAIN', 'IPD', 500.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-22', '04:26 PM', 0.00, 0.00, 500.00, 'CASH', 0, 'SUCCESS', '2026-05-22 10:57:40', '', NULL, 'IPD/2026/000523', '2026-05-22 10:57:40'),
(58, 29, 57, 'Additional', NULL, 'ADDITIONAL', 'ADDITIONAL_CHARGE', 100.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-22', '', 0.00, 0.00, 100.00, 'CASH', 0, 'SUCCESS', '2026-05-22 10:59:48', NULL, NULL, 'IPD/2026/0522/000004', '2026-05-22 10:59:48'),
(59, 31, NULL, 'OPD Bill', NULL, 'MAIN', NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-23', '15:59:09', 0.00, 0.00, 500.00, 'CASH', 0, 'SUCCESS', '2026-05-23 10:29:09', '', NULL, 'OPD/2026/000523', '2026-05-23 10:29:09'),
(60, 32, NULL, 'OPD Bill', NULL, 'MAIN', NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-23', '16:08:00', 0.00, 0.00, 500.00, 'CASH', 0, 'SUCCESS', '2026-05-23 10:38:00', '', NULL, 'OPD/2026/000524', '2026-05-23 10:38:00'),
(61, 33, NULL, 'IPD Bill', 'IPD', 'MAIN', 'IPD', 900.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-23', '', 0.00, 0.00, 900.00, 'CASH', 0, 'PENDING', '2026-05-23 10:48:18', '', NULL, 'IPD/2026/000523', '2026-05-23 10:48:18'),
(62, 34, NULL, 'IPD Bill', 'IPD', 'MAIN', 'IPD', 0.00, 0.00, 0.00, 0.00, 0.00, 'IPD', 0, '2026-05-25', '', 0.00, 0.00, 0.00, 'CASH', 0, 'SUCCESS', '2026-05-25 05:29:55', '', NULL, 'IPD/2026/000524', '2026-05-25 05:29:55'),
(63, 35, NULL, 'OPD Bill', NULL, 'MAIN', NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-25', '15:47:35', 0.00, 0.00, 500.00, 'UPI', 0, 'SUCCESS', '2026-05-25 10:17:35', '', NULL, 'OPD/2026/000525', '2026-05-25 10:17:35'),
(64, 34, 62, 'Additional', NULL, 'ADDITIONAL', 'ADDITIONAL_CHARGE', 5000.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-25', '', 0.00, 0.00, 5000.00, 'CASH', 0, 'SUCCESS', '2026-05-25 11:02:54', NULL, NULL, 'IPD/2026/0525/000002', '2026-05-25 11:02:54'),
(65, 34, 64, 'Additional', NULL, 'ADDITIONAL', 'ADDITIONAL_CHARGE', 2500.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-25', '', 0.00, 0.00, 2500.00, 'CASH', 0, 'SUCCESS', '2026-05-25 11:07:12', NULL, NULL, 'OPD/2026/0525/000002', '2026-05-25 11:07:12'),
(66, 36, NULL, 'OPD Bill', NULL, 'MAIN', NULL, 500.00, 0.00, 0.00, 0.00, 0.00, 'OPD', 0, '2026-05-25', '16:45:06', 0.00, 0.00, 500.00, 'CASH', 0, 'SUCCESS', '2026-05-25 11:15:06', '', NULL, 'OPD/2026/000526', '2026-05-25 11:15:06'),
(67, 34, 62, 'Additional', NULL, 'ADDITIONAL', 'ADDITIONAL_CHARGE', 100.00, 0.00, 0.00, 0.00, 0.00, 'Additional', 0, '2026-05-25', '', 0.00, 0.00, 100.00, 'CASH', 0, 'PENDING', '2026-05-25 11:28:44', NULL, NULL, 'IPD/2026/0525/000002', '2026-05-25 11:28:44');

--
-- Triggers `bl_billing`
--
DELIMITER $$
CREATE TRIGGER `set_department_before_insert` BEFORE INSERT ON `bl_billing` FOR EACH ROW SET NEW.department = SUBSTRING_INDEX(NEW.title, ' ', 1)
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `bl_deposit_refund`
--

CREATE TABLE `bl_deposit_refund` (
  `payment_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `billing_id` int(11) NOT NULL,
  `bill_type` enum('DEPOSIT','REFUND') NOT NULL,
  `paymentMethod` varchar(50) NOT NULL,
  `transaction_code` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `payment_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bl_deposit_refund`
--

INSERT INTO `bl_deposit_refund` (`payment_id`, `patient_id`, `billing_id`, `bill_type`, `paymentMethod`, `transaction_code`, `amount`, `payment_date`, `payment_time`) VALUES
(1, 18, 5, 'DEPOSIT', '', '', 265.00, '2026-05-19 09:02:00', '2026-05-19 09:03:15'),
(2, 22, 6, 'DEPOSIT', '', '', 1800.00, '2026-05-20 09:55:00', '2026-05-20 09:55:14'),
(3, 21, 7, 'DEPOSIT', '', '', 3340.00, '2026-05-21 10:32:00', '2026-05-21 10:32:45');

-- --------------------------------------------------------

--
-- Table structure for table `bl_hospital_charges`
--

CREATE TABLE `bl_hospital_charges` (
  `charge_id` int(11) NOT NULL,
  `charge_code` varchar(255) DEFAULT NULL,
  `charge_name` varchar(255) DEFAULT NULL,
  `charge_type` varchar(255) DEFAULT NULL,
  `charge_condition` varchar(255) DEFAULT NULL,
  `charge_description` varchar(255) DEFAULT NULL,
  `charge_amount` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bl_hospital_charges`
--

INSERT INTO `bl_hospital_charges` (`charge_id`, `charge_code`, `charge_name`, `charge_type`, `charge_condition`, `charge_description`, `charge_amount`) VALUES
(19, 'C001', 'Procedure Charges', 'LSCS', 'Specifiic Medical Condition', '', 200.00),
(20, 'C002', 'Room Charges', '', '', '', 100.00),
(21, 'C003', 'Drs. Round Charges', '', '', '', 100.00),
(22, 'C004', 'Nursing Charges', '', '', '', 100.00),
(23, 'C005', 'IV Fluids', '', '', '', 100.00),
(24, 'C006', 'Antibiotics', '', '', '', 100.00),
(25, 'C007', 'Flagyl', '', '', '', 100.00),
(26, 'C008', 'Amikacin', '', '', '', 100.00),
(27, 'C009', 'Injection', '', '', '', 100.00),
(29, 'C011', 'OT Assist', '', '', '', 0.00),
(30, 'C012', 'OT Charges', 'Minor', '', '', 0.00),
(31, 'C013', 'Tramadol', '', '', '', 100.00),
(32, 'C014', '9-Gloves', '', '', '', 100.00),
(33, 'C015', 'Anethesia Fees', '', '', '', 0.00),
(34, 'C016', 'Anaesthesia Charges', '', '', '', 100.00),
(35, 'C017', 'Catheter & Urobag', '', '', '', 100.00),
(36, 'C018', 'IV Set (1) & IV Canulla (2)', '', '', '', 100.00),
(37, 'C019', 'Syrings', '', '', '', 100.00),
(38, 'C020', 'Dynoplat, Betadine, Spirit, Gauze, Cootons', '', '', '', 100.00),
(39, 'C021', 'Pediatrician (OT)', '', '', '', 100.00),
(40, 'C022', 'Surgen Charge', '', '', '', 0.00),
(41, 'C023', 'vaccination', '', '', '', 100.00),
(42, 'C024', 'bed', 'general', '', '', 1000.00),
(43, 'Cabin ', '001', 'Bed', 'General Ward', 'General Ward', 1000.00),
(44, 'C402', 'WHEEL CHAIR', 'WHEEL CHAIR', 'GOOD', 'FGHJ', 100.00),
(45, 'C030', 'Outside Dr.', '', '', '', 0.00),
(46, 'C031', 'Registration Fees', '', '', '', 0.00),
(47, 'C032', 'Medicine', '', '', '', 0.00),
(48, '29', 'DOCTOR CHARGES', 'NA', 'NA', 'NA', 7000.00),
(49, '22', 'ANAESTHESIA CHARGES', 'NA', 'NA', 'NA', 2500.00),
(50, '23', 'OT CHARGES', 'NA', 'NA', 'NA', 2000.00),
(51, '24', 'OT MEDICINE', 'NA', 'NA', 'NA', 3000.00),
(52, '25', 'OT ASSISTANT', 'NA', 'NA', 'NA', 2000.00),
(53, '26', 'BED CHARGES', 'NA', 'NA', 'NA', 2500.00),
(54, '35', 'NURSING CHARGES', 'NA', 'NA', 'NA', 1000.00),
(55, '36', 'MONITER CHARGES', 'NA', 'NA', 'NA', 500.00),
(56, '37', 'WARMER CHARGES', 'NA', 'NA', 'NA', 500.00),
(57, '38', 'INVESTIGATIONS (BIOPSY)', 'BIOPSY', 'NA', 'NA', 1000.00),
(58, '39', 'MEDICINE CHARGES+BLOOD COMPONET CHARGES', 'IPD', 'NA', 'NA', 4300.00),
(59, '40', 'MEDICINE CHARGES (DISCHARGE)', 'DISCHARGE', 'NA', 'NA', 3500.00),
(60, '41', 'FOODING', 'NA', 'NA', 'NA', 500.00),
(61, '42', 'MEDICINE CHARGES (IPD)', 'NA', 'NA', 'NA', 1500.00),
(62, '43', 'INVESTIGATIONS (BLOOD TEST)', 'NA', 'NA', 'NA', 1800.00),
(63, '44', 'IMPLANT', 'NA', 'NA ', 'NA ', 2000.00),
(64, '45', 'MEDICINE CHARGES [IPD+DIS]', 'NA', 'NA', 'NA', 2200.00),
(65, '46', 'X RAY ', 'NA', 'NA', 'NA', 500.00),
(66, '47', 'LAP MACHINE CHARGES', 'NA', 'NA', 'NA', 3000.00),
(67, 'SNH1', 'ADMISSION CHARGES', 'NA', 'NA', '', 300.00),
(68, 'SNH 002', 'DOCTOR CHARGES', 'N/A', 'N/A', '', 2000.00),
(69, 'SNH 003', 'DOCTOR CHARGES', 'N/A', 'N/A', '', 1000.00),
(70, 'C0101', 'Dressing Charges', '', '', '', 500.00),
(71, 'OT001', 'Surgeon Fee - Major Surgery', 'Surgeon Fee', 'Fixed', 'Fee for major surgical procedure', 5000.00),
(72, 'OT002', 'Surgeon Fee - Minor Surgery', 'Surgeon Fee', 'Fixed', 'Fee for minor surgical procedure', 2000.00),
(73, 'OT003', 'Assistant Surgeon Fee', 'Surgeon Fee', 'Fixed', 'Fee for assistant surgeon', 1500.00),
(74, 'OT004', 'Anesthesia - General', 'Anesthesia', 'Fixed', 'General anesthesia charge', 3000.00),
(75, 'OT005', 'Anesthesia - Spinal', 'Anesthesia', 'Fixed', 'Spinal anesthesia charge', 2500.00),
(76, 'OT006', 'Anesthetist Fee', 'Anesthesia', 'Fixed', 'Anesthetist professional fee', 2000.00),
(77, 'OT007', 'OT Room Charge - Major (Per Hour)', 'Room Charge', 'Per Hour', 'OT room charge for major surgery', 1200.00),
(78, 'OT008', 'OT Room Charge - Minor (Per Hour)', 'Room Charge', 'Per Hour', 'OT room charge for minor surgery', 800.00),
(79, 'OT009', 'OT Setup Charge', 'Service', 'Fixed', 'OT setup preparation charge', 1000.00),
(80, 'OT010', 'OT Sterilization Charge', 'Service', 'Fixed', 'Sterilization and cleaning of OT', 600.00),
(81, 'OT011', 'Surgical Gloves (Pair)', 'Consumable', 'Per Unit', 'Sterile surgical gloves', 100.00),
(82, 'OT012', 'Surgical Drapes Set', 'Consumable', 'Per Unit', 'Disposable surgical drapes set', 500.00),
(83, 'OT013', 'Sutures (Per Unit)', 'Consumable', 'Per Unit', 'Surgical sutures', 150.00),
(84, 'OT014', 'IV Set', 'Consumable', 'Per Unit', 'IV administration set', 80.00),
(85, 'OT015', 'Catheter Set', 'Consumable', 'Per Unit', 'Urinary catheter set', 200.00),
(86, 'OT016', 'Blood Transfusion Charge', 'Blood', 'Fixed', 'Blood transfusion service charge', 1200.00),
(87, 'OT017', 'Blood Cross Matching', 'Blood', 'Fixed', 'Blood compatibility test', 800.00),
(88, 'OT018', 'Antibiotic Injection', 'Medicine', 'Per Unit', 'Post-operative antibiotic injection', 250.00),
(89, 'OT019', 'Pain Relief Injection', 'Medicine', 'Per Unit', 'Pain management injection', 200.00),
(90, 'OT020', 'IV Fluids - NS', 'Medicine', 'Per Unit', 'Normal saline IV fluid', 150.00),
(91, 'OT021', 'OT Technician Charge', 'Service', 'Fixed', 'OT technician assistance fee', 1000.00),
(92, 'OT022', 'OT Nurse Charge', 'Service', 'Fixed', 'OT nursing staff charge', 1200.00),
(93, 'OT023', 'Recovery Room Charge', 'Room Charge', 'Per Day', 'Post surgery recovery room', 2000.00),
(94, 'OT024', 'Emergency OT Activation', 'Emergency', 'Fixed', 'Emergency surgery activation charge', 2500.00),
(95, 'OT025', 'Night Surgery Charge', 'Emergency', 'Fixed', 'Additional night surgery fee', 1500.00);

-- --------------------------------------------------------

--
-- Table structure for table `bl_hospital_expenses`
--

CREATE TABLE `bl_hospital_expenses` (
  `expenses_id` int(11) NOT NULL,
  `head_expenses_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `Sub_catogory` varchar(50) NOT NULL,
  `expenses_amount` decimal(10,2) NOT NULL,
  `expenses_remark` varchar(50) NOT NULL,
  `expense_date` datetime NOT NULL DEFAULT current_timestamp(),
  `status` varchar(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expenses_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `expenses_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bl_hospital_head_expenses`
--

CREATE TABLE `bl_hospital_head_expenses` (
  `head_expenses_id` int(11) NOT NULL,
  `head_expenses_name` varchar(100) NOT NULL,
  `expenses_remark` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bl_lab_charges`
--

CREATE TABLE `bl_lab_charges` (
  `id` int(11) NOT NULL,
  `billing_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `charge_date` date NOT NULL,
  `test_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `charge_amount` decimal(10,2) NOT NULL,
  `discount` decimal(5,2) DEFAULT 0.00,
  `final_amount` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bl_ot_advance_payments`
--

CREATE TABLE `bl_ot_advance_payments` (
  `ot_payment_id` int(11) NOT NULL,
  `ot_billing_id` int(11) NOT NULL,
  `advance_amount` decimal(10,2) NOT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `payment_time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bl_ot_billing`
--

CREATE TABLE `bl_ot_billing` (
  `ot_billing_id` int(11) NOT NULL,
  `description` text DEFAULT NULL,
  `bill_no` varchar(100) DEFAULT NULL,
  `patient_id` int(11) NOT NULL,
  `ot_id` int(11) DEFAULT NULL,
  `charge_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT 1,
  `unit_price` decimal(10,2) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `final_amount` decimal(10,0) DEFAULT NULL,
  `bill_status` enum('PENDING','SUCCESS','','') NOT NULL DEFAULT 'PENDING',
  `billing_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `added_by` int(11) DEFAULT NULL,
  `charge_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('ACTIVE','CANCELLED') DEFAULT 'ACTIVE'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bl_ot_billing`
--

INSERT INTO `bl_ot_billing` (`ot_billing_id`, `description`, `bill_no`, `patient_id`, `ot_id`, `charge_id`, `quantity`, `unit_price`, `total_amount`, `final_amount`, `bill_status`, `billing_date`, `added_by`, `charge_date`, `status`) VALUES
(1, '', 'OT-20260523-001\n', 27, NULL, 4, 1, 2000.00, 100.00, 100, 'SUCCESS', '2026-05-23 10:41:47', NULL, '2026-05-23 10:41:47', 'ACTIVE'),
(2, NULL, 'OT-20260523-002', 29, NULL, 4, 1, 4000.00, 4000.00, 4000, 'SUCCESS', '2026-05-25 06:55:57', 0, '2026-05-23 11:32:00', 'ACTIVE'),
(3, NULL, 'OT-20260525-003', 29, 1, 7, 1, 700.00, 700.00, 700, 'SUCCESS', '2026-05-25 06:55:57', NULL, '2026-05-23 11:45:00', 'ACTIVE'),
(4, '', 'OT-20260525-004', 24, 2, 4, 1, 4000.00, 4000.00, 4000, 'SUCCESS', '2026-05-23 12:00:00', NULL, '2026-05-23 12:00:00', 'ACTIVE'),
(5, '', 'OT-20260525-005', 34, 3, 4, 1, 4000.00, 4000.00, 4000, 'SUCCESS', '2026-05-25 05:33:00', NULL, '2026-05-25 05:33:00', 'ACTIVE'),
(6, '', 'OT-20260525-006', 34, 4, 7, 1, 700.00, 700.00, 700, 'SUCCESS', '2026-05-25 05:47:00', NULL, '2026-05-25 05:47:00', 'ACTIVE'),
(7, NULL, 'OT-20260525-006', 35, 5, 4, 1, 4000.00, 4000.00, NULL, 'SUCCESS', '2026-05-25 10:18:46', NULL, '2026-05-25 10:18:00', 'ACTIVE'),
(8, '', 'OT-20260525-007', 35, 7, 7, 1, 700.00, 700.00, 700, 'SUCCESS', '2026-05-25 10:41:00', NULL, '2026-05-25 10:41:00', 'ACTIVE');

-- --------------------------------------------------------

--
-- Table structure for table `bl_ot_charges`
--

CREATE TABLE `bl_ot_charges` (
  `charge_id` int(11) NOT NULL,
  `charge_code` varchar(50) NOT NULL,
  `charge_name` varchar(255) NOT NULL,
  `charge_type` varchar(100) DEFAULT NULL,
  `charge_condition` varchar(100) DEFAULT NULL,
  `charge_description` text DEFAULT NULL,
  `charge_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bl_ot_charges`
--

INSERT INTO `bl_ot_charges` (`charge_id`, `charge_code`, `charge_name`, `charge_type`, `charge_condition`, `charge_description`, `charge_amount`, `status`, `created_at`, `updated_at`) VALUES
(1, 'OT001', 'Surgeon Fee', 'Surgeon Fee', 'Fixed', 'Fee charged for primary surgeon during operation', 5000.00, 'ACTIVE', '2026-05-23 05:38:14', NULL),
(2, 'OT002', 'Assistant Surgeon Fee', 'Assistant', 'Fixed', 'Charges for assistant surgeon support during surgery', 2500.00, 'ACTIVE', '2026-05-23 05:42:57', NULL),
(3, 'OT003', 'Anesthesia Charge', 'Anesthesia', 'Fixed', 'Charges for assistant surgeon support during surgery', 2500.00, 'ACTIVE', '2026-05-23 05:43:58', NULL),
(4, 'OT004', 'OT Room Charge', 'OT Room', 'Per Hour', 'Operation theatre room usage charges per hour', 4000.00, 'ACTIVE', '2026-05-23 05:45:44', NULL),
(5, 'OT005', 'Emergency OT Charge', 'Emergency', 'Fixed', 'Additional emergency operation theatre handling charges', 3500.00, 'ACTIVE', '2026-05-23 05:46:32', NULL),
(6, 'OT006', 'Surgical Instrument Charge', 'Consumable', 'Per Unit', 'Charges for surgical instruments and equipment usage', 1500.00, 'ACTIVE', '2026-05-23 05:47:28', NULL),
(7, 'OT007', 'Dressing Charge', 'Service', 'Per Unit', 'Post operative dressing and wound care charges', 700.00, 'ACTIVE', '2026-05-23 05:50:10', NULL),
(8, 'OT008', 'Oxygen Support Charge', 'Service', 'Per Hour', 'Oxygen support provided during operation', 1200.00, 'ACTIVE', '2026-05-23 05:53:27', NULL),
(9, 'OT009', 'Monitor Charge', 'Equipment', 'Per Hour', 'Patient vital monitoring equipment usage charges', 1000.00, 'ACTIVE', '2026-05-23 05:54:23', NULL),
(10, 'OT010', 'Sterilization Charge', 'Service', 'Fixed', 'Charges for sterilization of OT instruments and environment', 800.00, 'ACTIVE', '2026-05-23 05:55:05', NULL),
(11, 'OT011', 'Disposable Kit Charge', 'Consumable', 'Per Unit', 'Charges for disposable OT kits and surgical items', 1800.00, 'ACTIVE', '2026-05-23 05:56:13', NULL),
(12, 'OT012', 'Recovery Room Charge', 'Room', 'Per Hour', 'Charges for post operation recovery room stay', 2000.00, 'ACTIVE', '2026-05-23 05:57:09', NULL),
(13, 'OT013', 'Nursing Assistance Charge', 'Nursing', 'Fixed', 'OT nursing staff assistance charges during surgery', 1500.00, 'ACTIVE', '2026-05-23 05:58:01', NULL),
(14, 'OT014', 'Suction Machine Charge', 'Equipment', 'Per Hour', 'Charges for suction machine usage in OT', 600.00, 'ACTIVE', '2026-05-23 06:00:01', NULL),
(15, 'OT015', 'Ventilator Support Charge', 'Equipment', 'Per Hour', 'Ventilator support provided during critical surgeries', 5000.00, 'ACTIVE', '2026-05-23 06:02:05', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bl_patient_charges`
--

CREATE TABLE `bl_patient_charges` (
  `charge_record_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `billing_id` int(11) NOT NULL,
  `charge_date` date NOT NULL,
  `charge_time` time NOT NULL,
  `charge_group` enum('OPD','IPD','OT') NOT NULL,
  `charge_name` varchar(255) NOT NULL,
  `charge_type` varchar(255) NOT NULL,
  `charge_condition` varchar(255) DEFAULT NULL,
  `charge_description` varchar(255) DEFAULT NULL,
  `mtimes` int(11) NOT NULL,
  `days` int(11) NOT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `charge_amount` decimal(10,2) NOT NULL,
  `discount` decimal(10,2) NOT NULL,
  `tax` decimal(10,2) NOT NULL,
  `final_amount` decimal(10,2) NOT NULL,
  `department` varchar(10) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bl_patient_charges`
--

INSERT INTO `bl_patient_charges` (`charge_record_id`, `patient_id`, `billing_id`, `charge_date`, `charge_time`, `charge_group`, `charge_name`, `charge_type`, `charge_condition`, `charge_description`, `mtimes`, `days`, `product_name`, `charge_amount`, `discount`, `tax`, `final_amount`, `department`, `created_at`) VALUES
(1, 1, 1, '2026-05-17', '21:45:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-17 21:47:18'),
(2, 1, 2, '2026-05-17', '00:00:00', 'OPD', 'Nursing Charges', '', '', '', 1, 1, NULL, 100.00, 0.00, 0.00, 100.00, '', '2026-05-17 21:47:40'),
(3, 1, 3, '2026-05-17', '00:00:00', 'OPD', 'Procedure Charges', 'LSCS', 'Specifiic Medical Condition', '', 1, 1, NULL, 200.00, 0.00, 0.00, 200.00, '', '2026-05-17 21:54:05'),
(4, 2, 4, '2026-05-17', '21:55:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-17 21:57:41'),
(5, 3, 5, '2026-05-17', '21:57:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-17 22:00:04'),
(7, 5, 7, '2026-05-17', '22:09:40', 'IPD', 'Bed Charges', 'AC CABIN', 'NA', '104', 1, 1, NULL, 1500.00, 0.00, 0.00, 1500.00, '5', '2026-05-17 22:09:40'),
(8, 5, 8, '2026-05-17', '00:00:00', 'IPD', 'Anaesthesia Charges', '', '', '', 1, 1, NULL, 100.00, 0.00, 0.00, 100.00, '', '2026-05-17 22:10:44'),
(10, 6, 11, '2026-05-18', '00:00:00', 'IPD', 'Nursing Charges', '', '', '', 1, 1, NULL, 100.00, 0.00, 0.00, 100.00, '', '2026-05-18 10:59:35'),
(15, 7, 16, '2026-05-18', '11:42:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-18 11:46:26'),
(16, 7, 17, '2026-05-18', '00:00:00', 'IPD', 'GENERAL CABIN - 102', 'GENERAL CABIN - 102', NULL, NULL, 0, 0, NULL, 0.00, 0.00, 0.00, 0.00, '', '2026-05-18 11:55:06'),
(17, 7, 18, '2026-05-18', '00:00:00', 'IPD', 'Nursing Charges', '', '', '', 1, 1, NULL, 100.00, 0.00, 0.00, 100.00, '', '2026-05-18 12:31:25'),
(19, 7, 20, '2026-05-18', '00:00:00', 'IPD', 'Procedure Charges', 'LSCS', 'Specifiic Medical Condition', '', 1, 1, NULL, 200.00, 0.00, 0.00, 200.00, '', '2026-05-18 13:23:28'),
(20, 7, 21, '2026-05-18', '00:00:00', 'IPD', 'MEDICINE CHARGES (DISCHARGE)', 'DISCHARGE', 'NA', 'NA', 1, 1, NULL, 3500.00, 0.00, 0.00, 3500.00, '', '2026-05-18 13:24:59'),
(21, 11, 22, '2026-05-18', '13:49:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-18 13:51:09'),
(22, 11, 23, '2026-05-18', '00:00:00', 'IPD', 'GENERAL CABIN - 102', 'GENERAL CABIN - 102', NULL, NULL, 0, 0, NULL, 900.00, 0.00, 0.00, 900.00, '', '2026-05-18 13:52:08'),
(23, 11, 22, '2026-05-18', '00:00:00', 'IPD', 'Bed Charge', 'Bed Charge', NULL, NULL, 0, 0, NULL, 900.00, 0.00, 0.00, 900.00, '', '2026-05-18 13:58:40'),
(24, 11, 22, '2026-05-18', '00:00:00', 'IPD', 'Bed Charge', 'Bed Charge', NULL, NULL, 0, 0, NULL, 900.00, 0.00, 0.00, 900.00, '', '2026-05-18 13:59:13'),
(25, 11, 22, '2026-05-18', '00:00:00', 'IPD', 'Bed Charge', 'Bed Charge', NULL, NULL, 0, 0, NULL, 900.00, 0.00, 0.00, 900.00, '', '2026-05-18 14:01:25'),
(26, 18, 29, '2026-05-19', '14:30:44', 'IPD', 'Bed Charges', 'MALE WARD', 'NA', '1 C', 1, 1, NULL, 900.00, 0.00, 0.00, 900.00, '5', '2026-05-19 14:30:44'),
(27, 18, 30, '2026-05-19', '00:00:00', 'IPD', 'Procedure Charges', 'LSCS', 'Specifiic Medical Condition', '', 1, 2, NULL, 200.00, 0.00, 0.00, 400.00, '', '2026-05-19 14:31:25'),
(28, 19, 31, '2026-05-20', '09:10:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-20 09:11:57'),
(29, 17, 32, '2026-05-20', '00:00:00', 'IPD', 'Nursing Charges', '', '', '', 1, 1, NULL, 100.00, 0.00, 0.00, 100.00, '', '2026-05-20 09:51:59'),
(30, 20, 33, '2026-05-20', '10:06:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-20 10:07:43'),
(31, 21, 34, '2026-05-20', '10:32:11', 'IPD', 'Bed Charges', 'General Bed', 'NA', '2C', 1, 1, NULL, 500.00, 0.00, 0.00, 500.00, '5', '2026-05-20 10:32:11'),
(32, 22, 35, '2026-05-20', '13:35:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-20 13:40:05'),
(33, 22, 36, '2026-05-20', '00:00:00', 'IPD', 'GENERAL CABIN - 3', 'GENERAL CABIN - 3', NULL, NULL, 0, 0, NULL, 900.00, 0.00, 0.00, 900.00, '', '2026-05-20 13:45:29'),
(34, 23, 37, '2026-05-21', '11:48:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-21 11:50:11'),
(35, 24, 38, '2026-05-21', '12:19:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 800.00, 0.00, 0.00, 800.00, '', '2026-05-21 12:20:26'),
(36, 25, 39, '2026-05-21', '12:46:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 1200.00, 0.00, 0.00, 1200.00, '', '2026-05-21 12:48:18'),
(37, 26, 41, '2026-05-21', '00:00:00', 'IPD', 'Nursing Charges', '', '', '', 1, 3, NULL, 100.00, 0.00, 0.00, 300.00, '', '2026-05-21 13:44:04'),
(38, 26, 42, '2026-05-21', '00:00:00', 'IPD', 'Procedure Charges', 'LSCS', 'Specifiic Medical Condition', '', 1, 3, NULL, 200.00, 0.00, 0.00, 600.00, '', '2026-05-21 13:45:05'),
(39, 24, 43, '2026-05-21', '00:00:00', 'OPD', 'NURSING CHARGES', 'NA', 'NA', 'NA', 1, 1, NULL, 1000.00, 0.00, 0.00, 1000.00, '', '2026-05-21 15:49:16'),
(40, 24, 43, '2026-05-21', '00:00:00', 'OPD', 'Dressing Charges', '', '', '', 1, 1, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-21 15:49:16'),
(41, 22, 45, '2026-05-22', '00:00:00', 'IPD', 'Nursing Charges', '', '', '', 1, 1, NULL, 100.00, 0.00, 0.00, 100.00, '', '2026-05-22 11:10:22'),
(42, 22, 46, '2026-05-22', '00:00:00', 'IPD', 'Procedure Charges', 'LSCS', 'Specifiic Medical Condition', '', 1, 1, NULL, 200.00, 0.00, 0.00, 200.00, '', '2026-05-22 11:15:37'),
(43, 28, 47, '2026-05-22', '11:23:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-22 11:24:22'),
(44, 28, 48, '2026-05-22', '00:00:00', 'OPD', 'Nursing Charges', '', '', '', 1, 1, NULL, 100.00, 0.00, 0.00, 100.00, '', '2026-05-22 11:25:18'),
(47, 28, 51, '2026-05-22', '00:00:00', 'OPD', 'Nursing Charges', '', '', '', 1, 1, NULL, 100.00, 0.00, 0.00, 100.00, '', '2026-05-22 11:36:06'),
(48, 29, 52, '2026-05-22', '11:50:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-22 12:05:55'),
(49, 29, 53, '2026-05-22', '00:00:00', 'OPD', 'Procedure Charges', 'LSCS', 'Specifiic Medical Condition', '', 1, 1, NULL, 200.00, 0.00, 0.00, 200.00, '', '2026-05-22 12:06:13'),
(50, 30, 54, '2026-05-22', '13:34:21', 'IPD', 'Bed Charges', 'GENERAL CABIN', 'NA', '102', 1, 3, NULL, 900.00, 0.00, 0.00, 2700.00, '5', '2026-05-22 13:34:21'),
(51, 30, 55, '2026-05-22', '00:00:00', 'IPD', 'Procedure Charges', 'LSCS', 'Specifiic Medical Condition', '', 1, 1, NULL, 200.00, 0.00, 0.00, 200.00, '', '2026-05-22 13:36:35'),
(52, 22, 56, '2026-05-22', '00:00:00', 'IPD', 'Nursing Charges', '', '', '', 1, 1, NULL, 100.00, 0.00, 0.00, 100.00, '', '2026-05-22 15:31:38'),
(53, 29, 57, '2026-05-22', '00:00:00', 'IPD', 'GENERAL BED - 12', 'GENERAL BED - 12', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-22 16:27:40'),
(54, 29, 58, '2026-05-22', '00:00:00', 'IPD', 'Nursing Charges', '', '', '', 1, 1, NULL, 100.00, 0.00, 0.00, 100.00, '', '2026-05-22 16:29:48'),
(55, 31, 59, '2026-05-23', '15:58:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-23 15:59:09'),
(56, 32, 60, '2026-05-23', '16:07:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-23 16:08:00'),
(57, 33, 61, '2026-05-23', '16:18:18', 'IPD', 'Bed Charges', 'GENERAL CABIN', 'NA', '103', 1, 1, NULL, 900.00, 0.00, 0.00, 900.00, '7', '2026-05-23 16:18:18'),
(58, 35, 63, '2026-05-25', '15:42:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-25 15:47:35'),
(59, 34, 64, '2026-05-25', '00:00:00', 'IPD', 'Surgeon Fee', 'Surgeon Fee', 'Fixed', 'Fee charged for primary surgeon during operation', 1, 1, NULL, 5000.00, 0.00, 0.00, 5000.00, '', '2026-05-25 16:32:54'),
(60, 34, 65, '2026-05-25', '00:00:00', 'OPD', 'Anesthesia Charge', 'Anesthesia', 'Fixed', 'Charges for assistant surgeon support during surgery', 1, 1, NULL, 2500.00, 0.00, 0.00, 2500.00, '', '2026-05-25 16:37:12'),
(61, 36, 66, '2026-05-25', '16:44:00', 'OPD', 'Registration Fee', 'Registration Fee', NULL, NULL, 0, 0, NULL, 500.00, 0.00, 0.00, 500.00, '', '2026-05-25 16:45:06'),
(62, 34, 67, '2026-05-25', '00:00:00', 'OPD', 'Nursing Charges', '', '', '', 1, 1, NULL, 100.00, 0.00, 0.00, 100.00, '', '2026-05-25 16:58:44');

-- --------------------------------------------------------

--
-- Table structure for table `bl_pharma_charges`
--

CREATE TABLE `bl_pharma_charges` (
  `id` int(11) NOT NULL,
  `billing_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `charge_date` date NOT NULL,
  `medicine_name` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `unit_price` decimal(10,2) NOT NULL,
  `discount` decimal(5,2) DEFAULT 0.00,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cabins`
--

CREATE TABLE `cabins` (
  `cabin_id` int(11) NOT NULL,
  `cabin_number` varchar(11) NOT NULL,
  `floor_number` varchar(20) NOT NULL,
  `building_number` int(11) NOT NULL DEFAULT 1,
  `category` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `inventory` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `occupancy` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cabins`
--

INSERT INTO `cabins` (`cabin_id`, `cabin_number`, `floor_number`, `building_number`, `category`, `price`, `description`, `image`, `inventory`, `created_at`, `occupancy`) VALUES
(2, '1C', 'First', 1, 'General Bed', 500.00, NULL, NULL, 1, '2026-01-21 09:05:29', 0),
(3, '101', 'Ground', 1, 'GENERAL CABIN', 900.00, NULL, NULL, 1, '2026-01-21 09:05:29', 0),
(4, '1', 'First', 1, 'General Bed', 0.00, NULL, NULL, 1, '2026-01-21 09:05:29', 0),
(6, '103', 'Ground', 1, 'GENERAL CABIN', 900.00, NULL, NULL, 1, '2026-01-21 09:05:29', 0),
(7, '102', 'Ground', 1, 'GENERAL CABIN', 900.00, NULL, NULL, 1, '2026-01-21 09:05:29', 0),
(8, '5', 'First', 1, 'GENERAL BED', 0.00, NULL, NULL, 1, '2026-01-21 09:05:29', 0),
(9, '3', 'First', 1, 'GENERAL BED', 0.00, NULL, NULL, 1, '2026-01-21 09:05:29', 0),
(10, '3 C', 'First', 1, 'GENERAL BED', 500.00, NULL, NULL, 1, '2026-01-21 09:05:29', 0),
(11, '4', 'First', 1, 'GENERAL BED', 0.00, NULL, NULL, 1, '2026-01-21 09:05:29', 0),
(12, '4 C', 'First', 1, 'GENERAL BED', 500.00, NULL, NULL, 1, '2026-01-21 09:05:29', 0),
(13, '5 C', 'First', 1, 'General Bed', 500.00, NULL, NULL, 1, '2026-01-21 09:05:29', 0),
(31, '2C', 'First', 1, 'General Bed', 500.00, NULL, NULL, 1, '2026-02-27 14:01:26', NULL),
(32, '2', 'First', 1, 'GENERAL BED', 0.00, NULL, NULL, 1, '2026-03-03 12:55:12', NULL),
(33, '104', 'Ground', 1, 'AC CABIN', 1500.00, NULL, NULL, 1, '2026-03-03 12:57:13', NULL),
(34, '6', 'First', 1, 'GENERAL BED', 0.00, NULL, NULL, 1, '2026-03-03 13:07:15', NULL),
(35, '6 C', 'First', 1, 'GENERAL BED', 500.00, NULL, NULL, 1, '2026-03-03 13:07:38', NULL),
(36, '1', 'First', 1, 'MALE WARD', 0.00, NULL, NULL, 1, '2026-03-03 13:08:20', NULL),
(37, '2', 'First', 1, 'MALE WARD', 0.00, NULL, NULL, 1, '2026-03-03 13:08:48', NULL),
(38, '1 C', 'First', 1, 'MALE WARD', 500.00, NULL, NULL, 1, '2026-03-03 13:14:27', NULL),
(39, '2', 'First', 1, 'MALE WARD', 0.00, NULL, NULL, 1, '2026-03-03 13:14:45', NULL),
(40, '2 C', 'First', 1, 'MALE WARD', 500.00, NULL, NULL, 1, '2026-03-03 13:15:01', NULL),
(41, '1', 'First', 1, 'FEMALE WARD', 0.00, NULL, NULL, 1, '2026-03-03 13:15:45', NULL),
(42, '1 C', 'First', 1, 'FEMALE WARD', 500.00, NULL, NULL, 1, '2026-03-03 13:15:57', NULL),
(43, '2', 'First', 1, 'FEMALE WARD', 0.00, NULL, NULL, 1, '2026-03-03 13:16:09', NULL),
(44, '2 C', 'First', 1, 'FEMALE WARD', 500.00, NULL, NULL, 1, '2026-03-03 13:16:21', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `completed_lab_reports`
--

CREATE TABLE `completed_lab_reports` (
  `patient_id` int(11) NOT NULL,
  `patient_name` varchar(255) DEFAULT NULL,
  `registration_no` varchar(200) DEFAULT NULL,
  `test_name` varchar(100) DEFAULT NULL,
  `test_price` float DEFAULT NULL,
  `test_result` varchar(255) DEFAULT NULL,
  `test_unit` varchar(50) DEFAULT NULL,
  `upper_range` float DEFAULT NULL,
  `lower_range` float DEFAULT NULL,
  `package_id` int(11) DEFAULT NULL,
  `package_name` varchar(255) DEFAULT NULL,
  `package_price` decimal(10,2) DEFAULT NULL,
  `report_id` int(11) DEFAULT NULL,
  `report_status` enum('PENDING','COMPLETED') DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `completed_xray_reports`
--

CREATE TABLE `completed_xray_reports` (
  `patient_id` int(11) NOT NULL,
  `patient_name` varchar(255) DEFAULT NULL,
  `registration_no` varchar(200) DEFAULT NULL,
  `test_name` varchar(100) DEFAULT NULL,
  `test_price` float DEFAULT NULL,
  `test_result` varchar(255) DEFAULT NULL,
  `test_unit` varchar(50) DEFAULT NULL,
  `upper_range` float DEFAULT NULL,
  `lower_range` float DEFAULT NULL,
  `package_id` int(11) DEFAULT NULL,
  `package_name` varchar(255) DEFAULT NULL,
  `package_price` decimal(10,2) DEFAULT NULL,
  `report_id` int(11) DEFAULT NULL,
  `report_status` enum('PENDING','COMPLETED') DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ctscan_bill`
--

CREATE TABLE `ctscan_bill` (
  `ctscan_bill_id` int(11) NOT NULL,
  `payment_status` enum('PENDING','SUCCESS') NOT NULL DEFAULT 'PENDING',
  `billing_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `billing_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `amount` decimal(10,2) NOT NULL,
  `additional_charges` decimal(10,2) DEFAULT 0.00,
  `discount` decimal(10,2) DEFAULT 0.00,
  `patient_id` int(11) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ctscan_list`
--

CREATE TABLE `ctscan_list` (
  `ctscan_id` int(11) NOT NULL,
  `ctscan_name` varchar(100) NOT NULL,
  `price` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ctscan_patients`
--

CREATE TABLE `ctscan_patients` (
  `patient_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `age` int(11) NOT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `registration_date_time` datetime NOT NULL DEFAULT current_timestamp(),
  `status` enum('ctscan','DISCHARGE') NOT NULL DEFAULT 'ctscan',
  `created_at` datetime DEFAULT current_timestamp(),
  `doctor_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ctscan_prescription`
--

CREATE TABLE `ctscan_prescription` (
  `prescription_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `prescription_date` datetime DEFAULT current_timestamp(),
  `remarks` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `prescription_status` enum('DELIVERED','PENDING') NOT NULL DEFAULT 'PENDING',
  `send_ctscan` enum('SEND','NOT-SEND') NOT NULL DEFAULT 'SEND'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ctscan_prescription`
--

INSERT INTO `ctscan_prescription` (`prescription_id`, `patient_id`, `doctor_id`, `prescription_date`, `remarks`, `created_at`, `updated_at`, `prescription_status`, `send_ctscan`) VALUES
(1, 9, 4, '2026-04-17 12:40:00', '', '2026-04-17 12:40:40', '2026-04-17 12:40:40', 'PENDING', 'SEND');

-- --------------------------------------------------------

--
-- Table structure for table `ctscan_prescription_items`
--

CREATE TABLE `ctscan_prescription_items` (
  `item_id` int(11) NOT NULL,
  `prescription_id` int(11) NOT NULL,
  `ctscan_id` int(11) NOT NULL,
  `ctscan_name` varchar(255) NOT NULL,
  `item_type` enum('ctscan') NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ctscan_report_bills`
--

CREATE TABLE `ctscan_report_bills` (
  `bill_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `bill_status` enum('PENDING','SUCCESS') NOT NULL DEFAULT 'PENDING',
  `bill_date` datetime NOT NULL DEFAULT current_timestamp(),
  `payment_method` enum('CASH','UPI') DEFAULT NULL,
  `payment_id` varchar(255) DEFAULT NULL,
  `total_amount` float NOT NULL,
  `due_amount` float NOT NULL,
  `paid_amount` float NOT NULL,
  `discount` float DEFAULT 0,
  `additional_charges` float DEFAULT 0,
  `gst` float DEFAULT 0,
  `final_amount` float NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ctscan_report_items`
--

CREATE TABLE `ctscan_report_items` (
  `item_id` int(11) NOT NULL,
  `bill_id` int(11) NOT NULL,
  `item_result` enum('PENDING','SUCCESS') NOT NULL DEFAULT 'PENDING',
  `item_type` enum('ctscan') NOT NULL,
  `item_id_ref` int(11) NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `price` float NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ctscan_results`
--

CREATE TABLE `ctscan_results` (
  `result_id` int(11) NOT NULL,
  `report_items_id` int(11) NOT NULL,
  `ctscan_id` int(11) NOT NULL,
  `value` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `department_id` int(11) NOT NULL,
  `department_name` varchar(150) NOT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`department_id`, `department_name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'O & G', 'Active', '2025-12-24 05:56:52', '2025-12-30 05:58:02'),
(2, 'NEUROSURGEON', 'Active', '2025-12-24 05:57:03', NULL),
(3, 'GASTROENTEROLOGY', 'Active', '2025-12-24 05:57:14', NULL),
(4, 'DENTAL', 'Inactive', '2025-12-24 05:57:23', '2025-12-24 07:24:26'),
(5, 'GENERAL SURGERY', 'Active', '2025-12-24 05:57:32', NULL),
(6, 'DERMATOLOGIST', 'Active', '2025-12-24 05:57:42', NULL),
(7, 'GENERAL MEDICINE', 'Active', '2025-12-24 05:57:57', NULL),
(8, 'ENT', 'Active', '2025-12-24 05:58:06', NULL),
(9, 'UROLOGY', 'Active', '2025-12-24 05:58:19', NULL),
(10, 'ORTHOPEDIC', 'Inactive', '2025-12-24 05:58:33', '2025-12-24 07:22:08'),
(14, 'ORTHO', 'Active', '2026-02-20 13:29:14', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `discharge_prescription`
--

CREATE TABLE `discharge_prescription` (
  `discharge_pres_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `procedure_details` varchar(550) NOT NULL,
  `remarks` varchar(100) NOT NULL,
  `advices` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `discharge_prescription`
--

INSERT INTO `discharge_prescription` (`discharge_pres_id`, `patient_id`, `procedure_details`, `remarks`, `advices`, `created_at`) VALUES
(4, 47, 'ENDOMETRIAL BIOSPY', 'OK', '[\"MAINTAIN HYGINE\",\"EAT HIGH FIBER FOOD\",\"USE STERILISE PAD\"]', '2026-02-26 22:21:55'),
(5, 46, 'GHVFHJVB', 'OK', '[\"VGHV\",\"JHVHJ\",\"HJVHJ\"]', '2026-02-27 19:29:10'),
(6, 51, 'EXCISION OF FIBROADENOMA UNDER LA', 'OK', '[\"ALTERNATE DAY DRESSING\",\"KEEP CLEAN YOURSELF\",\"EAT PROTEIN FOOD\"]', '2026-03-01 13:56:37'),
(7, 63, 'VOMITING STABLE', 'OK', '[]', '2026-03-03 19:19:46'),
(8, 98, 'CYST EXCISION', 'OK', '[\"BETADN MOUTH WASH 3 TIMES IN A DAY\"]', '2026-03-03 21:51:52'),
(9, 52, 'LSCS', 'OK', '[\"USE DRESHIN OINTMENT \",\"EAT PROTINE FOOD\"]', '2026-03-04 17:52:47'),
(10, 108, 'MEDICINE', 'OK', '[\"TAKE LIGHT FOOD\",\"DRINK MUCH WATER\"]', '2026-03-05 17:48:20'),
(11, 122, 'medcication', 'ok', '[]', '2026-03-06 21:58:00'),
(12, 115, 'resuturing', 'ok', '[\"USE DRESHIN OINTMENT \",\"EAT PROTINE FOOD\"]', '2026-03-06 22:01:54'),
(13, 124, 'medcication', 'ok', '[]', '2026-03-06 22:04:59'),
(14, 67, 'medcication', 'ok', '[]', '2026-03-07 08:45:15'),
(15, 102, 'hernioplasty under sa', 'ok', '[\"USE DRESHIN OINTMENT \",\"EAT PROTINE FOOD\"]', '2026-03-07 08:51:08'),
(16, 22, 'RESUTURING OF WOUNDS UNDER LA', 'OK', '[\"USE DRESHIN OINTMENT \",\"EAT PROTINE FOOD\"]', '2026-03-07 08:57:02'),
(17, 100, 'LAP CHOLYCETECTOMY UNDER GA', 'OK', '[\"USE DRESHIN OINTMENT \",\"EAT PROTINE FOOD\"]', '2026-03-07 09:10:36'),
(18, 118, 'LSCS', 'OK', '[\"USE DRESHIN OINTMENT \",\"EAT PROTINE FOOD\"]', '2026-03-07 09:13:49'),
(19, 125, 'medcication', 'OK', '[\"EAT PROTINE FOOD\",\"DRINK MUCH WATER\"]', '2026-03-08 14:29:26'),
(20, 113, 'ANEMIA', 'OK', '[\"EAT PROTINE FOOD\"]', '2026-03-08 14:31:19'),
(21, 114, 'LSCS', 'ok', '[\"USE DRESHIN OINTMENT \",\"EAT PROTINE FOOD\"]', '2026-03-09 12:24:28'),
(22, 6, 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investigations including blood tests were performed. The patient was treated with intravenous fluids and antibiotics. The patient responded well and is stable at the time of discharge.', 'Additional Remarks:\r\nThe patient is advised proper wound care and to avoid heavy physical activity. ', '[\"Bed Rest\",\"Take Medicine On time\",\"Next checkup after 3 month\"]', '2026-04-16 15:53:03'),
(23, 7, 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investigations including blood tests were performed. The patient was treated with intravenous fluids and antibiotics. The patient responded well and is stable at the time of discharge.', 'The patient is advised proper wound care and to avoid heavy physical activity. Follow-up visit is ad', '[\"Bed Rest\",\"Take Medicine On time\",\"Next checkup after 3 month\"]', '2026-04-16 19:58:20'),
(24, 11, 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investigations including blood tests were performed. The patient was treated with intravenous fluids and antibiotics. The patient responded well and is stable at the time of discharge.', 'vfdghjyukyu', '[\"Bed Rest\",\"Take Medicine On time\",\"Next checkup after 3 month\"]', '2026-05-09 11:33:47'),
(25, 7, 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investigations including blood tests were performed. The patient was treated with intravenous fluids and antibiotics. The patient responded well and is stable at the time of discharge.', ',nlkml;,;', '[\"Bed Rest\",\"Take Medicine On time\",\"Next checkup after 3 month\"]', '2026-05-14 18:14:22'),
(26, 11, 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investigations including blood tests were performed. The patient was treated with intravenous fluids and antibiotics. The patient responded well and is stable at the time of discharge.', 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investi', '[\"Bed Rest\",\"Take Medicine On time\",\"Next checkup after 3 month\"]', '2026-05-15 13:41:32'),
(27, 4, 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investigations including blood tests were performed. The patient was treated with intravenous fluids and antibiotics. The patient responded well and is stable at the time of discharge.', 'procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investi', '[\"Bed Rest\",\"Take Medicine On time\",\"Next checkup after 3 month\"]', '2026-05-15 17:10:08'),
(28, 11, 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investigations including blood tests were performed. The patient was treated with intravenous fluids and antibiotics. The patient responded well and is stable at the time of discharge.', 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investi', '[\"Bed Rest\",\"Take Medicine On time\",\"Next checkup after 3 month\"]', '2026-05-18 14:03:00'),
(29, 20, 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investigations including blood tests were performed. The patient was treated with intravenous fluids and antibiotics. The patient responded well and is stable at the time of discharge.', 'The patient was admitted with complaints of fever and weakness. Necessary investigations including b', '[\"Bed Rest\",\"Take Medicine On time\",\"Next checkup after 3 month\"]', '2026-05-20 12:58:26'),
(30, 25, 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investigations including blood tests were performed. The patient was treated with intravenous fluids and antibiotics. The patient responded well and is stable at the time of discharge.', 'kj', '[\"Bed Rest\",\"Take Medicine On time\",\"Next checkup after 3 month\"]', '2026-05-21 16:12:46'),
(31, 28, 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investigations including blood tests were performed. The patient was treated with intravenous fluids and antibiotics. The patient responded well and is stable at the time of discharge.', 'jbjkk', '[\"Bed Rest\",\"Take Medicine On time\",\"Next checkup after 3 month\"]', '2026-05-22 17:15:49'),
(32, 31, 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investigations including blood tests were performed. The patient was treated with intravenous fluids and antibiotics. The patient responded well and is stable at the time of discharge.', 'iojiou', '[\"Bed Rest\",\"Take Medicine On time\",\"Next checkup after 3 month\"]', '2026-05-23 16:08:59'),
(33, 34, 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investigations including blood tests were performed. The patient was treated with intravenous fluids and antibiotics. The patient responded well and is stable at the time of discharge.', 'Procedure Details: The patient was admitted with complaints of fever and weakness. Necessary investi', '[\"Bed Rest\",\"Take Medicine On time\",\"Next checkup after 3 month\"]', '2026-05-25 17:13:51');

-- --------------------------------------------------------

--
-- Table structure for table `doctors`
--

CREATE TABLE `doctors` (
  `doctor_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `department` varchar(1000) DEFAULT NULL,
  `2nd_department` varchar(100) NOT NULL,
  `designation` varchar(100) NOT NULL,
  `2nd_designation` varchar(1000) NOT NULL,
  `registration_no` varchar(100) DEFAULT NULL,
  `phone` varchar(100) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `signature` varchar(100) DEFAULT NULL,
  `name` varchar(50) NOT NULL,
  `fees` int(11) NOT NULL DEFAULT 200,
  `is_deleted` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctors`
--

INSERT INTO `doctors` (`doctor_id`, `user_id`, `department`, `2nd_department`, `designation`, `2nd_designation`, `registration_no`, `phone`, `image`, `signature`, `name`, `fees`, `is_deleted`) VALUES
(1, NULL, 'Cardiologist', '', '', '', 'DOC005', '09777133303', NULL, '', 'Dr Tapaswini Gouda', 200, 1),
(2, NULL, 'MS(ORTHO)', '', '', '', '17752/2011', '', NULL, '', 'Dr. JITENDRA SARANGI', 200, 0),
(3, NULL, 'GENERAL SURGERY', '', '', '', '20727(OCMR)', '', NULL, '', 'Dr. DEEPAK KUMAR DAS', 200, 0),
(4, NULL, 'MEDICINE', '', '', '', '25558', '', NULL, '', 'Dr. KAMAL PRADHAN', 200, 0),
(5, NULL, 'ANAESTHESIA', '', '', '', '17941', '', NULL, '', 'Dr. BISWARANJAN ROUT', 200, 0),
(6, NULL, 'GENERAL PHYSICIAN', '', '', '', '26546/2021', '', NULL, '', 'DR. HARAPRASAD PARIDA', 200, 0),
(7, 25, 'GENERAL SURGERY', '', '', '', '7061', '', NULL, '', 'Dr. BIJAY KUMAR KHUNTIA', 200, 0),
(8, NULL, 'MS(SURGERY)', '', '', '', '21747/2016', '', NULL, '', 'Dr. SUVASIS SAMAL', 200, 0),
(9, 24, 'MD,(O&G)', '', '', '', '23384/2018', '', NULL, '', 'Dr. ARPITA DASH', 200, 0),
(10, NULL, 'MBBS,MD,(O&G)', '', '', '', '15361/04', 'N/A', NULL, '', 'Dr. SUSHREE JAGADEB', 200, 0),
(11, NULL, 'MBBS,MD,PEDIATRICS', '', '', '', '23639/2018', '', NULL, '', 'Dr. NANDITA BARIK', 200, 0),
(12, NULL, 'M.D,(PEDIATRICS)', '', '', '', '9001', '', NULL, '', 'Dr. SANTOSH KUMAR SWAIN', 200, 0),
(13, NULL, '', '', '', '', '', '', NULL, '', 'SAI AROGYAM NURSING HOME', 200, 0),
(14, NULL, 'gffgfddf', '', '', '', 'C/3767', '54677965', NULL, '69cf6aec798d5_about2.jpg', 'dsggdfgf', 200, 0),
(15, NULL, 'sffdfdfd', '', '', '', '3223', '122134345', NULL, '69cf7690e03b2_about2.jpg', 'ssss', 200, 0),
(16, NULL, 'General Medicine', '', '', '', 'C/3767', '9437110145', NULL, '69d5efdbc9200_1772709334_aurobindo.png', 'Krishna', 200, 0);

-- --------------------------------------------------------

--
-- Table structure for table `doctor_checkups`
--

CREATE TABLE `doctor_checkups` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `chief_complaint` text DEFAULT NULL,
  `diagnosis` text DEFAULT NULL,
  `prescription` text DEFAULT NULL,
  `bp` varchar(20) DEFAULT NULL,
  `pulse` varchar(20) DEFAULT NULL,
  `weight` varchar(20) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `past_medical_status` varchar(20) DEFAULT NULL,
  `past_medical_detail` text DEFAULT NULL,
  `past_surgical_status` varchar(20) DEFAULT NULL,
  `past_surgical_detail` text DEFAULT NULL,
  `drug_allergy` varchar(10) DEFAULT NULL,
  `allergy_detail` text DEFAULT NULL,
  `clinical_finding` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doctor_commissions`
--

CREATE TABLE `doctor_commissions` (
  `commission_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `lab_test` varchar(255) NOT NULL,
  `commission_amount` decimal(10,2) NOT NULL,
  `commission_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL,
  `emp_name` varchar(100) NOT NULL,
  `emp_code` varchar(100) NOT NULL,
  `designation` varchar(100) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `joining_date` date NOT NULL,
  `leave_date` date DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `gender` varchar(150) DEFAULT NULL,
  `blood_group` varchar(5) DEFAULT NULL,
  `contact` varchar(150) DEFAULT NULL,
  `mail` varchar(150) DEFAULT NULL,
  `guardian_number` varchar(15) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `aadhar_no` varchar(20) DEFAULT NULL,
  `guardian_name` varchar(20) DEFAULT NULL,
  `relationship` varchar(20) DEFAULT NULL,
  `marital_status` varchar(20) NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `basic_pay` decimal(10,2) NOT NULL,
  `special_allowance` decimal(10,2) NOT NULL,
  `other_allowance` decimal(10,2) NOT NULL,
  `bonus` decimal(10,2) NOT NULL,
  `total_salary` decimal(10,2) NOT NULL,
  `salary_paid` decimal(10,2) DEFAULT NULL,
  `salary_unpaid` decimal(10,2) DEFAULT NULL,
  `days_present` int(11) DEFAULT NULL,
  `signature` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `RoleId` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employee_id`, `emp_name`, `emp_code`, `designation`, `department`, `joining_date`, `leave_date`, `dob`, `gender`, `blood_group`, `contact`, `mail`, `guardian_number`, `address`, `aadhar_no`, `guardian_name`, `relationship`, `marital_status`, `status`, `basic_pay`, `special_allowance`, `other_allowance`, `bonus`, `total_salary`, `salary_paid`, `salary_unpaid`, `days_present`, `signature`, `created_at`, `RoleId`) VALUES
(1, 'Tanusree', 'EMP0014', 'Pharmacist', 'Pharmacy', '2026-04-08', NULL, '1997-09-20', 'Female', 'O+', '9332819707', NULL, NULL, 'No.1 govt.colony Malda', '9655401456123', 'BulbulBasu Choudhury', 'Mother', 'Single', 'active', 0.00, 0.00, 0.00, 0.00, 0.00, NULL, NULL, NULL, NULL, '2026-04-08 10:13:21', 0);

-- --------------------------------------------------------

--
-- Table structure for table `emp_attendance`
--

CREATE TABLE `emp_attendance` (
  `attendance_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `attendance_date` date NOT NULL,
  `status` enum('present','absent','late','holiday','leave') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emp_salary`
--

CREATE TABLE `emp_salary` (
  `salary_id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `payment_date` date NOT NULL,
  `salary_month` varchar(20) NOT NULL,
  `basic_pay` decimal(10,2) DEFAULT NULL,
  `special_allowance` decimal(10,2) DEFAULT NULL,
  `other_allowance` decimal(10,2) DEFAULT NULL,
  `bonus_amount` decimal(10,2) DEFAULT NULL,
  `total_salary` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `employee_type` enum('doctor','staff') NOT NULL,
  `epf` decimal(10,2) DEFAULT 0.00,
  `esi` decimal(10,2) DEFAULT 0.00,
  `professional_tax` decimal(10,2) DEFAULT 0.00,
  `other_deductions` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `holidays`
--

CREATE TABLE `holidays` (
  `id` int(11) NOT NULL,
  `holiday_name` varchar(255) NOT NULL,
  `holiday_date` date NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hospital_final_bills`
--

CREATE TABLE `hospital_final_bills` (
  `source` varchar(16) DEFAULT NULL,
  `billing_date` datetime DEFAULT NULL,
  `billing_time` varchar(100) DEFAULT NULL,
  `income` double DEFAULT NULL,
  `patient_name` varchar(255) DEFAULT NULL,
  `registration_no` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hospital_patients_inctscan`
--

CREATE TABLE `hospital_patients_inctscan` (
  `inctscan_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `prescription_id` int(11) NOT NULL,
  `ctscan_patient_id` int(11) NOT NULL,
  `billing_amount` decimal(10,2) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hospital_patients_inlab`
--

CREATE TABLE `hospital_patients_inlab` (
  `inlab_id` int(11) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `prescription_id` int(11) DEFAULT NULL,
  `lab_patient_id` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hospital_patients_inlab`
--

INSERT INTO `hospital_patients_inlab` (`inlab_id`, `patient_id`, `prescription_id`, `lab_patient_id`, `created_at`, `updated_at`) VALUES
(1, 3, 1, NULL, '2026-05-18 14:05:29', '2026-05-18 14:05:29'),
(2, 2, 2, NULL, '2026-05-18 14:10:29', '2026-05-18 14:10:29'),
(3, 7, 4, NULL, '2026-05-18 15:09:53', '2026-05-18 15:09:53'),
(4, NULL, NULL, 1, '2026-05-18 15:10:35', '2026-05-18 15:10:35'),
(5, 2, 5, NULL, '2026-05-19 10:50:12', '2026-05-19 10:50:12'),
(6, 13, 6, NULL, '2026-05-19 15:08:30', '2026-05-19 15:08:30'),
(7, 18, 7, NULL, '2026-05-19 15:18:02', '2026-05-19 15:18:02'),
(8, 22, 8, NULL, '2026-05-20 13:40:34', '2026-05-20 13:40:34');

-- --------------------------------------------------------

--
-- Table structure for table `hospital_patients_inpharma`
--

CREATE TABLE `hospital_patients_inpharma` (
  `inpharma_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `prescription_id` int(11) NOT NULL,
  `sales_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hospital_patients_inxray`
--

CREATE TABLE `hospital_patients_inxray` (
  `inxray_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `prescription_id` int(11) NOT NULL,
  `xray_patient_id` int(11) NOT NULL,
  `billing_amount` decimal(10,2) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lab_bill`
--

CREATE TABLE `lab_bill` (
  `lab_bill_id` int(11) NOT NULL,
  `payment_status` enum('PENDING','SUCCESS') NOT NULL DEFAULT 'PENDING',
  `billing_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `billing_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `amount` decimal(10,2) NOT NULL,
  `additional_charges` decimal(10,2) DEFAULT 0.00,
  `discount` decimal(10,2) DEFAULT 0.00,
  `patient_id` int(11) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lab_packages`
--

CREATE TABLE `lab_packages` (
  `package_id` int(11) NOT NULL,
  `package_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` float NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_packages`
--

INSERT INTO `lab_packages` (`package_id`, `package_name`, `description`, `price`, `created_at`) VALUES
(5, 'KIDNEY FUNCTION TEST(KFT)', 'The kidneys, located in the retroperitoncal space in the abdomen, are vital for patient health. They process several hundred liters of fluid a day and remove around two liter of waste products from the bloodstream. The volume of fluid that passes through the kidneys each minute in closely linked to cardiac output. The kidneys maintain the body\'s balance of water and concentration of minerals such as sodium, potasium and phosphorus in blood and remove west by-products from the blood after digestion, muscle activity and exposure to chemicals or medications.They also produce renine which helps regulate blood pressure, and produce erythropoientin which stimulates red blood cell production, and active form of vitamin D, needed for bone health.', 500, '2024-11-26 19:00:44'),
(8, 'LIVER FUNCTION TEST', '<div><strong>Alanine Aminotransferase (ALT)</strong> is an enzyme found in river and kidney cells ALT has created energy for liver cells damaged lever cells release ALT into the blood strim, which can elevate ALT levels in the blood.</div>\r\n\r\n<div><strong>Aspartate Aminotransferase (AST)</strong> is an enzyme in the liver and muscles that help metabolism amino acid. Similarly to ALT, elevated AST levels may be as sign of liver damage or lever disease.</div>\r\n\r\n<div><strong>Alkaline Phosphate (ALP)</strong> is an enzyme present in the blood. ALP contributes to vital bodily functions, such as applying nutrients to the liver, promoting bone growth and metabolising fat in the intestines.</div>\r\n\r\n<div><strong>Gamma Glutamyl Transpeptidase (GGT)</strong> is an enzyme that occures primary in the liver, but it also present in the kidney, pancreas, gallbladder and spleen. Higher than normal concentration of GGTP in the blood may indicate alcohol-related liver damage. Elevated GGTP level can also increase the risk of developing certain type of cancer.</div>\r\n\r\n<div><strong>Bilirubin</strong> is a waste product that forms when the liver breaks down red blood cells. Bilirubin exist the body as bile in stool. High level of bilirubin can cause jaundice- a condition in which the skin and whites of the eye turn yellow- and may indicate leave damage.</div>\r\n\r\n<div><strong>Albumin</strong> is a protein that the liver produces. The liver releases a albumin into the bloodstream. where it has fight infections and transport vitamins, hormones and enzymes throughout the body. Liver damage can cause abnormally low albumin levels.</div>\r\n', 1200, '2024-11-29 13:45:32'),
(9, 'HbA1c', '', 1500, '2024-11-29 16:31:53'),
(10, 'COMPLETE BLOOD COUNT(CBC)', '', 1000, '2024-11-29 17:25:12'),
(11, 'LIPID PROFILE', '<div class=\"discription-table\">The National Cholesterol Eduation program\'s third Adult Treatment Panel (ATPIII) has issued its recommendations on evaluating and treating lipid disorders for primary and secondary.</div>\r\n    <table border=\"1\" class=\"discription-table w-75\">\r\n        <thead>\r\n          <tr>\r\n            <th>NCEP Recommendations</th>\r\n            <th>Cholesterol Total (mg/dL)</th>\r\n            <th>Triglycerides (mg/dL)</th>\r\n            <th>HDL Cholesterol (mg/dL)</th>\r\n            <th>LDL Cholesterol (mg/dL)</th>\r\n            <th>Non-HDL Cholesterol (mg/dL)</th>\r\n          </tr>\r\n        </thead>\r\n        <tbody>\r\n          <tr>\r\n            <td>Optimal</td>\r\n            <td>Adult: &lt; 200<br>Children: &lt; 170</td>\r\n            <td>&lt; 150</td>\r\n            <td>40–59</td>\r\n            <td>Adult: &lt; 100<br>Children: &lt; 110</td>\r\n            <td>&lt; 130</td>\r\n          </tr>\r\n          <tr>\r\n            <td>Above Optimal</td>\r\n            <td>—</td>\r\n            <td>—</td>\r\n            <td>—</td>\r\n            <td>100–129</td>\r\n            <td>130–159</td>\r\n          </tr>\r\n          <tr>\r\n            <td>Borderline High</td>\r\n            <td>Adult: 200–239<br>Children: 171–199</td>\r\n            <td>150–199</td>\r\n            <td>—</td>\r\n            <td>Adult: 130–159<br>Children: 111–129</td>\r\n            <td>160–189</td>\r\n          </tr>\r\n          <tr>\r\n            <td>High</td>\r\n            <td>Adult: &gt;= 240<br>Children: &gt;= 200</td>\r\n            <td>200–499</td>\r\n            <td>&gt;= 60</td>\r\n            <td>Adult: 160–189<br>Children: &gt;= 130</td>\r\n            <td>190–219</td>\r\n          </tr>\r\n          <tr>\r\n            <td>Very High</td>\r\n            <td>—</td>\r\n            <td>&gt;= 500</td>\r\n            <td>—</td>\r\n            <td>&gt;= 190</td>\r\n            <td>&gt;= 220</td>\r\n          </tr>\r\n        </tbody>\r\n      </table>\r\n      <div class=\"discription-table\"><strong>Note:</strong> LDL cholesterol cannot be calculated if triglycerides &gt;= 400 mg/dL (Friedewald\'s formula). Calculated values not provided for LDL and VLDL.</div>', 1300, '2024-11-30 12:48:21'),
(12, 'INVESTIGATION REPORT ON URINE', 'QUALITATIVE', 855, '2024-12-05 11:18:08'),
(13, 'INVESTIGATION REPORT ON STOOL', 'QUALITATIVE', 1600, '2024-12-05 18:45:22'),
(15, 'Hemorrhoids', '', 15000, '2025-11-14 16:25:41'),
(16, 'BTCT (Bleeding Time & Clotting Time)', 'BTCT is a screening test used to assess the blood’s ability to stop bleeding and form clots.\r\nBleeding Time evaluates platelet function, while Clotting Time measures the blood coagulation process.\r\nIt is commonly performed before surgery or in patients with abnormal bleeding tendencies.', 300, '2026-03-02 12:39:21'),
(17, 'RFT (Renal Function Test)', 'RFT is a group of blood tests used to assess kidney function and electrolyte balance. It evaluates how effectively the kidneys filter waste products and maintain fluid and mineral balance in the body.', 500, '2026-03-02 12:45:34'),
(18, 'Thyroid Full Profile', 'Thyroid Full Profile is a panel of blood tests used to assess overall thyroid gland function. It helps diagnose and monitor thyroid disorders such as hypothyroidism and hyperthyroidism.', 600, '2026-03-02 18:09:54'),
(19, 'C19 (COVID-19 Test)', 'C19 test is used to detect infection caused by SARS-CoV-2 virus, responsible for COVID-19. It helps in early diagnosis, screening, and infection control.', 1300, '2026-03-02 18:15:49'),
(20, 'C19 (COVID-19 Test)', '', 1300, '2026-03-02 18:15:49'),
(21, 'Urine R/M (Routine & Microscopy)', 'Urine R/M is a routine urine examination that evaluates the physical, chemical, and microscopic properties of urine. It helps in detecting urinary tract infections (UTIs), kidney disorders, diabetes, and other metabolic conditions.', 150, '2026-03-02 18:22:19');

-- --------------------------------------------------------

--
-- Table structure for table `lab_package_tests`
--

CREATE TABLE `lab_package_tests` (
  `id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `test_id` int(11) NOT NULL,
  `dependency_formula` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_package_tests`
--

INSERT INTO `lab_package_tests` (`id`, `package_id`, `test_id`, `dependency_formula`) VALUES
(113, 10, 34, ''),
(114, 10, 35, ''),
(115, 10, 36, ''),
(116, 10, 37, ''),
(117, 10, 38, ''),
(118, 10, 39, ''),
(119, 10, 40, '{39}/100000*{34}'),
(120, 10, 63, ''),
(121, 10, 41, '{39}/100000*{35}'),
(122, 10, 42, ''),
(123, 10, 43, ''),
(124, 10, 44, ''),
(125, 10, 45, ''),
(126, 10, 46, ''),
(127, 10, 47, ''),
(128, 10, 48, ''),
(129, 10, 68, ''),
(130, 10, 49, ''),
(131, 10, 50, ''),
(132, 10, 51, ''),
(133, 10, 52, ''),
(134, 10, 69, ''),
(135, 9, 66, ''),
(136, 9, 67, '{66}*28.7-46.7'),
(149, 5, 12, ''),
(150, 5, 13, '{12}/2.14'),
(151, 5, 14, ''),
(152, 5, 15, '{12}/{14}'),
(153, 5, 16, '{13}/{14}'),
(154, 5, 17, ''),
(155, 5, 18, ''),
(156, 5, 19, ''),
(157, 5, 20, ''),
(158, 5, 21, ''),
(159, 8, 22, ''),
(160, 8, 23, ''),
(161, 8, 24, '{22}-{23}'),
(162, 8, 25, ''),
(163, 8, 26, ''),
(164, 8, 27, ''),
(165, 8, 28, '{26}/{27}'),
(166, 8, 29, ''),
(167, 8, 30, ''),
(168, 8, 31, ''),
(169, 8, 32, '{30}-{31}'),
(170, 8, 33, '{31}/{32}'),
(262, 12, 71, ''),
(263, 12, 72, ''),
(264, 12, 73, ''),
(265, 12, 74, ''),
(266, 12, 75, ''),
(267, 12, 76, ''),
(268, 12, 77, ''),
(269, 12, 78, ''),
(270, 12, 79, ''),
(271, 12, 80, ''),
(272, 12, 81, ''),
(273, 12, 82, ''),
(274, 12, 83, ''),
(275, 12, 84, ''),
(276, 12, 85, ''),
(277, 13, 86, ''),
(278, 13, 88, ''),
(279, 13, 87, ''),
(280, 13, 89, ''),
(281, 13, 90, ''),
(282, 13, 91, ''),
(283, 13, 92, ''),
(284, 13, 93, ''),
(285, 13, 94, ''),
(286, 13, 95, ''),
(287, 13, 96, ''),
(288, 13, 97, ''),
(289, 13, 98, ''),
(290, 13, 99, ''),
(291, 13, 100, ''),
(292, 13, 101, ''),
(293, 13, 102, ''),
(294, 13, 103, ''),
(324, 11, 53, ''),
(325, 11, 55, ''),
(326, 11, 54, ''),
(327, 11, 56, '{53}-{57}-{54}'),
(328, 11, 57, '{55}/5'),
(329, 11, 70, '{53}-{54}'),
(330, 11, 58, '{53}/{54}'),
(331, 11, 59, '{56}/{54}'),
(339, 15, 130, ''),
(340, 15, 131, ''),
(341, 15, 124, ''),
(342, 15, 42, ''),
(343, 15, 124, ''),
(344, 15, 210, ''),
(345, 15, 60, ''),
(346, 15, 12, ''),
(347, 15, 13, ''),
(348, 15, 14, ''),
(349, 15, 15, ''),
(350, 15, 16, ''),
(351, 15, 17, ''),
(352, 15, 18, ''),
(353, 15, 19, ''),
(354, 15, 20, ''),
(355, 15, 21, ''),
(356, 15, 22, ''),
(357, 15, 23, ''),
(358, 15, 24, ''),
(359, 15, 25, ''),
(360, 15, 28, ''),
(361, 15, 29, ''),
(362, 15, 30, ''),
(363, 15, 31, ''),
(364, 15, 32, ''),
(365, 15, 33, ''),
(366, 16, 273, ''),
(367, 16, 274, ''),
(368, 17, 12, ''),
(369, 17, 14, ''),
(370, 17, 214, ''),
(371, 17, 19, ''),
(372, 17, 20, ''),
(373, 17, 21, ''),
(374, 18, 178, ''),
(375, 18, 178, ''),
(376, 18, 161, ''),
(379, 20, 276, ''),
(380, 20, 277, ''),
(381, 19, 276, ''),
(382, 19, 277, ''),
(383, 21, 278, ''),
(384, 21, 279, ''),
(385, 21, 280, ''),
(386, 21, 281, ''),
(387, 21, 282, ''),
(388, 21, 283, ''),
(389, 21, 284, '');

-- --------------------------------------------------------

--
-- Table structure for table `lab_patients`
--

CREATE TABLE `lab_patients` (
  `patient_id` int(11) NOT NULL,
  `registration_no` varchar(100) DEFAULT NULL,
  `Unique_id` varchar(50) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `age` int(11) NOT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `registration_date_time` datetime NOT NULL DEFAULT current_timestamp(),
  `UHDC` varchar(255) DEFAULT NULL,
  `status` enum('LAB','DISCHARGE') NOT NULL DEFAULT 'LAB',
  `created_at` datetime DEFAULT current_timestamp(),
  `doctor_id` int(11) DEFAULT NULL,
  `refer_by` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_patients`
--

INSERT INTO `lab_patients` (`patient_id`, `registration_no`, `Unique_id`, `name`, `age`, `gender`, `phone`, `address`, `registration_date_time`, `UHDC`, `status`, `created_at`, `doctor_id`, `refer_by`, `email`) VALUES
(1, 'LAB-260518001', 'SAI-LAB-260518-001', 'Nimai Das', 47, 'Male', '09830440684', 'Neli Nagar Colony\r\nRamlal Bazar Near Classic Bag store', '2026-05-18 15:10:00', 'SAI-LAB-260518-001', 'LAB', '2026-05-18 15:10:35', 5, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `lab_prescription`
--

CREATE TABLE `lab_prescription` (
  `prescription_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `prescription_date` datetime DEFAULT current_timestamp(),
  `remarks` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `prescription_status` enum('DELIVERED','PENDING') NOT NULL DEFAULT 'PENDING',
  `send_lab` enum('SEND','NOT-SEND') NOT NULL DEFAULT 'SEND'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_prescription`
--

INSERT INTO `lab_prescription` (`prescription_id`, `patient_id`, `doctor_id`, `prescription_date`, `remarks`, `created_at`, `updated_at`, `prescription_status`, `send_lab`) VALUES
(1, 3, 8, '2026-05-18 14:05:00', '', '2026-05-18 14:05:24', '2026-05-18 14:05:29', 'DELIVERED', 'SEND'),
(2, 2, 10, '2026-05-18 14:09:00', '', '2026-05-18 14:09:38', '2026-05-18 14:10:29', 'DELIVERED', 'SEND'),
(3, 2, 10, '2026-05-18 14:10:00', '', '2026-05-18 14:10:18', '2026-05-18 14:37:56', 'DELIVERED', 'SEND'),
(4, 7, 4, '2026-05-18 14:39:00', '', '2026-05-18 14:39:29', '2026-05-18 15:09:53', 'DELIVERED', 'SEND'),
(5, 2, 10, '2026-05-19 10:49:00', '', '2026-05-19 10:50:06', '2026-05-19 10:50:12', 'DELIVERED', 'SEND'),
(6, 13, 7, '2026-05-19 15:07:00', '', '2026-05-19 15:08:19', '2026-05-19 15:08:30', 'DELIVERED', 'SEND'),
(7, 18, 3, '2026-05-19 15:17:00', '', '2026-05-19 15:17:53', '2026-05-19 15:18:02', 'DELIVERED', 'SEND'),
(8, 22, 6, '2026-05-20 13:40:00', '', '2026-05-20 13:40:29', '2026-05-20 13:40:34', 'DELIVERED', 'SEND');

-- --------------------------------------------------------

--
-- Table structure for table `lab_prescription_items`
--

CREATE TABLE `lab_prescription_items` (
  `item_id` int(11) NOT NULL,
  `prescription_id` int(11) NOT NULL,
  `test_id` int(11) NOT NULL,
  `test_name` varchar(255) NOT NULL,
  `item_type` enum('Test','Package') NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_prescription_items`
--

INSERT INTO `lab_prescription_items` (`item_id`, `prescription_id`, `test_id`, `test_name`, `item_type`, `created_at`, `updated_at`) VALUES
(1, 1, 41, 'Absolute Eosinophil Count', 'Test', '2026-05-18 14:05:24', '2026-05-18 14:05:24'),
(2, 1, 16, 'BTCT (Bleeding Time & Clotting Time)', 'Package', '2026-05-18 14:05:24', '2026-05-18 14:05:24'),
(3, 2, 11, 'LIPID PROFILE', 'Package', '2026-05-18 14:09:38', '2026-05-18 14:09:38'),
(4, 2, 19, 'C19 (COVID-19 Test)', 'Package', '2026-05-18 14:09:38', '2026-05-18 14:09:38'),
(5, 3, 11, 'LIPID PROFILE', 'Package', '2026-05-18 14:10:18', '2026-05-18 14:10:18'),
(6, 3, 19, 'C19 (COVID-19 Test)', 'Package', '2026-05-18 14:10:18', '2026-05-18 14:10:18'),
(7, 4, 41, 'Absolute Eosinophil Count', 'Test', '2026-05-18 14:39:29', '2026-05-18 14:39:29'),
(8, 4, 10, 'COMPLETE BLOOD COUNT(CBC)', 'Package', '2026-05-18 14:39:29', '2026-05-18 14:39:29'),
(9, 5, 13, 'INVESTIGATION REPORT ON STOOL', 'Package', '2026-05-19 10:50:06', '2026-05-19 10:50:06'),
(10, 6, 41, 'Absolute Eosinophil Count', 'Test', '2026-05-19 15:08:19', '2026-05-19 15:08:19'),
(11, 6, 5, 'KIDNEY FUNCTION TEST(KFT)', 'Package', '2026-05-19 15:08:19', '2026-05-19 15:08:19'),
(12, 7, 11, 'LIPID PROFILE', 'Package', '2026-05-19 15:17:53', '2026-05-19 15:17:53'),
(13, 8, 11, 'LIPID PROFILE', 'Package', '2026-05-20 13:40:29', '2026-05-20 13:40:29'),
(14, 8, 15, 'Hemorrhoids', 'Package', '2026-05-20 13:40:29', '2026-05-20 13:40:29');

-- --------------------------------------------------------

--
-- Table structure for table `lab_report`
--

CREATE TABLE `lab_report` (
  `report_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `test_id` int(11) DEFAULT NULL,
  `package_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `remark` text DEFAULT NULL,
  `report_status` enum('PENDING','COMPLETED') NOT NULL DEFAULT 'PENDING',
  `report_image` text NOT NULL,
  `bill_generated` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lab_report_bills`
--

CREATE TABLE `lab_report_bills` (
  `bill_id` int(11) NOT NULL,
  `patient_type` enum('DIRECT','HOSPITAL') NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `lab_patient_id` int(11) DEFAULT NULL,
  `bill_status` enum('PENDING','SUCCESS') NOT NULL DEFAULT 'PENDING',
  `bill_date` datetime NOT NULL DEFAULT current_timestamp(),
  `total_amount` float NOT NULL,
  `discount` float DEFAULT 0,
  `additional_charges` float DEFAULT 0,
  `gst` float DEFAULT 0,
  `final_amount` float NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `advance_payment` float DEFAULT 0,
  `gst_amount` float DEFAULT 0,
  `bill_no` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_report_bills`
--

INSERT INTO `lab_report_bills` (`bill_id`, `patient_type`, `patient_id`, `lab_patient_id`, `bill_status`, `bill_date`, `total_amount`, `discount`, `additional_charges`, `gst`, `final_amount`, `created_at`, `updated_at`, `advance_payment`, `gst_amount`, `bill_no`) VALUES
(1, 'HOSPITAL', 3, NULL, 'SUCCESS', '2026-05-18 14:05:29', 400, 0, 0, 0, 400, '2026-05-18 14:05:29', '2026-05-18 08:35:29', 0, 0, NULL),
(2, 'HOSPITAL', 2, NULL, 'SUCCESS', '2026-05-18 14:10:29', 2600, 0, 0, 0, 2600, '2026-05-18 14:10:29', '2026-05-18 08:40:29', 0, 0, NULL),
(3, 'HOSPITAL', 7, NULL, 'SUCCESS', '2026-05-18 15:09:53', 1100, 0, 0, 0, 1100, '2026-05-18 15:09:53', '2026-05-18 09:39:53', 0, 0, NULL),
(4, 'DIRECT', NULL, 1, 'SUCCESS', '2026-05-18 15:10:42', 1955, 0, 0, 0, 1955, '2026-05-18 15:10:42', '2026-05-18 09:40:42', 0, 0, NULL),
(5, 'HOSPITAL', 2, NULL, 'SUCCESS', '2026-05-19 10:50:12', 1600, 0, 0, 0, 1600, '2026-05-19 10:50:12', '2026-05-19 05:20:12', 0, 0, NULL),
(6, 'HOSPITAL', 13, NULL, 'PENDING', '2026-05-19 15:08:30', 600, 0, 0, 0, 600, '2026-05-19 15:08:30', '2026-05-19 09:38:30', 0, 0, NULL),
(7, 'HOSPITAL', 18, NULL, 'SUCCESS', '2026-05-19 15:18:02', 1300, 0, 0, 0, 1300, '2026-05-19 15:18:02', '2026-05-19 09:48:02', 0, 0, NULL),
(8, 'HOSPITAL', 22, NULL, 'SUCCESS', '2026-05-20 13:40:34', 16300, 0, 0, 0, 16300, '2026-05-20 13:40:34', '2026-05-20 08:10:34', 0, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `lab_report_items`
--

CREATE TABLE `lab_report_items` (
  `item_id` int(11) NOT NULL,
  `bill_id` int(11) NOT NULL,
  `item_result` enum('PENDING','SUCCESS') NOT NULL DEFAULT 'PENDING',
  `item_type` enum('test','package') NOT NULL,
  `item_id_ref` int(11) NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `price` float NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_report_items`
--

INSERT INTO `lab_report_items` (`item_id`, `bill_id`, `item_result`, `item_type`, `item_id_ref`, `item_name`, `price`, `created_at`) VALUES
(1, 1, 'SUCCESS', 'test', 41, 'Absolute Eosinophil Count', 100, '2026-05-18 14:05:29'),
(2, 1, 'SUCCESS', 'package', 16, 'BTCT (Bleeding Time & Clotting Time)', 300, '2026-05-18 14:05:29'),
(3, 2, 'PENDING', 'package', 11, 'LIPID PROFILE', 1300, '2026-05-18 14:10:29'),
(4, 2, 'PENDING', 'package', 19, 'C19 (COVID-19 Test)', 1300, '2026-05-18 14:10:29'),
(5, 3, 'PENDING', 'test', 41, 'Absolute Eosinophil Count', 100, '2026-05-18 15:09:53'),
(6, 3, 'PENDING', 'package', 10, 'COMPLETE BLOOD COUNT(CBC)', 1000, '2026-05-18 15:09:53'),
(7, 4, 'PENDING', 'test', 27, 'Alanine Transaminase (SGPT)', 100, '2026-05-18 15:10:42'),
(8, 4, 'PENDING', 'package', 10, 'COMPLETE BLOOD COUNT(CBC)', 1000, '2026-05-18 15:10:42'),
(9, 4, 'PENDING', 'package', 12, 'INVESTIGATION REPORT ON URINE', 855, '2026-05-18 15:10:42'),
(10, 5, 'PENDING', 'package', 13, 'INVESTIGATION REPORT ON STOOL', 1600, '2026-05-19 10:50:12'),
(11, 6, 'PENDING', 'test', 41, 'Absolute Eosinophil Count', 100, '2026-05-19 15:08:30'),
(12, 6, 'PENDING', 'package', 5, 'KIDNEY FUNCTION TEST(KFT)', 500, '2026-05-19 15:08:30'),
(13, 7, 'SUCCESS', 'package', 11, 'LIPID PROFILE', 1300, '2026-05-19 15:18:02'),
(14, 8, 'SUCCESS', 'package', 11, 'LIPID PROFILE', 1300, '2026-05-20 13:40:34'),
(15, 8, 'SUCCESS', 'package', 15, 'Hemorrhoids', 15000, '2026-05-20 13:40:34');

-- --------------------------------------------------------

--
-- Table structure for table `lab_report_result`
--

CREATE TABLE `lab_report_result` (
  `report_result_id` int(11) NOT NULL,
  `report_id` int(11) NOT NULL,
  `test_id` int(11) NOT NULL,
  `test_result` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lab_tests`
--

CREATE TABLE `lab_tests` (
  `test_id` int(11) NOT NULL,
  `test_name` varchar(100) NOT NULL,
  `test_unit` varchar(50) DEFAULT NULL,
  `lower_range` varchar(112) DEFAULT NULL,
  `upper_range` varchar(112) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `method` varchar(100) DEFAULT NULL,
  `price` float NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_tests`
--

INSERT INTO `lab_tests` (`test_id`, `test_name`, `test_unit`, `lower_range`, `upper_range`, `description`, `method`, `price`, `created_at`) VALUES
(12, 'Urea', 'mg/dl', '14', '50', '', 'Urease GLDH', 200, '2024-11-29 13:51:25'),
(13, 'Blood Urea Nitrogen (BUN)', 'mg/dl', '7.94', '20.07', NULL, 'Calculated', 100, '2024-11-26 18:10:31'),
(14, 'Creatinine-Serum', 'mg/dl', '0.6', '1.18', NULL, 'Enzymatic', 100, '2024-11-26 18:10:31'),
(15, 'Urea/Sr.Creatinine Ratio', 'Ratio', '0', '51', '', 'Calculated', 100, '2024-11-26 18:10:31'),
(16, 'BUN/Sr.Creatinine Ratio', 'Ratio', '9.1', '23.1', NULL, 'Calculated', 100, '2024-11-26 18:10:31'),
(17, 'Uric Acid-Urease PAP', 'mg/dl', '3.4', '7.1', '', 'Urease PAP', 100, '2024-11-26 18:10:31'),
(18, 'Calcium-Photometry', 'mg/dl', '8.8', '10.6', NULL, 'Photometry', 100, '2024-11-26 18:10:31'),
(19, 'Sodium-ISE Direct', 'mmol/L', '136', '145', NULL, 'ISE Direct', 100, '2024-11-26 18:10:31'),
(20, 'Potassium-ISE Direct', 'mmol/L', '3.5', '5.1', NULL, 'ISE Direct', 100, '2024-11-26 18:10:31'),
(21, 'Chloride-ISE Direct', 'mmol/L', '98', '107', NULL, 'ISE Direct', 100, '2024-11-26 18:10:31'),
(22, 'Bilirubin - Total', 'mg/dl', '0.3', '1.2', NULL, 'TAB', 100, '2024-11-26 18:10:31'),
(23, 'Bilirubin - Direct', 'mg/dl', '0', '0.3', NULL, 'Diazo', 100, '2024-11-26 18:10:31'),
(24, 'Bilirubin (Indirect)', 'mg/dl', '0', '0.9', NULL, 'Calculated', 100, '2024-11-26 18:10:31'),
(25, 'Alkaline Phosphate', 'U/L', '45', '129', NULL, 'IFCC', 100, '2024-11-26 18:10:31'),
(26, 'Aspartate Aminotransferase (SGOT)', 'U/L', '0', '35', NULL, 'IFCC', 100, '2024-11-26 18:10:31'),
(27, 'Alanine Transaminase (SGPT)', 'U/L', '0', '45', NULL, 'IFCC', 100, '2024-11-26 18:10:31'),
(28, 'SGOT/SGPT Ratio', 'Ratio', '0', '2', NULL, 'Calculated', 100, '2024-11-26 18:10:31'),
(29, 'Gamma Glutamyl Transferase (GGT)', 'U/L', '0', '55', NULL, 'Szasz', 100, '2024-11-26 18:10:31'),
(30, 'Protein - Total', 'gm/dl', '5.7', '8.2', NULL, 'Biuret', 100, '2024-11-26 18:10:31'),
(31, 'Albumin - Serum', 'gm/dl', '3.2', '4.8', NULL, 'BCG', 100, '2024-11-26 18:10:31'),
(32, 'Serum Globulin', 'gm/dl', '2.3', '3.5', NULL, 'Calculated', 100, '2024-11-26 18:10:31'),
(33, 'Serum Alb/Globulin Ratio', 'Ratio', '0.9', '2', NULL, 'Calculated', 100, '2024-11-26 18:10:31'),
(34, 'Neutrophils', '%', '50', '70', NULL, '__', 100, '2024-11-26 18:10:31'),
(35, 'Eosinophils', '%', '1', '6', NULL, '__', 100, '2024-11-26 18:10:31'),
(36, 'Basophils', '%', '0', '1', NULL, '__', 100, '2024-11-26 18:10:31'),
(37, 'Lymphocytes', '%', '20', '40', NULL, '__', 100, '2024-11-26 18:10:31'),
(38, 'Monocytes', '%', '1', '8', NULL, '__', 100, '2024-11-26 18:10:31'),
(39, 'White Blood Cell', 'cells/cu.mm', '4000', '10000', NULL, '__', 100, '2024-11-26 18:10:31'),
(40, 'Absolute Neutrophil Count', '10³/μL', '2', '7', NULL, '__', 100, '2024-11-26 18:10:31'),
(41, 'Absolute Eosinophil Count', '10³/μL', '0', '0.5', NULL, '__', 100, '2024-11-26 18:10:31'),
(42, 'Hemoglobin', 'g/dl', '12', '15', NULL, '__', 100, '2024-11-26 18:10:31'),
(43, 'Red Blood Cell Count', 'mil/cu.mm', '3.5', '6', NULL, '__', 100, '2024-11-26 18:10:31'),
(44, 'Hematocrit', '%', '37', '54', NULL, '__', 100, '2024-11-26 18:10:31'),
(45, 'Mean Corpuscular Volume', 'fL', '80', '100', NULL, '__', 100, '2024-11-26 18:10:31'),
(46, 'Mean Corpuscular Hemoglobin', 'pg', '27', '34', NULL, '__', 100, '2024-11-26 18:10:31'),
(47, 'Mean Corpuscular Hb Concen.', 'g/dl', '32', '36', NULL, '__', 100, '2024-11-26 18:10:31'),
(48, 'Red Cell Distribution Width', '%', '11.6', '16', NULL, '__', 100, '2024-11-26 18:10:31'),
(49, 'Platelet Count', '10³/μL', '150', '420', NULL, '__', 100, '2024-11-26 18:10:31'),
(50, 'Mean Platelet Volume', 'fL', '6.5', '12', NULL, '__', 100, '2024-11-26 18:10:31'),
(51, 'Platelet Distribution Width', '%', '9', '17', NULL, '__', 100, '2024-11-26 18:10:31'),
(52, 'Procalcitonin (PCT)', 'ng/ml', '0', '0.25', NULL, '__', 100, '2024-11-26 18:10:31'),
(53, 'Total Cholesterol', 'mg/dl', '240', '200', NULL, '__', 100, '2024-11-26 18:10:31'),
(54, 'HDL Cholesterol', 'mg/dl', '40', '35', NULL, '__', 100, '2024-11-26 18:10:31'),
(55, 'Triglycerides TGL', 'mg/dl', '500', '150', '', '__', 100, '2024-11-26 18:10:31'),
(56, 'LDL Cholesterol', 'mg/dl', '100', '190', NULL, '__', 100, '2024-11-26 18:10:31'),
(57, 'VLDL Cholesterol', 'mg/dl', '5', '40', NULL, '__', 100, '2024-11-26 18:10:31'),
(58, 'TC/HDL Cholesterol Ratio', 'mg/dl', '3', '5', NULL, '__', 100, '2024-11-26 18:10:31'),
(59, 'LDL/HDL Cholesterol Ratio', 'mg/dl', '1.5', '3.5', NULL, '__', 100, '2024-11-26 18:10:31'),
(60, 'FBS', 'mg/dl', '70', '99', 'FBS measures the blood glucose level after 8–10 hours of fasting. It is used for screening, diagnosing, and monitoring diabetes mellitus and evaluating overall glucose metabolism.', 'PAP', 100, '2024-11-26 18:10:31'),
(61, 'PPBS', 'mg/dl', '70', '140', 'PPBS measures the blood glucose level 2 hours after a meal. It helps assess how efficiently the body regulates blood sugar following food intake and is commonly used for diagnosing and monitoring diabetes mellitus.', 'PAP', 100, '2024-11-26 18:10:31'),
(62, 'Blood test', '__', '10', '8', NULL, 'hematology', 500, '2024-11-26 18:10:31'),
(63, 'Absolute Lymphocytes Count', '__', '0', '2.82', NULL, '__', 100, '2024-11-26 18:10:31'),
(66, 'HbA1c', '%', '0', '6.5', 'Non Diabetic: <5.7<br>Pre Diabetic: 5.7 - 6.4<br>Diabetic: >=6.5', '', 100, '2024-11-29 14:19:47'),
(67, 'Average Blood Glucose', 'mg/dl', '120', '90', 'Good Control: 90-120mg/dl <br>Fair Control: 121-150 mg/dl <br>U.S.F. control: 151-180 mg/dl <br>Poor Control: >180', 'Calculated', 100, '2024-11-29 14:22:07'),
(68, 'RDW-SD', '%', '12', '15', '', '', 100, '2024-11-29 16:46:37'),
(69, 'P-LCR', '%', '15', '35', '', '', 100, '2024-11-29 16:49:36'),
(70, 'Non HDL Cholesterol', '%', '0', '4', '', '__', 100, '2024-11-30 12:50:59'),
(71, 'PHYSICAL: Quantity', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(72, 'PHYSICAL: Color', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(73, 'PHYSICAL: Appearance', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(74, 'PHYSICAL: Odur', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(75, 'CHEMICAL: Reaction', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(76, 'CHEMICAL: Sugar', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(77, 'CHEMICAL: Albumin', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(78, 'MICROSCOPIC: Epithelial Cells', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(79, 'MICROSCOPIC: Leucocytes', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(80, 'MICROSCOPIC: R.B.Cs', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(81, 'MICROSCOPIC: Cast', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(82, 'MICROSCOPIC: Crystal', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(83, 'MICROSCOPIC: Yeast cell.', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(84, 'MICROSCOPIC: Bact', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(85, 'MICROSCOPIC: Others', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(86, 'PHYSICAL: Consistency', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(87, 'PHYSICAL: Mucus', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(88, 'PHYSICAL: Reaction', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(89, 'PHYSICAL: Frank Blood', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(90, 'MICROSCOPIC: Ova of H.W.', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(91, 'MICROSCOPIC: Ova of E.V.', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(92, 'MICROSCOPIC: Ova of R.W.', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(93, 'MICROSCOPIC: Ova of H.Nana', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(94, 'MICROSCOPIC: Ova of Strongyloides', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(95, 'MICROSCOPIC: Ova of Taenia', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(96, 'MICROSCOPIC: Cyst/Veg. form of E.W.', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(97, 'MICROSCOPIC: Cyst/Veg. form of Giardia Lambila', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(98, 'MICROSCOPIC: R.B.Cs', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(99, 'MICROSCOPIC: Fat Globules', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(100, 'MICROSCOPIC: Pus Cells', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(101, 'MICROSCOPIC: Yeast Cells', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(102, 'MICROSCOPIC: Vegetable Cells', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(103, 'MICROSCOPIC: Bactria Flora', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(104, 'DENGUE: Nst Antigen', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(105, 'DENGUE: IgG', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(106, 'DENGUE: IgM', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(107, 'SCRUB TYPHUS(IgM&IgG)', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(108, 'WIDAL TEST', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(109, 'S. Typhi \"O\"', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(110, 'S. Typhi \"H\"', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(111, 'S. Para Typhi \"AH\"', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(112, 'S. Para Typhi \"BH\"', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(113, '\"O\" is significant Upto', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(114, 'ICT For MP', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(115, 'ICT For MF(IgG&IgM)', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(116, 'ICT For MF', NULL, NULL, NULL, '{Antibody immunodot Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(117, 'Mycodot (TB) Test', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(118, 'TYPHOID (IgG&IgM)', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(119, 'Montoux Test (10 TU/STU) Injection', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(120, 'Montoux Test (10 TU/STU) Reading on', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(121, 'Montoux Test (10 TU/STU) Induration', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(122, 'Montoux Test (10 TU/STU) Observation', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(123, 'H.I.V (i & ii)', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(124, 'HBsAg', 'IU/mL', '0.05', '1', '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(125, 'H.C.V', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(126, 'V.D.R.I.', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(127, 'Blood Grouping', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(128, 'Rh Typing', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(129, 'Serum Toxo-Plasma()IgG&IgM', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(130, 'B.T.', 'Minutes', '2', '7', '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(131, 'C.T.', 'Minutes', '8', '15', '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(132, 'STOOL FOR OBT.', NULL, NULL, NULL, '{Standard Guiae Method}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(133, 'SPUTUM For AFB', NULL, NULL, NULL, '{Ziehl-Neelsen Method}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(134, 'STOOL FOR OBT(FOB-Hi Rapid Test)', NULL, NULL, NULL, '{FOB-Hi Rapid Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(135, 'STOOL FOR OBT(CANCHECK-FOBT)', NULL, NULL, NULL, '{CANCHECK-FOBT}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(136, 'CLOT RETRACTION TEST', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(137, 'Time of Blood Draw', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(138, 'Time of Blood Clot', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(139, 'Blood Clot Duration', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(140, 'TEXT_NAME', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(141, 'TEXT_NAME', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(142, 'TEXT_NAME', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(143, 'TEXT_NAME', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(144, 'TEXT_NAME', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(146, 'BLOOD TEST ', 'MG/DL', '1', '1', '1', 'TEST', 200, '2025-01-11 18:59:54'),
(147, 'COMPLETE BLOOD COUNT (CBC)', 'gm/dl', '11.5', '15', 'CBC', 'NORMAL', 300, '2025-01-14 19:09:58'),
(149, 'LH', 'mIU/mL', '1.9', '12', '', 'Immunoassay', 100, '2025-01-29 15:26:13'),
(150, 'TESTOSTERON', 'ng/dL', '5', '70', '', 'Immunoassay', 100, '2025-01-29 15:29:13'),
(151, 'Rubella IgG', 'IU/mL', '-10', '15', '', 'Immunoassay', 100, '2025-01-29 15:36:14'),
(152, 'Rubella IgM', 'IU/mL', '-10', '15', '', 'Immunoassay', 100, '2025-01-29 15:37:02'),
(153, 'TPO', 'IU/mL', '-35', '35', '', 'Immunoassay', 100, '2025-01-29 15:37:43'),
(154, 'OGTT', 'mg/dL', '140', '200', '', 'Immunoassay', 100, '2025-01-29 15:38:51'),
(155, ' HPLC', 'g/dL', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 15:40:34'),
(156, 'AST (SGOT)', 'U/L', '15', '37', '', 'Enzymatic Assay', 100, '2025-01-29 15:41:43'),
(157, 'ALT (SGPT)', 'U/L', '7', '56', '', 'Enzymatic Assay', 100, '2025-01-29 15:42:22'),
(158, 'ALP (Alkaline Phosphatase)', 'U/L', '30', '120', '', 'Enzymatic Assay', 100, '2025-01-29 15:43:24'),
(159, 'Albumin', 'g/dL', '3.4', '5.4', '', 'Bromcresol Green Method', 100, '2025-01-29 15:44:03'),
(160, 'Total Protein', 'g/dL', '6', '8.3', '', 'Biuret Method', 0, '2025-01-29 15:44:52'),
(161, 'TSH', 'mIU/L', '0.4', '4', 'TSH is a blood test used to evaluate thyroid function. It measures the level of Thyroid Stimulating Hormone produced by the pituitary gland, which regulates the activity of the thyroid gland.', 'Immunoassay (Chemiluminescence, ECLIA)', 100, '2025-01-29 15:48:37'),
(162, 'Prolactin ', 'ng/mL', '4.79', '23.3', '', 'Immunoassay', 100, '2025-01-29 15:49:38'),
(165, ' 17-OH Progesterone ', 'ng/mL', '2', '12', '', '	Immunoassay ', 100, '2025-01-29 15:58:24'),
(166, ' AMH (Anti-Müllerian Hormone)', 'ng/mL', '0.5', '4', '', 'Immunoassay', 500, '2025-01-29 15:59:31'),
(167, 'Androstenedione', 'ng/dL', '30', '120', '', 'Immunoassay', 100, '2025-01-29 16:00:21'),
(168, 'Anti-Phospholipid Antibody IgG', 'U/mL', '5', '20', '', 'Immunoassay', 100, '2025-01-29 16:02:12'),
(169, ' Anti-Phospholipid Antibody IgM', 'U/mL', '5', '20', '', 'Immunoassay', 100, '2025-01-29 16:02:45'),
(170, 'Anti-Thyroid Antibodies', 'IU/mL', '-10', '10', '', 'Immunoassay ', 100, '2025-01-29 16:03:31'),
(171, 'Lupus Anticoagulant ', '-', '1.2', '1.5', '', 'Clotting Test (APTT, DRVVT)', 100, '2025-01-29 16:04:14'),
(172, ' Cardiolipin Antibody IgG/IgM', 'U/mL', '10', '20', '', 'Immunoassay', 100, '2025-01-29 16:04:48'),
(173, 'Beta-2 Glycoprotein IgG/IgM', 'U/mL', '20', '20', '', 'Immunoassay', 100, '2025-01-29 16:06:00'),
(174, 'FSH (Follicle Stimulating Hormone)', 'mIU/mL', '3.5', '12.5', '', 'Immunoassay ', 100, '2025-01-29 16:32:19'),
(175, 'LH (Luteinizing Hormone)', '	mIU/mL', '1.5', '8', '', 'Immunoassay', 100, '2025-01-29 16:33:12'),
(176, 'E2 (Estradiol)', 'pg/mL', '30', '400', '', 'Immunoassay (ELISA, Chemiluminescence)', 100, '2025-01-29 16:33:52'),
(177, 'Free T3 (Triiodothyronine)', 'pg/mL', '2.3', '4.2', '', 'Immunoassay (ELISA, ECLIA)', 100, '2025-01-29 16:34:33'),
(178, 'Free T4 (Thyroxine)', 'ng/dL', '0.7', '1.2', '', 'mmunoassay (ELISA, ECLIA)', 100, '2025-01-29 16:35:08'),
(179, 'Growth Hormone', '	ng/mL', '0.4', '10', '', 'Immunoassay (ELISA, Chemiluminescence)', 100, '2025-01-29 16:36:23'),
(180, 'DHEAS (Dehydroepiandrosterone Sulfate)', 'µg/dL', '35', '430', '', 'Immunoassay (ELISA, ECLIA)', 100, '2025-01-29 16:37:12'),
(181, 'Beta-HCG Titer', 'mIU/mL', '5', '100000', '', 'Immunoassay', 100, '2025-01-29 16:38:11'),
(182, 'HCG', 'mIU/mL', '0.5', '2.5', 'Gravidex is a qualitative test used to detect the presence of human Chorionic Gonadotropin (hCG) hormone in blood or urine. hCG is produced during pregnancy and can be detected shortly after implantation.', 'Immunoassay (ELISA, ECLIA)', 100, '2025-01-29 16:38:53'),
(183, 'Double Marker Test', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 16:39:39'),
(184, 'CRP (C-Reactive Protein)', 'mg/L', '3', '10', '', 'Immunoassay (ELISA)', 100, '2025-01-29 16:40:18'),
(185, 'Lupus Anticoagulant', '-', '1.2', '1.5', '', 'Clotting Test (APTT, DRVVT)', 100, '2025-01-29 16:40:59'),
(186, 'Cytomegalovirus Antibodies IgG/IgM', 'IU/mL', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 16:42:01'),
(187, 'Coagulation Profile (PT/INR)', '-', '0.8', '1.2', '', 'Clotting Test', 100, '2025-01-29 16:42:50'),
(188, 'Hemo Gram (CBC - Complete Blood Count)', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 16:43:42'),
(189, 'ESR (Erythrocyte Sedimentation Rate)', 'mm/hr', '1', '20', '', 'Westergren Method', 100, '2025-01-29 16:44:29'),
(192, 'CA-125 (Ovarian Cancer Marker)', ' Marker)	U/mL', '35', '100', '', '	Immunoassay (ELISA)', 100, '2025-01-29 16:47:27'),
(193, 'Carcinoembryonic Antigen (CEA)', 'ng/mL', '5', '10', '', 'Immunoassay (ELISA)', 100, '2025-01-29 16:48:03'),
(194, 'Blood Ketones', 'mmol/L', '0.1', '3', '', 'Blood Gas Analyzer', 100, '2025-01-29 16:48:47'),
(195, 'Blood Osmolarity', 'mOsm/kg', '275', '295', '', 'Osmometer', 100, '2025-01-29 16:49:16'),
(196, 'Blood Urea', 'mg/dL', '7', '20', '', 'Spectrophotometry', 100, '2025-01-29 16:49:43'),
(197, 'Fasting Insulin', 'µU/mL', '2', '35', '', 'Immunoassay', 100, '2025-01-29 16:50:19'),
(199, 'Serum Testosterone', 'ng/dL', '15', '70', '', 'Immunoassay (ELISA, ECLIA)', 100, '2025-01-29 17:14:14'),
(200, 'Serum Progesterone', 'ng/mL', '0.1', '25', '', '	Immunoassay (ELISA, ECLIA)', 100, '2025-01-29 17:14:48'),
(201, 'Serum Insulin', '	µU/mL', '2', '25', '', 'Immunoassay (ELISA, ECLIA)', 100, '2025-01-29 17:15:14'),
(202, 'Serum Vitamin D3', 'ng/mL', '30', '100', '', 'Chemiluminescence Immunoassay', 100, '2025-01-29 17:15:40'),
(203, 'Malaria Antigen', '-', '0', '0', '{Card Test}', 'QUALITATIVE', 100, '2025-01-29 17:32:44'),
(204, 'Rubella IgG/IgM', 'IU/mL', '0', '0', '', '	QUALITATIVE', 100, '2025-01-29 17:33:58'),
(205, 'Toxoplasma IgM/IgG', '	IU/mL', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 17:35:01'),
(206, 'Treponema Pallidum Hemagglutination (TPHA)', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 17:35:47'),
(207, 'VDRL', '-', '0', '0', 'VDRL is a screening test used to detect antibodies produced in response to infection with Treponema pallidum, the bacterium that causes syphilis. It is commonly used for early detection and screening of syphilis infection.', 'QUALITATIVE', 100, '2025-01-29 17:36:25'),
(208, 'Widal Test', '-', '0', '0', '{card test }', 'QUALITATIVE', 100, '2025-01-29 17:36:55'),
(209, 'Thyroid Peroxidase Antibodies (TPO Antibodies)', 'IU/mL', '0', '0', '', 'Immunoassay (ELISA, ECLIA)', 100, '2025-01-29 17:38:01'),
(210, 'RBS', 'mg/dL', '70', '140', '', 'Glucose Oxidase Method', 100, '2025-01-29 17:40:11'),
(211, 'Serum Ferritin', 'ng/mL', '15', '200', '', 'Chemiluminescence Immunoassay', 100, '2025-01-29 17:40:39'),
(212, 'Serum Iron', '	µg/dL', '50', '170', '', 'Spectrophotometry', 100, '2025-01-29 17:41:11'),
(213, 'Serum Iron Binding Capacity', 'µg/dL', '240', '450', '', 'Spectrophotometry', 100, '2025-01-29 17:41:44'),
(214, 'Serum Uric Acid', 'mg/dL', '2.6', '6', '', 'Uricase', 100, '2025-01-29 17:42:20'),
(215, 'Serum Amylase', 'U/L', '30', '110', '', '	Spectrophotometry', 100, '2025-01-29 17:42:44'),
(216, 'Serum Creatinine', 'mg/dL', '0.5', '1.2', '', 'Jaffe', 100, '2025-01-29 17:43:17'),
(217, 'Serum Urea', 'mg/dL', '7', '20', '', 'Spectrophotometry', 100, '2025-01-29 17:43:46'),
(218, 'Vitamin B12', 'pg/mL', '200', '900', '', 'Chemiluminescence Immunoassay', 100, '2025-01-29 17:46:57'),
(219, 'USG (Ultrasound Sonography)', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 17:47:22'),
(220, 'TIFFA', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 17:47:42'),
(221, 'Routine Folliculometry', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 17:48:06'),
(222, 'Pap Smear', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 17:48:21'),
(223, 'Urine Pregnancy Test', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 17:48:42'),
(224, 'Urine Osmolarity', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 17:49:08'),
(225, 'Urine Ketone Body', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 17:49:30'),
(226, 'Urine Micro Routine', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 17:49:49'),
(227, 'Urine Albumin', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 17:50:06'),
(228, 'Urine Culture', '-', '0', '0', '', 'QUALITATIVE', 100, '2025-01-29 17:50:31'),
(229, 'Semen Culture', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:50:54'),
(230, 'Pus Culture/Swab Culture', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:51:14'),
(231, 'Thrombophilia Screening Test', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:51:34'),
(232, 'Serum Fibrinogen', '	g/L', '2', '4', '', 'Clotting Assay', 0, '2025-01-29 17:52:06'),
(233, 'Serum Potassium (K+)', '	mmol/L', '3.5', '5.1', '', '	ISE', 0, '2025-01-29 17:52:31'),
(234, 'Serum Sodium (Na+)', '	mmol/L', '135', '145', '', 'ISE', 0, '2025-01-29 17:52:55'),
(235, 'Serum Electrolytes', 'mmol/L', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:53:24'),
(236, 'Doppler', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:54:45'),
(237, 'HSG ', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:55:38'),
(238, 'Herpes Simplex Virus IgG/IgM', 'U/mL', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:56:18'),
(239, 'HBcAg ', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:56:51'),
(240, 'HBeAg', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:57:08'),
(242, 'Iron Profile', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:57:51'),
(243, 'Colposcopy', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:58:22'),
(244, 'Growth Scan', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:58:40'),
(245, 'Karyotyping', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 17:58:56'),
(246, 'Torch-IgG', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:20:10'),
(247, 'Torch-IgM', '  AU/mL', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:20:34'),
(248, 'Toxoplasma-IgG/IgM', '  IU/mL', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:20:51'),
(249, 'S. Fibrin', 'g/L', '2', '4', '', 'Coagulation Assay', 0, '2025-01-29 18:21:26'),
(250, 'Semen Analysis', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:21:54'),
(251, 'S. Iron Studies', '  µg/dL', '50', '170', '', '  Spectrophotometry', 0, '2025-01-29 18:22:15'),
(252, 'S. Bilirubin', '  mg/dL', '0.1', '1.2', '', 'Jendrassik-Grof', 0, '2025-01-29 18:22:45'),
(253, 'Quadruple Test', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:23:09'),
(254, 'PRP', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:23:34'),
(255, 'NT Scan', '  mm', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:26:03'),
(256, 'Mock ET', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:26:19'),
(257, 'Lupus Anticoagulant', '-', '1.2', '1.2', '', 'Coagulation Assay', 0, '2025-01-29 18:27:00'),
(258, 'LDH', '  U/L', '140', '280', '', 'Enzymatic Assay', 0, '2025-01-29 18:27:52'),
(259, 'IVF', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:28:14'),
(260, 'IUI', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:28:29'),
(261, 'Infection Screen', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:28:42'),
(262, 'HBA-1c', '%', '4', '5.7', '', '  HPLC', 0, '2025-01-29 18:29:13'),
(263, 'Hb Electrophoresis', '%', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:29:32'),
(264, 'Fetoprotein', 'ng/mL', '10', '10', '', '  Immunoassay', 0, '2025-01-29 18:29:57'),
(265, 'Cytomegalovirus Antibodies IgG/IgM', 'AU/mL', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:30:20'),
(266, 'Cauterisalima Ga', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:30:43'),
(267, 'Cardiolipin Antibody', 'GPL/MPL', '10', '40', '', 'ELISA', 0, '2025-01-29 18:31:11'),
(268, 'CD4+CD8 Counts', '  Cells/µL', '500', '1500', '', 'Flow Cytometry', 0, '2025-01-29 18:31:33'),
(269, 'CMV/Cytomegalovirus', '  AU/mL', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:31:56'),
(270, 'Blood Profile', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:32:29'),
(271, 'Biopsy ATG', '-', '0', '0', '', 'QUALITATIVE', 0, '2025-01-29 18:32:44'),
(272, 'Anti Phospholipid Antibody IgM', 'MPL', '10', '40', 'ANYTHING ELSE', 'ELISA', 320, '2025-01-29 18:33:08'),
(273, 'Bleeding Time (BT)', 'Minutes', '2', '7', 'Measures platelet function', 'Duke / Ivy Method', 150, '2026-03-02 12:37:17'),
(274, 'Clotting Time (CT)', 'Minutes', '3', '10', 'Measures blood coagulation', 'Capillary Tube Method', 150, '2026-03-02 12:37:50'),
(275, 'HIV (HIV 1 & 2)', 'NA', 'Non-Reactive', 'Reactive', 'IV (Human Immunodeficiency Virus) 1 & 2 test is a screening test used to detect antibodies and/or antigens associated with HIV infection. It helps in early diagnosis and monitoring of HIV infection.', 'QUANTITATIVE ', 400, '2026-03-02 13:01:34'),
(276, 'Rapid Antigen', 'NA', 'Positive', 'Negative', '', 'Immunochromatography', 500, '2026-03-02 18:14:16'),
(277, 'RT-PCR', 'NA', 'Positive', 'Negative', '', '', 800, '2026-03-02 18:14:52'),
(278, 'Color', '-', 'Pale Yellow', '-', '', '', 0, '2026-03-02 18:16:42'),
(279, 'pH', '-', '4.5', '8', '', '', 0, '2026-03-02 18:17:00'),
(280, 'Protein', '-', 'Negative', '-', '', '', 0, '2026-03-02 18:17:19'),
(281, 'Sugar', '-', 'Negative', '-', '', '', 0, '2026-03-02 18:17:41'),
(282, 'RBC', '-', '-', '2', '', '', 0, '2026-03-02 18:18:27'),
(283, 'Pus Cells', '-', '-', '5', '', '', 0, '2026-03-02 18:18:50'),
(284, 'Crystals', '-', 'Nil', '-', '', '', 0, '2026-03-02 18:19:10');

-- --------------------------------------------------------

--
-- Table structure for table `lab_test_package`
--

CREATE TABLE `lab_test_package` (
  `package_id` int(11) NOT NULL,
  `package_name` varchar(255) NOT NULL,
  `package_description` text DEFAULT NULL,
  `package_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lab_test_results`
--

CREATE TABLE `lab_test_results` (
  `result_id` int(11) NOT NULL,
  `report_items_id` int(11) NOT NULL,
  `test_id` int(11) NOT NULL,
  `value` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lab_test_results`
--

INSERT INTO `lab_test_results` (`result_id`, `report_items_id`, `test_id`, `value`, `created_at`) VALUES
(1, 2, 273, '3minutes Duke', '2026-05-18 14:06:12'),
(2, 2, 274, '7 minutes Capillary Tube Method', '2026-05-18 14:06:12'),
(3, 1, 41, '1.0', '2026-05-18 14:38:38'),
(4, 13, 53, '250', '2026-05-19 15:18:20'),
(5, 13, 55, '550', '2026-05-19 15:18:20'),
(6, 13, 54, '38', '2026-05-19 15:18:20'),
(7, 13, 56, '102.00', '2026-05-19 15:18:20'),
(8, 13, 57, '110.00', '2026-05-19 15:18:20'),
(9, 13, 70, '212.00', '2026-05-19 15:18:20'),
(10, 13, 58, '6.58', '2026-05-19 15:18:20'),
(11, 13, 59, '2.68', '2026-05-19 15:18:20'),
(12, 15, 130, 'Qualitative', '2026-05-20 13:43:20'),
(13, 15, 131, 'QUALITATIVE', '2026-05-20 13:43:20'),
(14, 15, 124, 'QUALITATIVE', '2026-05-20 13:43:20'),
(15, 15, 42, '13', '2026-05-20 13:43:20'),
(16, 15, 210, '100', '2026-05-20 13:43:20'),
(17, 15, 60, '80', '2026-05-20 13:43:20'),
(18, 15, 12, '30', '2026-05-20 13:43:20'),
(19, 15, 13, '14.02', '2026-05-20 13:43:20'),
(20, 15, 14, '1.5', '2026-05-20 13:43:20'),
(21, 15, 15, '20.00', '2026-05-20 13:43:20'),
(22, 15, 16, '9.35', '2026-05-20 13:43:20'),
(23, 15, 17, '4.8', '2026-05-20 13:43:20'),
(24, 15, 18, '8.9', '2026-05-20 13:43:20'),
(25, 15, 19, '140', '2026-05-20 13:43:20'),
(26, 15, 20, '3.8', '2026-05-20 13:43:20'),
(27, 15, 21, '100', '2026-05-20 13:43:20'),
(28, 15, 22, '1', '2026-05-20 13:43:20'),
(29, 15, 23, '1', '2026-05-20 13:43:20'),
(30, 15, 24, '0.00', '2026-05-20 13:43:20'),
(31, 15, 25, '60', '2026-05-20 13:43:20'),
(32, 15, 28, '1.00', '2026-05-20 13:43:20'),
(33, 15, 29, '25', '2026-05-20 13:43:20'),
(34, 15, 30, '7', '2026-05-20 13:43:20'),
(35, 15, 31, '5', '2026-05-20 13:43:20'),
(36, 15, 32, '2.00', '2026-05-20 13:43:20'),
(37, 15, 33, '2.50', '2026-05-20 13:43:20'),
(38, 14, 53, '250', '2026-05-20 13:43:32'),
(39, 14, 55, '550', '2026-05-20 13:43:32'),
(40, 14, 54, '38', '2026-05-20 13:43:32'),
(41, 14, 56, '102.00', '2026-05-20 13:43:33'),
(42, 14, 57, '110.00', '2026-05-20 13:43:33'),
(43, 14, 70, '212.00', '2026-05-20 13:43:33'),
(44, 14, 58, '6.58', '2026-05-20 13:43:33'),
(45, 14, 59, '2.68', '2026-05-20 13:43:33');

-- --------------------------------------------------------

--
-- Table structure for table `leavedetails`
--

CREATE TABLE `leavedetails` (
  `Detail_Id` int(11) NOT NULL,
  `EmpId` int(11) NOT NULL,
  `TypesLeaveId` int(11) NOT NULL,
  `Reason` text NOT NULL,
  `StartDate` date NOT NULL,
  `EndDate` date NOT NULL,
  `LeaveStatus` enum('Pending','Approved','Rejected') DEFAULT 'Pending',
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `login_data`
--

CREATE TABLE `login_data` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `LoginTime` datetime NOT NULL,
  `LogoutTime` datetime DEFAULT NULL,
  `TotalHours` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `recipient` varchar(50) NOT NULL,
  `message` text NOT NULL,
  `status` varchar(20) DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp(),
  `doctor_id` int(11) DEFAULT NULL,
  `staff_id` int(11) NOT NULL,
  `admin_id` int(11) NOT NULL,
  `reply_to` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ot_details`
--

CREATE TABLE `ot_details` (
  `ot_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `billing_id` int(11) DEFAULT NULL,
  `ot_date` date DEFAULT NULL,
  `ot_time` time DEFAULT NULL,
  `status` enum('ACTIVE','COMPLETED','CANCELLED') DEFAULT 'ACTIVE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ot_details`
--

INSERT INTO `ot_details` (`ot_id`, `patient_id`, `billing_id`, `ot_date`, `ot_time`, `status`, `created_at`) VALUES
(1, 29, 0, '2026-05-23', '17:15:31', 'ACTIVE', '2026-05-23 11:45:31'),
(2, 24, 0, '2026-05-23', '17:31:03', 'ACTIVE', '2026-05-23 12:01:03'),
(3, 34, 0, '2026-05-25', '11:03:43', 'ACTIVE', '2026-05-25 05:33:43'),
(4, 34, 0, '2026-05-25', '11:18:35', 'ACTIVE', '2026-05-25 05:48:35'),
(5, 35, 0, '2026-05-25', '15:48:46', 'ACTIVE', '2026-05-25 10:18:46'),
(7, 35, 0, '2026-05-25', '16:15:06', 'ACTIVE', '2026-05-25 10:45:06');

-- --------------------------------------------------------

--
-- Table structure for table `ot_instrument`
--

CREATE TABLE `ot_instrument` (
  `instrument_id` int(11) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ot_instrument_return`
--

CREATE TABLE `ot_instrument_return` (
  `instrument_return_id` int(11) NOT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `customer_address` text DEFAULT NULL,
  `contact` varchar(255) NOT NULL,
  `bill_no` varchar(50) DEFAULT NULL,
  `bill_date` date DEFAULT NULL,
  `bill_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `credit` decimal(10,2) DEFAULT NULL,
  `discount` decimal(10,0) DEFAULT NULL,
  `gst` decimal(10,0) DEFAULT NULL,
  `additional_charges` decimal(10,0) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ot_instrument_return_expiry`
--

CREATE TABLE `ot_instrument_return_expiry` (
  `return_expiry_id` int(11) NOT NULL,
  `seller_id` int(11) DEFAULT NULL,
  `bill_no` varchar(50) DEFAULT NULL,
  `bill_date` date DEFAULT NULL,
  `bill_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `credit` varchar(255) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `paid_amount` decimal(10,0) DEFAULT NULL,
  `due_amount` decimal(10,0) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ot_merged_bills`
--

CREATE TABLE `ot_merged_bills` (
  `bill_type` varchar(17) DEFAULT NULL,
  `bill_id` int(11) DEFAULT NULL,
  `bill_no` varchar(50) DEFAULT NULL,
  `bill_date` date DEFAULT NULL,
  `bill_time` timestamp NULL DEFAULT NULL,
  `seller_id` varchar(255) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `color` varchar(7) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ot_patient_details`
--

CREATE TABLE `ot_patient_details` (
  `ot_patient_details_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `IPD_no` varchar(100) NOT NULL,
  `patient_name` varchar(100) NOT NULL,
  `age` varchar(50) NOT NULL,
  `address` varchar(100) NOT NULL,
  `sex` varchar(50) NOT NULL,
  `ot_join_date` date NOT NULL,
  `ot_join_time` varchar(50) NOT NULL,
  `operation_label` varchar(50) NOT NULL,
  `operation_type` varchar(50) NOT NULL,
  `ot_join_staff` varchar(100) NOT NULL,
  `cause_of_death` varchar(100) NOT NULL,
  `remark` longtext NOT NULL,
  `OperativeAdvice` longtext NOT NULL,
  `Findings` longtext NOT NULL,
  `Procedure` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ot_patient_details`
--

INSERT INTO `ot_patient_details` (`ot_patient_details_id`, `patient_id`, `IPD_no`, `patient_name`, `age`, `address`, `sex`, `ot_join_date`, `ot_join_time`, `operation_label`, `operation_type`, `ot_join_staff`, `cause_of_death`, `remark`, `OperativeAdvice`, `Findings`, `Procedure`) VALUES
(1, 11, 'OTRN2', 'Sanjiv Biswas', '55', 'Purpapally Kalikapur', 'male', '2026-05-18', '01:53 PM', '', '', 'Dr. BISWARANJAN ROUT,DR NAYANIKA GHOSH', '', '', 'Monitor vital signs regularly.\r\nContinue prescribed antibiotics and medications.\r\nMaintain proper wound care and dressing.\r\nAvoid heavy physical activity until further advice.\r\nTake adequate rest and maintain hydration.\r\nFollow soft/light diet as advised.\r\nReview immediately if fever, pain, swelling, bleeding, or vomiting develops.\r\nFollow-up after 7 days or as advised by the consultant surgeon.', 'Operative findings revealed pathology consistent with the pre-operative diagnosis. No active bleeding or unexpected abnormality noted during surgery. Surrounding structures were healthy and preserved adequately. Surgical field was inspected carefully before closure.', 'Patient was taken to the operation theatre under proper aseptic precautions. The surgical site was cleaned and draped in sterile fashion. Procedure was performed under appropriate anesthesia. Hemostasis was maintained throughout the procedure. The operative procedure was completed successfully without any immediate complications. Patient tolerated the procedure well and shifted to recovery room in stable condition.'),
(2, 18, 'OTRN3', 'Rabin Saha', '68', 'R/30 Kamdohori Asha Apartment groud floor flat not:1', 'Male', '2026-05-19', '02:32 PM', '', '', 'DR ARINDAM ROY,DR DEBASISH MUKHERJEE', '', 'Patient is in stable condition after surgery. Vital signs are normal. No immediate post-operative complications observed. Recovery is satisfactory and patient is under regular observation.', 'Monitor vitals regularly\r\nMaintain IV fluids as advised\r\nContinue prescribed antibiotics and analgesics\r\nKeep operative wound clean and dry\r\nDressing change on scheduled date\r\nSoft/light diet for 24 hours or as tolerated\r\nAvoid heavy physical activity\r\nFollow-up after 7 days or earlier if pain, fever, swelling, or bleeding occurs\r\nContinue medications as prescribed by consultant surgeon', 'Operative field revealed inflamed/affected tissue at the surgical site. No active bleeding noted after completion of procedure. Surrounding structures were healthy and intact. Procedure completed successfully with satisfactory operative outcome.', 'Patient was taken to the operation theatre in stable condition. After proper aseptic preparation and draping, the procedure was performed under spinal/general anesthesia. Surgical site was identified and incision made over the affected area. Hemostasis maintained throughout the procedure. Required operative steps completed successfully without any intraoperative complication. Wound was irrigated with normal saline and closed in layers. Sterile dressing applied. Patient shifted to recovery room in stable condition.'),
(3, 22, 'OTRN4', 'Pavel Basu', '31', 'No.1 govt. Colony Ravindra AvenueMadhumaya Aprtment 2nd Floor F-2A', 'male', '2026-05-20', '01:45 PM', '', '', 'DR DEBASISH MUKHERJEE,DR NAYANIKA GHOSH', '', '', '1. Continue IV antibiotics and analgesics as prescribed.\r\n2. Monitor vital signs and urine output regularly.\r\n3. Maintain adequate hydration and soft diet for 24–48 hours.\r\n4. Daily dressing of operative wound under aseptic precautions.\r\n5. Avoid heavy lifting and strenuous activities for 4 weeks.\r\n6. Follow-up after 7 days for wound inspection and stitch removal.\r\n7. Report immediately in case of fever, vomiting, abdominal pain, or bleeding.', 'Acute inflamed and edematous appendix with surrounding inflammatory fluid collection. No evidence of perforation or abscess formation. Other abdominal organs appeared normal on inspection.', 'Emergency Exploratory Laparotomy with Appendicectomy performed under spinal anesthesia. Inflamed appendix identified and removed successfully. Hemostasis secured and abdominal cavity irrigated with normal saline. Wound closed in layers with sterile dressing applied.\r\n');

-- --------------------------------------------------------

--
-- Table structure for table `ot_purchase`
--

CREATE TABLE `ot_purchase` (
  `purchase_id` int(11) NOT NULL,
  `seller_id` int(11) DEFAULT NULL,
  `bill_no` varchar(50) DEFAULT NULL,
  `bill_date` date DEFAULT NULL,
  `bill_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `credit` varchar(255) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `paid_amount` decimal(10,0) DEFAULT NULL,
  `due_amount` decimal(10,0) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ot_purchase_instrument`
--

CREATE TABLE `ot_purchase_instrument` (
  `purchase_instrument_id` int(11) NOT NULL,
  `purchase_id` int(11) DEFAULT NULL,
  `instrument_id` int(11) DEFAULT NULL,
  `company_name` varchar(255) NOT NULL,
  `batch_no` varchar(100) DEFAULT NULL,
  `hsn` varchar(255) NOT NULL,
  `expiry_date` date DEFAULT NULL,
  `pic_per_unit` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `free_quantity` int(11) DEFAULT NULL,
  `total_quantity` int(11) NOT NULL,
  `mrp` int(11) NOT NULL,
  `purchase_price` decimal(10,0) NOT NULL,
  `gst` int(11) NOT NULL,
  `discount` decimal(5,2) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ot_return_expiry_instrument`
--

CREATE TABLE `ot_return_expiry_instrument` (
  `return_expiry_instrument_id` int(11) NOT NULL,
  `return_expiry_id` int(11) DEFAULT NULL,
  `instrument_id` int(11) DEFAULT NULL,
  `batch_no` varchar(100) DEFAULT NULL,
  `hsn` varchar(255) NOT NULL,
  `expiry_date` date DEFAULT NULL,
  `pic_per_unit` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `total_unit` int(11) NOT NULL,
  `mrp` int(11) NOT NULL,
  `purchase_price` decimal(10,0) NOT NULL,
  `gst` int(11) NOT NULL,
  `discount` decimal(5,2) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ot_seller`
--

CREATE TABLE `ot_seller` (
  `seller_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `pin` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `contact` varchar(50) DEFAULT NULL,
  `gstin` varchar(50) DEFAULT NULL,
  `pan` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ot_stock`
--

CREATE TABLE `ot_stock` (
  `stock_id` int(11) NOT NULL,
  `instrument_id` int(11) DEFAULT NULL,
  `company_name` varchar(255) NOT NULL,
  `batch_no` varchar(100) DEFAULT NULL,
  `hsn` varchar(255) NOT NULL,
  `expiry_date` date DEFAULT NULL,
  `pic_per_unit` int(11) NOT NULL,
  `mrp` decimal(10,0) NOT NULL,
  `purchase_price` decimal(10,0) DEFAULT NULL,
  `total_quantity` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `overtime_records`
--

CREATE TABLE `overtime_records` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `hours` decimal(5,2) NOT NULL,
  `reason` text NOT NULL,
  `approved_by` int(11) DEFAULT NULL,
  `overtime_rate` decimal(5,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `package_id` int(11) NOT NULL,
  `package_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` float NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`package_id`, `package_name`, `description`, `price`, `created_at`) VALUES
(5, 'KIDNEY FUNCTION TEST(KFT)', 'The kidneys, located in the retroperitoncal space in the abdomen, are vital for patient health. They process several hundred liters of fluid a day and remove around two liter of waste products from the bloodstream. The volume of fluid that passes through the kidneys each minute in closely linked to cardiac output. The kidneys maintain the body\'s balance of water and concentration of minerals such as sodium, potasium and phosphorus in blood and remove west by-products from the blood after digestion, muscle activity and exposure to chemicals or medications.They also produce renine which helps regulate blood pressure, and produce erythropoientin which stimulates red blood cell production, and active form of vitamin D, needed for bone health.', 500, '2024-11-26 19:00:44'),
(8, 'LIVER FUNCTION TEST', '<div><strong>Alanine Aminotransferase (ALT)</strong> is an enzyme found in river and kidney cells ALT has created energy for liver cells damaged lever cells release ALT into the blood strim, which can elevate ALT levels in the blood.</div>\n\n<div><strong>Aspartate Aminotransferase (AST)</strong> is an enzyme in the liver and muscles that help metabolism amino acid. Similarly to ALT, elevated AST levels may be as sign of liver damage or lever disease.</div>\n\n<div><strong>Alkaline Phosphate (ALP)</strong> is an enzyme present in the blood. ALP contributes to vital bodily functions, such as applying nutrients to the liver, promoting bone growth and metabolising fat in the intestines.</div>\n\n<div><strong>Gamma Glutamyl Transpeptidase (GGT)</strong> is an enzyme that occures primary in the liver, but it also present in the kidney, pancreas, gallbladder and spleen. Higher than normal concentration of GGTP in the blood may indicate alcohol-related liver damage. Elevated GGTP level can also increase the risk of developing certain type of cancer.</div>\n\n<div><strong>Bilirubin</strong> is a waste product that forms when the liver breaks down red blood cells. Bilirubin exist the body as bile in stool. High level of bilirubin can cause jaundice- a condition in which the skin and whites of the eye turn yellow- and may indicate leave damage.</div>\n\n<div><strong>Albumin</strong> is a protein that the liver produces. The liver releases a albumin into the bloodstream. where it has fight infections and transport vitamins, hormones and enzymes throughout the body. Liver damage can cause abnormally low albumin levels.</div>\n', 1200, '2024-11-29 13:45:32'),
(9, 'HbA1c', '', 1500, '2024-11-29 16:31:53'),
(10, 'COMPLETE BLOOD COUNT(CBC)', '', 1000, '2024-11-29 17:25:12'),
(11, 'LIPID PROFILE', '<div class=\"discription-table\">The National Cholesterol Eduation program\'s third Adult Treatment Panel (ATPIII) has issued its recommendations on evaluating and treating lipid disorders for primary and secondary.</div>\r\n    <table border=\"1\" class=\"discription-table w-75\">\r\n        <thead>\r\n          <tr>\r\n            <th>NCEP Recommendations</th>\r\n            <th>Cholesterol Total (mg/dL)</th>\r\n            <th>Triglycerides (mg/dL)</th>\r\n            <th>HDL Cholesterol (mg/dL)</th>\r\n            <th>LDL Cholesterol (mg/dL)</th>\r\n            <th>Non-HDL Cholesterol (mg/dL)</th>\r\n          </tr>\r\n        </thead>\r\n        <tbody>\r\n          <tr>\r\n            <td>Optimal</td>\r\n            <td>Adult: &lt; 200<br>Children: &lt; 170</td>\r\n            <td>&lt; 150</td>\r\n            <td>40–59</td>\r\n            <td>Adult: &lt; 100<br>Children: &lt; 110</td>\r\n            <td>&lt; 130</td>\r\n          </tr>\r\n          <tr>\r\n            <td>Above Optimal</td>\r\n            <td>—</td>\r\n            <td>—</td>\r\n            <td>—</td>\r\n            <td>100–129</td>\r\n            <td>130–159</td>\r\n          </tr>\r\n          <tr>\r\n            <td>Borderline High</td>\r\n            <td>Adult: 200–239<br>Children: 171–199</td>\r\n            <td>150–199</td>\r\n            <td>—</td>\r\n            <td>Adult: 130–159<br>Children: 111–129</td>\r\n            <td>160–189</td>\r\n          </tr>\r\n          <tr>\r\n            <td>High</td>\r\n            <td>Adult: &gt;= 240<br>Children: &gt;= 200</td>\r\n            <td>200–499</td>\r\n            <td>&gt;= 60</td>\r\n            <td>Adult: 160–189<br>Children: &gt;= 130</td>\r\n            <td>190–219</td>\r\n          </tr>\r\n          <tr>\r\n            <td>Very High</td>\r\n            <td>—</td>\r\n            <td>&gt;= 500</td>\r\n            <td>—</td>\r\n            <td>&gt;= 190</td>\r\n            <td>&gt;= 220</td>\r\n          </tr>\r\n        </tbody>\r\n      </table>\r\n      <div class=\"discription-table\"><strong>Note:</strong> LDL cholesterol cannot be calculated if triglycerides &gt;= 400 mg/dL (Friedewald\'s formula). Calculated values not provided for LDL and VLDL.</div>', 1300, '2024-11-30 12:48:21'),
(12, 'INVESTIGATION REPORT ON URINE', 'QUALITATIVE', 855, '2024-12-05 11:18:08'),
(13, 'INVESTIGATION REPORT ON STOOL', 'QUALITATIVE', 1600, '2024-12-05 18:45:22');

-- --------------------------------------------------------

--
-- Table structure for table `package_charges`
--

CREATE TABLE `package_charges` (
  `id` int(11) NOT NULL,
  `patient_package_id` int(11) NOT NULL,
  `charge_type` enum('Doctor','Lab','Pharma','OT','Other') NOT NULL,
  `charge_amount` decimal(10,2) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_charges`
--

INSERT INTO `package_charges` (`id`, `patient_package_id`, `charge_type`, `charge_amount`, `created_at`, `updated_at`) VALUES
(374, 530, 'Other', 28400.00, '2025-05-27 07:26:36', '0000-00-00 00:00:00.000000'),
(375, 531, 'Other', 28400.00, '2025-05-27 07:30:01', '0000-00-00 00:00:00.000000'),
(376, 532, 'Other', 29300.00, '2025-05-27 07:31:52', '0000-00-00 00:00:00.000000'),
(377, 533, 'Other', 12300.00, '2025-05-27 07:36:35', '0000-00-00 00:00:00.000000'),
(423, 537, 'Other', 15000.00, '2026-02-07 14:25:12', '0000-00-00 00:00:00.000000'),
(434, 537, 'Doctor', 5000.00, '2026-02-13 06:05:47', '2026-02-13 11:35:47.000000'),
(435, 537, 'Lab', 1500.00, '2026-02-13 06:05:47', '2026-02-13 11:35:47.000000'),
(436, 537, 'Pharma', 2500.00, '2026-02-13 06:05:47', '2026-02-13 11:35:47.000000'),
(437, 537, 'OT', 3000.00, '2026-02-13 06:05:47', '2026-02-13 11:35:47.000000'),
(438, 537, 'Other', 3000.00, '2026-02-13 06:05:47', '2026-02-13 11:35:47.000000'),
(439, 458, 'Doctor', 0.00, '2026-02-13 13:14:12', '0000-00-00 00:00:00.000000'),
(440, 458, 'Lab', 0.00, '2026-02-13 13:14:12', '0000-00-00 00:00:00.000000'),
(441, 458, 'Pharma', 0.00, '2026-02-13 13:14:12', '0000-00-00 00:00:00.000000'),
(442, 458, 'OT', 0.00, '2026-02-13 13:14:12', '0000-00-00 00:00:00.000000'),
(443, 458, 'Other', 0.00, '2026-02-13 13:14:12', '0000-00-00 00:00:00.000000'),
(455, 540, 'Other', 2250.00, '2026-02-14 06:45:10', '0000-00-00 00:00:00.000000'),
(456, 541, 'Other', 2250.00, '2026-02-14 06:46:30', '0000-00-00 00:00:00.000000'),
(457, 542, 'Other', 23400.00, '2026-02-14 06:58:38', '0000-00-00 00:00:00.000000'),
(458, 543, 'Other', 23400.00, '2026-02-14 06:59:58', '0000-00-00 00:00:00.000000'),
(459, 544, 'Other', 23400.00, '2026-02-14 07:01:07', '0000-00-00 00:00:00.000000'),
(468, 541, 'Doctor', 2000.00, '2026-02-26 15:56:52', '0000-00-00 00:00:00.000000'),
(469, 541, 'Lab', 1500.00, '2026-02-26 15:56:52', '0000-00-00 00:00:00.000000'),
(470, 541, 'OT', 1000.00, '2026-02-26 15:56:52', '0000-00-00 00:00:00.000000'),
(471, 541, 'Other', 1400.00, '2026-02-26 15:56:52', '0000-00-00 00:00:00.000000'),
(472, 542, 'Doctor', 1500.00, '2026-02-28 13:45:04', '0000-00-00 00:00:00.000000'),
(473, 542, 'Pharma', 900.00, '2026-02-28 13:45:04', '0000-00-00 00:00:00.000000'),
(474, 542, 'OT', 1800.00, '2026-02-28 13:45:04', '0000-00-00 00:00:00.000000'),
(475, 542, 'Other', 1700.00, '2026-02-28 13:45:04', '0000-00-00 00:00:00.000000'),
(476, 543, 'Doctor', 1500.00, '2026-02-28 13:45:04', '0000-00-00 00:00:00.000000'),
(477, 543, 'Pharma', 900.00, '2026-02-28 13:45:04', '0000-00-00 00:00:00.000000'),
(478, 543, 'OT', 1800.00, '2026-02-28 13:45:04', '0000-00-00 00:00:00.000000'),
(479, 543, 'Other', 1700.00, '2026-02-28 13:45:04', '0000-00-00 00:00:00.000000'),
(480, 543, 'Doctor', 1500.00, '2026-02-28 14:01:32', '2026-02-28 19:31:32.000000'),
(481, 543, 'Lab', 0.00, '2026-02-28 14:01:32', '2026-02-28 19:31:32.000000'),
(482, 543, 'Pharma', 900.00, '2026-02-28 14:01:32', '2026-02-28 19:31:32.000000'),
(483, 543, 'OT', 1800.00, '2026-02-28 14:01:32', '2026-02-28 19:31:32.000000'),
(484, 543, 'Other', 1700.00, '2026-02-28 14:01:32', '2026-02-28 19:31:32.000000'),
(485, 537, 'Doctor', 5000.00, '2026-03-01 12:37:35', '2026-03-01 18:07:35.000000'),
(486, 537, 'Lab', 1500.00, '2026-03-01 12:37:35', '2026-03-01 18:07:35.000000'),
(487, 537, 'Pharma', 2500.00, '2026-03-01 12:37:35', '2026-03-01 18:07:35.000000'),
(488, 537, 'OT', 3000.00, '2026-03-01 12:37:35', '2026-03-01 18:07:35.000000'),
(489, 537, 'Other', 15000.00, '2026-03-01 12:37:35', '2026-03-01 18:07:35.000000'),
(490, 542, 'Doctor', 1500.00, '2026-03-05 10:19:01', '2026-03-05 15:49:01.000000'),
(491, 542, 'Lab', 0.00, '2026-03-05 10:19:01', '2026-03-05 15:49:01.000000'),
(492, 542, 'Pharma', 900.00, '2026-03-05 10:19:01', '2026-03-05 15:49:01.000000'),
(493, 542, 'OT', 1800.00, '2026-03-05 10:19:01', '2026-03-05 15:49:01.000000'),
(494, 542, 'Other', 23400.00, '2026-03-05 10:19:01', '2026-03-05 15:49:01.000000');

-- --------------------------------------------------------

--
-- Table structure for table `package_tests`
--

CREATE TABLE `package_tests` (
  `id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `test_id` int(11) NOT NULL,
  `dependency_formula` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `package_tests`
--

INSERT INTO `package_tests` (`id`, `package_id`, `test_id`, `dependency_formula`) VALUES
(113, 10, 34, ''),
(114, 10, 35, ''),
(115, 10, 36, ''),
(116, 10, 37, ''),
(117, 10, 38, ''),
(118, 10, 39, ''),
(119, 10, 40, '{39}/100000*{34}'),
(120, 10, 63, ''),
(121, 10, 41, '{39}/100000*{35}'),
(122, 10, 42, ''),
(123, 10, 43, ''),
(124, 10, 44, ''),
(125, 10, 45, ''),
(126, 10, 46, ''),
(127, 10, 47, ''),
(128, 10, 48, ''),
(129, 10, 68, ''),
(130, 10, 49, ''),
(131, 10, 50, ''),
(132, 10, 51, ''),
(133, 10, 52, ''),
(134, 10, 69, ''),
(135, 9, 66, ''),
(136, 9, 67, '{66}*28.7-46.7'),
(149, 5, 12, ''),
(150, 5, 13, '{12}/2.14'),
(151, 5, 14, ''),
(152, 5, 15, '{12}/{14}'),
(153, 5, 16, '{13}/{14}'),
(154, 5, 17, ''),
(155, 5, 18, ''),
(156, 5, 19, ''),
(157, 5, 20, ''),
(158, 5, 21, ''),
(159, 8, 22, ''),
(160, 8, 23, ''),
(161, 8, 24, '{22}-{23}'),
(162, 8, 25, ''),
(163, 8, 26, ''),
(164, 8, 27, ''),
(165, 8, 28, '{26}/{27}'),
(166, 8, 29, ''),
(167, 8, 30, ''),
(168, 8, 31, ''),
(169, 8, 32, '{30}-{31}'),
(170, 8, 33, '{31}/{32}'),
(239, 11, 53, ''),
(240, 11, 55, ''),
(241, 11, 54, ''),
(242, 11, 56, '{53}-{54}-({55}/5)'),
(243, 11, 57, ''),
(244, 11, 70, ''),
(245, 11, 58, '{53}/{54}'),
(246, 11, 59, '{56}/{54}'),
(262, 12, 71, ''),
(263, 12, 72, ''),
(264, 12, 73, ''),
(265, 12, 74, ''),
(266, 12, 75, ''),
(267, 12, 76, ''),
(268, 12, 77, ''),
(269, 12, 78, ''),
(270, 12, 79, ''),
(271, 12, 80, ''),
(272, 12, 81, ''),
(273, 12, 82, ''),
(274, 12, 83, ''),
(275, 12, 84, ''),
(276, 12, 85, ''),
(277, 13, 86, ''),
(278, 13, 88, ''),
(279, 13, 87, ''),
(280, 13, 89, ''),
(281, 13, 90, ''),
(282, 13, 91, ''),
(283, 13, 92, ''),
(284, 13, 93, ''),
(285, 13, 94, ''),
(286, 13, 95, ''),
(287, 13, 96, ''),
(288, 13, 97, ''),
(289, 13, 98, ''),
(290, 13, 99, ''),
(291, 13, 100, ''),
(292, 13, 101, ''),
(293, 13, 102, ''),
(294, 13, 103, '');

-- --------------------------------------------------------

--
-- Table structure for table `patients`
--

CREATE TABLE `patients` (
  `patient_id` int(11) NOT NULL,
  `registration_no` varchar(200) DEFAULT NULL,
  `Unique_id` varchar(50) DEFAULT NULL,
  `registration_date` date DEFAULT NULL,
  `admission_date` date DEFAULT NULL,
  `admission_time` varchar(10) DEFAULT NULL,
  `joiner_name` varchar(100) DEFAULT NULL,
  `joiner_contact` varchar(10) DEFAULT NULL,
  `admission_type` varchar(255) DEFAULT NULL,
  `payer_GSTIN` varchar(255) DEFAULT NULL,
  `UHCD` varchar(50) NOT NULL,
  `department` varchar(255) DEFAULT NULL,
  `yojana_name` varchar(100) DEFAULT NULL,
  `patient_name` varchar(255) NOT NULL,
  `document_id` varchar(255) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `age` varchar(255) DEFAULT NULL,
  `sex` varchar(255) DEFAULT NULL,
  `nationality` varchar(255) DEFAULT NULL,
  `Payer` varchar(50) DEFAULT NULL,
  `Sponser` varchar(50) DEFAULT NULL,
  `billno` varchar(100) NOT NULL,
  `billdt` timestamp NOT NULL DEFAULT current_timestamp(),
  `billcategory` varchar(50) DEFAULT NULL,
  `contact_no` varchar(20) DEFAULT NULL,
  `guardian_name` varchar(255) DEFAULT NULL,
  `relationship` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `pin_code` varchar(10) DEFAULT NULL,
  `refferedby` varchar(255) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `attending_doctor` int(11) DEFAULT NULL,
  `registratin_no_2` varchar(255) DEFAULT NULL,
  `ipd_join_date` date DEFAULT NULL,
  `ipd_join_time` varchar(10) DEFAULT NULL,
  `ot_join_date` date DEFAULT NULL,
  `ot_join_time` varchar(10) DEFAULT NULL,
  `discharge_date` date DEFAULT NULL,
  `discharge_time` varchar(10) DEFAULT NULL,
  `cabin_no` varchar(10) DEFAULT NULL,
  `status` enum('REGISTERED','OPD','IPD','OT','DISCHARGED','EMERGENCY') DEFAULT NULL,
  `registration_time` varchar(100) NOT NULL,
  `weight` varchar(50) NOT NULL,
  `height` varchar(50) NOT NULL,
  `blood_pressure` varchar(50) NOT NULL,
  `pulse_rate` varchar(50) NOT NULL,
  `paymentMethod` varchar(50) DEFAULT NULL,
  `spo2` varchar(50) NOT NULL,
  `provisional_diagnosis` text DEFAULT NULL,
  `first_ipd_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patients`
--

INSERT INTO `patients` (`patient_id`, `registration_no`, `Unique_id`, `registration_date`, `admission_date`, `admission_time`, `joiner_name`, `joiner_contact`, `admission_type`, `payer_GSTIN`, `UHCD`, `department`, `yojana_name`, `patient_name`, `document_id`, `dob`, `age`, `sex`, `nationality`, `Payer`, `Sponser`, `billno`, `billdt`, `billcategory`, `contact_no`, `guardian_name`, `relationship`, `address`, `district`, `state`, `pin_code`, `refferedby`, `remarks`, `attending_doctor`, `registratin_no_2`, `ipd_join_date`, `ipd_join_time`, `ot_join_date`, `ot_join_time`, `discharge_date`, `discharge_time`, `cabin_no`, `status`, `registration_time`, `weight`, `height`, `blood_pressure`, `pulse_rate`, `paymentMethod`, `spo2`, `provisional_diagnosis`, `first_ipd_date`) VALUES
(1, 'OPD2605176632', 'SAI101', '2026-05-17', '2026-05-17', '09:47 PM', NULL, NULL, NULL, NULL, 'SAI101', '7', NULL, 'Soumik Basu Choudhury', '402315156487', '1996-12-14', '29', 'Male', NULL, NULL, NULL, '', '2026-05-17 16:17:18', NULL, '9038027878', NULL, NULL, 'Ravindra Pally Kestopur Asha Garden Block-B', 'Kolkata', 'West Bengal', '700104', 'SELF', '', 9, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'OPD', '21:45:00', '', '', '', '', '', '', NULL, NULL),
(2, 'OPD2605174403', 'SAI102', '2026-05-17', '2026-05-17', '09:57 PM', NULL, NULL, NULL, NULL, 'SAI102', '5', NULL, 'Rohit Shrma', '403322495948', '2006-10-17', '19', 'Male', NULL, NULL, NULL, '', '2026-05-17 16:27:41', NULL, '9832045062', NULL, NULL, 'Neli Nagar Colony', 'Kolkata', 'West Bengal', '700078', 'SELF', 'N/A', 10, NULL, NULL, NULL, '2026-05-23', NULL, NULL, NULL, 'N/A', 'OPD', '21:55:00', '', '', '', '', '', '', NULL, NULL),
(3, 'OPD2605171605', 'SAI103', '2026-05-17', '2026-05-17', '10:00 PM', NULL, NULL, NULL, NULL, 'SAI103', '5', NULL, 'Shahid Kapoor', '403215556888', '1981-06-17', '44', 'Male', NULL, NULL, NULL, '', '2026-05-17 16:30:04', NULL, '9832045225', NULL, NULL, 'Tuffle Road Thane East', 'Mumbai City', 'Maharashtra', '403256', 'SELF', 'N/A', 0, NULL, '2026-05-23', '03:51 PM', '2026-05-23', '03:12 PM', NULL, NULL, '44', 'IPD', '21:57:00', '', '', '', '', '', '', NULL, NULL),
(5, 'IPD2605175874', 'SAI105', '2026-05-17', '2026-05-11', '10:03 PM', NULL, NULL, 'PAYMENT', '21AVSPM5502A2Z0', 'SAI105', '5', NULL, 'Deep Ghosh', '403224888448', '1996-08-27', '29', 'Male', 'Indian', '', '', '', '2026-05-16 18:30:00', '', '9832045125', 'Amal Sinha', 'Father', 'Purpapally Kalikapur', 'Kolkata', 'West Bengal', '700099', NULL, 'N/A', 0, NULL, '2026-05-23', '03:19 PM', '2026-05-23', '03:06 PM', NULL, NULL, '10', 'IPD', '22:09:40', '65', '165', '', '', NULL, '', '', NULL),
(6, 'IPD2605178363', 'SAI106', '2026-05-17', '2026-05-17', '10:12 PM', NULL, NULL, 'PMJY', '21AVSPM5502A2Z0', 'SAI106', '5', 'Ayushman Bharat (CREDIT)', 'Kamal Sinha', '403212448487', '0000-00-00', '28', 'Male', 'Indian', 'Ayushman Bharat (CREDIT)', 'Ayushman Bharat (CREDIT)', '', '2026-05-16 18:30:00', '', '6025455567', 'Samar Sinha', 'Father', 'Neli Nagar Colony', 'Kolkata', 'West Bengal', '700078', NULL, 'N/A', 0, NULL, '2026-05-23', '03:18 PM', '2026-05-23', '03:15 PM', NULL, NULL, '44', 'IPD', '22:13:39', '', '', '', '', NULL, '', '', NULL),
(7, 'OPD2605189603', 'SAI107', '2026-05-18', '2026-05-18', '11:52 AM', NULL, NULL, 'PMJY', '21AVSPM5502A2Z0', 'SAI107', '5', 'Ayushman Bharat (CREDIT)', 'Ritesh Deshmukh', '302457915448', '0000-00-00', '36', 'male', 'Indian', 'Ayushman Bharat (CREDIT)', 'Ayushman Bharat (CREDIT)', '', '2026-05-18 06:16:26', NULL, '6245012054', 'Genelia', 'Wife', 'Tuffle Road East Thane', 'Kalahandi', 'Odisha', '403247', '', '', 4, 'IPD2605189642', NULL, NULL, NULL, NULL, '2026-05-19', '11:35 AM', '3 C', 'DISCHARGED', '11:42:00', '', '', '', '', '', '', NULL, NULL),
(11, 'OPD2605189395', 'SAI108', '2026-05-18', '2026-05-18', '01:51 PM', NULL, NULL, 'PAYMENT', '21AVSPM5502A2Z0', 'SAI108', '5', '', 'Sanjiv Biswas', '403278546889', '1970-06-18', '55', 'male', 'Indian', '', '', '', '2026-05-18 08:21:09', NULL, '6820450239', 'Nihar Biswas', '', 'Purpapally Kalikapur', 'Kolkata', 'West Bengal', '700099', '', 'N/A', 5, 'IPD2605187032', '2026-05-18', '01:58 PM', '2026-05-18', '01:53 PM', '2026-05-18', '14:02', '102', 'DISCHARGED', '13:49:00', '', '', '', '', '', '', NULL, NULL),
(12, 'IPD2605183989', 'SAI109', '2026-05-18', '2026-05-18', '03:28 PM', NULL, NULL, 'PMJY', '21AVSPM5502A2Z0', 'SAI109', '5', 'Gopabandhu (CREDIT)', 'Anisha Sharma', '403214679989', '0000-00-00', '28', 'Female', 'Indian', 'Gopabandhu (CREDIT)', 'Gopabandhu (CREDIT)', '', '2026-05-17 18:30:00', '', '6250430265', 'Ramesh Sharma', 'Father', 'Neli Nagar Colony', 'Kolkata', 'West Bengal', '700078', NULL, '', 7, NULL, '2026-05-18', '03:28 PM', NULL, NULL, '2026-05-19', '11:21 AM', NULL, 'DISCHARGED', '15:32:01', '72', '162', '', '', NULL, '', '', NULL),
(13, 'IPD2605194947', 'SAI110', '2026-05-19', '2026-05-19', '11:35 AM', NULL, NULL, 'PMJY', '21AVSPM5502A2Z0', 'SAI110', '5', 'Gopabandhu (CREDIT)', 'Akhil Ray', '403214548787', '0000-00-00', '51', 'Male', 'Indian', 'Gopabandhu (CREDIT)', 'Gopabandhu (CREDIT)', '', '2026-05-18 18:30:00', '', '9624454874', 'Ram Ray', 'Father', 'Gazol', 'Malda', 'West Bengal', '732016', NULL, 'N/A', 7, NULL, '2026-05-19', '11:35 AM', '2026-05-23', NULL, NULL, NULL, '2', 'OPD', '11:37:09', '', '', '', '', NULL, '', '', NULL),
(17, 'IPD2605194789', 'SAI112', '2026-05-19', '2026-05-19', '12:33 PM', NULL, NULL, 'PMJY', '21AVSPM5502A2Z0', 'SAI112', '5', 'Ayushman Bharat (CREDIT)', 'Aishee Das', '403214864879', '0000-00-00', '', 'Female', 'Indian', 'Ayushman Bharat (CREDIT)', 'Ayushman Bharat (CREDIT)', '', '2026-05-18 18:30:00', '', '6524454648', 'Nimai Das', 'Father', 'Neli Nagar Colony', 'Kolkata', 'West Bengal', '700078', NULL, 'N/A', 7, NULL, '2026-05-23', '03:45 PM', '2026-05-23', NULL, NULL, NULL, '44', 'OPD', '12:34:51', '', '', '', '', NULL, '', '', NULL),
(18, 'IPD2605197866', 'SAI113', '2026-05-19', '2026-05-19', '02:29 PM', NULL, NULL, 'PAYMENT', '21AVSPM5502A2Z0', 'SAI113', '5', NULL, 'Rabin Saha', '402448774654', '0000-00-00', '68', 'Male', 'Indian', '', '', '', '2026-05-18 18:30:00', '', '9038151896', 'Rohit Saha', 'Father', 'R/30 Kamdohori Asha Apartment groud floor flat not:1', 'Kolkata', 'West Bengal', '700084', NULL, 'N/A', 0, NULL, '2026-05-23', '03:18 PM', '2026-05-23', '03:16 PM', NULL, NULL, '44', 'IPD', '14:30:44', '', '', '', '', NULL, '', '', NULL),
(19, 'OPD2605202400', 'SAI114', '2026-05-20', '2026-05-20', '09:11 AM', NULL, NULL, NULL, NULL, 'SAI114', '2', NULL, 'Hiten Tijwani', '402478744888', '1974-10-15', '51', 'Male', NULL, NULL, NULL, '', '2026-05-20 03:41:57', NULL, '6940506320', NULL, NULL, 'R/30 Kamdohori Asha Apartment groud floor flat not:1', '', 'West Bengal', '700084', 'SELF', 'N/A', 8, NULL, '2026-05-23', '12:56 PM', '2026-05-23', NULL, NULL, NULL, 'N/A', 'OPD', '09:10:00', '', '', '', '', '', '', NULL, NULL),
(20, 'OPD2605204064', 'SAI115', '2026-05-20', '2026-05-20', '10:07 AM', NULL, NULL, NULL, NULL, 'SAI115', '7', NULL, 'Astha Roy', '402315063210', '0000-00-00', '20', 'Female', NULL, NULL, NULL, '', '2026-05-20 04:37:43', NULL, '6204650402', NULL, NULL, 'Neli Nagar Colony', '', 'West Bengal', '700078', 'SELF', 'N/A', 6, NULL, NULL, NULL, NULL, NULL, '2026-05-20', '12:58', 'N/A', 'DISCHARGED', '10:06:00', '', '', '', '', '', '', NULL, NULL),
(21, 'IPD2605207704', 'SAI116', '2026-05-20', '2026-05-20', '10:30 AM', NULL, NULL, 'PAYMENT', '21AVSPM5502A2Z0', 'SAI116', '5', NULL, 'Amit Das', '403120635047', '1994-06-20', '31', 'Male', 'Indian', '', '', '', '2026-05-19 18:30:00', '', '6240306590', 'Amar Das', 'Father', 'Gazol', 'Malda', 'West Bengal', '732016', NULL, 'N/A', 5, NULL, '2026-05-23', '03:20 PM', '2026-05-21', '03:55 PM', NULL, NULL, '31', 'IPD', '10:32:11', '', '', '', '', NULL, '', '', NULL),
(22, 'OPD2605203656', 'SAI117', '2026-05-20', '2026-05-20', '01:44 PM', NULL, NULL, 'PAYMENT', '21AVSPM5502A2Z0', 'SAI117', '5', '', 'Pavel Basu', '403259489797', '1995-03-18', '31', 'male', 'Indian', '', '', '', '2026-05-20 08:10:05', NULL, '6987040125', 'Niranjan Basu Choudhury', 'Father', 'No.1 govt. Colony Ravindra AvenueMadhumaya Aprtment 2nd Floor F-2A', 'Kalahandi', 'Odisha', '', '', 'N/A', 6, 'IPD2605208039', '2026-05-25', NULL, '2026-05-23', NULL, NULL, NULL, '3', 'IPD', '13:35:00', '', '', '', '', '', '', NULL, NULL),
(23, 'OPD2605212025', 'SAI118', '2026-05-21', '2026-05-21', '11:50 AM', NULL, NULL, NULL, NULL, 'SAI118', '7', NULL, 'Pallav Bose', '403257988955', '1992-10-19', '33', 'Male', NULL, NULL, NULL, '', '2026-05-21 06:20:11', NULL, '9832040526', NULL, NULL, 'Gazol', 'Malda', 'West Bengal', '732016', 'SELF', 'N/A', 4, NULL, '2026-05-23', '03:20 PM', '2026-05-23', NULL, NULL, NULL, 'N/A', 'OPD', '11:48:00', '', '', '', '', '', '', NULL, NULL),
(24, 'OPD2605217863', 'SAI119', '2026-05-21', '2026-05-21', '12:20 PM', NULL, NULL, NULL, NULL, 'SAI119', '2', NULL, 'Shaheb Mukherjee', '403122549878', '1996-10-22', '29', 'Male', NULL, NULL, NULL, '', '2026-05-21 06:50:26', NULL, '9614050632', NULL, NULL, 'R/30 Kamdohori Asha Apartment groud floor flat not:1', 'Kolkata', 'West Bengal', '700084', 'SELF', 'N/A', 2, NULL, '2026-05-25', NULL, '2026-05-23', NULL, NULL, NULL, 'N/A', 'IPD', '12:19:00', '', '', '', '', '', '', NULL, NULL),
(25, 'OPD2605219272', 'SAI120', '2026-05-21', '2026-05-21', '12:48 PM', NULL, NULL, NULL, NULL, 'SAI120', '7', NULL, 'Anirban Sen', '403796246545', '1985-09-23', '40', 'Male', NULL, NULL, NULL, '', '2026-05-21 07:18:18', NULL, '6520840563', NULL, NULL, 'No.1 Govt.Colony Ravindra Avenue Madhumaya Apartment F-3A', 'Malda', 'West Bengal', '732101', 'SELF', 'N/A', 5, NULL, NULL, NULL, NULL, NULL, '2026-05-21', '16:12', 'N/A', 'DISCHARGED', '12:46:00', '', '', '', '', '', '', NULL, NULL),
(26, 'IPD2605217049', 'SAI121', '2026-05-21', '2026-05-21', '01:24 PM', NULL, NULL, 'INSURANCE', '21AVSPM5502A2Z0', 'SAI121', '5', NULL, 'Ankita Sarkar', '702216544877', '1998-04-17', '28', 'Female', 'Indian', 'Ayushman Bharat (CREDIT)', 'Ayushman Bharat (CREDIT)', '', '2026-05-20 18:30:00', '', '8100549898', 'Akil Priyo Sarkar', 'Father', 'Krishna Pally Kalsangha Puja Pandel', 'Malda', 'West Bengal', '732101', NULL, 'N/A', 3, NULL, '2026-05-21', '04:23 PM', '2026-05-21', '03:54 PM', NULL, NULL, '42', 'IPD', '13:28:43', '65', '152', '', '', NULL, '', '', NULL),
(27, 'IPD2605227225', 'SAI122', '2026-05-22', '2026-05-22', '10:35 AM', NULL, NULL, 'INSURANCE', '21AVSPM5502A2Z0', 'SAI122', '5', NULL, 'Amrit Singh Rajput', '403175665679', '0000-00-00', '31', 'Female', 'Indian', 'Ayushman Bharat (CREDIT)', 'Ayushman Bharat (CREDIT)', '', '2026-05-21 18:30:00', '', '9614060402', 'Samar Singh Rajput', 'Father', 'Neli Nagar Colony', 'Kolkata', 'West Bengal', '700078', NULL, 'N/A', 6, NULL, '2026-05-25', NULL, '2026-05-23', NULL, NULL, NULL, '10', 'IPD', '11:04:44', '', '', '', '', NULL, '', '', NULL),
(28, 'OPD2605222885', 'SAI123', '2026-05-22', '2026-05-22', '11:24 AM', NULL, NULL, NULL, NULL, 'SAI123', '7', NULL, 'Asim Bhakat', '403214848989', '1957-10-22', '68', 'Male', NULL, NULL, NULL, '', '2026-05-22 05:54:22', NULL, '9614050236', NULL, NULL, 'Gazol', 'Malda', 'West Bengal', '732016', 'SELF', 'N/A', 6, NULL, NULL, NULL, NULL, NULL, '2026-05-22', '17:15', 'N/A', 'DISCHARGED', '11:23:00', '', '', '', '', '', '', NULL, NULL),
(29, 'OPD2605226449', 'SAI124', '2026-05-22', '2026-05-22', '04:26 PM', NULL, NULL, 'PAYMENT', '21AVSPM5502A2Z0', 'SAI124', '5', '', 'Abhisekh Banerjee', '403578988787', '1987-11-07', '38', 'male', 'Indian', '', '', '', '2026-05-22 06:35:55', NULL, '9732045023', 'Mamata Banerjee', 'Mother', '30B, Harish Chatterjee Street', 'Kalahandi', 'Odisha', '700026', '', 'N/A', 2, 'IPD2605228440', '2026-05-23', '03:20 PM', '2026-05-23', NULL, NULL, NULL, '12', 'OPD', '11:50:00', '', '', '', '', '', '', NULL, NULL),
(30, 'IPD2605228088', 'SAI125', '2026-05-22', '2026-05-22', '01:25 PM', NULL, NULL, 'PAYMENT', '21AVSPM5502A2Z0', 'SAI125', '5', NULL, 'Arijit Singh', '403114487879', '1989-01-09', '37', 'Male', 'Indian', '', '', '', '2026-05-21 18:30:00', '', '9614050623', 'Asit Singh', 'Father', 'B2/51 Ashokh Mukherjee Lane', 'Kolkata', 'West Bengal', '700113', NULL, 'N/A', 7, NULL, '2026-05-23', NULL, '2026-05-23', '01:03 PM', NULL, NULL, '7', 'IPD', '13:34:21', '', '', '', '', NULL, '', '', NULL),
(31, 'OPD2605239494', 'SAI126', '2026-05-23', '2026-05-23', '03:59 PM', NULL, NULL, NULL, NULL, 'SAI126', '7', NULL, 'Amresh Sarkar', '421231564648', '0000-00-00', '35', 'Female', NULL, NULL, NULL, '', '2026-05-23 10:29:09', NULL, '6017484878', NULL, NULL, 'B2/51 Ashokh Mukherjee Lane', '', 'West Bengal', '700113', 'SELF', 'N/A', 2, NULL, '2026-05-23', '04:05 PM', '2026-05-23', NULL, '2026-05-23', '16:08', 'N/A', 'DISCHARGED', '15:58:00', '', '', '', '', '', '', NULL, NULL),
(32, 'OPD2605238038', 'SAI127', '2026-05-23', '2026-05-23', '04:08 PM', NULL, NULL, NULL, NULL, 'SAI127', '3', NULL, 'Sashi Mandal', '423265565959', '0000-00-00', '38', 'Male', NULL, NULL, NULL, '', '2026-05-23 10:38:00', NULL, '4015415648', NULL, NULL, 'Purpapally Kalikapur', '', 'West Bengal', '700099', 'SELF', 'N/A', 9, NULL, '2026-05-23', NULL, '2026-05-23', NULL, NULL, NULL, 'N/A', 'IPD', '16:07:00', '', '', '', '', '', '', NULL, NULL),
(33, 'IPD2605238847', 'SAI128', '2026-05-23', '2026-05-23', '04:17 PM', NULL, NULL, 'PAYMENT', '21AVSPM5502A2Z0', 'SAI128', '7', NULL, 'Sam Khan', '525256256236', '0000-00-00', '53', 'Male', 'Indian', '', '', '', '2026-05-22 18:30:00', '', '7001786598', 'samyal khan', 'Father', '', 'Kalahandi', 'Odisha', '', NULL, 'N/A', 9, NULL, '2026-05-23', NULL, '2026-05-23', NULL, NULL, NULL, '6', 'IPD', '16:18:18', '', '', '', '', NULL, '', '', NULL),
(34, 'IPD2605259217', 'SAI129', '2026-05-25', '2026-05-25', '10:58 AM', NULL, NULL, 'PAYMENT', '21AVSPM5502A2Z0', 'SAI129', '3', NULL, 'Raja Chauhan', '401516541487', '0000-00-00', '56', 'Male', 'Indian', '', '', '', '2026-05-24 18:30:00', '', '9832045151', 'Ami Chuhan', 'Father', 'Neli Nagar Colony', 'Kolkata', 'West Bengal', '700078', NULL, 'N/A', 2, NULL, '2026-05-25', NULL, '2026-05-25', NULL, '2026-05-25', '17:13', '38', 'DISCHARGED', '10:59:55', '', '', '', '', NULL, '', '', NULL),
(35, 'OPD2605259961', 'SAI130', '2026-05-25', '2026-05-25', '03:47 PM', NULL, NULL, NULL, NULL, 'SAI130', '5', NULL, 'Sumit Paul', '465464847879', '0000-00-00', '35', 'Male', NULL, NULL, NULL, '', '2026-05-25 10:17:35', NULL, '9840559988', NULL, NULL, 'Gazol', 'Malda', 'West Bengal', '732016', 'SELF', 'N/A', 7, NULL, '2026-05-25', NULL, '2026-05-25', NULL, '2026-05-25', '05:14 PM', NULL, 'DISCHARGED', '15:42:00', '', '', '', '', '', '', NULL, NULL),
(36, 'OPD2605257946', 'SAI131', '2026-05-25', '2026-05-25', '04:45 PM', NULL, NULL, NULL, NULL, 'SAI131', '3', NULL, 'Subhomita Chakroborty', '221487489797', '0000-00-00', '45', 'Female', NULL, NULL, NULL, '', '2026-05-25 11:15:06', NULL, '9871211546', NULL, NULL, 'B2/51 Ashokh Mukherjee Lane', 'Kolkata', 'West Bengal', '700113', 'SELF', 'N/A', 8, NULL, NULL, NULL, '2026-05-25', NULL, NULL, NULL, 'N/A', 'OT', '16:44:00', '', '', '', '', '', '', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `patient_document`
--

CREATE TABLE `patient_document` (
  `document_id` int(11) NOT NULL,
  `document_title` text NOT NULL,
  `document_image` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `patient_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `patient_flow`
--

CREATE TABLE `patient_flow` (
  `flow_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `type` text NOT NULL,
  `status` enum('OPD','IPD','OT','CABIN') NOT NULL,
  `remarks` text DEFAULT NULL,
  `attended_doctor` text DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `date_time` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient_flow`
--

INSERT INTO `patient_flow` (`flow_id`, `patient_id`, `type`, `status`, `remarks`, `attended_doctor`, `joining_date`, `date_time`, `created_at`) VALUES
(1, 1, 'Patient Registered', 'OPD', '', '9', '2026-05-17', '2026-05-17 21:47:18', '2026-05-17 21:47:18'),
(2, 2, 'Patient Registered', 'OPD', '', '10', '2026-05-17', '2026-05-17 21:57:41', '2026-05-17 21:57:41'),
(3, 3, 'Patient Registered', 'OPD', '', '8', '2026-05-17', '2026-05-17 22:00:04', '2026-05-17 22:00:04'),
(11, 7, 'Patient Registered', 'OPD', '', '7', '2026-05-18', '2026-05-18 11:46:26', '2026-05-18 11:46:26'),
(12, 7, 'IPD SHIFT', 'IPD', NULL, '4', NULL, '2026-05-18 11:55:06', '2026-05-18 11:55:06'),
(13, 11, 'Patient Registered', 'OPD', '', '5', '2026-05-18', '2026-05-18 13:51:09', '2026-05-18 13:51:09'),
(14, 11, 'IPD SHIFT', 'IPD', NULL, '5', NULL, '2026-05-18 13:52:08', '2026-05-18 13:52:08'),
(15, 11, 'Joining', 'OT', NULL, 'Dr. BISWARANJAN ROUT', NULL, '2026-05-18 13:53:23', '2026-05-18 13:53:23'),
(16, 11, 'Joining', 'IPD', NULL, 'Dr. BISWARANJAN ROUT', NULL, '2026-05-18 14:01:25', '2026-05-18 14:01:25'),
(17, 11, 'Deallocated All Cabins', 'CABIN', NULL, 'Dr. BISWARANJAN ROUT', NULL, '2026-05-18 14:02:26', '2026-05-18 14:02:26'),
(18, 11, 'Discharged', '', NULL, 'Dr. BISWARANJAN ROUT', NULL, '2026-05-18 14:02:26', '2026-05-18 14:02:26'),
(19, 2, 'LAB PACKAGE', 'OPD', 'INVESTIGATION REPORT ON STOOL', NULL, '2026-05-19', '19-05-2026 10:50 AM', '2026-05-19 10:50:12'),
(20, 12, 'Deallocated All Cabins', 'CABIN', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-19 11:21:39', '2026-05-19 11:21:39'),
(21, 12, 'Direct Discharged', '', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-19 11:21:39', '2026-05-19 11:21:39'),
(22, 7, 'Deallocated All Cabins', 'CABIN', NULL, 'Dr. KAMAL PRADHAN', NULL, '2026-05-19 11:35:10', '2026-05-19 11:35:10'),
(23, 7, 'Direct Discharged', '', NULL, 'Dr. KAMAL PRADHAN', NULL, '2026-05-19 11:35:10', '2026-05-19 11:35:10'),
(24, 17, 'Patient Registered', 'IPD', '', '7', '2026-05-19', '2026-05-19 12:34:51', '2026-05-19 12:34:51'),
(25, 18, 'Patient Registered', 'IPD', '', '3', '2026-05-19', '2026-05-19 14:30:44', '2026-05-19 14:30:44'),
(26, 18, 'Joining', 'OT', NULL, 'Dr. DEEPAK KUMAR DAS', NULL, '2026-05-19 14:32:09', '2026-05-19 14:32:09'),
(27, 13, 'LAB TEST', 'OPD', 'Absolute Eosinophil Count', NULL, '2026-05-19', '19-05-2026 03:08 PM', '2026-05-19 15:08:30'),
(28, 13, 'LAB PACKAGE', 'OPD', 'KIDNEY FUNCTION TEST(KFT)', NULL, '2026-05-19', '19-05-2026 03:08 PM', '2026-05-19 15:08:30'),
(29, 18, 'Joining', 'IPD', NULL, 'Dr. DEEPAK KUMAR DAS', NULL, '2026-05-19 15:17:01', '2026-05-19 15:17:01'),
(30, 18, 'LAB PACKAGE', 'OPD', 'LIPID PROFILE', NULL, '2026-05-19', '19-05-2026 03:18 PM', '2026-05-19 15:18:02'),
(31, 19, 'Patient Registered', 'OPD', '', '8', '2026-05-20', '2026-05-20 09:11:57', '2026-05-20 09:11:57'),
(32, 20, 'Patient Registered', 'OPD', '', '6', '2026-05-20', '2026-05-20 10:07:43', '2026-05-20 10:07:43'),
(33, 21, 'Patient Registered', 'IPD', '', '5', '2026-05-20', '2026-05-20 10:32:11', '2026-05-20 10:32:11'),
(34, 20, 'Deallocated All Cabins', 'CABIN', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-20 12:57:40', '2026-05-20 12:57:40'),
(35, 20, 'Discharged', '', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-20 12:57:40', '2026-05-20 12:57:40'),
(36, 22, 'Patient Registered', 'OPD', '', '6', '2026-05-20', '2026-05-20 13:40:05', '2026-05-20 13:40:05'),
(37, 22, 'LAB PACKAGE', 'OPD', 'LIPID PROFILE', NULL, '2026-05-20', '20-05-2026 01:40 PM', '2026-05-20 13:40:34'),
(38, 22, 'LAB PACKAGE', 'OPD', 'Hemorrhoids', NULL, '2026-05-20', '20-05-2026 01:40 PM', '2026-05-20 13:40:34'),
(39, 22, 'IPD SHIFT', 'IPD', NULL, '6', NULL, '2026-05-20 13:45:29', '2026-05-20 13:45:29'),
(40, 22, 'Joining', 'OT', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-20 13:47:29', '2026-05-20 13:47:29'),
(41, 22, 'Joining', 'IPD', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-20 15:44:02', '2026-05-20 15:44:02'),
(42, 23, 'Patient Registered', 'OPD', '', '4', '2026-05-21', '2026-05-21 11:50:11', '2026-05-21 11:50:11'),
(43, 24, 'Patient Registered', 'OPD', '', '2', '2026-05-21', '2026-05-21 12:20:26', '2026-05-21 12:20:26'),
(44, 25, 'Patient Registered', 'OPD', '', '5', '2026-05-21', '2026-05-21 12:48:18', '2026-05-21 12:48:18'),
(45, 26, 'Patient Registered', 'IPD', '', '3', '2026-05-21', '2026-05-21 13:28:43', '2026-05-21 13:28:43'),
(46, 26, 'Joining', 'OT', NULL, 'Dr. DEEPAK KUMAR DAS', NULL, '2026-05-21 15:54:20', '2026-05-21 15:54:20'),
(47, 21, 'Joining', 'OT', NULL, 'Dr. BISWARANJAN ROUT', NULL, '2026-05-21 15:56:09', '2026-05-21 15:56:09'),
(48, 25, 'Deallocated All Cabins', 'CABIN', NULL, 'Dr. BISWARANJAN ROUT', NULL, '2026-05-21 16:12:30', '2026-05-21 16:12:30'),
(49, 25, 'Discharged', '', NULL, 'Dr. BISWARANJAN ROUT', NULL, '2026-05-21 16:12:30', '2026-05-21 16:12:30'),
(50, 26, 'Joining', 'IPD', NULL, 'Dr. DEEPAK KUMAR DAS', NULL, '2026-05-21 16:23:14', '2026-05-21 16:23:14'),
(51, 27, 'Patient Registered', 'IPD', '', '6', '2026-05-22', '2026-05-22 11:04:44', '2026-05-22 11:04:44'),
(52, 28, 'Patient Registered', 'OPD', '', '6', '2026-05-22', '2026-05-22 11:24:22', '2026-05-22 11:24:22'),
(53, 29, 'Patient Registered', 'OPD', '', '6', '2026-05-22', '2026-05-22 12:05:55', '2026-05-22 12:05:55'),
(54, 30, 'Patient Registered', 'IPD', '', '7', '2026-05-22', '2026-05-22 13:34:21', '2026-05-22 13:34:21'),
(55, 29, 'IPD SHIFT', 'IPD', NULL, '2', NULL, '2026-05-22 16:27:40', '2026-05-22 16:27:40'),
(56, 29, 'Joining', 'OPD', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-22 16:28:17', '2026-05-22 16:28:17'),
(57, 29, 'Joining', 'IPD', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-22 16:28:31', '2026-05-22 16:28:31'),
(58, 28, 'Deallocated All Cabins', 'CABIN', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-22 17:15:36', '2026-05-22 17:15:36'),
(59, 28, 'Discharged', '', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-22 17:15:36', '2026-05-22 17:15:36'),
(60, 24, 'Joining', 'IPD', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 12:44:33', '2026-05-23 12:44:33'),
(61, 27, 'Joining', 'OT', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-23 12:46:13', '2026-05-23 12:46:13'),
(62, 23, 'Joining', 'OT', NULL, 'Dr. KAMAL PRADHAN', NULL, '2026-05-23 12:48:03', '2026-05-23 12:48:03'),
(63, 23, 'Joining', 'OPD', NULL, 'Dr. KAMAL PRADHAN', NULL, '2026-05-23 12:50:40', '2026-05-23 12:50:40'),
(64, 23, 'Joining', 'OT', NULL, 'Dr. KAMAL PRADHAN', NULL, '2026-05-23 12:51:01', '2026-05-23 12:51:01'),
(65, 19, 'Joining', 'OT', NULL, 'Dr. SUVASIS SAMAL', NULL, '2026-05-23 12:53:52', '2026-05-23 12:53:52'),
(66, 19, 'Joining', 'IPD', NULL, 'Dr. SUVASIS SAMAL', NULL, '2026-05-23 12:56:11', '2026-05-23 12:56:11'),
(67, 24, 'Joining', 'OT', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 12:56:25', '2026-05-23 12:56:25'),
(68, 24, 'Joining', 'IPD', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 13:00:01', '2026-05-23 13:00:01'),
(69, 29, 'Joining', 'OT', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 13:00:12', '2026-05-23 13:00:12'),
(70, 30, 'Joining', 'OT', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-23 13:03:37', '2026-05-23 13:03:37'),
(71, 23, 'Joining', 'IPD', NULL, 'Dr. KAMAL PRADHAN', NULL, '2026-05-23 13:05:38', '2026-05-23 13:05:38'),
(72, 24, 'Joining', 'OT', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 13:05:48', '2026-05-23 13:05:48'),
(73, 27, 'Joining', 'IPD', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-23 13:19:32', '2026-05-23 13:19:32'),
(74, 3, 'Joining', 'OT', NULL, 'Dr. SUVASIS SAMAL', NULL, '2026-05-23 13:19:42', '2026-05-23 13:19:42'),
(75, 3, 'Joining', 'IPD', NULL, 'Dr. SUVASIS SAMAL', NULL, '2026-05-23 13:29:14', '2026-05-23 13:29:14'),
(76, 3, 'Joining', 'OT', NULL, 'Dr. SUVASIS SAMAL', NULL, '2026-05-23 13:29:30', '2026-05-23 13:29:30'),
(77, 23, 'Joining', 'OPD', NULL, 'Dr. KAMAL PRADHAN', NULL, '2026-05-23 13:37:59', '2026-05-23 13:37:59'),
(78, 23, 'Joining', 'OT', NULL, 'Dr. KAMAL PRADHAN', NULL, '2026-05-23 13:38:07', '2026-05-23 13:38:07'),
(79, 24, 'Joining', 'IPD', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 14:44:31', '2026-05-23 14:44:31'),
(80, 24, 'Joining', 'OT', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 14:44:43', '2026-05-23 14:44:43'),
(81, 3, 'Joining', 'OT', NULL, NULL, NULL, '2026-05-23 15:05:53', '2026-05-23 15:05:53'),
(82, 3, 'Joining', 'IPD', NULL, NULL, NULL, '2026-05-23 15:06:02', '2026-05-23 15:06:02'),
(83, 5, 'Joining', 'OT', NULL, NULL, NULL, '2026-05-23 15:06:46', '2026-05-23 15:06:46'),
(84, 3, 'Joining', 'OT', NULL, NULL, NULL, '2026-05-23 15:13:06', '2026-05-23 15:13:06'),
(85, 6, 'Joining', 'OT', NULL, NULL, NULL, '2026-05-23 15:15:42', '2026-05-23 15:15:42'),
(86, 18, 'Joining', 'OT', NULL, NULL, NULL, '2026-05-23 15:16:24', '2026-05-23 15:16:24'),
(87, 18, 'Joining', 'IPD', NULL, NULL, NULL, '2026-05-23 15:18:28', '2026-05-23 15:18:28'),
(88, 17, 'Joining', 'OT', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-23 15:18:53', '2026-05-23 15:18:53'),
(89, 6, 'Joining', 'IPD', NULL, NULL, NULL, '2026-05-23 15:19:28', '2026-05-23 15:19:28'),
(90, 5, 'Joining', 'IPD', NULL, NULL, NULL, '2026-05-23 15:19:50', '2026-05-23 15:19:50'),
(91, 24, 'Joining', 'OPD', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 15:20:02', '2026-05-23 15:20:02'),
(92, 23, 'Joining', 'IPD', NULL, 'Dr. KAMAL PRADHAN', NULL, '2026-05-23 15:20:15', '2026-05-23 15:20:15'),
(93, 21, 'Joining', 'IPD', NULL, 'Dr. BISWARANJAN ROUT', NULL, '2026-05-23 15:20:33', '2026-05-23 15:20:33'),
(94, 30, 'Joining', 'IPD', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-23 15:20:45', '2026-05-23 15:20:45'),
(95, 29, 'Joining', 'IPD', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 15:21:00', '2026-05-23 15:21:00'),
(96, 23, 'Joining', 'OT', NULL, 'Dr. KAMAL PRADHAN', NULL, '2026-05-23 15:32:55', '2026-05-23 15:32:55'),
(97, 29, 'Joining', 'OT', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 15:41:55', '2026-05-23 15:41:55'),
(98, 17, 'Joining', 'IPD', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-23 15:45:46', '2026-05-23 15:45:46'),
(99, 17, 'Joining', 'OT', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-23 15:45:55', '2026-05-23 15:45:55'),
(100, 24, 'Joining', 'OT', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 15:47:31', '2026-05-23 15:47:31'),
(101, 2, 'Joining', 'OT', NULL, 'Dr. SUSHREE JAGADEB', NULL, '2026-05-23 15:48:19', '2026-05-23 15:48:19'),
(102, 3, 'Joining', 'IPD', NULL, NULL, NULL, '2026-05-23 15:51:18', '2026-05-23 15:51:18'),
(103, 27, 'Joining', 'OT', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-23 15:51:25', '2026-05-23 15:51:25'),
(104, 27, 'Joining', 'IPD', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-23 15:53:30', '2026-05-23 15:53:30'),
(105, 27, 'Joining', 'OT', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-23 15:53:54', '2026-05-23 15:53:54'),
(106, 27, 'Joining', 'IPD', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-23 15:54:34', '2026-05-23 15:54:34'),
(107, 27, 'Joining', 'OT', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-23 15:54:41', '2026-05-23 15:54:41'),
(108, 27, 'Joining', 'IPD', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-23 15:57:46', '2026-05-23 15:57:46'),
(109, 27, 'Joining', 'OT', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-23 15:57:57', '2026-05-23 15:57:57'),
(110, 31, 'Patient Registered', 'OPD', '', '2', '2026-05-23', '2026-05-23 15:59:09', '2026-05-23 15:59:09'),
(111, 31, 'Joining', 'OT', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 15:59:30', '2026-05-23 15:59:30'),
(112, 31, 'Joining', 'IPD', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 16:05:17', '2026-05-23 16:05:17'),
(113, 31, 'Joining', 'OT', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 16:05:26', '2026-05-23 16:05:26'),
(114, 32, 'Patient Registered', 'OPD', '', '9', '2026-05-23', '2026-05-23 16:08:00', '2026-05-23 16:08:00'),
(115, 32, 'Joining', 'OT', NULL, 'Dr. ARPITA DASH', NULL, '2026-05-23 16:08:16', '2026-05-23 16:08:16'),
(116, 31, 'Deallocated All Cabins', 'CABIN', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 16:08:28', '2026-05-23 16:08:28'),
(117, 31, 'Discharged', '', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-23 16:08:28', '2026-05-23 16:08:28'),
(118, 32, 'Joining', 'IPD', NULL, 'Dr. ARPITA DASH', NULL, '2026-05-23 16:09:12', '2026-05-23 16:09:12'),
(119, 32, 'Joining', 'OT', NULL, 'Dr. ARPITA DASH', NULL, '2026-05-23 16:09:18', '2026-05-23 16:09:18'),
(120, 33, 'Patient Registered', 'IPD', '', '9', '2026-05-23', '2026-05-23 16:18:18', '2026-05-23 16:18:18'),
(121, 33, 'Joining', 'OT', NULL, 'Dr. ARPITA DASH', NULL, '2026-05-23 16:18:27', '2026-05-23 16:18:27'),
(122, 33, 'Joining', 'IPD', NULL, 'Dr. ARPITA DASH', NULL, '2026-05-23 16:26:43', '2026-05-23 16:26:43'),
(123, 19, 'Joining', 'OT', NULL, 'Dr. SUVASIS SAMAL', NULL, '2026-05-23 16:26:51', '2026-05-23 16:26:51'),
(124, 22, 'Joining', 'OT', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-23 16:29:24', '2026-05-23 16:29:24'),
(125, 32, 'Joining', 'IPD', NULL, 'Dr. ARPITA DASH', NULL, '2026-05-23 16:39:26', '2026-05-23 16:39:26'),
(126, 30, 'Joining', 'IPD', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-23 16:39:34', '2026-05-23 16:39:34'),
(127, 13, 'Joining', 'OT', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-23 16:39:51', '2026-05-23 16:39:51'),
(128, 34, 'Patient Registered', 'IPD', '', '2', '2026-05-25', '2026-05-25 10:59:55', '2026-05-25 10:59:55'),
(129, 34, 'Joining', 'OT', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-25 11:03:02', '2026-05-25 11:03:02'),
(130, 27, 'Joining', 'OPD', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-25 14:05:04', '2026-05-25 14:05:04'),
(131, 19, 'Joining', 'OPD', NULL, 'Dr. SUVASIS SAMAL', NULL, '2026-05-25 14:05:17', '2026-05-25 14:05:17'),
(132, 17, 'Joining', 'OPD', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-25 14:05:30', '2026-05-25 14:05:30'),
(133, 27, 'Joining', 'IPD', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-25 14:05:40', '2026-05-25 14:05:40'),
(134, 22, 'Joining', 'IPD', NULL, 'DR. HARAPRASAD PARIDA', NULL, '2026-05-25 14:05:59', '2026-05-25 14:05:59'),
(135, 13, 'Joining', 'OPD', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-25 14:06:10', '2026-05-25 14:06:10'),
(136, 29, 'Joining', 'OPD', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-25 14:06:32', '2026-05-25 14:06:32'),
(137, 23, 'Joining', 'OPD', NULL, 'Dr. KAMAL PRADHAN', NULL, '2026-05-25 14:06:49', '2026-05-25 14:06:49'),
(138, 2, 'Joining', 'OPD', NULL, 'Dr. SUSHREE JAGADEB', NULL, '2026-05-25 14:07:05', '2026-05-25 14:07:05'),
(139, 34, 'Joining', 'IPD', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-25 14:07:33', '2026-05-25 14:07:33'),
(140, 24, 'Joining', 'IPD', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-25 14:08:30', '2026-05-25 14:08:30'),
(141, 35, 'Patient Registered', 'OPD', '', '7', '2026-05-25', '2026-05-25 15:47:35', '2026-05-25 15:47:35'),
(142, 35, 'Joining', 'OT', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-25 15:48:01', '2026-05-25 15:48:01'),
(143, 35, 'Joining', 'IPD', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-25 16:31:17', '2026-05-25 16:31:17'),
(144, 34, 'Joining', 'OPD', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-25 16:34:12', '2026-05-25 16:34:12'),
(145, 36, 'Patient Registered', 'OPD', '', '8', '2026-05-25', '2026-05-25 16:45:06', '2026-05-25 16:45:06'),
(146, 36, 'Joining', 'OT', NULL, 'Dr. SUVASIS SAMAL', NULL, '2026-05-25 16:45:29', '2026-05-25 16:45:29'),
(147, 34, 'Deallocated All Cabins', 'CABIN', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-25 17:13:34', '2026-05-25 17:13:34'),
(148, 34, 'Discharged', '', NULL, 'Dr. JITENDRA SARANGI', NULL, '2026-05-25 17:13:34', '2026-05-25 17:13:34'),
(149, 35, 'Deallocated All Cabins', 'CABIN', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-25 17:14:36', '2026-05-25 17:14:36'),
(150, 35, 'Direct Discharged', '', NULL, 'Dr. BIJAY KUMAR KHUNTIA', NULL, '2026-05-25 17:14:36', '2026-05-25 17:14:36');

-- --------------------------------------------------------

--
-- Table structure for table `patient_packages`
--

CREATE TABLE `patient_packages` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `remaining_amount` decimal(10,2) NOT NULL,
  `status` enum('Active','Completed') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `incentive_amount` decimal(10,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient_packages`
--

INSERT INTO `patient_packages` (`id`, `patient_id`, `package_id`, `remaining_amount`, `status`, `created_at`, `incentive_amount`) VALUES
(1, 6, 296, 69500.00, 'Active', '2026-05-17 16:43:39', 0.00),
(3, 7, 296, 69500.00, 'Active', '2026-05-18 06:25:06', 0.00),
(4, 12, 322, 81900.00, 'Active', '2026-05-18 10:02:01', 0.00),
(5, 13, 259, 57500.00, 'Active', '2026-05-19 06:07:09', 0.00),
(8, 17, 296, 69500.00, 'Active', '2026-05-19 07:04:51', 0.00),
(9, 26, 296, 69500.00, 'Active', '2026-05-21 07:58:43', 0.00),
(10, 27, 296, 69500.00, 'Active', '2026-05-22 05:34:44', 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `patient_visits`
--

CREATE TABLE `patient_visits` (
  `visit_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `visit_type` enum('OPD','IPD','LAB') NOT NULL,
  `source` enum('DIRECT','HOSPITAL') DEFAULT 'DIRECT',
  `reference_id` int(11) DEFAULT NULL COMMENT 'OPD/IPD prescription or reference',
  `doctor_id` int(11) DEFAULT NULL,
  `visit_date` datetime DEFAULT current_timestamp(),
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pharma_prescriptions`
--

CREATE TABLE `pharma_prescriptions` (
  `prescription_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `remarks` text NOT NULL,
  `prescription_date` datetime DEFAULT current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `prescription_status` enum('DELIVERED','PENDING') NOT NULL DEFAULT 'PENDING',
  `send_pharma` enum('SEND','NOT-SEND') DEFAULT 'NOT-SEND'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pharma_prescriptions`
--

INSERT INTO `pharma_prescriptions` (`prescription_id`, `patient_id`, `doctor_id`, `remarks`, `prescription_date`, `created_at`, `updated_at`, `prescription_status`, `send_pharma`) VALUES
(1, 3, 5, '', '2026-05-02 17:23:00', '2026-05-02 11:53:50', '2026-05-02 11:53:50', 'PENDING', 'SEND'),
(2, 2, 7, '', '2026-05-02 17:25:00', '2026-05-02 11:55:13', '2026-05-02 11:55:13', 'PENDING', 'SEND'),
(3, 2, 7, '', '2026-05-02 17:32:00', '2026-05-02 12:02:29', '2026-05-02 12:02:42', 'DELIVERED', 'SEND'),
(4, 9, 5, '', '2026-05-03 12:02:00', '2026-05-03 06:33:14', '2026-05-03 06:33:14', 'PENDING', 'SEND'),
(5, 11, 5, '', '2026-05-18 14:02:00', '2026-05-18 08:32:44', '2026-05-18 08:32:44', 'PENDING', 'SEND'),
(6, 20, 6, '', '2026-05-20 12:57:00', '2026-05-20 07:27:57', '2026-05-20 07:27:57', 'PENDING', 'SEND'),
(7, 20, 6, '', '2026-05-20 12:57:00', '2026-05-20 07:28:04', '2026-05-20 07:28:04', 'PENDING', 'SEND'),
(8, 31, 2, '', '2026-05-23 16:08:00', '2026-05-23 10:38:44', '2026-05-23 10:38:44', 'PENDING', 'SEND');

-- --------------------------------------------------------

--
-- Table structure for table `pharma_prescription_items`
--

CREATE TABLE `pharma_prescription_items` (
  `item_id` int(11) NOT NULL,
  `prescription_id` int(11) NOT NULL,
  `medicine_name` varchar(255) NOT NULL,
  `dosage` varchar(100) DEFAULT NULL,
  `dosage_duration` varchar(50) DEFAULT NULL,
  `dosage_interval` varchar(50) DEFAULT NULL,
  `eating_time` varchar(50) DEFAULT NULL,
  `remarks` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pharma_prescription_items`
--

INSERT INTO `pharma_prescription_items` (`item_id`, `prescription_id`, `medicine_name`, `dosage`, `dosage_duration`, `dosage_interval`, `eating_time`, `remarks`) VALUES
(1, 1, 'testing4', '20', 'Only One Day', 'Daily Morning', 'After Meal', NULL),
(2, 2, 'Enoxaparin 40mg Injection', '20', 'Only One Day', 'Daily Morning', 'After Meal', NULL),
(3, 3, 'Metronidazole Injection 500mg', '20', 'Only One Day', 'Daily Morning', 'After Meal', NULL),
(4, 4, 'ANDROTAS', '20', 'Only One Day', 'Daily Morning', 'After Meal', NULL),
(5, 5, 'Progesterone Injection 100mg', '20', 'Only One Day', 'Daily Morning', 'Defore Meal', NULL),
(6, 6, 'Progesterone Injection 100mg', '20', 'Only One Day', 'Daily Morning', 'Defore Meal', NULL),
(7, 7, 'Progesterone Injection 100mg', '', 'Only One Day', 'Daily Morning', 'Defore Meal', NULL),
(8, 8, 'Progesterone Injection 100mg', '20', 'Only One Day', 'Daily Morning', 'Defore Meal', NULL),
(9, 8, 'Progesterone Injection 100mg', '', 'only one day', 'daily morning', 'before meal', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `ph_medicine`
--

CREATE TABLE `ph_medicine` (
  `medicine_id` int(11) NOT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `medicine_code` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ph_medicine`
--

INSERT INTO `ph_medicine` (`medicine_id`, `product_name`, `medicine_code`, `created_at`) VALUES
(1, 'Progesterone Injection 100mg', 'OBG-PROG-100', '2025-12-29 02:38:03'),
(2, 'HCG Injection 5000 IU', 'IVF-HCG-5000', '2025-12-29 02:38:03'),
(3, 'Letrozole 2.5mg Tablet', 'OV-LET-2.5', '2025-12-29 02:38:03'),
(4, 'Clomiphene Citrate 50mg Tablet', 'OV-CC-50', '2025-12-29 02:38:03'),
(5, 'Estradiol Valerate 2mg Tablet', 'IVF-EST-2', '2025-12-29 02:38:03'),
(6, 'Enoxaparin 40mg Injection', 'IVF-ENOX-40', '2025-12-29 02:38:03'),
(7, 'Human Menopausal Gonadotropin (HMG) 75 IU', 'IVF-HMG-75', '2025-12-29 02:38:03'),
(8, 'Follitropin Alfa 225 IU', 'IVF-FSH-225', '2025-12-29 02:38:03'),
(9, 'Cabergoline 0.5mg Tablet', 'OBG-CAB-0.5', '2025-12-29 02:38:03'),
(10, 'Tranexamic Acid Injection 500mg', 'OBG-TXA-500', '2025-12-29 02:38:03'),
(11, 'Oxytocin Injection 5 IU', 'LAB-OXY-5', '2025-12-29 02:38:03'),
(12, 'Misoprostol 200 mcg Tablet', 'OBG-MISO-200', '2025-12-29 02:38:03'),
(13, 'Ceftriaxone Injection 1g', 'ABX-CEF-1G', '2025-12-29 02:38:03'),
(14, 'Metronidazole Injection 500mg', 'ABX-METRO-500', '2025-12-29 02:38:03'),
(15, 'Normal Saline 500ml', 'IV-FLUID-NS-500', '2025-12-29 02:38:03'),
(16, 'Acti Q 300 Tablet', 'IVF-ACTIQ-300', '2025-12-29 02:38:20'),
(17, 'Glycomet Tablet', 'MET-GLY-500', '2025-12-29 02:38:20'),
(18, 'Femovan Tablet', 'IVF-FEMO', '2025-12-29 02:38:20'),
(19, 'Crystop OBIS sachet', 'OBG-CRYS-OB', '2025-12-29 02:38:20'),
(20, 'Foliwiz Capsule', 'VIT-FOLIWIZ', '2025-12-29 02:38:20'),
(21, 'Embryofix Tablet', 'IVF-EMB-FIX', '2025-12-29 02:38:20'),
(22, 'Himarect Tablet', 'IVF-HIMA', '2025-12-29 02:38:20'),
(23, 'Oligonorm Capsule', 'IVF-OLIGO', '2025-12-29 02:38:20'),
(24, 'Superfert M Tablet', 'IVF-SUP-M', '2025-12-29 02:38:20'),
(25, 'Conivit 12G Capsule', 'VIT-CONI-12G', '2025-12-29 02:38:20'),
(26, 'Duphaston 10mg Tablet', 'OBG-DUP-10', '2025-12-29 02:38:37'),
(27, 'Susten 200mg Capsule', 'OBG-SUS-200', '2025-12-29 02:38:37'),
(28, 'Progynova 2mg Tablet', 'IVF-PROG-2', '2025-12-29 02:38:37'),
(29, 'Ecosprin 75mg Tablet', 'CARD-ASP-75', '2025-12-29 02:38:37'),
(30, 'Fertisure M Tablet', 'IVF-FERT-M', '2025-12-29 02:38:37'),
(31, 'Fertisure F Tablet', 'IVF-FERT-F', '2025-12-29 02:38:37'),
(32, 'Corion 5000 IU Injection', 'IVF-HCG-5000', '2025-12-29 02:38:37'),
(33, 'Lupi-HCG 5000 IU Injection', 'IVF-LHCG-5000', '2025-12-29 02:38:37'),
(34, 'Menotas 75 IU Injection', 'IVF-MEN-75', '2025-12-29 02:38:37'),
(35, 'Gonal-F 75 IU Injection', 'IVF-GON-75', '2025-12-29 02:38:37'),
(36, 'testing1', 'MED432829', '2025-12-29 10:57:16'),
(37, 'testing2', 'MED260210', '2025-12-29 10:57:16'),
(38, 'NEOFOLATE ', '', '2026-01-01 09:12:30'),
(39, 'Rhemogut  ', '', '2026-01-01 09:13:10'),
(40, 'co q vian 300', '', '2026-01-01 09:16:43'),
(41, 'FASS D3 60K', '', '2026-01-01 09:17:18'),
(42, 'INTERFERT F ', '', '2026-01-01 09:17:40'),
(43, 'NEOFOLATE', '', '2026-01-14 07:35:59'),
(44, 'CONIVIT 12 G', '', '2026-01-14 07:36:17'),
(45, 'TOR F', '', '2026-01-14 07:36:35'),
(46, 'EGG RICH', '', '2026-01-14 07:36:45'),
(47, 'EASY PREG', '', '2026-01-14 07:36:56'),
(48, 'COQ VIAN 300', '', '2026-01-14 07:37:08'),
(49, 'FMQ 300', '', '2026-01-14 07:37:20'),
(50, 'RICHAR CR', '', '2026-01-14 07:37:33'),
(51, 'FCFZ', '', '2026-01-14 07:37:43'),
(52, 'FERIFLO', '', '2026-01-14 07:37:54'),
(53, 'ECOSPRIN 150', '', '2026-01-14 07:38:16'),
(54, 'MEDROXY PROGESTERON 100', '', '2026-01-14 07:38:35'),
(55, 'CRINA SR', '', '2026-01-14 07:38:47'),
(56, 'CHOLIN PLUS', '', '2026-01-14 07:39:23'),
(57, 'CODESOFT', '', '2026-01-14 07:39:37'),
(58, 'CODESOFT XT', '', '2026-01-14 07:39:47'),
(59, 'CODESOFT EPO', '', '2026-01-14 07:40:02'),
(60, 'CONICEF 500', '', '2026-01-14 07:40:36'),
(61, 'METRO 400', '', '2026-01-14 07:40:49'),
(62, 'ABSCLAVE 625', '', '2026-01-14 07:41:02'),
(63, 'DOXY LAB 100', '', '2026-01-14 07:41:20'),
(64, 'ACECLOFENAC ', '', '2026-01-14 07:41:36'),
(65, 'PEP BEST 40', '', '2026-01-14 07:41:48'),
(66, 'EQOQ', '', '2026-01-14 07:41:59'),
(67, 'BYZEPTA', '', '2026-01-14 07:42:09'),
(68, 'TAB PROGESTERONE 300', '', '2026-01-14 07:42:42'),
(69, 'TAB PROGESTERONE 400', '', '2026-01-14 07:42:56'),
(70, 'TOTEL', '', '2026-01-14 07:43:17'),
(71, 'OLIGONONORM', '', '2026-01-14 07:43:43'),
(72, 'COENZYL FORT', '', '2026-01-14 07:43:59'),
(73, 'RELUX', '', '2026-01-14 07:44:15'),
(74, 'HEALTHY MOM', '', '2026-01-14 07:44:26'),
(75, 'HEALTHY PRO', '', '2026-01-14 07:44:38'),
(76, 'ECOTAS EV', '', '2026-01-14 07:44:55'),
(77, 'ULTRAFEM', '', '2026-01-14 07:45:08'),
(78, 'RHEMOGUT', '', '2026-01-14 07:45:18'),
(79, 'RADIPRO', '', '2026-01-14 07:45:28'),
(80, 'INTEFERT F', '', '2026-01-14 07:46:19'),
(81, 'OXYZUM 625', '', '2026-01-14 07:51:11'),
(82, 'EMBRYOSHIELD', '', '2026-01-14 07:51:29'),
(83, 'EZCRAMP', '', '2026-01-14 07:51:40'),
(84, 'ESTOGEL', '', '2026-01-14 07:51:50'),
(85, 'ANDROTAS', '', '2026-01-14 07:52:01'),
(86, 'CABERLACT', '', '2026-01-14 07:52:19'),
(87, 'SCRIPTIN', '', '2026-01-14 07:52:31'),
(88, 'FUTI SR', '', '2026-01-14 07:52:42'),
(89, 'JECTOCOS LIPO', '', '2026-01-14 07:52:57'),
(90, 'EVAHEAL', '', '2026-01-14 07:53:08'),
(91, 'ELATA', '', '2026-01-14 07:53:16'),
(92, 'CAREFOLIC NVP', '', '2026-01-14 07:53:33'),
(93, 'VEYCAL XT', '', '2026-01-14 07:53:46'),
(94, 'COMPLIBACK', '', '2026-01-14 07:53:59'),
(95, 'ULTRACIUM', '', '2026-01-14 07:54:14'),
(96, 'SLOCAL', '', '2026-01-14 07:54:26'),
(97, 'CLOSTOP', '', '2026-01-14 07:54:37'),
(98, 'FOLWITZ', '', '2026-01-14 07:54:50'),
(99, 'CAREHOPE 300', '', '2026-01-14 07:55:03'),
(100, 'GESTOLAX 10', '', '2026-01-14 07:55:20'),
(101, 'DYDROFIC', '', '2026-01-14 07:55:34'),
(102, 'DROSTERON ', '', '2026-01-14 07:55:47'),
(103, 'DYDROVIAN ', '', '2026-01-14 07:56:01'),
(104, 'TOUGHCAL XT', '', '2026-01-14 07:56:13'),
(105, 'THYROXIN 50', '', '2026-01-14 07:56:28'),
(106, 'THYROXIN 100', '', '2026-01-14 07:56:41'),
(107, 'THROXIN 25', '', '2026-01-14 07:56:53'),
(108, 'ENDOREG', '', '2026-01-14 07:57:07'),
(109, 'OVULOC', '', '2026-01-14 07:57:19'),
(110, 'FEMOVAN', '', '2026-01-14 07:57:28'),
(111, 'PROGESTERON DEPOT INJ', '', '2026-01-14 07:57:50'),
(112, 'Rhemogut', '', '2026-01-17 14:52:44'),
(113, 'testing3', 'MED132412', '2026-01-31 08:48:06'),
(114, 'testing4', 'MED403766', '2026-01-31 12:18:55'),
(115, 'PARACETAMOL', '', '2026-02-11 06:15:20'),
(116, 'PARACETAMOL', '', '2026-02-11 06:15:24');

-- --------------------------------------------------------

--
-- Table structure for table `ph_medicine_bill_info`
--

CREATE TABLE `ph_medicine_bill_info` (
  `medicine_name` varchar(255) DEFAULT NULL,
  `medicine_id` int(11) DEFAULT NULL,
  `batch_no` varchar(100) DEFAULT NULL,
  `hsn` varchar(255) DEFAULT NULL,
  `purchase_bill_no` varchar(50) DEFAULT NULL,
  `sales_bill_no` varchar(50) DEFAULT NULL,
  `origin` varchar(8) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ph_med_return`
--

CREATE TABLE `ph_med_return` (
  `med_return_id` int(11) NOT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `customer_address` text DEFAULT NULL,
  `contact` varchar(255) NOT NULL,
  `bill_no` varchar(50) DEFAULT NULL,
  `bill_date` date DEFAULT NULL,
  `bill_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `credit` decimal(10,2) DEFAULT NULL,
  `discount` decimal(10,0) DEFAULT NULL,
  `gst` decimal(10,0) DEFAULT NULL,
  `additional_charges` decimal(10,0) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `amount` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ph_med_return_medicine`
--

CREATE TABLE `ph_med_return_medicine` (
  `med_return_medicine_id` int(11) NOT NULL,
  `med_return_id` int(11) DEFAULT NULL,
  `medicine_id` int(11) DEFAULT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `batch_no` varchar(100) DEFAULT NULL,
  `sl_no` int(11) NOT NULL,
  `hsn` varchar(255) NOT NULL,
  `expiry_date` date DEFAULT NULL,
  `pic_per_unit` int(11) NOT NULL,
  `loose_quantity` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `total_unit` int(11) NOT NULL,
  `mrp` decimal(10,2) NOT NULL,
  `gst` decimal(10,2) DEFAULT NULL,
  `discount` decimal(5,2) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ph_merged_bills`
--

CREATE TABLE `ph_merged_bills` (
  `bill_type` varchar(13) DEFAULT NULL,
  `bill_id` int(11) DEFAULT NULL,
  `bill_no` varchar(50) DEFAULT NULL,
  `bill_date` date DEFAULT NULL,
  `bill_time` varchar(100) DEFAULT NULL,
  `seller_id` varchar(255) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `color` varchar(7) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ph_purchase`
--

CREATE TABLE `ph_purchase` (
  `purchase_id` int(11) NOT NULL,
  `seller_id` int(11) DEFAULT NULL,
  `bill_no` varchar(50) DEFAULT NULL,
  `bill_date` date DEFAULT NULL,
  `bill_time` varchar(50) NOT NULL,
  `credit` varchar(255) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `paymentMethod` varchar(100) NOT NULL,
  `upiId` varchar(100) NOT NULL,
  `paid_amount` decimal(10,2) DEFAULT NULL,
  `due_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ph_purchase_medicine`
--

CREATE TABLE `ph_purchase_medicine` (
  `purchase_medicine_id` int(11) NOT NULL,
  `purchase_id` int(11) DEFAULT NULL,
  `medicine_id` int(11) DEFAULT NULL,
  `company_name` varchar(255) NOT NULL,
  `batch_no` varchar(100) DEFAULT NULL,
  `hsn` varchar(255) NOT NULL,
  `sl_no` varchar(255) NOT NULL,
  `expiry_date` varchar(7) DEFAULT NULL,
  `pack` varchar(20) NOT NULL,
  `pic_per_unit` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `free_quantity` int(11) DEFAULT NULL,
  `total_quantity` int(11) NOT NULL,
  `mrp` decimal(10,2) NOT NULL,
  `purchase_price` decimal(10,2) NOT NULL,
  `cgst` decimal(10,1) NOT NULL,
  `sgst` decimal(10,1) NOT NULL,
  `gst` varchar(100) NOT NULL,
  `discount` decimal(5,2) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ph_return_expiry`
--

CREATE TABLE `ph_return_expiry` (
  `return_expiry_id` int(11) NOT NULL,
  `seller_id` int(11) DEFAULT NULL,
  `bill_no` varchar(50) DEFAULT NULL,
  `bill_date` date DEFAULT NULL,
  `bill_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `credit` varchar(255) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `paid_amount` decimal(10,0) DEFAULT NULL,
  `due_amount` decimal(10,0) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ph_return_expiry_medicine`
--

CREATE TABLE `ph_return_expiry_medicine` (
  `return_expiry_medicine_id` int(11) NOT NULL,
  `return_expiry_id` int(11) DEFAULT NULL,
  `medicine_id` int(11) DEFAULT NULL,
  `batch_no` varchar(100) DEFAULT NULL,
  `hsn` varchar(255) NOT NULL,
  `expiry_date` date DEFAULT NULL,
  `pic_per_unit` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `total_unit` int(11) NOT NULL,
  `mrp` decimal(10,2) NOT NULL,
  `purchase_price` decimal(10,2) NOT NULL,
  `gst` decimal(10,2) NOT NULL,
  `discount` decimal(5,2) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ph_return_stock`
--

CREATE TABLE `ph_return_stock` (
  `return_id` int(11) NOT NULL,
  `medicine_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `return_date` date DEFAULT NULL,
  `reason` text DEFAULT NULL,
  `bill_no` varchar(50) DEFAULT NULL,
  `batch_no` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ph_sales`
--

CREATE TABLE `ph_sales` (
  `sales_id` int(11) NOT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `customer_address` text DEFAULT NULL,
  `contact` varchar(255) DEFAULT NULL,
  `hospital_doctor` varchar(100) NOT NULL,
  `refer_doctor` varchar(100) NOT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `bill_no` varchar(50) DEFAULT NULL,
  `Unique_id` varchar(50) NOT NULL,
  `bill_date` date DEFAULT NULL,
  `bill_time` varchar(100) NOT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `discount` varchar(50) NOT NULL DEFAULT '0.00',
  `gst` varchar(50) NOT NULL DEFAULT '0.00',
  `additional_charges` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `customer_type` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ph_sales_medicine`
--

CREATE TABLE `ph_sales_medicine` (
  `sales_medicine_id` int(11) NOT NULL,
  `sales_id` int(11) DEFAULT NULL,
  `medicine_id` int(11) DEFAULT NULL,
  `company_name` varchar(255) DEFAULT NULL,
  `batch_no` varchar(100) DEFAULT NULL,
  `hsn` varchar(255) NOT NULL,
  `sl_no` varchar(255) NOT NULL,
  `expiry_date` date DEFAULT NULL,
  `pack` varchar(10) NOT NULL,
  `pic_per_unit` int(11) NOT NULL,
  `L_quantity` int(11) NOT NULL,
  `quantity` int(11) DEFAULT NULL,
  `mrp` decimal(10,2) NOT NULL,
  `gst` decimal(10,2) DEFAULT NULL,
  `discount` decimal(5,2) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ph_seller`
--

CREATE TABLE `ph_seller` (
  `seller_id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `license_no` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `pin` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `contact` varchar(50) DEFAULT NULL,
  `gstin` varchar(50) DEFAULT NULL,
  `pan` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ph_seller`
--

INSERT INTO `ph_seller` (`seller_id`, `name`, `license_no`, `address`, `pin`, `state`, `phone`, `contact`, `gstin`, `pan`, `created_at`) VALUES
(3, 'MedLife Distributors', 'DL-OD-2023-45871', 'Bhaba Nagar 1st Lane', '789123', 'Odisha', '9876543210', '', '27ABCDE1234F1Z5', 'ABCDE1234F', '2026-05-02 09:46:45'),
(4, 'Shree Pharma Suppliers', 'DL-OD-2022-36985', 'Bhaba Nagar 1st Lane', '678234', 'Odisha', '9123456780', '', '21PQRSX5678L1Z2', 'PQRSX5678L', '2026-05-02 09:49:42'),
(5, 'HealthCare Traders', 'DL-OD-2021-78542', 'Bhaba Nagar 1st Lane', '123456', 'Odisha', '9988776655', '', '19LMNOP4321K1Z7', 'LMNOP4321K', '2026-05-02 09:52:52'),
(6, 'Sai Medical Agencies', 'DL-OD-2023-21478	', 'Bhaba Nagar 1st Lane', '892348', 'Odisha', '9890012345', '', '29ZXCVB9876M1Z3', 'ZXCVB9876M	', '2026-05-02 09:55:51'),
(7, 'Apollo Drug House', 'DL-OD-2020-96325', 'Bhaba Nagar 1st Lane', '456780', 'Odisha', '9784512369', '', '33ASDFG6543H1Z9', 'ASDFG6543H', '2026-05-02 09:58:39'),
(8, 'Sunrise Pharmaceuticals', 'DL-OD-2024-85214', 'Bhaba Nagar 1st Lane', '123743', 'Odissa', '9865321478', '', '24QWERT1122J1Z6', 'QWERT1122J', '2026-05-02 10:01:00');

-- --------------------------------------------------------

--
-- Table structure for table `ph_stock`
--

CREATE TABLE `ph_stock` (
  `stock_id` int(11) NOT NULL,
  `medicine_id` int(11) DEFAULT NULL,
  `purchase_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `company_name` varchar(255) NOT NULL,
  `batch_no` varchar(100) DEFAULT NULL,
  `hsn` varchar(255) NOT NULL,
  `sl_no` varchar(255) DEFAULT NULL,
  `expiry_date` varchar(7) DEFAULT NULL,
  `pack` varchar(20) NOT NULL,
  `pic_per_unit` int(11) NOT NULL,
  `mrp` decimal(10,2) NOT NULL,
  `purchase_price` decimal(10,2) DEFAULT NULL,
  `quantity` decimal(10,1) NOT NULL,
  `total_quantity` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ph_stock`
--

INSERT INTO `ph_stock` (`stock_id`, `medicine_id`, `purchase_date`, `company_name`, `batch_no`, `hsn`, `sl_no`, `expiry_date`, `pack`, `pic_per_unit`, `mrp`, `purchase_price`, `quantity`, `total_quantity`, `created_at`) VALUES
(14, 1, '2026-02-22 18:30:00', 'Sun Pharma', 'PGI2401', '3004', '1', '2027-02', '1', 1, 185.00, 140.00, 47.0, 46, '2026-02-23 12:16:19'),
(15, 2, '2026-02-22 18:30:00', 'Zydus Lifesciences', 'HCG2402', '3004', '1', '2027-02', '1', 1, 450.00, 360.00, 8.0, 9, '2026-02-23 12:16:19'),
(16, 3, '2026-02-22 18:30:00', 'Cipla Ltd', 'LET2403', '3004', '1', '2027-12', '1', 10, 220.00, 165.00, 49.9, 499, '2026-02-23 12:16:19'),
(17, 4, '2026-02-22 18:30:00', 'Intas Pharma', 'CLO2404', '3004', '1', '2027-07', '1', 10, 180.00, 135.00, 48.9, 488, '2026-02-23 12:16:19'),
(18, 5, '2026-02-22 18:30:00', 'Abbott India', 'EST2405', '3004', '1', '2027-12', '1', 10, 160.00, 120.00, 48.9, 490, '2026-02-23 12:16:19'),
(19, 6, '2026-02-22 18:30:00', 'Sanofi India', 'ENX2406', '3004', '1', '2027-11', '1', 1, 520.00, 430.00, 8.0, 9, '2026-02-23 12:16:19'),
(20, 7, '2026-02-22 18:30:00', 'Ferring Pharma', 'HMG2407', '3004', '1', '2027-10', '1', 1, 1450.00, 1200.00, 8.0, 9, '2026-02-23 12:16:19'),
(21, 8, '2026-02-22 18:30:00', 'Merck Ltd', 'FAL2408', '3004', '1', '2027-11', '1', 1, 3200.00, 2800.00, 5.0, 6, '2026-02-23 12:16:19'),
(22, 9, '2026-02-22 18:30:00', 'Sun Pharma', 'CAB2409', '3004', '1', '2027-09', '1', 4, 300.00, 230.00, 8.8, 36, '2026-02-23 12:16:19'),
(23, 10, '2026-02-22 18:30:00', 'Cipla Ltd', 'TXA2410', '3004', '1', '2027-11', '1', 1, 95.00, 70.00, 28.0, 29, '2026-02-23 12:16:19'),
(24, 11, '2026-02-22 18:30:00', 'Neon Labs', 'OXY2411', '3004', '1', '2027-12', '1', 1, 45.00, 30.00, 18.0, 19, '2026-02-23 12:16:19'),
(25, 12, '2026-02-22 18:30:00', 'Zydus Lifesciences', 'MIS2412', '3004', '1', '2027-11', '1', 4, 120.00, 90.00, 18.8, 76, '2026-02-23 12:16:19'),
(26, 13, '2026-02-22 18:30:00', 'Alkem Labs', 'CEF2413', '3004', '1', '2027-09', '1', 1, 110.00, 75.00, 18.0, 19, '2026-02-23 12:16:19'),
(27, 14, '2026-02-22 18:30:00', 'Abbott India', 'MET2414', '3004', '1', '2027-11', '1', 1, 55.00, 38.00, 18.0, 19, '2026-02-23 12:16:19'),
(28, 15, '2026-02-22 18:30:00', 'Baxter India', 'NS2415', '3004', '1', '2027-08', '1', 1, 35.00, 25.00, 48.0, 49, '2026-02-23 12:16:19'),
(29, 16, '2026-02-22 18:30:00', 'Mankind Pharma', 'ACQ2416', '3004', '1', '2027-07', '1', 10, 150.00, 110.00, 28.9, 290, '2026-02-23 12:16:19'),
(30, 17, '2026-02-22 18:30:00', 'USV Pvt Ltd', 'GLY2417', '3004', '1', '2027-08', '1', 15, 95.00, 70.00, 69.9, 1049, '2026-02-23 12:16:19'),
(31, 18, '2026-02-22 18:30:00', 'Bayer India', 'FEM2418', '3004', '1', '2027-09', '1', 21, 140.00, 100.00, 30.0, 629, '2026-02-23 12:16:19'),
(32, 19, '2026-02-22 18:30:00', 'Aristo Pharma', 'COB2419', '3004', '1', '2027-09', '11', 1, 75.00, 55.00, 28.0, 29, '2026-02-23 12:16:19'),
(33, 20, '2026-02-22 18:30:00', 'Intas Pharma', 'FOL2420', '3004', '1', '2027-11', '1', 10, 210.00, 160.00, 39.9, 399, '2026-02-23 12:16:19'),
(34, 21, '2026-02-22 18:30:00', 'Sun Pharma', 'EMB2421', '3004', '1', '2027-05', '1', 10, 260.00, 200.00, 18.9, 190, '2026-02-23 12:16:19'),
(35, 22, '2026-02-22 18:30:00', 'Mankind Pharma', 'HIM2422', '3004', '1', '2027-09', '1', 10, 190.00, 145.00, 18.9, 190, '2026-02-23 12:16:19'),
(36, 23, '2026-02-22 18:30:00', 'Zydus Lifesciences', 'OLI2423', '3004', '1', '2027-12', '1', 10, 275.00, 210.00, 8.9, 90, '2026-02-23 12:16:19'),
(37, 24, '2026-02-22 18:30:00', 'Cipla Ltd', 'SUP2424', '3004', '1', '2027-09', '1', 10, 320.00, 250.00, 28.9, 290, '2026-02-23 12:16:19'),
(38, 25, '2026-02-22 18:30:00', 'Alkem Labs', 'CON2425', '3004', '1', '2027-09', '1', 10, 240.00, 180.00, 18.9, 190, '2026-02-23 12:16:19'),
(39, 26, '2026-02-22 18:30:00', 'Abbott India', 'DUP2426', '3004', '1', '2027-09', '1', 10, 580.00, 480.00, 18.9, 190, '2026-02-23 12:16:19'),
(40, 27, '2026-02-22 18:30:00', 'Sun Pharma', 'SUS2427', '3004', '1', '2027-09', '1', 10, 320.00, 250.00, 18.9, 190, '2026-02-23 12:16:19'),
(41, 28, '2026-02-22 18:30:00', 'Bayer India', 'PRO2428', '3004', '1', '2027-09', '1', 28, 420.00, 350.00, 9.0, 252, '2026-02-23 12:16:19'),
(42, 29, '2026-02-22 18:30:00', 'USV Pvt Ltd', 'ECO2429', '3004', '1', '2027-12', '1', 14, 25.00, 25.00, 48.9, 686, '2026-02-23 12:16:19'),
(43, 30, '2026-02-22 18:30:00', 'Aristo Pharma', 'FER2430', '3004', '1', '2027-12', '1', 10, 290.00, 220.00, 8.9, 90, '2026-02-23 12:16:19');

-- --------------------------------------------------------

--
-- Table structure for table `prescriptions`
--

CREATE TABLE `prescriptions` (
  `prescription_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `medicine_name` varchar(255) DEFAULT NULL,
  `dosage` varchar(255) DEFAULT NULL,
  `dosage_duration` varchar(255) DEFAULT NULL,
  `dosage_interval` varchar(255) DEFAULT NULL,
  `eating_time` varchar(255) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `prescription_text` text DEFAULT NULL,
  `prescription_image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `prescription_status` enum('DELIVERED','PENDING') NOT NULL DEFAULT 'PENDING'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `report_bills`
--

CREATE TABLE `report_bills` (
  `bill_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `lab_patient_id` int(11) NOT NULL,
  `bill_status` enum('PENDING','SUCCESS') NOT NULL DEFAULT 'PENDING',
  `bill_date` datetime NOT NULL DEFAULT current_timestamp(),
  `payment_method` enum('CASH','UPI') DEFAULT NULL,
  `payment_id` varchar(255) DEFAULT NULL,
  `total_amount` float NOT NULL,
  `discount` float DEFAULT 0,
  `additional_charges` float DEFAULT 0,
  `gst` float DEFAULT 0,
  `final_amount` float NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `report_items`
--

CREATE TABLE `report_items` (
  `item_id` int(11) NOT NULL,
  `bill_id` int(11) NOT NULL,
  `item_result` enum('PENDING','SUCCESS') NOT NULL DEFAULT 'PENDING',
  `item_type` enum('test','package') NOT NULL,
  `item_id_ref` int(11) NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `price` float NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `setting_Id` int(11) NOT NULL,
  `data` varchar(100) NOT NULL,
  `value` varchar(100) NOT NULL,
  `bill_assit` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`setting_Id`, `data`, `value`, `bill_assit`) VALUES
(1, 'Address_1', 'College Road, Near Bahugram College, Bahadulapatna, Odisha', 'Tejaswini'),
(2, 'Address_2', 'Postal Code: 754200', ''),
(3, 'Phone', '+91 993741806', ''),
(7, 'REGD.No', '', ''),
(8, 'Website', 'www.saiarogyam.in', '');

-- --------------------------------------------------------

--
-- Table structure for table `staffs`
--

CREATE TABLE `staffs` (
  `staff_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `registration_no` varchar(100) NOT NULL,
  `staff_name` varchar(100) NOT NULL,
  `phone` varchar(10) NOT NULL,
  `email` varchar(100) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `qualification` varchar(10) NOT NULL,
  `dob` date NOT NULL,
  `bloodgroup` varchar(10) NOT NULL,
  `role` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staffs`
--

INSERT INTO `staffs` (`staff_id`, `user_id`, `registration_no`, `staff_name`, `phone`, `email`, `gender`, `qualification`, `dob`, `bloodgroup`, `role`) VALUES
(1, 0, 'STF1001', 'RINA DAS', '9007123456', 'rina.das@example.com', 'Female', 'GNM Nursin', '1995-06-12', 'B+', 'Nurse'),
(2, 0, 'STF1002', 'SOMA MONDAL', '9123456789', 'soma.mondal@example.com', 'Female', 'BSc Nursin', '1993-02-25', 'A+', 'OT Assista'),
(3, 0, 'STF1003', 'ARUP KUMAR', '8012345678', 'arup.kumar@example.com', 'Male', 'Diploma Nu', '1990-11-10', 'O+', 'Ward Boy'),
(4, 0, 'STF1004', 'PRIYANKA SEN', '7890123456', 'priyanka.sen@example.com', 'Female', 'GNM', '1996-08-18', 'AB+', 'OT Technic'),
(5, 0, 'STF1005', 'DEBASIS ROY', '8901234567', 'debasis.roy@example.com', 'Male', 'BSc Nursin', '1992-03-05', 'B-', 'Scrub Nurs'),
(6, 0, 'STF1006', 'MITHU GHOSH', '9012345678', 'mithu.ghosh@example.com', 'Female', 'GNM Nursin', '1994-09-22', 'O+', 'Anesthesia'),
(7, 0, 'STF1007', 'RAHUL SINGHA', '9876543210', 'rahul.singha@example.com', 'Male', 'Diploma OT', '1991-12-30', 'A-', 'OT Assista');

-- --------------------------------------------------------

--
-- Table structure for table `staff_departments`
--

CREATE TABLE `staff_departments` (
  `department_id` int(11) NOT NULL,
  `department_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('Active','Inactive') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff_departments`
--

INSERT INTO `staff_departments` (`department_id`, `department_name`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Nursing', 'Handles patient care and ward responsibilities', 'Active', '2025-12-08 12:08:54', '2025-12-08 12:08:54'),
(2, 'Administration', 'Manages all hospital administrative tasks', 'Active', '2025-12-08 12:08:54', '2025-12-08 12:08:54'),
(3, 'Pharmacy', 'Responsible for medicines and drug inventory', 'Active', '2025-12-08 12:08:54', '2025-12-08 12:08:54'),
(4, 'Laboratory', 'Handles blood tests, diagnostics, and lab work', 'Active', '2025-12-08 12:08:54', '2025-12-08 12:08:54'),
(5, 'Radiology', 'Manages X-ray, CT scan, and imaging services', 'Active', '2025-12-08 12:08:54', '2025-12-08 12:08:54'),
(6, 'Housekeeping', 'Keeps hospital premises clean and maintained', 'Active', '2025-12-08 12:08:54', '2025-12-08 12:08:54'),
(7, 'Security', 'Responsible for hospital security', 'Active', '2025-12-08 12:08:54', '2025-12-08 12:08:54'),
(8, 'Maintenance', 'Technical and equipment management', 'Active', '2025-12-08 12:08:54', '2025-12-08 12:08:54');

-- --------------------------------------------------------

--
-- Table structure for table `tests`
--

CREATE TABLE `tests` (
  `test_id` int(11) NOT NULL,
  `test_name` varchar(100) NOT NULL,
  `test_unit` varchar(50) DEFAULT NULL,
  `lower_range` float DEFAULT NULL,
  `upper_range` float DEFAULT NULL,
  `description` text DEFAULT NULL,
  `method` varchar(100) DEFAULT NULL,
  `price` float NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tests`
--

INSERT INTO `tests` (`test_id`, `test_name`, `test_unit`, `lower_range`, `upper_range`, `description`, `method`, `price`, `created_at`) VALUES
(12, 'Urea', 'mg/dl', 14, 50, NULL, 'Urease GLDH', 100, '2024-11-29 13:51:25'),
(13, 'Blood Urea Nitrogen (BUN)', 'mg/dl', 7.94, 20.07, NULL, 'Calculated', 100, '2024-11-26 18:10:31'),
(14, 'Creatinine-Serum', 'mg/dl', 0.6, 1.18, NULL, 'Enzymatic', 100, '2024-11-26 18:10:31'),
(15, 'Urea/Sr.Creatinine Ratio', 'Ratio', 0, 51, '', 'Calculated', 100, '2024-11-26 18:10:31'),
(16, 'BUN/Sr.Creatinine Ratio', 'Ratio', 9.1, 23.1, NULL, 'Calculated', 100, '2024-11-26 18:10:31'),
(17, 'Uric Acid-Urease PAP', 'mg/dl', 3.4, 7.1, '', 'Urease PAP', 100, '2024-11-26 18:10:31'),
(18, 'Calcium-Photometry', 'mg/dl', 8.8, 10.6, NULL, 'Photometry', 100, '2024-11-26 18:10:31'),
(19, 'Sodium-ISE Direct', 'mmol/L', 136, 145, NULL, 'ISE Direct', 100, '2024-11-26 18:10:31'),
(20, 'Potassium-ISE Direct', 'mmol/L', 3.5, 5.1, NULL, 'ISE Direct', 100, '2024-11-26 18:10:31'),
(21, 'Chloride-ISE Direct', 'mmol/L', 98, 107, NULL, 'ISE Direct', 100, '2024-11-26 18:10:31'),
(22, 'Bilirubin - Total', 'mg/dl', 0.3, 1.2, NULL, 'TAB', 100, '2024-11-26 18:10:31'),
(23, 'Bilirubin - Direct', 'mg/dl', 0, 0.3, NULL, 'Diazo', 100, '2024-11-26 18:10:31'),
(24, 'Bilirubin (Indirect)', 'mg/dl', 0, 0.9, NULL, 'Calculated', 100, '2024-11-26 18:10:31'),
(25, 'Alkaline Phosphate', 'U/L', 45, 129, NULL, 'IFCC', 100, '2024-11-26 18:10:31'),
(26, 'Aspartate Aminotransferase (SGOT)', 'U/L', 0, 35, NULL, 'IFCC', 100, '2024-11-26 18:10:31'),
(27, 'Alanine Transaminase (SGPT)', 'U/L', 0, 45, NULL, 'IFCC', 100, '2024-11-26 18:10:31'),
(28, 'SGOT/SGPT Ratio', 'Ratio', 0, 2, NULL, 'Calculated', 100, '2024-11-26 18:10:31'),
(29, 'Gamma Glutamyl Transferase (GGT)', 'U/L', 0, 55, NULL, 'Szasz', 100, '2024-11-26 18:10:31'),
(30, 'Protein - Total', 'gm/dl', 5.7, 8.2, NULL, 'Biuret', 100, '2024-11-26 18:10:31'),
(31, 'Albumin - Serum', 'gm/dl', 3.2, 4.8, NULL, 'BCG', 100, '2024-11-26 18:10:31'),
(32, 'Serum Globulin', 'gm/dl', 2.3, 3.5, NULL, 'Calculated', 100, '2024-11-26 18:10:31'),
(33, 'Serum Alb/Globulin Ratio', 'Ratio', 0.9, 2, NULL, 'Calculated', 100, '2024-11-26 18:10:31'),
(34, 'Neutrophils', '%', 50, 70, NULL, '__', 100, '2024-11-26 18:10:31'),
(35, 'Eosinophils', '%', 1, 6, NULL, '__', 100, '2024-11-26 18:10:31'),
(36, 'Basophils', '%', 0, 1, NULL, '__', 100, '2024-11-26 18:10:31'),
(37, 'Lymphocytes', '%', 20, 40, NULL, '__', 100, '2024-11-26 18:10:31'),
(38, 'Monocytes', '%', 1, 8, NULL, '__', 100, '2024-11-26 18:10:31'),
(39, 'White Blood Cell', 'cells/cu.mm', 4000, 10000, NULL, '__', 100, '2024-11-26 18:10:31'),
(40, 'Absolute Neutrophil Count', '10³/μL', 2, 7, NULL, '__', 100, '2024-11-26 18:10:31'),
(41, 'Absolute Eosinophil Count', '10³/μL', 0, 0.5, NULL, '__', 100, '2024-11-26 18:10:31'),
(42, 'Hemoglobin', 'g/dl', 12, 15, NULL, '__', 100, '2024-11-26 18:10:31'),
(43, 'Red Blood Cell Count', 'mil/cu.mm', 3.5, 6, NULL, '__', 100, '2024-11-26 18:10:31'),
(44, 'Hematocrit', '%', 37, 54, NULL, '__', 100, '2024-11-26 18:10:31'),
(45, 'Mean Corpuscular Volume', 'fL', 80, 100, NULL, '__', 100, '2024-11-26 18:10:31'),
(46, 'Mean Corpuscular Hemoglobin', 'pg', 27, 34, NULL, '__', 100, '2024-11-26 18:10:31'),
(47, 'Mean Corpuscular Hb Concen.', 'g/dl', 32, 36, NULL, '__', 100, '2024-11-26 18:10:31'),
(48, 'Red Cell Distribution Width', '%', 11.6, 16, NULL, '__', 100, '2024-11-26 18:10:31'),
(49, 'Platelet Count', '10³/μL', 150, 420, NULL, '__', 100, '2024-11-26 18:10:31'),
(50, 'Mean Platelet Volume', 'fL', 6.5, 12, NULL, '__', 100, '2024-11-26 18:10:31'),
(51, 'Platelet Distribution Width', '%', 9, 17, NULL, '__', 100, '2024-11-26 18:10:31'),
(52, 'Procalcitonin (PCT)', 'ng/ml', 0, 0.25, NULL, '__', 100, '2024-11-26 18:10:31'),
(53, 'Total Cholesterol', 'mg/dl', 240, 200, NULL, '__', 100, '2024-11-26 18:10:31'),
(54, 'HDL Cholesterol', 'mg/dl', 40, 35, NULL, '__', 100, '2024-11-26 18:10:31'),
(55, 'Triglycerides TGL', 'mg/dl', 500, 150, '', '__', 100, '2024-11-26 18:10:31'),
(56, 'LDL Cholesterol', 'mg/dl', 100, 190, NULL, '__', 100, '2024-11-26 18:10:31'),
(57, 'VLDL Cholesterol', 'mg/dl', 5, 40, NULL, '__', 100, '2024-11-26 18:10:31'),
(58, 'TC/HDL Cholesterol Ratio', 'mg/dl', 3, 5, NULL, '__', 100, '2024-11-26 18:10:31'),
(59, 'LDL/HDL Cholesterol Ratio', 'mg/dl', 1.5, 3.5, NULL, '__', 100, '2024-11-26 18:10:31'),
(60, 'FBS', 'mg/dl', 70, 110, NULL, 'PAP', 100, '2024-11-26 18:10:31'),
(61, 'PPBS', 'mg/dl', 0, 150, NULL, 'PAP', 100, '2024-11-26 18:10:31'),
(62, 'Blood test', '__', 10, 8, NULL, 'hematology', 500, '2024-11-26 18:10:31'),
(63, 'Absolute Lymphocytes Count', '__', 0, 2.82, NULL, '__', 100, '2024-11-26 18:10:31'),
(66, 'HbA1c', '%', 0, 6.5, 'Non Diabetic: <5.7<br>Pre Diabetic: 5.7 - 6.4<br>Diabetic: >=6.5', '', 100, '2024-11-29 14:19:47'),
(67, 'Average Blood Glucose', 'mg/dl', 120, 90, 'Good Control: 90-120mg/dl <br>Fair Control: 121-150 mg/dl <br>U.S.F. control: 151-180 mg/dl <br>Poor Control: >180', 'Calculated', 100, '2024-11-29 14:22:07'),
(68, 'RDW-SD', '%', 12, 15, '', '', 100, '2024-11-29 16:46:37'),
(69, 'P-LCR', '%', 15, 35, '', '', 100, '2024-11-29 16:49:36'),
(70, 'Non HDL Cholesterol', '%', 0, 4, '', '__', 100, '2024-11-30 12:50:59'),
(71, 'PHYSICAL: Quantity', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(72, 'PHYSICAL: Color', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(73, 'PHYSICAL: Appearance', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(74, 'PHYSICAL: Odur', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(75, 'CHEMICAL: Reaction', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(76, 'CHEMICAL: Sugar', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(77, 'CHEMICAL: Albumin', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(78, 'MICROSCOPIC: Epithelial Cells', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(79, 'MICROSCOPIC: Leucocytes', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(80, 'MICROSCOPIC: R.B.Cs', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(81, 'MICROSCOPIC: Cast', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(82, 'MICROSCOPIC: Crystal', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(83, 'MICROSCOPIC: Yeast cell.', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(84, 'MICROSCOPIC: Bact', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(85, 'MICROSCOPIC: Others', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 11:13:22'),
(86, 'PHYSICAL: Consistency', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(87, 'PHYSICAL: Mucus', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(88, 'PHYSICAL: Reaction', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(89, 'PHYSICAL: Frank Blood', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(90, 'MICROSCOPIC: Ova of H.W.', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(91, 'MICROSCOPIC: Ova of E.V.', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(92, 'MICROSCOPIC: Ova of R.W.', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(93, 'MICROSCOPIC: Ova of H.Nana', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(94, 'MICROSCOPIC: Ova of Strongyloides', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(95, 'MICROSCOPIC: Ova of Taenia', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(96, 'MICROSCOPIC: Cyst/Veg. form of E.W.', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(97, 'MICROSCOPIC: Cyst/Veg. form of Giardia Lambila', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(98, 'MICROSCOPIC: R.B.Cs', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(99, 'MICROSCOPIC: Fat Globules', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(100, 'MICROSCOPIC: Pus Cells', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(101, 'MICROSCOPIC: Yeast Cells', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(102, 'MICROSCOPIC: Vegetable Cells', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(103, 'MICROSCOPIC: Bactria Flora', NULL, NULL, NULL, NULL, 'QUALITATIVE', 100, '2024-12-05 18:42:24'),
(104, 'DENGUE: Nst Antigen', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(105, 'DENGUE: IgG', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(106, 'DENGUE: IgM', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(107, 'SCRUB TYPHUS(IgM&IgG)', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(108, 'WIDAL TEST', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(109, 'S. Typhi \"O\"', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(110, 'S. Typhi \"H\"', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(111, 'S. Para Typhi \"AH\"', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(112, 'S. Para Typhi \"BH\"', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(113, '\"O\" is significant Upto', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(114, 'ICT For MP', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(115, 'ICT For MF(IgG&IgM)', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(116, 'ICT For MF', NULL, NULL, NULL, '{Antibody immunodot Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(117, 'Mycodot (TB) Test', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(118, 'TYPHOID (IgG&IgM)', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(119, 'Montoux Test (10 TU/STU) Injection', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(120, 'Montoux Test (10 TU/STU) Reading on', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(121, 'Montoux Test (10 TU/STU) Induration', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(122, 'Montoux Test (10 TU/STU) Observation', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:07'),
(123, 'H.I.V (i & ii)', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(124, 'HBsAg', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(125, 'H.C.V', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(126, 'V.D.R.I.', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(127, 'Blood Grouping', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(128, 'Rh Typing', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(129, 'Serum Toxo-Plasma()IgG&IgM', NULL, NULL, NULL, '{Card Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(130, 'B.T.', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(131, 'C.T.', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(132, 'STOOL FOR OBT.', NULL, NULL, NULL, '{Standard Guiae Method}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(133, 'SPUTUM For AFB', NULL, NULL, NULL, '{Ziehl-Neelsen Method}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(134, 'STOOL FOR OBT(FOB-Hi Rapid Test)', NULL, NULL, NULL, '{FOB-Hi Rapid Test}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(135, 'STOOL FOR OBT(CANCHECK-FOBT)', NULL, NULL, NULL, '{CANCHECK-FOBT}', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(136, 'CLOT RETRACTION TEST', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(137, 'Time of Blood Draw', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(138, 'Time of Blood Clot', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(139, 'Blood Clot Duration', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(140, 'TEXT_NAME', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(141, 'TEXT_NAME', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(142, 'TEXT_NAME', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(143, 'TEXT_NAME', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16'),
(144, 'TEXT_NAME', NULL, NULL, NULL, '', 'QUALITATIVE', 100, '2024-12-05 20:33:16');

-- --------------------------------------------------------

--
-- Table structure for table `test_results`
--

CREATE TABLE `test_results` (
  `result_id` int(11) NOT NULL,
  `report_items_id` int(11) NOT NULL,
  `test_id` int(11) NOT NULL,
  `value` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `total_expenses_summary`
--

CREATE TABLE `total_expenses_summary` (
  `source` varchar(17) DEFAULT NULL,
  `expense_date` datetime DEFAULT NULL,
  `amount` decimal(12,2) DEFAULT NULL,
  `remarks` varchar(83) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `total_income_summary`
--

CREATE TABLE `total_income_summary` (
  `source` varchar(13) DEFAULT NULL,
  `bill_date` datetime DEFAULT NULL,
  `income` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `reference_id` int(11) DEFAULT NULL,
  `reference_type` enum('OPD','IPD','LAB','ADDITIONAL','OT') DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `lab_patient_id` int(11) DEFAULT NULL,
  `department` enum('OPD','IPD','LAB','PHARMA','ADDITIONAL','OT') DEFAULT NULL,
  `type` enum('PAYMENT','REFUND') DEFAULT NULL,
  `purpose` enum('BILL','REGISTRATION','ADVANCE','OTHER') DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_mode` enum('CASH','UPI','CARD') DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `created_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `reference_id`, `reference_type`, `patient_id`, `lab_patient_id`, `department`, `type`, `purpose`, `amount`, `payment_mode`, `created_at`, `created_by`) VALUES
(1, 1, 'OPD', 1, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'CASH', '2026-05-17 21:47:26', NULL),
(2, 2, 'OPD', 1, NULL, '', 'PAYMENT', 'OTHER', 100.00, 'CASH', '2026-05-17 21:47:52', NULL),
(3, 3, 'ADDITIONAL', 1, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 100.00, 'CASH', '2026-05-17 21:54:23', NULL),
(4, 3, 'ADDITIONAL', 1, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 100.00, 'CASH', '2026-05-17 21:54:46', NULL),
(5, 4, 'OPD', 2, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'CARD', '2026-05-17 21:57:53', NULL),
(6, 5, 'OPD', 3, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'CASH', '2026-05-17 22:00:13', NULL),
(8, 7, 'IPD', 5, NULL, 'IPD', 'PAYMENT', 'OTHER', 800.00, 'UPI', '2026-05-17 22:09:56', NULL),
(9, 7, 'IPD', 5, NULL, 'IPD', 'PAYMENT', 'OTHER', 500.00, 'CARD', '2026-05-17 22:10:12', NULL),
(10, 7, 'IPD', 5, NULL, 'IPD', 'PAYMENT', 'OTHER', 200.00, 'CASH', '2026-05-17 22:10:18', NULL),
(11, 8, 'ADDITIONAL', 5, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 50.00, 'CASH', '2026-05-17 22:10:58', NULL),
(12, 8, 'ADDITIONAL', 5, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 50.00, 'UPI', '2026-05-17 22:11:08', NULL),
(14, 11, 'IPD', 6, NULL, 'IPD', 'PAYMENT', 'OTHER', 100.00, 'CASH', '2026-05-18 10:59:43', NULL),
(18, 16, 'OPD', 7, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'CASH', '2026-05-18 11:46:47', NULL),
(19, 18, 'ADDITIONAL', 7, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 100.00, 'CASH', '2026-05-18 12:32:35', NULL),
(21, 20, 'IPD', 7, NULL, 'IPD', 'PAYMENT', 'OTHER', 200.00, 'CASH', '2026-05-18 13:23:40', NULL),
(22, 21, 'ADDITIONAL', 7, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 1800.00, 'CASH', '2026-05-18 13:35:28', NULL),
(23, 21, 'ADDITIONAL', 7, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 1000.00, 'UPI', '2026-05-18 13:36:02', NULL),
(24, 21, 'ADDITIONAL', 7, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 700.00, 'CASH', '2026-05-18 13:36:30', NULL),
(25, 22, 'OPD', 11, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'CASH', '2026-05-18 13:51:15', NULL),
(26, 23, 'IPD', 11, NULL, 'IPD', 'PAYMENT', 'OTHER', 600.00, 'UPI', '2026-05-18 13:52:22', NULL),
(27, 23, 'IPD', 11, NULL, 'IPD', 'PAYMENT', 'OTHER', 300.00, 'CARD', '2026-05-18 13:52:44', NULL),
(28, 1, 'LAB', 3, NULL, 'LAB', 'PAYMENT', 'BILL', 400.00, 'CASH', '2026-05-18 14:06:22', 7),
(29, 2, 'LAB', 2, NULL, 'LAB', 'PAYMENT', 'BILL', 1300.00, 'CASH', '2026-05-18 14:10:58', 7),
(30, 2, 'LAB', 2, NULL, 'LAB', 'PAYMENT', 'BILL', 1000.00, 'UPI', '2026-05-18 14:11:28', 7),
(31, 2, 'LAB', 2, NULL, 'LAB', 'PAYMENT', 'BILL', 300.00, 'CARD', '2026-05-18 14:11:55', 7),
(32, 3, 'LAB', 7, NULL, 'LAB', 'PAYMENT', 'BILL', 800.00, 'UPI', '2026-05-18 15:10:06', 7),
(33, 3, 'LAB', 7, NULL, 'LAB', 'PAYMENT', 'BILL', 300.00, 'CARD', '2026-05-18 15:10:13', 7),
(34, 4, 'LAB', NULL, 1, 'LAB', 'PAYMENT', 'BILL', 1000.00, 'CARD', '2026-05-18 15:13:45', 7),
(35, 4, 'LAB', NULL, 1, 'LAB', 'PAYMENT', 'BILL', 900.00, 'CARD', '2026-05-18 15:13:56', 7),
(36, 4, 'LAB', NULL, 1, 'LAB', 'PAYMENT', 'BILL', 55.00, 'CASH', '2026-05-18 15:14:02', 7),
(37, 5, 'LAB', 2, NULL, 'LAB', 'PAYMENT', 'BILL', 16000.00, 'CASH', '2026-05-19 10:50:38', 7),
(38, 29, 'IPD', 18, NULL, 'IPD', 'PAYMENT', 'OTHER', 900.00, 'CARD', '2026-05-19 14:31:08', NULL),
(39, 30, 'ADDITIONAL', 18, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 200.00, 'UPI', '2026-05-19 14:31:38', NULL),
(40, 30, 'ADDITIONAL', 18, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 200.00, 'CARD', '2026-05-19 14:31:49', NULL),
(41, 7, 'LAB', 18, NULL, 'LAB', 'PAYMENT', 'BILL', 600.00, 'CARD', '2026-05-19 15:18:32', 7),
(42, 7, 'LAB', 18, NULL, 'LAB', 'PAYMENT', 'BILL', 700.00, 'CASH', '2026-05-19 15:18:41', 7),
(43, 31, 'OPD', 19, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'CARD', '2026-05-20 09:12:07', NULL),
(44, 32, 'IPD', 17, NULL, 'IPD', 'PAYMENT', 'OTHER', 100.00, 'CASH', '2026-05-20 09:52:10', NULL),
(45, 33, 'OPD', 20, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'UPI', '2026-05-20 10:07:57', NULL),
(46, 34, 'IPD', 21, NULL, 'IPD', 'PAYMENT', 'OTHER', 500.00, 'CARD', '2026-05-20 10:32:35', NULL),
(47, 35, 'OPD', 22, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'CASH', '2026-05-20 13:40:11', NULL),
(48, 8, 'LAB', 22, NULL, 'LAB', 'PAYMENT', 'BILL', 10000.00, 'UPI', '2026-05-20 13:40:50', 7),
(49, 8, 'LAB', 22, NULL, 'LAB', 'PAYMENT', 'BILL', 5000.00, 'CARD', '2026-05-20 13:41:38', 7),
(50, 8, 'LAB', 22, NULL, 'LAB', 'PAYMENT', 'BILL', 1300.00, 'CASH', '2026-05-20 13:42:00', 7),
(51, 36, 'IPD', 22, NULL, 'IPD', 'PAYMENT', 'OTHER', 900.00, 'CASH', '2026-05-20 13:45:36', NULL),
(52, 37, 'OPD', 23, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'UPI', '2026-05-21 11:50:19', NULL),
(53, 38, 'OPD', 24, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 200.00, 'CASH', '2026-05-21 12:20:34', NULL),
(54, 38, 'OPD', 24, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 300.00, 'UPI', '2026-05-21 12:20:45', NULL),
(55, 38, 'OPD', 24, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 300.00, 'CARD', '2026-05-21 12:20:59', NULL),
(56, 39, 'OPD', 25, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 600.00, 'UPI', '2026-05-21 12:48:27', NULL),
(57, 39, 'OPD', 25, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 200.00, 'CASH', '2026-05-21 12:48:40', NULL),
(58, 39, 'OPD', 25, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 400.00, 'CARD', '2026-05-21 12:48:47', NULL),
(59, 41, 'IPD', 26, NULL, 'IPD', 'PAYMENT', 'OTHER', 300.00, 'UPI', '2026-05-21 13:44:46', NULL),
(60, 42, 'ADDITIONAL', 26, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 300.00, 'UPI', '2026-05-21 13:45:23', NULL),
(61, 42, 'ADDITIONAL', 26, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 100.00, 'CASH', '2026-05-21 13:45:39', NULL),
(62, 42, 'ADDITIONAL', 26, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 200.00, 'UPI', '2026-05-21 13:45:47', NULL),
(63, 45, 'ADDITIONAL', 22, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 100.00, 'CASH', '2026-05-22 11:14:41', NULL),
(64, 47, 'OPD', 28, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'CASH', '2026-05-22 11:24:56', NULL),
(65, 48, 'ADDITIONAL', 28, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 100.00, 'CARD', '2026-05-22 11:26:58', NULL),
(66, 51, 'ADDITIONAL', 28, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 100.00, 'CASH', '2026-05-22 11:36:21', NULL),
(67, 52, 'OPD', 29, NULL, 'OPD', 'PAYMENT', 'OTHER', 500.00, 'UPI', '2026-05-22 12:33:44', NULL),
(68, 53, 'ADDITIONAL', 29, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 200.00, 'CASH', '2026-05-22 12:34:17', NULL),
(69, 46, 'ADDITIONAL', 22, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 200.00, 'CASH', '2026-05-22 13:01:25', NULL),
(70, 54, 'IPD', 30, NULL, 'IPD', 'PAYMENT', 'OTHER', 1500.00, 'UPI', '2026-05-22 13:35:26', NULL),
(71, 54, 'IPD', 30, NULL, 'IPD', 'PAYMENT', 'OTHER', 600.00, 'UPI', '2026-05-22 13:35:33', NULL),
(72, 54, 'IPD', 30, NULL, 'IPD', 'PAYMENT', 'OTHER', 300.00, 'UPI', '2026-05-22 13:35:44', NULL),
(73, 54, 'IPD', 30, NULL, 'IPD', 'PAYMENT', 'OTHER', 300.00, 'CARD', '2026-05-22 13:35:53', NULL),
(74, 55, 'ADDITIONAL', 30, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 200.00, 'CASH', '2026-05-22 15:58:46', NULL),
(75, 56, 'ADDITIONAL', 22, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 100.00, 'CASH', '2026-05-22 16:12:53', NULL),
(76, 57, 'IPD', 29, NULL, 'IPD', 'PAYMENT', 'OTHER', 500.00, 'CASH', '2026-05-22 16:29:09', NULL),
(77, 59, 'OPD', 31, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'CASH', '2026-05-23 15:59:16', NULL),
(78, 60, 'OPD', 32, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'CASH', '2026-05-23 16:08:06', NULL),
(87, 6, 'OT', 34, NULL, 'OT', 'PAYMENT', 'BILL', 700.00, 'CASH', '2026-05-25 12:31:57', NULL),
(88, 5, 'OT', 34, NULL, 'OT', 'PAYMENT', 'BILL', 1000.00, 'UPI', '2026-05-25 12:36:17', NULL),
(89, 5, 'OT', 34, NULL, 'OT', 'PAYMENT', 'BILL', 1000.00, 'CASH', '2026-05-25 12:36:41', NULL),
(90, 5, 'OT', 34, NULL, 'OT', 'PAYMENT', 'BILL', 2000.00, 'UPI', '2026-05-25 13:04:03', NULL),
(91, 1, 'OT', 27, NULL, 'OT', 'PAYMENT', 'BILL', 100.00, 'CASH', '2026-05-25 13:14:13', NULL),
(92, 3, 'OT', 29, NULL, 'OT', 'PAYMENT', 'BILL', 700.00, 'CASH', '2026-05-25 14:01:44', NULL),
(93, 2, 'OT', 29, NULL, 'OT', 'PAYMENT', 'BILL', 4000.00, 'CASH', '2026-05-25 14:01:44', NULL),
(94, 3, 'OT', 29, NULL, 'OT', 'PAYMENT', 'BILL', 700.00, 'CASH', '2026-05-25 14:01:51', NULL),
(95, 2, 'OT', 29, NULL, 'OT', 'PAYMENT', 'BILL', 4000.00, 'CASH', '2026-05-25 14:01:51', NULL),
(96, 3, 'OT', 29, NULL, 'OT', 'PAYMENT', 'BILL', 700.00, 'CASH', '2026-05-25 14:02:04', NULL),
(97, 2, 'OT', 29, NULL, 'OT', 'PAYMENT', 'BILL', 4000.00, 'CASH', '2026-05-25 14:02:04', NULL),
(98, 4, 'OT', 24, NULL, 'OT', 'PAYMENT', 'BILL', 4000.00, 'CASH', '2026-05-25 14:08:14', NULL),
(99, 63, 'OPD', 35, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'UPI', '2026-05-25 15:47:43', NULL),
(100, 8, 'OT', 35, NULL, 'OT', 'PAYMENT', 'BILL', 700.00, 'CASH', '2026-05-25 16:15:36', NULL),
(101, 7, 'OT', 35, NULL, 'OT', 'PAYMENT', 'BILL', 4000.00, 'CASH', '2026-05-25 16:15:45', NULL),
(103, 64, 'ADDITIONAL', 34, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 5000.00, 'CASH', '2026-05-25 16:33:03', NULL),
(104, 65, 'ADDITIONAL', 34, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 2000.00, 'CASH', '2026-05-25 16:39:43', NULL),
(105, 65, 'ADDITIONAL', 34, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 2000.00, 'CASH', '2026-05-25 16:39:44', NULL),
(106, 58, 'ADDITIONAL', 29, NULL, 'ADDITIONAL', 'PAYMENT', 'OTHER', 100.00, 'CASH', '2026-05-25 16:40:36', NULL),
(107, 66, 'OPD', 36, NULL, 'OPD', 'PAYMENT', 'REGISTRATION', 500.00, 'CASH', '2026-05-25 16:45:12', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `type_of_leave`
--

CREATE TABLE `type_of_leave` (
  `LeaveId` int(11) NOT NULL,
  `Type_of_Name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `type_of_leave`
--

INSERT INTO `type_of_leave` (`LeaveId`, `Type_of_Name`) VALUES
(1, 'Sick Leave'),
(2, 'Casual Leave'),
(3, 'Annual Leave'),
(4, 'Maternity Leave'),
(5, 'Paternity Leave'),
(6, 'Compensatory Leave'),
(7, 'Bereavement Leave'),
(8, 'Unpaid Leave'),
(9, 'Study Leave'),
(10, 'Half-Day Leave');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('RECEPTIONIST','DOCTOR','ADMIN','LAB','BACK_OFFICE','PHARMA') NOT NULL,
  `emp_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `user_name`, `password`, `role`, `emp_id`) VALUES
(7, 'saiadmin', 'Arogyam@123', 'ADMIN', 0),
(10, 'admin2', 'Arogyam@123', 'ADMIN', 0),
(13, 'saireceptionist', 'Arogyam@123', 'RECEPTIONIST', 0),
(15, 'deepcarelab', 'Deepcare@123', 'LAB', 0),
(17, 'Receptionist', 'Arogyam@123', 'RECEPTIONIST', 0),
(18, 'Doctor2', 'Arogyam@123', 'DOCTOR', 0),
(19, 'Saratadmin', 'Arogyam@123', 'ADMIN', 0),
(20, 'Doctor', 'Krishna@123', 'DOCTOR', 0),
(21, 'saipharma', 'Arogyam@123', 'PHARMA', 0),
(22, 'pharma2', 'Arogyam@123', 'PHARMA', 0),
(23, 'saiarogyam', 'Saiarogyam@123', 'ADMIN', 0),
(24, 'Arpita', 'User@123', 'DOCTOR', 0),
(25, 'drBijay', 'User@123', 'DOCTOR', 7);

-- --------------------------------------------------------

--
-- Table structure for table `view_all_payment_methods`
--

CREATE TABLE `view_all_payment_methods` (
  `source_table` varchar(19) DEFAULT NULL,
  `billing_id` int(11) DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `payment_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `xray_bill`
--

CREATE TABLE `xray_bill` (
  `xray_bill_id` int(11) NOT NULL,
  `payment_status` enum('PENDING','SUCCESS') NOT NULL DEFAULT 'PENDING',
  `billing_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `billing_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `amount` decimal(10,2) NOT NULL,
  `additional_charges` decimal(10,2) DEFAULT 0.00,
  `discount` decimal(10,2) DEFAULT 0.00,
  `patient_id` int(11) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `xray_list`
--

CREATE TABLE `xray_list` (
  `xray_id` int(11) NOT NULL,
  `xray_name` varchar(100) NOT NULL,
  `price` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `xray_list`
--

INSERT INTO `xray_list` (`xray_id`, `xray_name`, `price`) VALUES
(6, 'Shoulder', 300),
(7, 'Clavicle', 250),
(8, 'Humerus', 250),
(9, 'Elbow', 250),
(10, 'Forearm', 250),
(11, 'Wrist', 250),
(12, 'Hand', 250),
(13, 'Finger', 250),
(14, 'HIP', 300),
(15, 'Femur', 250),
(16, 'Knee', 300),
(17, 'Leg (Tibia–Fibula)', 300),
(18, 'Ankle', 250),
(19, 'Foot', 250),
(20, 'Toe', 250);

-- --------------------------------------------------------

--
-- Table structure for table `xray_patients`
--

CREATE TABLE `xray_patients` (
  `patient_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `age` int(11) NOT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `registration_date_time` datetime NOT NULL DEFAULT current_timestamp(),
  `status` enum('XRAY','DISCHARGE') NOT NULL DEFAULT 'XRAY',
  `created_at` datetime DEFAULT current_timestamp(),
  `doctor_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `xray_patients`
--

INSERT INTO `xray_patients` (`patient_id`, `name`, `age`, `gender`, `phone`, `email`, `address`, `registration_date_time`, `status`, `created_at`, `doctor_id`) VALUES
(2, 'Sarat Roul', 0, NULL, '', 'saratchandraroul1976@gmail.com', '', '2026-02-27 16:07:00', 'XRAY', '2026-02-27 16:07:24', 0),
(3, 'abhi', 25, 'Male', '9078096647', '', '', '2026-02-27 17:39:00', 'XRAY', '2026-02-27 17:40:15', 0),
(4, 'DEEPAK BHOI', 38, 'Male', '', '', '', '2026-03-01 18:31:00', 'XRAY', '2026-03-01 18:32:44', 7),
(5, 'ADITYA N. SAMAL', 14, 'Male', '', '', '', '2026-03-01 18:44:00', 'XRAY', '2026-03-01 18:45:22', 7),
(6, 'BKJM', 0, NULL, '', '', '', '2026-03-01 18:48:00', 'XRAY', '2026-03-01 18:50:29', 13);

-- --------------------------------------------------------

--
-- Table structure for table `xray_prescription`
--

CREATE TABLE `xray_prescription` (
  `prescription_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `prescription_date` datetime DEFAULT current_timestamp(),
  `remarks` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `prescription_status` enum('DELIVERED','PENDING') NOT NULL DEFAULT 'PENDING',
  `send_xray` enum('SEND','NOT-SEND') NOT NULL DEFAULT 'SEND'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `xray_prescription`
--

INSERT INTO `xray_prescription` (`prescription_id`, `patient_id`, `doctor_id`, `prescription_date`, `remarks`, `created_at`, `updated_at`, `prescription_status`, `send_xray`) VALUES
(2, 12, 6, '2026-04-25 12:39:00', '', '2026-04-25 12:40:08', '2026-04-25 12:40:08', 'PENDING', 'SEND');

-- --------------------------------------------------------

--
-- Table structure for table `xray_prescription_items`
--

CREATE TABLE `xray_prescription_items` (
  `item_id` int(11) NOT NULL,
  `prescription_id` int(11) NOT NULL,
  `xray_id` int(11) NOT NULL,
  `xray_name` varchar(255) NOT NULL,
  `item_type` enum('xray') NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `xray_report_bills`
--

CREATE TABLE `xray_report_bills` (
  `bill_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `bill_status` enum('PENDING','SUCCESS') NOT NULL DEFAULT 'PENDING',
  `bill_date` datetime NOT NULL DEFAULT current_timestamp(),
  `payment_method` enum('CASH','UPI') DEFAULT NULL,
  `payment_id` varchar(255) DEFAULT NULL,
  `total_amount` float NOT NULL,
  `due_amount` float NOT NULL,
  `paid_amount` float NOT NULL,
  `discount` float DEFAULT 0,
  `additional_charges` float DEFAULT 0,
  `gst` float DEFAULT 0,
  `final_amount` float NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `xray_report_bills`
--

INSERT INTO `xray_report_bills` (`bill_id`, `patient_id`, `bill_status`, `bill_date`, `payment_method`, `payment_id`, `total_amount`, `due_amount`, `paid_amount`, `discount`, `additional_charges`, `gst`, `final_amount`, `created_at`) VALUES
(2, 2, 'SUCCESS', '2026-02-27 16:08:37', 'CASH', '', 250, 0, 250, 0, 0, 0, 250, NULL),
(3, 3, 'SUCCESS', '2026-02-27 17:40:25', '', '', 300, 33.2, 250.2, 16.6, 0, 0, 283.4, NULL),
(4, 4, 'SUCCESS', '2026-03-01 18:33:28', 'CASH', '', 250, 200, 0, 50, 0, 0, 200, NULL),
(5, 5, 'PENDING', '2026-03-01 18:45:58', NULL, NULL, 250, 0, 0, 0, 0, 0, 250, '2026-03-01 18:45:58'),
(6, 6, 'PENDING', '2026-03-01 18:50:34', NULL, NULL, 250, 0, 0, 0, 0, 0, 250, '2026-03-01 18:50:34');

-- --------------------------------------------------------

--
-- Table structure for table `xray_report_items`
--

CREATE TABLE `xray_report_items` (
  `item_id` int(11) NOT NULL,
  `bill_id` int(11) NOT NULL,
  `item_result` enum('PENDING','SUCCESS') NOT NULL DEFAULT 'PENDING',
  `item_type` enum('xray') NOT NULL,
  `item_id_ref` int(11) NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `price` float NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `xray_report_items`
--

INSERT INTO `xray_report_items` (`item_id`, `bill_id`, `item_result`, `item_type`, `item_id_ref`, `item_name`, `price`, `created_at`) VALUES
(2, 2, 'SUCCESS', 'xray', 5, 'Upper Joint', 250, '2026-02-27 16:08:37'),
(3, 3, 'SUCCESS', 'xray', 6, 'Shoulder', 300, '2026-02-27 17:40:25'),
(4, 4, 'SUCCESS', 'xray', 11, 'Wrist', 250, '2026-03-01 18:33:28'),
(5, 5, 'PENDING', 'xray', 11, 'Wrist', 250, '2026-03-01 18:45:59'),
(6, 6, 'PENDING', 'xray', 19, 'Foot', 250, '2026-03-01 18:50:34');

-- --------------------------------------------------------

--
-- Table structure for table `xray_results`
--

CREATE TABLE `xray_results` (
  `result_id` int(11) NOT NULL,
  `report_items_id` int(11) NOT NULL,
  `xray_id` int(11) NOT NULL,
  `value` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `xray_results`
--

INSERT INTO `xray_results` (`result_id`, `report_items_id`, `xray_id`, `value`, `created_at`) VALUES
(0, 2, 5, '1772188764_Odisha-sasan.png', '2026-02-27 16:09:24'),
(0, 4, 11, '1772370326_WhatsApp Image 2026-03-01 at 6.34.53 PM.jpeg', '2026-03-01 18:35:26');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ambulance`
--
ALTER TABLE `ambulance`
  ADD PRIMARY KEY (`ambulance_id`);

--
-- Indexes for table `anethesia_doctors`
--
ALTER TABLE `anethesia_doctors`
  ADD PRIMARY KEY (`anesthesiadr_id`);

--
-- Indexes for table `bill_packages`
--
ALTER TABLE `bill_packages`
  ADD PRIMARY KEY (`package_id`);

--
-- Indexes for table `bill_payments`
--
ALTER TABLE `bill_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bill_payments_ibfk_1` (`bill_id`);

--
-- Indexes for table `bl_advance_payments`
--
ALTER TABLE `bl_advance_payments`
  ADD PRIMARY KEY (`payment_id`);

--
-- Indexes for table `bl_billing`
--
ALTER TABLE `bl_billing`
  ADD PRIMARY KEY (`billing_id`),
  ADD KEY `parent_billing_id` (`parent_billing_id`),
  ADD KEY `parent_billing_id_2` (`parent_billing_id`),
  ADD KEY `bill_type` (`bill_type`),
  ADD KEY `bill_category` (`bill_category`),
  ADD KEY `fk_bl_billing_patient` (`patient_id`);

--
-- Indexes for table `bl_deposit_refund`
--
ALTER TABLE `bl_deposit_refund`
  ADD PRIMARY KEY (`payment_id`);

--
-- Indexes for table `bl_hospital_charges`
--
ALTER TABLE `bl_hospital_charges`
  ADD PRIMARY KEY (`charge_id`);

--
-- Indexes for table `bl_hospital_expenses`
--
ALTER TABLE `bl_hospital_expenses`
  ADD PRIMARY KEY (`expenses_id`);

--
-- Indexes for table `bl_hospital_head_expenses`
--
ALTER TABLE `bl_hospital_head_expenses`
  ADD PRIMARY KEY (`head_expenses_id`);

--
-- Indexes for table `bl_lab_charges`
--
ALTER TABLE `bl_lab_charges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bl_ot_advance_payments`
--
ALTER TABLE `bl_ot_advance_payments`
  ADD PRIMARY KEY (`ot_payment_id`);

--
-- Indexes for table `bl_ot_billing`
--
ALTER TABLE `bl_ot_billing`
  ADD PRIMARY KEY (`ot_billing_id`),
  ADD KEY `fk_ot_billing_patient` (`patient_id`),
  ADD KEY `fk_ot_billing_charge` (`charge_id`);

--
-- Indexes for table `bl_ot_charges`
--
ALTER TABLE `bl_ot_charges`
  ADD PRIMARY KEY (`charge_id`),
  ADD UNIQUE KEY `charge_code` (`charge_code`);

--
-- Indexes for table `bl_patient_charges`
--
ALTER TABLE `bl_patient_charges`
  ADD PRIMARY KEY (`charge_record_id`),
  ADD KEY `fk_bl_patient_charges_patient` (`patient_id`),
  ADD KEY `fk_bl_patient_charges_billing` (`billing_id`);

--
-- Indexes for table `bl_pharma_charges`
--
ALTER TABLE `bl_pharma_charges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cabins`
--
ALTER TABLE `cabins`
  ADD PRIMARY KEY (`cabin_id`);

--
-- Indexes for table `completed_lab_reports`
--
ALTER TABLE `completed_lab_reports`
  ADD PRIMARY KEY (`patient_id`);

--
-- Indexes for table `completed_xray_reports`
--
ALTER TABLE `completed_xray_reports`
  ADD PRIMARY KEY (`patient_id`);

--
-- Indexes for table `ctscan_bill`
--
ALTER TABLE `ctscan_bill`
  ADD PRIMARY KEY (`ctscan_bill_id`);

--
-- Indexes for table `ctscan_list`
--
ALTER TABLE `ctscan_list`
  ADD PRIMARY KEY (`ctscan_id`);

--
-- Indexes for table `ctscan_patients`
--
ALTER TABLE `ctscan_patients`
  ADD PRIMARY KEY (`patient_id`);

--
-- Indexes for table `ctscan_prescription`
--
ALTER TABLE `ctscan_prescription`
  ADD PRIMARY KEY (`prescription_id`);

--
-- Indexes for table `ctscan_prescription_items`
--
ALTER TABLE `ctscan_prescription_items`
  ADD PRIMARY KEY (`item_id`);

--
-- Indexes for table `ctscan_report_bills`
--
ALTER TABLE `ctscan_report_bills`
  ADD PRIMARY KEY (`bill_id`);

--
-- Indexes for table `ctscan_report_items`
--
ALTER TABLE `ctscan_report_items`
  ADD PRIMARY KEY (`item_id`);

--
-- Indexes for table `ctscan_results`
--
ALTER TABLE `ctscan_results`
  ADD PRIMARY KEY (`result_id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`department_id`);

--
-- Indexes for table `discharge_prescription`
--
ALTER TABLE `discharge_prescription`
  ADD PRIMARY KEY (`discharge_pres_id`);

--
-- Indexes for table `doctors`
--
ALTER TABLE `doctors`
  ADD PRIMARY KEY (`doctor_id`);

--
-- Indexes for table `doctor_checkups`
--
ALTER TABLE `doctor_checkups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `doctor_commissions`
--
ALTER TABLE `doctor_commissions`
  ADD PRIMARY KEY (`commission_id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_id`);

--
-- Indexes for table `emp_attendance`
--
ALTER TABLE `emp_attendance`
  ADD PRIMARY KEY (`attendance_id`);

--
-- Indexes for table `emp_salary`
--
ALTER TABLE `emp_salary`
  ADD PRIMARY KEY (`salary_id`);

--
-- Indexes for table `holidays`
--
ALTER TABLE `holidays`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hospital_patients_inctscan`
--
ALTER TABLE `hospital_patients_inctscan`
  ADD PRIMARY KEY (`inctscan_id`);

--
-- Indexes for table `hospital_patients_inlab`
--
ALTER TABLE `hospital_patients_inlab`
  ADD PRIMARY KEY (`inlab_id`),
  ADD KEY `idx_patient_id` (`patient_id`),
  ADD KEY `idx_prescription_id` (`prescription_id`),
  ADD KEY `idx_lab_patient_id` (`lab_patient_id`);

--
-- Indexes for table `hospital_patients_inpharma`
--
ALTER TABLE `hospital_patients_inpharma`
  ADD PRIMARY KEY (`inpharma_id`);

--
-- Indexes for table `hospital_patients_inxray`
--
ALTER TABLE `hospital_patients_inxray`
  ADD PRIMARY KEY (`inxray_id`);

--
-- Indexes for table `lab_bill`
--
ALTER TABLE `lab_bill`
  ADD PRIMARY KEY (`lab_bill_id`);

--
-- Indexes for table `lab_packages`
--
ALTER TABLE `lab_packages`
  ADD PRIMARY KEY (`package_id`);

--
-- Indexes for table `lab_package_tests`
--
ALTER TABLE `lab_package_tests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_lab_package_tests_package` (`package_id`),
  ADD KEY `fk_lab_package_tests_test` (`test_id`);

--
-- Indexes for table `lab_patients`
--
ALTER TABLE `lab_patients`
  ADD PRIMARY KEY (`patient_id`);

--
-- Indexes for table `lab_prescription`
--
ALTER TABLE `lab_prescription`
  ADD PRIMARY KEY (`prescription_id`),
  ADD KEY `fk_lab_prescription_patient` (`patient_id`),
  ADD KEY `fk_lab_prescription_doctor` (`doctor_id`);

--
-- Indexes for table `lab_prescription_items`
--
ALTER TABLE `lab_prescription_items`
  ADD PRIMARY KEY (`item_id`);

--
-- Indexes for table `lab_report`
--
ALTER TABLE `lab_report`
  ADD PRIMARY KEY (`report_id`);

--
-- Indexes for table `lab_report_bills`
--
ALTER TABLE `lab_report_bills`
  ADD PRIMARY KEY (`bill_id`),
  ADD KEY `fk_lab_patient` (`patient_id`),
  ADD KEY `lab_patient_id` (`lab_patient_id`);

--
-- Indexes for table `lab_report_items`
--
ALTER TABLE `lab_report_items`
  ADD PRIMARY KEY (`item_id`);

--
-- Indexes for table `lab_report_result`
--
ALTER TABLE `lab_report_result`
  ADD PRIMARY KEY (`report_result_id`);

--
-- Indexes for table `lab_tests`
--
ALTER TABLE `lab_tests`
  ADD PRIMARY KEY (`test_id`);

--
-- Indexes for table `lab_test_package`
--
ALTER TABLE `lab_test_package`
  ADD PRIMARY KEY (`package_id`);

--
-- Indexes for table `lab_test_results`
--
ALTER TABLE `lab_test_results`
  ADD PRIMARY KEY (`result_id`);

--
-- Indexes for table `leavedetails`
--
ALTER TABLE `leavedetails`
  ADD PRIMARY KEY (`Detail_Id`);

--
-- Indexes for table `login_data`
--
ALTER TABLE `login_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ot_details`
--
ALTER TABLE `ot_details`
  ADD PRIMARY KEY (`ot_id`);

--
-- Indexes for table `ot_instrument`
--
ALTER TABLE `ot_instrument`
  ADD PRIMARY KEY (`instrument_id`);

--
-- Indexes for table `ot_instrument_return`
--
ALTER TABLE `ot_instrument_return`
  ADD PRIMARY KEY (`instrument_return_id`);

--
-- Indexes for table `ot_instrument_return_expiry`
--
ALTER TABLE `ot_instrument_return_expiry`
  ADD PRIMARY KEY (`return_expiry_id`);

--
-- Indexes for table `ot_patient_details`
--
ALTER TABLE `ot_patient_details`
  ADD PRIMARY KEY (`ot_patient_details_id`);

--
-- Indexes for table `ot_purchase`
--
ALTER TABLE `ot_purchase`
  ADD PRIMARY KEY (`purchase_id`);

--
-- Indexes for table `ot_purchase_instrument`
--
ALTER TABLE `ot_purchase_instrument`
  ADD PRIMARY KEY (`purchase_instrument_id`);

--
-- Indexes for table `ot_return_expiry_instrument`
--
ALTER TABLE `ot_return_expiry_instrument`
  ADD PRIMARY KEY (`return_expiry_instrument_id`);

--
-- Indexes for table `ot_seller`
--
ALTER TABLE `ot_seller`
  ADD PRIMARY KEY (`seller_id`);

--
-- Indexes for table `ot_stock`
--
ALTER TABLE `ot_stock`
  ADD PRIMARY KEY (`stock_id`);

--
-- Indexes for table `overtime_records`
--
ALTER TABLE `overtime_records`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`package_id`);

--
-- Indexes for table `package_charges`
--
ALTER TABLE `package_charges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `package_tests`
--
ALTER TABLE `package_tests`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `patients`
--
ALTER TABLE `patients`
  ADD PRIMARY KEY (`patient_id`);

--
-- Indexes for table `patient_document`
--
ALTER TABLE `patient_document`
  ADD PRIMARY KEY (`document_id`);

--
-- Indexes for table `patient_flow`
--
ALTER TABLE `patient_flow`
  ADD PRIMARY KEY (`flow_id`),
  ADD KEY `fk_patient_flow_patient` (`patient_id`);

--
-- Indexes for table `patient_packages`
--
ALTER TABLE `patient_packages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_patient_packages_patient` (`patient_id`),
  ADD KEY `fk_patient_packages_package` (`package_id`);

--
-- Indexes for table `patient_visits`
--
ALTER TABLE `patient_visits`
  ADD PRIMARY KEY (`visit_id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `pharma_prescriptions`
--
ALTER TABLE `pharma_prescriptions`
  ADD PRIMARY KEY (`prescription_id`);

--
-- Indexes for table `pharma_prescription_items`
--
ALTER TABLE `pharma_prescription_items`
  ADD PRIMARY KEY (`item_id`);

--
-- Indexes for table `ph_medicine`
--
ALTER TABLE `ph_medicine`
  ADD PRIMARY KEY (`medicine_id`);

--
-- Indexes for table `ph_med_return`
--
ALTER TABLE `ph_med_return`
  ADD PRIMARY KEY (`med_return_id`);

--
-- Indexes for table `ph_med_return_medicine`
--
ALTER TABLE `ph_med_return_medicine`
  ADD PRIMARY KEY (`med_return_medicine_id`);

--
-- Indexes for table `ph_purchase`
--
ALTER TABLE `ph_purchase`
  ADD PRIMARY KEY (`purchase_id`);

--
-- Indexes for table `ph_purchase_medicine`
--
ALTER TABLE `ph_purchase_medicine`
  ADD PRIMARY KEY (`purchase_medicine_id`);

--
-- Indexes for table `ph_return_expiry`
--
ALTER TABLE `ph_return_expiry`
  ADD PRIMARY KEY (`return_expiry_id`);

--
-- Indexes for table `ph_return_expiry_medicine`
--
ALTER TABLE `ph_return_expiry_medicine`
  ADD PRIMARY KEY (`return_expiry_medicine_id`);

--
-- Indexes for table `ph_return_stock`
--
ALTER TABLE `ph_return_stock`
  ADD PRIMARY KEY (`return_id`);

--
-- Indexes for table `ph_sales`
--
ALTER TABLE `ph_sales`
  ADD PRIMARY KEY (`sales_id`);

--
-- Indexes for table `ph_sales_medicine`
--
ALTER TABLE `ph_sales_medicine`
  ADD PRIMARY KEY (`sales_medicine_id`);

--
-- Indexes for table `ph_seller`
--
ALTER TABLE `ph_seller`
  ADD PRIMARY KEY (`seller_id`);

--
-- Indexes for table `ph_stock`
--
ALTER TABLE `ph_stock`
  ADD PRIMARY KEY (`stock_id`);

--
-- Indexes for table `prescriptions`
--
ALTER TABLE `prescriptions`
  ADD PRIMARY KEY (`prescription_id`),
  ADD KEY `fk_prescription_patient` (`patient_id`);

--
-- Indexes for table `report_bills`
--
ALTER TABLE `report_bills`
  ADD PRIMARY KEY (`bill_id`);

--
-- Indexes for table `report_items`
--
ALTER TABLE `report_items`
  ADD PRIMARY KEY (`item_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`setting_Id`);

--
-- Indexes for table `staffs`
--
ALTER TABLE `staffs`
  ADD PRIMARY KEY (`staff_id`);

--
-- Indexes for table `staff_departments`
--
ALTER TABLE `staff_departments`
  ADD PRIMARY KEY (`department_id`);

--
-- Indexes for table `tests`
--
ALTER TABLE `tests`
  ADD PRIMARY KEY (`test_id`);

--
-- Indexes for table `test_results`
--
ALTER TABLE `test_results`
  ADD PRIMARY KEY (`result_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_transactions_patient_new` (`patient_id`),
  ADD KEY `fk_transactions_lab_patient` (`lab_patient_id`),
  ADD KEY `reference_id` (`reference_id`);

--
-- Indexes for table `type_of_leave`
--
ALTER TABLE `type_of_leave`
  ADD PRIMARY KEY (`LeaveId`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `xray_bill`
--
ALTER TABLE `xray_bill`
  ADD PRIMARY KEY (`xray_bill_id`);

--
-- Indexes for table `xray_list`
--
ALTER TABLE `xray_list`
  ADD PRIMARY KEY (`xray_id`);

--
-- Indexes for table `xray_patients`
--
ALTER TABLE `xray_patients`
  ADD PRIMARY KEY (`patient_id`);

--
-- Indexes for table `xray_prescription`
--
ALTER TABLE `xray_prescription`
  ADD PRIMARY KEY (`prescription_id`);

--
-- Indexes for table `xray_prescription_items`
--
ALTER TABLE `xray_prescription_items`
  ADD PRIMARY KEY (`item_id`);

--
-- Indexes for table `xray_report_bills`
--
ALTER TABLE `xray_report_bills`
  ADD PRIMARY KEY (`bill_id`);

--
-- Indexes for table `xray_report_items`
--
ALTER TABLE `xray_report_items`
  ADD PRIMARY KEY (`item_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `ambulance`
--
ALTER TABLE `ambulance`
  MODIFY `ambulance_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `anethesia_doctors`
--
ALTER TABLE `anethesia_doctors`
  MODIFY `anesthesiadr_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `bill_packages`
--
ALTER TABLE `bill_packages`
  MODIFY `package_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=544;

--
-- AUTO_INCREMENT for table `bill_payments`
--
ALTER TABLE `bill_payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `bl_advance_payments`
--
ALTER TABLE `bl_advance_payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bl_billing`
--
ALTER TABLE `bl_billing`
  MODIFY `billing_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT for table `bl_deposit_refund`
--
ALTER TABLE `bl_deposit_refund`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `bl_hospital_charges`
--
ALTER TABLE `bl_hospital_charges`
  MODIFY `charge_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=96;

--
-- AUTO_INCREMENT for table `bl_hospital_expenses`
--
ALTER TABLE `bl_hospital_expenses`
  MODIFY `expenses_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bl_hospital_head_expenses`
--
ALTER TABLE `bl_hospital_head_expenses`
  MODIFY `head_expenses_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bl_lab_charges`
--
ALTER TABLE `bl_lab_charges`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bl_ot_advance_payments`
--
ALTER TABLE `bl_ot_advance_payments`
  MODIFY `ot_payment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bl_ot_billing`
--
ALTER TABLE `bl_ot_billing`
  MODIFY `ot_billing_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `bl_ot_charges`
--
ALTER TABLE `bl_ot_charges`
  MODIFY `charge_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `bl_patient_charges`
--
ALTER TABLE `bl_patient_charges`
  MODIFY `charge_record_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `bl_pharma_charges`
--
ALTER TABLE `bl_pharma_charges`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cabins`
--
ALTER TABLE `cabins`
  MODIFY `cabin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `completed_lab_reports`
--
ALTER TABLE `completed_lab_reports`
  MODIFY `patient_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `completed_xray_reports`
--
ALTER TABLE `completed_xray_reports`
  MODIFY `patient_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ctscan_bill`
--
ALTER TABLE `ctscan_bill`
  MODIFY `ctscan_bill_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ctscan_list`
--
ALTER TABLE `ctscan_list`
  MODIFY `ctscan_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ctscan_patients`
--
ALTER TABLE `ctscan_patients`
  MODIFY `patient_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ctscan_prescription`
--
ALTER TABLE `ctscan_prescription`
  MODIFY `prescription_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ctscan_prescription_items`
--
ALTER TABLE `ctscan_prescription_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ctscan_report_bills`
--
ALTER TABLE `ctscan_report_bills`
  MODIFY `bill_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ctscan_report_items`
--
ALTER TABLE `ctscan_report_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ctscan_results`
--
ALTER TABLE `ctscan_results`
  MODIFY `result_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `department_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `discharge_prescription`
--
ALTER TABLE `discharge_prescription`
  MODIFY `discharge_pres_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `doctors`
--
ALTER TABLE `doctors`
  MODIFY `doctor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `doctor_checkups`
--
ALTER TABLE `doctor_checkups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `doctor_commissions`
--
ALTER TABLE `doctor_commissions`
  MODIFY `commission_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `emp_attendance`
--
ALTER TABLE `emp_attendance`
  MODIFY `attendance_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `emp_salary`
--
ALTER TABLE `emp_salary`
  MODIFY `salary_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `holidays`
--
ALTER TABLE `holidays`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hospital_patients_inctscan`
--
ALTER TABLE `hospital_patients_inctscan`
  MODIFY `inctscan_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hospital_patients_inlab`
--
ALTER TABLE `hospital_patients_inlab`
  MODIFY `inlab_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `hospital_patients_inpharma`
--
ALTER TABLE `hospital_patients_inpharma`
  MODIFY `inpharma_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `hospital_patients_inxray`
--
ALTER TABLE `hospital_patients_inxray`
  MODIFY `inxray_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lab_bill`
--
ALTER TABLE `lab_bill`
  MODIFY `lab_bill_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lab_packages`
--
ALTER TABLE `lab_packages`
  MODIFY `package_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `lab_package_tests`
--
ALTER TABLE `lab_package_tests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=390;

--
-- AUTO_INCREMENT for table `lab_patients`
--
ALTER TABLE `lab_patients`
  MODIFY `patient_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `lab_prescription`
--
ALTER TABLE `lab_prescription`
  MODIFY `prescription_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `lab_prescription_items`
--
ALTER TABLE `lab_prescription_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `lab_report`
--
ALTER TABLE `lab_report`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lab_report_bills`
--
ALTER TABLE `lab_report_bills`
  MODIFY `bill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `lab_report_items`
--
ALTER TABLE `lab_report_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `lab_report_result`
--
ALTER TABLE `lab_report_result`
  MODIFY `report_result_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lab_tests`
--
ALTER TABLE `lab_tests`
  MODIFY `test_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=285;

--
-- AUTO_INCREMENT for table `lab_test_package`
--
ALTER TABLE `lab_test_package`
  MODIFY `package_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lab_test_results`
--
ALTER TABLE `lab_test_results`
  MODIFY `result_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `leavedetails`
--
ALTER TABLE `leavedetails`
  MODIFY `Detail_Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `login_data`
--
ALTER TABLE `login_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_details`
--
ALTER TABLE `ot_details`
  MODIFY `ot_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `ot_instrument`
--
ALTER TABLE `ot_instrument`
  MODIFY `instrument_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_instrument_return`
--
ALTER TABLE `ot_instrument_return`
  MODIFY `instrument_return_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_instrument_return_expiry`
--
ALTER TABLE `ot_instrument_return_expiry`
  MODIFY `return_expiry_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_patient_details`
--
ALTER TABLE `ot_patient_details`
  MODIFY `ot_patient_details_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `ot_purchase`
--
ALTER TABLE `ot_purchase`
  MODIFY `purchase_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_purchase_instrument`
--
ALTER TABLE `ot_purchase_instrument`
  MODIFY `purchase_instrument_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_return_expiry_instrument`
--
ALTER TABLE `ot_return_expiry_instrument`
  MODIFY `return_expiry_instrument_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_seller`
--
ALTER TABLE `ot_seller`
  MODIFY `seller_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ot_stock`
--
ALTER TABLE `ot_stock`
  MODIFY `stock_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `overtime_records`
--
ALTER TABLE `overtime_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `packages`
--
ALTER TABLE `packages`
  MODIFY `package_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `package_charges`
--
ALTER TABLE `package_charges`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=495;

--
-- AUTO_INCREMENT for table `package_tests`
--
ALTER TABLE `package_tests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=295;

--
-- AUTO_INCREMENT for table `patients`
--
ALTER TABLE `patients`
  MODIFY `patient_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `patient_document`
--
ALTER TABLE `patient_document`
  MODIFY `document_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `patient_flow`
--
ALTER TABLE `patient_flow`
  MODIFY `flow_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;

--
-- AUTO_INCREMENT for table `patient_packages`
--
ALTER TABLE `patient_packages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `patient_visits`
--
ALTER TABLE `patient_visits`
  MODIFY `visit_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pharma_prescriptions`
--
ALTER TABLE `pharma_prescriptions`
  MODIFY `prescription_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `pharma_prescription_items`
--
ALTER TABLE `pharma_prescription_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `ph_medicine`
--
ALTER TABLE `ph_medicine`
  MODIFY `medicine_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=117;

--
-- AUTO_INCREMENT for table `ph_med_return`
--
ALTER TABLE `ph_med_return`
  MODIFY `med_return_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ph_med_return_medicine`
--
ALTER TABLE `ph_med_return_medicine`
  MODIFY `med_return_medicine_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ph_purchase`
--
ALTER TABLE `ph_purchase`
  MODIFY `purchase_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ph_purchase_medicine`
--
ALTER TABLE `ph_purchase_medicine`
  MODIFY `purchase_medicine_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `ph_return_expiry`
--
ALTER TABLE `ph_return_expiry`
  MODIFY `return_expiry_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ph_return_expiry_medicine`
--
ALTER TABLE `ph_return_expiry_medicine`
  MODIFY `return_expiry_medicine_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `ph_return_stock`
--
ALTER TABLE `ph_return_stock`
  MODIFY `return_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ph_sales`
--
ALTER TABLE `ph_sales`
  MODIFY `sales_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `ph_sales_medicine`
--
ALTER TABLE `ph_sales_medicine`
  MODIFY `sales_medicine_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `ph_seller`
--
ALTER TABLE `ph_seller`
  MODIFY `seller_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `ph_stock`
--
ALTER TABLE `ph_stock`
  MODIFY `stock_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `prescriptions`
--
ALTER TABLE `prescriptions`
  MODIFY `prescription_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `report_bills`
--
ALTER TABLE `report_bills`
  MODIFY `bill_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `report_items`
--
ALTER TABLE `report_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `setting_Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `staffs`
--
ALTER TABLE `staffs`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `staff_departments`
--
ALTER TABLE `staff_departments`
  MODIFY `department_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tests`
--
ALTER TABLE `tests`
  MODIFY `test_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT for table `test_results`
--
ALTER TABLE `test_results`
  MODIFY `result_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=108;

--
-- AUTO_INCREMENT for table `type_of_leave`
--
ALTER TABLE `type_of_leave`
  MODIFY `LeaveId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `xray_bill`
--
ALTER TABLE `xray_bill`
  MODIFY `xray_bill_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `xray_list`
--
ALTER TABLE `xray_list`
  MODIFY `xray_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `xray_patients`
--
ALTER TABLE `xray_patients`
  MODIFY `patient_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `xray_prescription`
--
ALTER TABLE `xray_prescription`
  MODIFY `prescription_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `xray_prescription_items`
--
ALTER TABLE `xray_prescription_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `xray_report_bills`
--
ALTER TABLE `xray_report_bills`
  MODIFY `bill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `xray_report_items`
--
ALTER TABLE `xray_report_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bl_billing`
--
ALTER TABLE `bl_billing`
  ADD CONSTRAINT `fk_bl_billing_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bl_ot_billing`
--
ALTER TABLE `bl_ot_billing`
  ADD CONSTRAINT `fk_ot_billing_charge` FOREIGN KEY (`charge_id`) REFERENCES `bl_ot_charges` (`charge_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ot_billing_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `bl_patient_charges`
--
ALTER TABLE `bl_patient_charges`
  ADD CONSTRAINT `fk_bl_patient_charges_billing` FOREIGN KEY (`billing_id`) REFERENCES `bl_billing` (`billing_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_bl_patient_charges_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `hospital_patients_inlab`
--
ALTER TABLE `hospital_patients_inlab`
  ADD CONSTRAINT `fk_inlab_lab_patient` FOREIGN KEY (`lab_patient_id`) REFERENCES `lab_patients` (`patient_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_inlab_lab_prescription` FOREIGN KEY (`prescription_id`) REFERENCES `lab_prescription` (`prescription_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_inlab_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `lab_package_tests`
--
ALTER TABLE `lab_package_tests`
  ADD CONSTRAINT `fk_lab_package_tests_package` FOREIGN KEY (`package_id`) REFERENCES `lab_packages` (`package_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_lab_package_tests_test` FOREIGN KEY (`test_id`) REFERENCES `lab_tests` (`test_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `lab_report_bills`
--
ALTER TABLE `lab_report_bills`
  ADD CONSTRAINT `fk_lab_report_bills_lab_patient` FOREIGN KEY (`lab_patient_id`) REFERENCES `lab_patients` (`patient_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_lab_report_bills_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `patient_flow`
--
ALTER TABLE `patient_flow`
  ADD CONSTRAINT `fk_patient_flow_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `patient_packages`
--
ALTER TABLE `patient_packages`
  ADD CONSTRAINT `fk_patient_packages_package` FOREIGN KEY (`package_id`) REFERENCES `bill_packages` (`package_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_patient_packages_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `fk_transactions_patient` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`patient_id`) ON DELETE CASCADE ON UPDATE CASCADE;
--
-- Database: `school_finance`
--
CREATE DATABASE IF NOT EXISTS `school_finance` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `school_finance`;

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_no` varchar(255) NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `employment_type` varchar(255) DEFAULT NULL,
  `basic_salary` decimal(12,2) NOT NULL DEFAULT 0.00,
  `bank_name` varchar(255) DEFAULT NULL,
  `bank_account_no` varchar(255) DEFAULT NULL,
  `kra_pin` varchar(255) DEFAULT NULL,
  `nhif_no` varchar(255) DEFAULT NULL,
  `nssf_no` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `photo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `employee_no`, `first_name`, `last_name`, `gender`, `date_of_birth`, `phone`, `email`, `address`, `department`, `designation`, `joining_date`, `employment_type`, `basic_salary`, `bank_name`, `bank_account_no`, `kra_pin`, `nhif_no`, `nssf_no`, `status`, `photo`, `created_at`, `updated_at`) VALUES
(1, 'TSC/001', 'Nimai', 'Das', 'Male', NULL, '09830440684', 'maamonoshaelectric1978@gmail.com', NULL, 'Academic', 'Maths Teacher', NULL, 'teacher', 40000.00, NULL, NULL, NULL, NULL, NULL, 'active', NULL, '2026-05-27 03:19:13', '2026-05-27 03:19:13'),
(2, 'TSC/002', 'Oindrila', 'Sarkar', 'Female', NULL, '9732045062', 'oindrilasrakar@gmail.com', NULL, 'Academic', 'English Teacher', NULL, NULL, 20000.00, NULL, NULL, NULL, NULL, NULL, 'active', NULL, '2026-05-27 03:25:23', '2026-05-27 03:25:23'),
(3, 'TSC/003', 'Karan', 'Virani', 'Male', NULL, '9720564013', 'karanvirani@gmail.com', NULL, 'Academic', 'Geography Teacher', '2022-05-01', NULL, 35000.00, 'Reserve Bank Of India', '4010375524484542', NULL, NULL, NULL, 'active', NULL, '2026-05-27 04:06:27', '2026-05-27 04:06:27'),
(4, 'TSC/004', 'Tania', 'Roy', 'Female', NULL, '09800452603', 'taniaroy1997@gmail.com', NULL, 'Academic', 'Maths Teacher', '2026-05-01', NULL, 12000.00, 'Bank of Baroda', '401232454848789', NULL, NULL, NULL, 'active', NULL, '2026-05-27 04:07:27', '2026-05-27 04:07:27'),
(5, 'TSC/005', 'Ritanya', 'Das', 'Female', NULL, '9732014501', 'ritanyadas@gmail.com', NULL, 'Academic', 'Computer Teacher', '2026-01-01', NULL, 14000.00, 'United Bank Of India', '40012054327541', NULL, NULL, NULL, 'active', NULL, '2026-05-27 04:10:14', '2026-05-27 04:10:14'),
(6, 'TSC/006', 'Avijit', 'Paul', 'Male', NULL, '6289481978', NULL, NULL, 'Finance', 'Accountant', '2025-05-01', NULL, 30000.00, 'Bank of Baroda', '20145654965456', NULL, NULL, NULL, 'active', NULL, '2026-05-27 05:08:59', '2026-05-27 05:08:59'),
(7, 'TSC/007', 'Priyanka', 'Paul', 'Female', NULL, '7001050247', 'priyankapaul@gmail.com', NULL, 'Administration', 'Data Entry Operator', '2026-05-01', NULL, 25000.00, 'Bank of Baroda', '40012054327541', NULL, NULL, NULL, 'active', NULL, '2026-05-27 05:22:44', '2026-05-27 05:22:44'),
(8, 'TSC/008', 'Pritam', 'Adhikary', 'Male', NULL, '9610450270', 'pritamadhikary@gmail.cm', NULL, 'Finance', 'Bursar', '2026-02-04', NULL, 16000.00, 'United Bank Of India', '40012054327541', NULL, NULL, NULL, 'active', NULL, '2026-05-27 05:26:24', '2026-05-27 05:26:24'),
(9, 'TSC/009', 'Vijay', 'Banerjee', 'Male', NULL, '8001245013', 'vijaybanerjee@gmail.com', NULL, 'Finance', 'Cashier', '2026-03-01', NULL, 20000.00, 'HDFC Bank', '420012456479', NULL, NULL, NULL, 'active', NULL, '2026-05-27 05:28:16', '2026-05-27 05:28:16'),
(10, 'TSC/0010', 'Rajatava', 'Dutta', 'Male', NULL, '6245784265', 'rajatavadutta@gmail.com', NULL, 'Finance', 'Fee Collector', '2026-04-01', NULL, 18000.00, 'Bank of Baroda', '40012054327541', NULL, NULL, NULL, 'active', NULL, '2026-05-27 05:29:49', '2026-05-27 05:29:49');

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `voucher_no` varchar(255) DEFAULT NULL,
  `expense_title` varchar(255) NOT NULL,
  `category` varchar(255) DEFAULT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `recipient_type` varchar(255) DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `reference_no` varchar(255) DEFAULT NULL,
  `expense_group` varchar(255) DEFAULT NULL,
  `delivery_note_no` varchar(255) DEFAULT NULL,
  `cash_book` varchar(255) DEFAULT NULL,
  `currency` varchar(255) NOT NULL DEFAULT 'KES',
  `description` text DEFAULT NULL,
  `amount` decimal(12,2) NOT NULL,
  `expense_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('pending','approved','paid','void') NOT NULL DEFAULT 'pending',
  `attachment` varchar(255) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`id`, `voucher_no`, `expense_title`, `category`, `supplier_id`, `recipient_type`, `payment_method`, `reference_no`, `expense_group`, `delivery_note_no`, `cash_book`, `currency`, `description`, `amount`, `expense_date`, `status`, `attachment`, `created_by`, `updated_by`, `approved_by`, `approved_at`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'PV-2026-001', 'Security Service Payment', 'Academic', 6, 'Supplier', 'BANK TRANSFER', 'TXN-2026-001', NULL, 'DN-001', 'OPERATIONS - KCB(BANK)', 'KES', NULL, 5000.00, '2026-05-26 18:30:00', 'pending', NULL, 1, NULL, NULL, NULL, NULL, '2026-05-27 01:42:45', '2026-05-27 01:42:45'),
(2, 'PV-2026-001', 'School Security Service Payment', 'Operations', 1, 'Supplier', 'BANK TRANSFER', 'TXN-2026-1001', NULL, 'DN-5001', 'OPERATIONS - KCB(BANK)', 'KES', 'Monthly security services payment for May 2026', 45000.00, '2026-05-01 18:30:00', 'paid', NULL, 1, NULL, NULL, NULL, NULL, '2026-05-27 07:15:48', '2026-05-27 07:15:48'),
(3, 'PV-2026-002', 'Office Stationery Purchase', 'Academic', 2, 'Supplier', 'CASH', 'CASH-1002', NULL, 'DN-5002', 'TUITION-EQUITY BANK', 'KES', 'Purchase of pens, exercise books, and printing papers', 12500.00, '2026-05-03 18:30:00', 'paid', NULL, 1, NULL, NULL, NULL, NULL, '2026-05-27 07:15:48', '2026-05-27 07:15:48'),
(4, 'PV-2026-004', 'School Garden Landscaping', 'Maintenance', 15, 'Supplier', 'BANK TRANSFER', 'TXN-2026-003', NULL, 'DN-104', 'TUITION-EQUITY BANK', 'KES', 'Beautification and landscaping services', 27500.00, '2026-05-27 07:23:53', 'pending', NULL, 1, NULL, NULL, NULL, NULL, '2026-05-27 01:53:53', '2026-05-27 01:53:53');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `grades`
--

CREATE TABLE `grades` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `grade_name` varchar(255) NOT NULL,
  `grade_code` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `grades`
--

INSERT INTO `grades` (`id`, `grade_name`, `grade_code`, `created_at`, `updated_at`) VALUES
(1, 'Class 1', '001', NULL, NULL),
(2, 'Class 2', '002', NULL, NULL),
(3, 'Class 3', '003', NULL, NULL),
(4, 'Class 4', '004', NULL, NULL),
(5, 'Class 5', '005', NULL, NULL),
(6, 'Class 6', '006', NULL, NULL),
(7, 'Class 7', '007', NULL, NULL),
(8, 'Class 8', '008', NULL, NULL),
(9, 'Class 9', '009', NULL, NULL),
(10, 'Class 10', '0010', NULL, NULL),
(11, 'Class 11', '0011', NULL, NULL),
(12, 'Class 12', '0012', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `guardians`
--

CREATE TABLE `guardians` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `guardians`
--

INSERT INTO `guardians` (`id`, `student_id`, `name`, `phone`, `email`, `created_at`, `updated_at`) VALUES
(2, 18, 'Sushanta Mandal', '9732045602', 'susantamandal@gmail.com', '2026-05-26 05:31:11', '2026-05-26 05:31:11'),
(3, 19, 'Praveen Banerjee', '65201457096', 'banerjeepravin@gmail.com', '2026-05-26 05:36:43', '2026-05-26 05:36:43');

-- --------------------------------------------------------

--
-- Table structure for table `incomes`
--

CREATE TABLE `incomes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `fee_type` varchar(255) NOT NULL,
  `payment_method` varchar(100) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'active',
  `void_reason` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `incomes`
--

INSERT INTO `incomes` (`id`, `student_id`, `fee_type`, `payment_method`, `amount`, `status`, `void_reason`, `created_by`, `updated_by`, `payment_date`, `created_at`, `updated_at`) VALUES
(1, 19, 'School Fees', 'CASH', 5000.00, 'void', 'Wrong amount entered', NULL, NULL, '2026-05-26', '2026-05-26 07:05:06', '2026-05-26 23:07:39'),
(2, 12, 'Donation', 'UPI', 2000.00, 'active', NULL, NULL, NULL, '2026-05-26', '2026-05-26 07:05:44', '2026-05-26 07:05:44'),
(3, 18, 'Donation', 'CASH', 1000.00, 'active', NULL, NULL, NULL, '2026-05-26', '2026-05-26 07:06:07', '2026-05-26 07:06:07'),
(4, 19, 'School Fees', 'Bank Transfer', 5000.00, 'active', NULL, NULL, NULL, '2026-05-27', '2026-05-26 22:35:33', '2026-05-26 22:35:33'),
(5, 18, 'School Fees', 'M-pesa', 2000.00, 'active', NULL, NULL, NULL, '2026-05-27', '2026-05-26 23:16:57', '2026-05-26 23:16:57'),
(6, 11, 'School Fees', NULL, 2500.00, 'active', NULL, NULL, NULL, '2026-05-27', '2026-05-26 23:18:16', '2026-05-26 23:18:16'),
(7, 13, 'School Fees', 'Bank Transfer', 2500.00, 'active', NULL, NULL, NULL, '2026-05-27', '2026-05-26 23:21:39', '2026-05-26 23:21:39'),
(8, 15, 'Donation', 'Bank Transfer', 100000.00, 'active', NULL, NULL, NULL, '2026-05-27', '2026-05-27 08:56:45', '2026-05-27 08:56:45'),
(9, 11, 'School Fees', 'Bank Transfer', 15000.00, 'active', NULL, NULL, NULL, '2026-05-27', '2026-05-27 09:00:33', '2026-05-27 09:00:33'),
(10, 21, 'School Fees', 'Cash', 10000.00, 'active', NULL, NULL, NULL, '2026-05-27', '2026-05-27 09:39:38', '2026-05-27 09:39:38'),
(11, 5, 'Donation', 'Bank Transfer', 50000.00, 'active', NULL, NULL, NULL, '2026-05-27', '2026-05-27 10:04:15', '2026-05-27 10:04:15'),
(12, 21, 'Grant', 'Bank Transfer', 100000.00, 'active', NULL, NULL, NULL, '2026-05-27', '2026-05-27 10:05:20', '2026-05-27 10:05:20');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2026_05_26_070042_create_incomes_table', 2),
(6, '2026_05_26_070143_create_expenses_table', 2),
(7, '2026_05_26_070247_create_payrolls_table', 2),
(8, '2026_05_26_080348_create_students_table', 3),
(9, '2026_05_26_083705_create_grades_table', 4),
(10, '2026_05_26_105459_create_guardians_table', 5),
(11, '2026_05_26_113525_update_incomes_table_add_student_id', 6),
(12, '2026_05_27_042030_add_status_fields_to_incomes_table', 7),
(13, '2026_05_27_054507_alter_expenses_table', 8),
(14, '2026_05_27_055451_create_expense_table', 9),
(15, '2026_05_27_060043_alter_expenses_table', 10),
(16, '2026_05_27_065339_create_suppliers_table', 11),
(17, '2026_05_27_065517_alter_expenses_add_supplier_id', 12),
(18, '2026_05_27_075747_update_payrolls_table', 13),
(19, '2026_05_27_080359_create_employees_table', 14),
(20, '2026_05_27_080601_alter_payrolls_table_final', 15);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payrolls`
--

CREATE TABLE `payrolls` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payroll_no` varchar(255) DEFAULT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `employee_name` varchar(255) DEFAULT NULL,
  `staff_no` varchar(255) DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `basic_salary` decimal(12,2) NOT NULL DEFAULT 0.00,
  `designation` varchar(255) DEFAULT NULL,
  `bonus` decimal(10,2) NOT NULL DEFAULT 0.00,
  `allowance` decimal(12,2) NOT NULL DEFAULT 0.00,
  `overtime` decimal(12,2) NOT NULL DEFAULT 0.00,
  `deduction` decimal(10,2) NOT NULL DEFAULT 0.00,
  `paye` decimal(12,2) NOT NULL DEFAULT 0.00,
  `nhif` decimal(12,2) NOT NULL DEFAULT 0.00,
  `nssf` decimal(12,2) NOT NULL DEFAULT 0.00,
  `housing_levy` decimal(12,2) NOT NULL DEFAULT 0.00,
  `gross_salary` decimal(12,2) NOT NULL DEFAULT 0.00,
  `net_salary` decimal(10,2) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `remarks` text DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_by` bigint(20) UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `payroll_month` varchar(255) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `payment_method` varchar(255) DEFAULT NULL,
  `bank_reference` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payrolls`
--

INSERT INTO `payrolls` (`id`, `payroll_no`, `employee_id`, `employee_name`, `staff_no`, `department`, `basic_salary`, `designation`, `bonus`, `allowance`, `overtime`, `deduction`, `paye`, `nhif`, `nssf`, `housing_levy`, `gross_salary`, `net_salary`, `status`, `remarks`, `created_by`, `approved_by`, `approved_at`, `payroll_month`, `payment_date`, `payment_method`, `bank_reference`, `created_at`, `updated_at`) VALUES
(1, 'PAY-202605-3276', 1, NULL, NULL, 'Academic', 40000.00, 'Maths Teacher', 0.00, 0.00, 0.00, 0.00, 12000.00, 500.00, 200.00, 600.00, 40000.00, 26700.00, 'pending', NULL, NULL, NULL, NULL, '2026-05', '2026-05-27', NULL, NULL, '2026-05-27 04:20:39', '2026-05-27 04:20:39'),
(2, 'PAY-202605-2417', 2, NULL, NULL, 'Academic', 20000.00, 'English Teacher', 0.00, 0.00, 0.00, 0.00, 2000.00, 500.00, 200.00, 300.00, 20000.00, 17000.00, 'pending', NULL, NULL, NULL, NULL, '2026-05', '2026-05-27', NULL, NULL, '2026-05-27 04:20:39', '2026-05-27 04:20:39'),
(3, 'PAY-202605-1783', 3, NULL, NULL, 'Academic', 35000.00, 'Geography Teacher', 0.00, 0.00, 0.00, 0.00, 10500.00, 500.00, 200.00, 525.00, 35000.00, 23275.00, 'pending', NULL, NULL, NULL, NULL, '2026-05', '2026-05-27', NULL, NULL, '2026-05-27 04:20:39', '2026-05-27 04:20:39'),
(4, 'PAY-202605-5242', 4, NULL, NULL, 'Academic', 12000.00, 'Maths Teacher', 0.00, 0.00, 0.00, 0.00, 1200.00, 500.00, 200.00, 180.00, 12000.00, 9920.00, 'pending', NULL, NULL, NULL, NULL, '2026-05', '2026-05-27', NULL, NULL, '2026-05-27 04:20:39', '2026-05-27 04:20:39'),
(5, 'PAY-202605-4080', 5, NULL, NULL, 'Academic', 14000.00, 'Computer Teacher', 0.00, 0.00, 0.00, 0.00, 1400.00, 500.00, 200.00, 210.00, 14000.00, 11690.00, 'pending', NULL, NULL, NULL, NULL, '2026-05', '2026-05-27', NULL, NULL, '2026-05-27 04:20:39', '2026-05-27 04:20:39'),
(6, 'PAY-202605-4286', 6, NULL, NULL, 'Finance', 30000.00, 'Accountant', 0.00, 0.00, 0.00, 0.00, 7500.00, 500.00, 200.00, 450.00, 30000.00, 21350.00, 'pending', NULL, NULL, NULL, NULL, '2026-05', '2026-05-27', NULL, NULL, '2026-05-27 05:10:20', '2026-05-27 05:10:20'),
(7, 'PAY-202605-6670', 7, NULL, NULL, 'Administration', 25000.00, 'Data Entry Operator', 0.00, 0.00, 0.00, 0.00, 6250.00, 500.00, 200.00, 375.00, 25000.00, 17675.00, 'pending', NULL, NULL, NULL, NULL, '2026-05', '2026-05-27', NULL, NULL, '2026-05-27 05:23:14', '2026-05-27 05:23:14'),
(8, 'PAY-202605-7907', 8, NULL, NULL, 'Finance', 16000.00, 'Bursar', 0.00, 0.00, 0.00, 0.00, 1600.00, 500.00, 200.00, 240.00, 16000.00, 13460.00, 'pending', NULL, NULL, NULL, NULL, '2026-05', '2026-05-27', NULL, NULL, '2026-05-27 05:26:31', '2026-05-27 05:26:31'),
(9, 'PAY-202605-1625', 9, NULL, NULL, 'Finance', 20000.00, 'Cashier', 0.00, 0.00, 0.00, 0.00, 2000.00, 500.00, 200.00, 300.00, 20000.00, 17000.00, 'pending', NULL, NULL, NULL, NULL, '2026-05', '2026-05-27', NULL, NULL, '2026-05-27 05:28:23', '2026-05-27 05:28:23'),
(10, 'PAY-202605-3541', 10, NULL, NULL, 'Finance', 18000.00, 'Fee Collector', 0.00, 0.00, 0.00, 0.00, 1800.00, 500.00, 200.00, 270.00, 18000.00, 15230.00, 'pending', NULL, NULL, NULL, NULL, '2026-05', '2026-05-27', NULL, NULL, '2026-05-27 05:29:59', '2026-05-27 05:29:59');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `admission_no` varchar(255) NOT NULL,
  `grade_id` bigint(20) UNSIGNED NOT NULL,
  `guardian_name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `boarding_status` enum('Day','Boarding') NOT NULL DEFAULT 'Day',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `first_name`, `last_name`, `admission_no`, `grade_id`, `guardian_name`, `phone`, `boarding_status`, `created_at`, `updated_at`) VALUES
(1, 'Nimai', 'Das', 'adm-001', 1, 'Uday Das', NULL, 'Boarding', '2026-05-26 04:41:01', '2026-05-26 04:41:01'),
(2, 'Anima', 'Ghosh', 'adm-002', 2, 'Shyam Ghosh', NULL, 'Day', '2026-05-26 04:50:02', '2026-05-26 04:50:02'),
(3, 'Tanusree', 'Choudhury', 'adm-003', 3, 'Anjan Kumar Basu Choudhury', NULL, 'Day', '2026-05-26 04:51:24', '2026-05-26 04:51:24'),
(4, 'Raja', 'Dutta', 'adm-004', 4, 'Romi Dutta', NULL, 'Day', '2026-05-26 04:54:01', '2026-05-26 04:54:01'),
(5, 'Trisha', 'Ghosh', 'adm-005', 5, 'Aloke Ghosh', NULL, 'Day', '2026-05-26 04:56:25', '2026-05-26 04:56:25'),
(6, 'Souvik', 'ghosh', 'adm-006', 7, 'Aloke Ghosh', NULL, 'Boarding', '2026-05-26 04:58:37', '2026-05-26 04:58:37'),
(7, 'Tania', 'Roy', 'adm-007', 8, 'Binoy Roy', NULL, 'Day', '2026-05-26 05:00:24', '2026-05-26 05:00:24'),
(10, 'Pritha', 'Mandal', 'adm-008', 6, 'Sushanta Mandal', NULL, 'Day', '2026-05-26 05:13:42', '2026-05-26 05:13:42'),
(11, 'Rajat', 'Tokas', 'adm-009', 9, 'Ramveer Tokas', NULL, 'Day', '2026-05-26 05:14:55', '2026-05-26 05:14:55'),
(12, 'Debashish', 'Basu', 'adm-0010', 10, 'Asish Basu', NULL, 'Day', '2026-05-26 05:15:56', '2026-05-26 05:15:56'),
(13, 'Riya', 'Basu Choudhury', 'adm-0011', 11, 'Anjan Kumar Basu Choudhury', NULL, 'Boarding', '2026-05-26 05:17:08', '2026-05-26 05:17:08'),
(14, 'Aishee', 'Das', 'adm-0012', 12, 'Nimai Das', NULL, 'Day', '2026-05-26 05:18:11', '2026-05-26 05:18:11'),
(15, 'Ankita', 'Sarkar', 'adm-0013', 6, 'Akhil Proyo Srkar', NULL, 'Day', '2026-05-26 05:23:57', '2026-05-26 05:23:57'),
(18, 'Sarnabho', 'Mandal', 'adm-0014', 3, 'Sushanta ASARKAR', NULL, 'Day', '2026-05-26 05:31:11', '2026-05-26 05:31:11'),
(19, 'Vijay', 'Banerjee', 'adm-0015', 4, NULL, NULL, 'Day', '2026-05-26 05:36:43', '2026-05-26 05:36:43'),
(21, 'Pavel', 'Basu', 'adm-0016', 3, NULL, NULL, 'Day', '2026-05-27 09:39:02', '2026-05-27 09:39:02');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `supplier_name` varchar(255) NOT NULL,
  `supplier_code` varchar(255) DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `contact_person` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `kra_pin` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `supplier_name`, `supplier_code`, `category`, `contact_person`, `phone`, `email`, `address`, `kra_pin`, `status`, `created_by`, `updated_by`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'KPLC', 'SUP-001', 'Utilities', 'Customer Support', '0700123456', 'support@kplc.co.ke', 'Nairobi, Kenya', 'KRA001245', 'active', 1, NULL, NULL, '2026-05-27 06:59:23', '2026-05-27 06:59:23'),
(2, 'Shield Security Ltd.', 'SUP-002', 'Security Services', 'James Mwangi', '0712345678', 'info@shieldsecurity.co.ke', 'Mombasa Road, Nairobi', 'KRA001246', 'active', 1, NULL, NULL, '2026-05-27 06:59:23', '2026-05-27 06:59:23'),
(3, 'East Africa Books', 'SUP-003', 'Academic', 'Sarah Otieno', '0722334455', 'sales@eabooks.co.ke', 'Kisumu, Kenya', 'KRA001247', 'active', 1, NULL, NULL, '2026-05-27 06:59:23', '2026-05-27 06:59:23'),
(4, 'Office Mart', 'SUP-004', 'Office Supplies', 'Mary Kamau', '0733445566', 'contact@officemart.co.ke', 'Westlands, Nairobi', 'KRA001248', 'active', 1, NULL, NULL, '2026-05-27 06:59:23', '2026-05-27 06:59:23'),
(5, 'Embu Water Co.', 'SUP-005', 'Utilities', 'David Kariuki', '0744556677', 'support@embuwater.co.ke', 'Embu Town', 'KRA001249', 'active', 1, NULL, NULL, '2026-05-27 06:59:23', '2026-05-27 06:59:23'),
(6, 'Prime Foods Ltd.', 'SUP-006', 'Food Supply', 'Lucy Wanjiru', '0755667788', 'orders@primefoods.co.ke', 'Thika Road, Nairobi', 'KRA001250', 'active', 1, NULL, NULL, '2026-05-27 06:59:23', '2026-05-27 06:59:23'),
(7, 'Bright Tech Solutions', 'SUP-007', 'IT Services', 'Kevin Ouma', '0766778899', 'support@brighttech.co.ke', 'CBD Nairobi', 'KRA001251', 'active', 1, NULL, NULL, '2026-05-27 06:59:23', '2026-05-27 06:59:23'),
(8, 'CleanCare Services', 'SUP-008', 'Cleaning Services', 'Mercy Atieno', '0777889900', 'info@cleancare.co.ke', 'Nakuru, Kenya', 'KRA001252', 'active', 1, NULL, NULL, '2026-05-27 06:59:23', '2026-05-27 06:59:23'),
(9, 'Elite Furniture Ltd.', 'SUP-009', 'Furniture', 'John Mutua', '0788990011', 'sales@elitefurniture.co.ke', 'Industrial Area, Nairobi', 'KRA001253', 'active', 1, NULL, NULL, '2026-05-27 06:59:23', '2026-05-27 06:59:23'),
(10, 'Safe Transport Services', 'SUP-010', 'Transport', 'Peter Mwangi', '0799001122', 'admin@safetransport.co.ke', 'Machakos, Kenya', 'KRA001254', 'active', 1, NULL, NULL, '2026-05-27 06:59:23', '2026-05-27 06:59:23'),
(11, 'Shield Security Ltd.', NULL, NULL, 'John Kamau', '+254712345601', 'info@shieldsecurity.co.ke', 'Nairobi, Kenya', NULL, 'active', NULL, NULL, NULL, '2026-05-27 07:14:33', '2026-05-27 07:14:33'),
(12, 'Office Mart Kenya', NULL, NULL, 'Susan Achieng', '+254712345602', 'sales@officemart.co.ke', 'Mombasa Road, Nairobi', NULL, 'active', NULL, NULL, NULL, '2026-05-27 07:14:33', '2026-05-27 07:14:33'),
(13, 'East Africa Books', NULL, NULL, 'David Otieno', '+254712345603', 'accounts@eabooks.co.ke', 'Kisumu, Kenya', NULL, 'active', NULL, NULL, NULL, '2026-05-27 07:14:33', '2026-05-27 07:14:33'),
(14, 'KPLC', NULL, NULL, 'Peter Mwangi', '+254712345604', 'support@kplc.co.ke', 'Stima Plaza, Nairobi', NULL, 'active', NULL, NULL, NULL, '2026-05-27 07:14:33', '2026-05-27 07:14:33'),
(15, 'CleanCare Services', NULL, NULL, 'Mary Wanjiku', '+254712345605', 'hello@cleancare.co.ke', 'Nakuru, Kenya', NULL, 'active', NULL, NULL, NULL, '2026-05-27 07:14:33', '2026-05-27 07:14:33'),
(16, 'Bright Stationers', NULL, NULL, 'Kevin Kiptoo', '+254712345606', 'sales@brightstationers.co.ke', 'Eldoret, Kenya', NULL, 'active', NULL, NULL, NULL, '2026-05-27 07:14:33', '2026-05-27 07:14:33'),
(17, 'Prime Foods Suppliers', NULL, NULL, 'Alice Njeri', '+254712345607', 'orders@primefoods.co.ke', 'Thika, Kenya', NULL, 'active', NULL, NULL, NULL, '2026-05-27 07:14:33', '2026-05-27 07:14:33'),
(18, 'TechHub Solutions', NULL, NULL, 'Brian Ouma', '+254712345608', 'support@techhub.co.ke', 'Westlands, Nairobi', NULL, 'active', NULL, NULL, NULL, '2026-05-27 07:14:33', '2026-05-27 07:14:33'),
(19, 'WaterFlow Utilities', NULL, NULL, 'James Kariuki', '+254712345609', 'billing@waterflow.co.ke', 'Kiambu, Kenya', NULL, 'active', NULL, NULL, NULL, '2026-05-27 07:14:33', '2026-05-27 07:14:33'),
(20, 'Green Garden Landscaping', NULL, NULL, 'Faith Atieno', '+254712345610', 'info@greengarden.co.ke', 'Machakos, Kenya', NULL, 'active', NULL, NULL, NULL, '2026-05-27 07:14:33', '2026-05-27 07:14:33');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Tanusree Basu Choudhury', 'tbasuchoudhury@gmail.com', NULL, '$2y$12$d50E/rJymy3U0pVE5l9yKeSaVNGZQkcavogCSswbXt07A4J9sY3T2', NULL, '2026-05-26 00:58:12', '2026-05-26 00:58:12'),
(2, 'Nimai Das', 'maamonoshaelectric1978@gmail.com', NULL, '$2y$12$LsYDQZccLnefamjvB8bjzem2MkhYMfbyUlKXwbrxFDAsrf.IV7xmS', NULL, '2026-05-26 01:27:29', '2026-05-26 01:27:29');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employees_employee_no_unique` (`employee_no`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_created_by_foreign` (`created_by`),
  ADD KEY `expenses_updated_by_foreign` (`updated_by`),
  ADD KEY `expenses_approved_by_foreign` (`approved_by`),
  ADD KEY `expenses_supplier_id_foreign` (`supplier_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `guardians`
--
ALTER TABLE `guardians`
  ADD PRIMARY KEY (`id`),
  ADD KEY `guardians_student_id_foreign` (`student_id`);

--
-- Indexes for table `incomes`
--
ALTER TABLE `incomes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `incomes_student_id_foreign` (`student_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payrolls`
--
ALTER TABLE `payrolls`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `students_admission_no_unique` (`admission_no`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `suppliers_created_by_foreign` (`created_by`),
  ADD KEY `suppliers_updated_by_foreign` (`updated_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `grades`
--
ALTER TABLE `grades`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `guardians`
--
ALTER TABLE `guardians`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `incomes`
--
ALTER TABLE `incomes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `payrolls`
--
ALTER TABLE `payrolls`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `expenses_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `expenses_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `expenses_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `guardians`
--
ALTER TABLE `guardians`
  ADD CONSTRAINT `guardians_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `incomes`
--
ALTER TABLE `incomes`
  ADD CONSTRAINT `incomes_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD CONSTRAINT `suppliers_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `suppliers_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
