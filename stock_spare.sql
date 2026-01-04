-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 04, 2026 at 04:06 PM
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
-- Database: `stock_spare`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1);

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
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('x7Bakdvje5oMtPR5atJdNW4TLXDiZIC252FmdIUr', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiOUZuWkk3a2kyT1poZUY4RGs5RW5MTklOOTB6ZGMxclZOZUROMWRXNSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtOO3M6MzoidXJsIjthOjE6e3M6ODoiaW50ZW5kZWQiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO319', 1759243141);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_barang`
--

CREATE TABLE `tbl_barang` (
  `id_barang` int(11) NOT NULL,
  `kode_barang` varchar(50) NOT NULL,
  `id_jenis` int(11) DEFAULT NULL,
  `nama_barang` varchar(255) NOT NULL,
  `spesifikasi` text DEFAULT NULL,
  `id_status` int(11) DEFAULT NULL,
  `id_lokasi` int(11) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `tgl_masuk` timestamp NOT NULL DEFAULT current_timestamp(),
  `id_user` int(11) DEFAULT NULL,
  `status_stok` enum('ada','keluar') DEFAULT 'ada'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_barang`
--

INSERT INTO `tbl_barang` (`id_barang`, `kode_barang`, `id_jenis`, `nama_barang`, `spesifikasi`, `id_status`, `id_lokasi`, `keterangan`, `tgl_masuk`, `id_user`, `status_stok`) VALUES
(8, 'MSPARE3', 4, 'Esonic LGA 775', 'Esonic LGA 775', 4, 4, '0a010414 g. baku', '2025-10-15 14:59:11', NULL, 'ada'),
(9, 'MSPARE4', 4, 'ASUSTek Computer P5GC-MX LGA 775', 'ASUSTek Computer P5GC-MX LGA 775', 4, 4, 'spare002 g. packing', '2025-10-15 14:59:11', NULL, 'ada'),
(10, 'MSPARE5', 4, 'ASUSTek Computer LGA 775', 'ASUSTek Computer LGA 775', 4, 4, 'Ex 0A010036 CC APC Indri', '2025-10-15 14:59:11', NULL, 'ada'),
(11, 'MSPARE6', 4, 'Intel DG41CN LGA 775', 'Intel DG41CN LGA 775', 4, 4, '0a010019 adm factory', '2025-10-15 14:59:11', NULL, 'ada'),
(12, 'MSPARE8', 4, 'Intel DG41RQ LGA 775', 'Intel DG41RQ LGA 775', 4, 4, '0a010078 purchase', '2025-10-15 14:59:11', NULL, 'ada'),
(13, 'MSPARE9', 4, 'Intel DG41WV LGA 775', 'Intel DG41WV LGA 775', 4, 4, 'c219sttp purchase', '2025-10-15 14:59:11', NULL, 'ada'),
(14, 'MSPARE10', 4, 'ASUS P5PE-VM LGA 775', 'ASUS P5PE-VM LGA 775', 4, 4, 'c631sttp iso', '2025-10-15 14:59:11', NULL, 'ada'),
(15, 'MSPARE11', 4, 'Gigabyte FSB1066 LGA 775', 'Gigabyte FSB1066 LGA 775', 4, 4, '0a010362 biscuit jabon', '2025-10-15 14:59:11', NULL, 'ada'),
(16, 'MSPARE12', 4, 'Intel D946GZIS LGA 775', 'Intel D946GZIS LGA 775', 4, 4, '0a010068 purchase', '2025-10-15 14:59:11', NULL, 'ada'),
(17, 'MSPARE16', 4, 'Intel Dekstop LGA 775', 'Intel Dekstop LGA 775', 4, 4, 'c507sttp hall 3', '2025-10-15 14:59:11', NULL, 'ada'),
(18, 'MSPARE18', 4, 'ECS LGA 775', 'ECS LGA 775', 4, 4, 'c025sttg hall 1', '2025-10-15 14:59:11', NULL, 'ada'),
(19, 'MSPARE19', 4, 'Intel Dekstop LGA 775', 'Intel Dekstop LGA 775', 4, 4, 'Ex stock IT, Ex 0A010380 Drymix Yatini', '2025-10-15 14:59:11', NULL, 'ada'),
(20, 'MSPARE23', 4, 'Gigabyte GA-H81M-DS2 LGA 1150', 'Gigabyte GA-H81M-DS2 LGA 1150', 4, 4, 'hco jatim', '2025-10-15 14:59:11', NULL, 'ada'),
(21, 'MSPARE24', 4, 'ASROCK LGA 775', 'ASROCK LGA 775', 4, 4, 'c308sttp logistik', '2025-10-15 14:59:11', NULL, 'ada'),
(22, 'MSPARE28', 4, 'ASUS P5LD2 LGA 775', 'ASUS P5LD2 LGA 775', 4, 4, 'g. sparepart', '2025-10-15 14:59:11', NULL, 'ada'),
(23, 'MSPARE30', 4, 'ASUS P58-MX LGA 775', 'ASUS P58-MX LGA 775', 4, 4, 'c318sttp p&u', '2025-10-15 14:59:11', NULL, 'ada'),
(24, 'MSPARE31', 4, 'ASUS P5GC-MX LGA 775', 'ASUS P5GC-MX LGA 775', 4, 4, '0a010406 g. jadi pusat', '2025-10-15 14:59:11', NULL, 'ada'),
(25, 'MSPARE32', 4, 'Intel Dekstop LGA 775', 'Intel Dekstop LGA 775', 4, 4, 'c532sttp pnd', '2025-10-15 14:59:11', NULL, 'ada'),
(26, 'MSPARE37', 4, 'ASROCK LGA 775', 'ASROCK LGA 775', 4, 4, 'c329sttp hall 1', '2025-10-15 14:59:11', NULL, 'ada'),
(27, 'MSPARE40', 4, 'Intel Dekstop LGA 775', 'Intel Dekstop LGA 775', 4, 4, 'joko hall 2', '2025-10-15 14:59:11', NULL, 'ada'),
(28, 'MSPARE44', 4, 'Intel D915GAV LGA 775', 'Intel D915GAV LGA 775', 4, 4, NULL, '2025-10-15 14:59:11', NULL, 'ada'),
(29, 'MSPARE46', 4, 'ASUSTek Computer LGA 775', 'ASUSTek Computer LGA 775', 4, 4, 'Ex 0A010112 PPIC Suminah', '2025-10-15 14:59:11', NULL, 'ada'),
(30, 'MSPARE47', 4, 'Intel D915GUX LGA 775', 'Intel D915GUX LGA 775', 4, 4, 'Ex 0A010401 G. Jadi Pusat Yuli', '2025-10-15 14:59:11', NULL, 'ada'),
(31, 'MSPARE49', 4, 'Acer Aspire M1930', 'Acer Aspire M1930', 4, 4, 'Ex 0A010092 logistik arif', '2025-10-15 14:59:11', NULL, 'ada'),
(32, 'MSPARE50', 4, 'Gigabyte Technology GA-G31M-S2C', 'Gigabyte Technology GA-G31M-S2C', 4, 4, 'EX 0A010276 exim rina', '2025-10-15 14:59:11', NULL, 'ada'),
(33, 'MSPARE51', 4, 'SAVIO LGA 775', 'SAVIO LGA 775', 4, 4, 'ex 0A010203 General Services meiga', '2025-10-15 14:59:11', NULL, 'ada'),
(34, 'MSPARE53', 4, 'SAVIO LGA 775', 'SAVIO LGA 775', 4, 4, 'ex 0A010038 CC APC indriana', '2025-10-15 14:59:11', NULL, 'ada'),
(35, 'MSPARE55', 4, 'ASUSTek Computer P5G41T-M LX LGA 775', 'ASUSTek Computer P5G41T-M LX LGA 775', 4, 4, 'Ex 0A010159 finane accounting (payroll) bu yuli', '2025-10-15 14:59:11', NULL, 'ada'),
(36, 'MSPARE56', 4, 'Qwerty LGA 775', 'Qwerty LGA 775', 4, 4, 'Ex 0A010202 General Services Jumain', '2025-10-15 14:59:11', NULL, 'ada'),
(37, 'MSPARE58', 4, 'SAVIO LGA 775', 'SAVIO LGA 775', 4, 4, 'Ex 0A010140 legal produk Eka Nur Seftiarini', '2025-10-15 14:59:11', NULL, 'ada'),
(38, 'MSPARE59', 4, 'Intel DG41WV LGA 775', 'Intel DG41WV LGA 775', 4, 4, 'Ex 0A010105 PPIC ulan', '2025-10-15 14:59:11', NULL, 'ada'),
(39, 'MSPARE62', 4, 'VARRO LGA 775', 'VARRO LGA 775', 4, 4, 'Ex 0A010031 CC Dewi, ex 0A010230 hall 3 lilik', '2025-10-15 14:59:11', NULL, 'ada'),
(40, 'MSPARE63', 4, 'Acer Asphire M-1930', 'Acer Asphire M-1930', 4, 4, 'Ex 0A010275 EXIM tita', '2025-10-15 14:59:11', NULL, 'ada'),
(41, 'MSPARE64', 4, 'ASUSTek Computer', 'ASUSTek Computer', 4, 4, 'Ex 0A010263 HR Strategy Devi', '2025-10-15 14:59:11', NULL, 'ada'),
(42, 'MSPARE65', 4, 'VARRO LGA 775', 'VARRO LGA 775', 4, 4, 'Ex 0A010071 purchase ria', '2025-10-15 14:59:11', NULL, 'ada'),
(43, 'MSPARE66', 4, 'SAVIO LGA 775', 'SAVIO LGA 775', 4, 4, 'Ex 0A010226 Mie 2 Vita', '2025-10-15 14:59:11', NULL, 'ada'),
(44, 'MSPARE67', 4, 'Esonic LGA 775', 'Esonic LGA 775', 4, 4, 'Ex 0A010155 HR Operations Anisa', '2025-10-15 14:59:11', NULL, 'ada'),
(45, 'MSPARE68', 4, 'Gigabyte Technology GA MA74GM-S2H LGA 775', 'Gigabyte Technology GA MA74GM-S2H LGA 775', 4, 4, 'Ex 0A010094 Logistik putri', '2025-10-15 14:59:11', NULL, 'ada'),
(46, 'MSPARE70', 4, 'ECS P4M900T-M2', 'ECS P4M900T-M2', 4, 4, 'Ex 0A010064 fichi P&D', '2025-10-15 14:59:11', NULL, 'ada'),
(47, 'MSPARE75', 4, 'Gigabyte Technology G41MT-S2P', 'Gigabyte Technology G41MT-S2P', 4, 4, 'Ex 0A010103 Kasir ninik', '2025-10-15 14:59:11', NULL, 'ada'),
(48, 'MSPARE76', 4, 'VARRO LGA 775', 'VARRO LGA 775', 4, 4, 'Ex 0A010225 Mie 2 Dewi', '2025-10-15 14:59:11', NULL, 'ada'),
(49, 'MSPARE78', 4, 'Asrock H61M', 'Asrock H61M', 4, 4, 'ex 4A010009 P&D indra', '2025-10-15 14:59:11', NULL, 'ada'),
(50, 'MSPARE81', 4, 'VARRO', 'VARRO', 4, 4, 'Ex 0A010230 Hall 3 Lilik', '2025-10-15 14:59:11', NULL, 'ada'),
(51, 'MSPARE82', 4, 'Intel DG41WV', 'Intel DG41WV', 4, 4, 'Ex 0A010403 G. Jadi Pusat Vivi', '2025-10-15 14:59:11', NULL, 'ada'),
(52, 'MSPARE84', 4, 'Qwerty', 'Qwerty', 4, 4, 'Ex 0A010180 P&C Yesika', '2025-10-15 14:59:11', NULL, 'ada'),
(53, 'MSPARE88', 4, 'Intel DG41WV', 'Intel DG41WV', 4, 4, 'Ex 0A010323 Biscuit Pusat Rani ade', '2025-10-15 14:59:11', NULL, 'ada'),
(54, 'MSPARE91', 4, 'Intel DG41WV', 'Intel DG41WV', 4, 4, 'Ex 0A010306 Cici P&D', '2025-10-15 14:59:11', NULL, 'ada'),
(55, 'MSPARE94', 4, 'NEC MS-7263', 'NEC MS-7263', 4, 4, 'Ex 0A010257 Bayu BKP', '2025-10-15 14:59:11', NULL, 'ada'),
(56, 'MSPARE96', 4, 'Esonic', 'Esonic', 4, 4, 'Ex 0A010344 Logistik Kopi Sofa', '2025-10-15 14:59:11', NULL, 'ada'),
(57, 'MSPARE98', 4, 'SAVIO', 'SAVIO', 4, 4, 'Ex 0A010025 Cash Bank Esthi, 0A010389 Utility Novi', '2025-10-15 14:59:11', NULL, 'ada'),
(58, 'MSPARE99', 4, 'Gigabyte G41MT-S 2PT', 'Gigabyte G41MT-S 2PT', 4, 4, 'Ex 0A010123 Factory Yola, Ex 0A010193 Teknik Bagus', '2025-10-15 14:59:11', NULL, 'ada'),
(59, 'MSPARE112', 4, 'acer aspire', 'acer aspire', 4, 4, 'Ex 0A010265 HR DOP Nungki', '2025-10-15 14:59:11', NULL, 'ada'),
(60, 'MSPARE114', 4, 'AsRock', 'AsRock', 4, 4, 'Ex 0A010477, Ex 0A010184 QC Snack Maharani', '2025-10-15 14:59:11', NULL, 'ada'),
(61, 'MSPARE116', 4, 'Gigabyte Technology GA-H61M DS2', 'Gigabyte Technology GA-H61M DS2', 4, 4, 'EX 0A010340 LOGISTIK KOPI MEGA', '2025-10-15 14:59:11', NULL, 'ada'),
(62, 'MSPARE117', 4, 'BULLDOZER', 'BULLDOZER', 4, 4, 'EX 0A010221 R&D SWEET Zumrotul Ulya', '2025-10-15 14:59:11', NULL, 'ada'),
(63, 'MSPARE121', 4, 'Intel D945GCR', 'Intel D945GCR', 4, 4, 'Ex C340STTP Costing Printing Fiqih', '2025-10-15 14:59:11', NULL, 'ada'),
(64, 'MSPARE122', 4, 'Gigabyte Technology H81M DS2', 'Gigabyte Technology H81M DS2', 4, 4, 'Ex 0A010460 Promosi Btl Nevan', '2025-10-15 14:59:11', NULL, 'ada'),
(65, 'MSPARE124', 4, 'Gigabyte Technology H81M DS2', 'Gigabyte Technology H81M DS2', 4, 4, 'Ex 0A010491 Promosi Btl Bella', '2025-10-15 14:59:11', NULL, 'ada'),
(66, 'MSPARE127', 4, 'BULLDOZER', 'BULLDOZER', 4, 4, 'Ex 0A010216 R&D Seasoning Dayati', '2025-10-15 14:59:11', NULL, 'ada'),
(67, 'MSPARE129', 4, 'NEC MY 18XR2E4', 'NEC MY 18XR2E4', 4, 4, 'Ex 0A010329 QC Biscuit Jabon Linda', '2025-10-15 14:59:11', NULL, 'ada'),
(68, 'MSAPRE130', 4, 'VARRO LGA 775', 'VARRO LGA 775', 4, 4, 'EX 0A010280 FINANCE YUNI', '2025-10-15 14:59:11', NULL, 'ada'),
(69, 'MSAPRE131', 4, 'intel LGA', 'intel LGA', 4, 4, 'EX 0A010281 Finance riza rohwaningtyas', '2025-10-15 14:59:11', NULL, 'ada'),
(70, 'MSPARE132', 4, 'MSI H61M-P20', 'MSI H61M-P20', 4, 4, 'Ex 0A010282 Finance Anista Yuliana', '2025-10-15 14:59:11', NULL, 'ada'),
(71, 'MSPARE133', 4, 'Gigabyte Technology H81M DS2', 'Gigabyte Technology H81M DS2', 4, 4, 'Ex 0A010169 Hr Operations Bella', '2025-10-15 14:59:11', NULL, 'ada'),
(72, 'MSPARE134', 4, 'Intel DH61W', 'Intel DH61W', 4, 4, 'Ex 0A010111 Heru PPIC', '2025-10-15 14:59:11', NULL, 'ada'),
(73, 'MSPARE135', 4, 'SAVIO LGA 775', 'SAVIO LGA 775', 4, 4, 'Ex 0A010080 Feby Purchase', '2025-10-15 14:59:11', NULL, 'ada'),
(74, 'MSPARE136', 4, 'Gigabyte GA-277M-D3H', 'Gigabyte GA-277M-D3H', 4, 4, 'Ex 0A010122 Fikri P&C / Factory CCTV', '2025-10-15 14:59:11', NULL, 'ada'),
(75, 'PSPARE1', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(76, 'PSPARE2', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(77, 'PSPARE3', 5, 'Intel Pentium LGA 775', 'Intel Pentium LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(78, 'PSPARE4', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(79, 'PSPARE5', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(80, 'PSPARE7', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(81, 'PSPARE8', 5, 'Intel Pentium LGA 775', 'Intel Pentium LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(82, 'PSPARE9', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(83, 'PSPARE11', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(84, 'PSPARE12', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(85, 'PSPARE13', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(86, 'PSPARE14', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(87, 'PSPARE16', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(88, 'PSPARE17', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(89, 'PSPARE18', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(90, 'PSPARE19', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(91, 'PSPARE20', 5, 'Intel Pentium LGA 775', 'Intel Pentium LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(92, 'PSPARE22', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(93, 'PSPARE24', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(94, 'PSPARE25', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(95, 'PSPARE26', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(96, 'PSPARE27', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(97, 'PSPARE28', 5, 'Intel Pentium LGA 775', 'Intel Pentium LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(98, 'PSPARE30', 5, 'Intel Pentium LGA 775', 'Intel Pentium LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(99, 'PSPARE33', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(100, 'PSPARE34', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(101, 'PSPARE35', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(102, 'PSPARE36', 5, 'Intel Pentium LGA 775', 'Intel Pentium LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(103, 'PSPARE37', 5, 'Intel Pentium LGA 775', 'Intel Pentium LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(104, 'PSPARE39', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(105, 'PSPARE40', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(106, 'PSPARE41', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(107, 'PSPARE42', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(108, 'PSPARE43', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(109, 'PSPARE44', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(110, 'PSPARE45', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(111, 'PSPARE47', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(112, 'PSPARE49', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(113, 'PSPARE50', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(114, 'PSPARE51', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, 'Ex 0A010036 CC APC Indri', '2025-10-15 15:04:20', NULL, 'ada'),
(115, 'PSPARE52', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(116, 'PSPARE53', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(117, 'PSPARE54', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(118, 'PSPARE55', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(119, 'PSPARE56', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(120, 'PSPARE57', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(121, 'PSPARE58', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(122, 'PSPARE62', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(123, 'PSPARE63', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(124, 'PSPARE64', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(125, 'PSPARE65', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(126, 'PSPARE66', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(127, 'PSPARE68', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(128, 'PSPARE70', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(129, 'PSPARE71', 5, 'Intel Core i7 LGA 1155', 'Intel Core i7 LGA 1155', 4, 4, NULL, '2025-10-15 15:04:20', NULL, 'ada'),
(130, 'PSPARE73', 5, 'Intel Dual Core LGA 775', 'Intel Dual Core LGA 775', 4, 4, 'Ex 0A010112 PPIC Suminah', '2025-10-15 15:04:20', NULL, 'ada'),
(131, 'PSPARE74', 5, 'Intel Pentium 4 LGA 775', 'Intel Pentium 4 LGA 775', 4, 4, 'Ex 0A010401 G. Jadi Pusat Yuli', '2025-10-15 15:04:20', NULL, 'ada'),
(132, 'PSPARE76', 5, 'Intel Pentium', 'Intel Pentium', 4, 4, 'Ex 0A010092 logistik arif', '2025-10-15 15:04:20', NULL, 'ada'),
(133, 'PSPARE77', 5, 'Intel Dual CPU LGA 775', 'Intel Dual CPU LGA 775', 4, 4, 'EX 0A010276 exim rina', '2025-10-15 15:04:20', NULL, 'ada'),
(134, 'PSPARE78', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, 'ex 0A010203 General Services meiga', '2025-10-15 15:04:20', NULL, 'ada'),
(135, 'PSPARE80', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, 'Ex 0A010038 CC APC indriana', '2025-10-15 15:04:20', NULL, 'ada'),
(136, 'PSPARE82', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, 'Ex 0A010159 finane accounting (payroll) bu yuli', '2025-10-15 15:04:20', NULL, 'ada'),
(137, 'PSPARE83', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, 'Ex 0A010202 General Services Jumain', '2025-10-15 15:04:20', NULL, 'ada'),
(138, 'PSPARE85', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, 'Ex 0A010140 legal produk Eka Nur Seftiarini', '2025-10-15 15:04:20', NULL, 'ada'),
(139, 'PSPARE86', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, 'Ex 0A010105 PPIC ulan', '2025-10-15 15:04:20', NULL, 'ada'),
(140, 'PSPARE89', 5, 'Intel Core 2 Duo LGA 775', 'Intel Core 2 Duo LGA 775', 4, 4, 'Ex 0A010031 CC Dewi, ex 0A010230 hall 3 lilik', '2025-10-15 15:04:20', NULL, 'ada'),
(141, 'PSPARE90', 5, 'Intel Pentium 2.70GHz', 'Intel Pentium 2.70GHz', 4, 4, 'Ex 0A010275 EXIM tita', '2025-10-15 15:04:20', NULL, 'ada'),
(142, 'PSPARE91', 5, 'Intel Core 2 Duo 2.93GHz', 'Intel Core 2 Duo 2.93GHz', 4, 4, 'Ex 0A010263 HR Strategy Devi', '2025-10-15 15:04:20', NULL, 'ada'),
(143, 'PSPARE92', 5, 'Intel Core 2 Duo 3.00GHZ', 'Intel Core 2 Duo 3.00GHZ', 4, 4, 'Ex 0A010071 Purchase Ria', '2025-10-15 15:04:20', NULL, 'ada'),
(144, 'PSPARE93', 5, 'Intel Core 2 Duo 3.00GHz', 'Intel Core 2 Duo 3.00GHz', 4, 4, 'Ex 0A010226 Mie 2 Vita', '2025-10-15 15:04:20', NULL, 'ada'),
(145, 'PSPARE94', 5, 'Intel Core 2 Duo 3.00GHz', 'Intel Core 2 Duo 3.00GHz', 4, 4, 'Ex 0A010155 HR Operations Anisa', '2025-10-15 15:04:20', NULL, 'ada'),
(146, 'PSPARE95', 5, 'AMD X2 245 2 Core 2.90GHz', 'AMD X2 245 2 Core 2.90GHz', 4, 4, 'Ex 0A010094 Logistik putri', '2025-10-15 15:04:20', NULL, 'ada'),
(147, 'PSPARE97', 5, '3.00GHz Pentium 4', '3.00GHz Pentium 4', 4, 4, 'Ex 0A010064 fichi P&D', '2025-10-15 15:04:20', NULL, 'ada'),
(148, 'PSPARE99', 5, '2.90GHz Core i5 10400', '2.90GHz Core i5 10400', 4, 4, 'Ex 0A010163 HRO Eris', '2025-10-15 15:04:20', NULL, 'ada'),
(149, 'PSPARE103', 5, '2.50GHz Dual Core', '2.50GHz Dual Core', 4, 4, 'Ex 0A010103 Kasir ninik', '2025-10-15 15:04:20', NULL, 'ada'),
(150, 'PSPARE104', 5, '3.00GHz Core 2 Duo', '3.00GHz Core 2 Duo', 4, 4, 'Ex 0A010225 Mie 2 Dewi', '2025-10-15 15:04:20', NULL, 'ada'),
(151, 'PSPARE106', 5, '2.80GHz Intel Pentium CPU', '2.80GHz Intel Pentium CPU', 4, 4, 'ex 4A010009 P&D indra', '2025-10-15 15:04:20', NULL, 'ada'),
(152, 'PSPARE109', 5, '3.00GHz Core 2 Duo', '3.00GHz Core 2 Duo', 4, 4, 'Ex 0A010230 Hall 3 Lilik', '2025-10-15 15:04:20', NULL, 'ada'),
(153, 'PSPARE110', 5, '3.00GHz Core 2 Duo', '3.00GHz Core 2 Duo', 4, 4, 'Ex 0A010403 G. Jadi Pusat Vivi', '2025-10-15 15:04:20', NULL, 'ada'),
(154, 'PSPARE112', 5, '3.00GHz Core 2 Duo', '3.00GHz Core 2 Duo', 4, 4, 'Ex 0A010180 P&C Yesika', '2025-10-15 15:04:20', NULL, 'ada'),
(155, 'PSPARE116', 5, '2.93GHz Core 2 Duo', '2.93GHz Core 2 Duo', 4, 4, 'Ex 0A010323 Biscuit Pusat Rani ade', '2025-10-15 15:04:20', NULL, 'ada'),
(156, 'PSPARE119', 5, '2.93GHz Core 2 Duo', '2.93GHz Core 2 Duo', 4, 4, 'Ex 0A010306 Cici P&D', '2025-10-15 15:04:20', NULL, 'ada'),
(157, 'PSPARE122', 5, '1.60GHz Dual Core', '1.60GHz Dual Core', 4, 8, 'Ex 0A010257 Bayu BKP', '2025-10-15 15:04:20', NULL, 'ada'),
(158, 'PSPARE124', 5, '3.00GHz Core 2 Duo', '3.00GHz Core 2 Duo', 4, 4, 'Ex 0A010344 Logistik Kopi Sofa', '2025-10-15 15:04:20', NULL, 'ada'),
(159, 'PSPARE126', 5, '3.00GHz Core 2 Duo', '3.00GHz Core 2 Duo', 4, 4, 'Ex 0A010025 Cash Bank Esthi, 0A010389 Utility Novi', '2025-10-15 15:04:20', NULL, 'ada'),
(160, 'PSPARE127', 5, 'Intel Pentium 3.00GHz', 'Intel Pentium 3.00GHz', 4, 4, 'Ex 0A010123 Factory Yola, Ex 0A010193 Teknik Bagus', '2025-10-15 15:04:20', NULL, 'ada'),
(161, 'PSPARE141', 5, 'Intel Core 2 Duo 3.00GHZ', 'Intel Core 2 Duo 3.00GHZ', 4, 4, 'Ex 0A010380 Drymix Yatini', '2025-10-15 15:04:20', NULL, 'ada'),
(162, 'PSPARE142', 5, 'Intel Pentium R 2.70GHz', 'Intel Pentium R 2.70GHz', 4, 4, 'Ex 0A010265 HR DOP Nungki', '2025-10-15 15:04:20', NULL, 'ada'),
(163, 'PSPARE144', 5, 'Intel Core 2 Duo 2.93GHz', 'Intel Core 2 Duo 2.93GHz', 4, 4, 'Ex 0A010477, Ex 0A010184 QC Snack Maharani', '2025-10-15 15:04:20', NULL, 'ada'),
(164, 'PSPARE146', 5, '3.40GHz Core i3 - 3240', '3.40GHz Core i3 - 3240', 4, 4, 'EX 0A010340 LOGISTIK KOPI MEGA', '2025-10-15 15:04:20', NULL, 'ada'),
(165, 'PSPARE147', 5, '3.00GHz Core 2 Duo', '3.00GHz Core 2 Duo', 4, 4, 'EX 0A010221 R&D SWEET Zumrotul Ulya', '2025-10-15 15:04:20', NULL, 'ada'),
(166, 'PSPARE152', 5, 'Intel Core i3 3.40GHz', 'Intel Core i3 3.40GHz', 4, 4, 'Ex 0A010460 Promosi Btl Nevan', '2025-10-15 15:04:20', NULL, 'ada'),
(167, 'PSPARE154', 5, 'Intel Core i3 3.40GHz', 'Intel Core i3 3.40GHz', 4, 4, 'Ex 0A010491 Promosi Btl Bella', '2025-10-15 15:04:20', NULL, 'ada'),
(168, 'PSPARE157', 5, 'Intel Core 2 Duo 3.00GHz', 'Intel Core 2 Duo 3.00GHz', 4, 4, 'Ex 0A010216 R&D Seasoning Dayati', '2025-10-15 15:04:20', NULL, 'ada'),
(169, 'PSPARE159', 5, 'Intel Dual Core', 'Intel Dual Core', 4, 4, 'Ex 0A010329 QC Biscuit Jabon Linda', '2025-10-15 15:04:20', NULL, 'ada'),
(170, 'PSPARE160', 5, 'intel core2 duo', 'intel core2 duo', 4, 4, 'EX 0A010280 FINANCE YUNI', '2025-10-15 15:04:20', NULL, 'ada'),
(171, 'PSPARE161', 5, 'intel core2 duo', 'intel core2 duo', 4, 4, 'EX 0A010280 Finance riza rohwaningtyas', '2025-10-15 15:04:20', NULL, 'ada'),
(172, 'PSPARE162', 5, '3.40GHz Core i3 2130', '3.40GHz Core i3 2130', 4, 4, 'Ex 0A010282 Finance Anista Yuliana', '2025-10-15 15:04:20', NULL, 'ada'),
(173, 'PSPARE163', 5, '3.50GHz Core i3 4150', '3.50GHz Core i3 4150', 4, 4, 'Ex 0A010169 HR Operation Bella', '2025-10-15 15:04:20', NULL, 'ada'),
(174, 'PSPARE164', 5, '3.30 GHz Core i3', '3.30 GHz Core i3', 4, 4, 'Ex 0A010111 Heru PPIC', '2025-10-15 15:04:20', NULL, 'ada'),
(175, 'PSPARE165', 5, '2.66 GHz Core 2 Duo', '2.66 GHz Core 2 Duo', 4, 4, 'Ex 0A010080 Feby Purchase', '2025-10-15 15:04:20', NULL, 'ada'),
(176, 'PSPARE166', 5, '3.40 GHz Core i3', '3.40 GHz Core i3', 4, 4, 'Ex 0A010122 Fikri P&C / Factory CCTV', '2025-10-15 15:04:20', NULL, 'ada'),
(177, 'RSPARE3', 6, 'Kingston DDR2 1GB', 'Kingston DDR2 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(178, 'RSPARE4', 6, 'V-Gen DDR2 1GB', 'V-Gen DDR2 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(179, 'RSPARE6', 6, 'VISIPRO DDR2 512MB', 'VISIPRO DDR2 512MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(180, 'RSPARE7', 6, 'NANYA DDR2 512MB', 'NANYA DDR2 512MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(181, 'RSPARE8', 6, 'DDR2 1GB PC-6400', 'DDR2 1GB PC-6400', 4, 4, 'Ex 0A010019 Adm Factory lena, Ex 0A010390 Utility Mega', '2025-10-15 15:07:50', NULL, 'ada'),
(182, 'RSPARE11', 6, 'V-Gen DDR2 1GB', 'V-Gen DDR2 1GB', 4, 4, '0A010078 purchase', '2025-10-15 15:07:50', NULL, 'ada'),
(183, 'RSPARE12', 6, 'V-Gen DDR2 1GB', 'V-Gen DDR2 1GB', 4, 4, '0A010078 purchase', '2025-10-15 15:07:50', NULL, 'ada'),
(184, 'RSPARE15', 6, 'VISIPRO DDR1 256GB', 'VISIPRO DDR1 256GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(185, 'RSPARE16', 6, 'Kingston DDR2 2GB', 'Kingston DDR2 2GB', 4, 4, '0A010238 g. jadi depan', '2025-10-15 15:07:50', NULL, 'ada'),
(186, 'RSPARE18', 6, 'Kingston DDR2 2GB', 'Kingston DDR2 2GB', 4, 4, 'Ex 0A010362 Biscuit Jabon Eka Kurniawan', '2025-10-15 15:07:50', NULL, 'ada'),
(187, 'RSPARE19', 6, 'Kingston DDR2 2GB', 'Kingston DDR2 2GB', 4, 4, 'Ex 0A010068 Purchase Malik', '2025-10-15 15:07:50', NULL, 'ada'),
(188, 'RSPARE20', 6, 'SAMSUNG DDR2 1GB', 'SAMSUNG DDR2 1GB', 4, 4, 'c458sttp g. packing', '2025-10-15 15:07:50', NULL, 'ada'),
(189, 'RSPARE21', 6, 'V-GEN DDR2 1GB', 'V-GEN DDR2 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(190, 'RSPARE23', 6, 'Samsung DDR2 1GB', 'Samsung DDR2 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(191, 'RSPARE24', 6, 'V-Gen DDR3 2GB', 'V-Gen DDR3 2GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(192, 'RSPARE25', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(193, 'RSPARE26', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(194, 'RSPARE27', 6, 'V-Gen DDR2 1GB', 'V-Gen DDR2 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(195, 'RSPARE28', 6, 'Samsung DDR2 512MB', 'Samsung DDR2 512MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(196, 'RSPARE29', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(197, 'RSPARE30', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(198, 'RSPARE32', 6, 'Kingston DDR2 2GB', 'Kingston DDR2 2GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(199, 'RSPARE33', 6, 'Kingston DDR2 1GB', 'Kingston DDR2 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(200, 'RSPARE35', 6, 'Samsung DDR2 1GB', 'Samsung DDR2 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(201, 'RSPARE37', 6, 'V-Gen DDR3 2GB', 'V-Gen DDR3 2GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(202, 'RSPARE39', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(203, 'RSPARE40', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(204, 'RSPARE41', 6, 'VISIPRO DDR1 1GB', 'VISIPRO DDR1 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(205, 'RSPARE45', 6, 'V-Gen DDR2 512MB', 'V-Gen DDR2 512MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(206, 'RSPARE48', 6, 'V-Gen DDR2 512MB', 'V-Gen DDR2 512MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(207, 'RSPARE49', 6, 'V-Gen DDR2 512MB', 'V-Gen DDR2 512MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(208, 'RSPARE54', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(209, 'RSPARE55', 6, 'VISIPRO DDR1 512MB', 'VISIPRO DDR1 512MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(210, 'RSPARE56', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(211, 'RSPARE57', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(212, 'RSPARE59', 6, 'Kingston DDR3 1GB', 'Kingston DDR3 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(213, 'RSPARE60', 6, 'V-Gen DDR3 1GB', 'V-Gen DDR3 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(214, 'RSPARE61', 6, 'Kingston DDR3 1GB', 'Kingston DDR3 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(215, 'RSPARE63', 6, 'Kingston DDR3 2GB', 'Kingston DDR3 2GB', 4, 4, 'Ex Stock IT Ex 0A010230 Hall 3', '2025-10-15 15:07:50', NULL, 'ada'),
(216, 'RSPARE66', 6, 'V-Gen DDR3 2GB', 'V-Gen DDR3 2GB', 4, 4, 'ex umum, ex 0A010265 HR DOP Nungki', '2025-10-15 15:07:50', NULL, 'ada'),
(217, 'RSPARE67', 6, 'V-Gen DDR3 2GB', 'V-Gen DDR3 2GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(218, 'RSPARE68', 6, 'V-Gen DDR3 1GB', 'V-Gen DDR3 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(219, 'RSPARE69', 6, 'V-Gen DDR3 2GB', 'V-Gen DDR3 2GB', 4, 4, 'ex umum, ex 0A010265 HR DOP Nungki', '2025-10-15 15:07:50', NULL, 'ada'),
(220, 'RSPARE70', 6, 'V-Gen DDR3 2GB PC3L', 'V-Gen DDR3 2GB PC3L', 4, 4, 'Ex 0A010379 Wafer Jabon Bima', '2025-10-15 15:07:50', NULL, 'ada'),
(221, 'RSPARE71', 6, 'Kingston DDR2 2GB', 'Kingston DDR2 2GB', 4, 4, 'Ex 0A010112 PPIC Suminah', '2025-10-15 15:07:50', NULL, 'ada'),
(222, 'RSPARE72', 6, 'Hynix DDR2 1GB', 'Hynix DDR2 1GB', 4, 4, 'Ex 0A010112 PPIC Suminah', '2025-10-15 15:07:50', NULL, 'ada'),
(223, 'RSPARE73', 6, 'VISIPRO DDR2 1GB', 'VISIPRO DDR2 1GB', 4, 4, 'Ex 0A010401 G. Jadi Pusat Yuli', '2025-10-15 15:07:50', NULL, 'ada'),
(224, 'RSPARE74', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(225, 'RSPARE75', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(226, 'RSPARE76', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(227, 'RSPARE77', 6, 'VISIPRO DDR1 256MB', 'VISIPRO DDR1 256MB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(228, 'RSPARE78', 6, 'V-Gen DDR2 512MB', 'V-Gen DDR2 512MB', 4, 4, 'Ex 0A010388 Utility', '2025-10-15 15:07:50', NULL, 'ada'),
(229, 'RSPARE79', 6, 'V-Gen DDR2 512MB', 'V-Gen DDR2 512MB', 4, 4, 'Ex 0A010085 Hall 1', '2025-10-15 15:07:50', NULL, 'ada'),
(230, 'RSPARE80', 6, 'V-Gen DDR2 1GB', 'V-Gen DDR2 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(231, 'RSPARE81', 6, 'V-Gen DDR2 1GB', 'V-Gen DDR2 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(232, 'RSPARE82', 6, 'V-Gen DDR2 1GB', 'V-Gen DDR2 1GB', 4, 4, 'Ex 0A010276 Exim', '2025-10-15 15:07:50', NULL, 'ada'),
(233, 'RSPARE83', 6, 'V-Gen DDR2 1GB', 'V-Gen DDR2 1GB', 4, 4, NULL, '2025-10-15 15:07:50', NULL, 'ada'),
(234, 'RSPARE84', 6, 'Kingston DDR2 1GB', 'Kingston DDR2 1GB', 4, 4, 'Ex 0A010401 G. Jadi Pusat Yuli', '2025-10-15 15:07:50', NULL, 'ada'),
(235, 'RSPARE87', 6, 'Kingston DDR3 2GB', 'Kingston DDR3 2GB', 4, 4, 'Ex 0a010240 bkp, Ex 0A010380 Drymix Yatini', '2025-10-15 15:07:50', NULL, 'ada'),
(236, 'RSPARE90', 6, 'Corsair DDR3 2GB', 'Corsair DDR3 2GB', 4, 4, 'Ex 0A010092 logistik arif', '2025-10-15 15:07:50', NULL, 'ada'),
(237, 'RSPARE91', 6, 'Kingston DDR3 1GB', 'Kingston DDR3 1GB', 4, 4, 'Ex 0A010092 logistik arif', '2025-10-15 15:07:50', NULL, 'ada'),
(238, 'RSPARE92', 6, 'V-Gen DDR2 1GB', 'V-Gen DDR2 1GB', 4, 4, 'EX 0A010276 exim rina', '2025-10-15 15:07:50', NULL, 'ada'),
(239, 'RSPARE93', 6, 'Kingston DDR2 2GB', 'Kingston DDR2 2GB', 4, 4, 'Ex 0A010010 acc tax yeni', '2025-10-15 15:07:50', NULL, 'ada'),
(240, 'RSPARE94', 6, 'Kingston DDR3 2GB', 'Kingston DDR3 2GB', 4, 4, 'ex 0A010203 General Services meiga', '2025-10-15 15:07:50', NULL, 'ada'),
(241, 'RSPARE95', 6, 'Kingston DDR3 2GB', 'Kingston DDR3 2GB', 4, 4, 'ex 0A010203 General Services meiga', '2025-10-15 15:07:50', NULL, 'ada'),
(242, 'RSPARE97', 6, 'Kingston DDR3 2GB', 'Kingston DDR3 2GB', 4, 4, 'Ex 0A010038 CC APC indriana, Ex Ex 0A010380 Drymix Yatini', '2025-10-15 15:07:50', NULL, 'ada'),
(243, 'RSPARE102', 6, 'Kingston DDR3 2GB', 'Kingston DDR3 2GB', 4, 4, 'Ex 0A010274 exim elok', '2025-10-15 15:07:50', NULL, 'ada'),
(244, 'RSPARE103', 6, 'Dynet DDR3 2GB', 'Dynet DDR3 2GB', 4, 4, 'Ex 0A010274 exim elok', '2025-10-15 15:07:50', NULL, 'ada'),
(245, 'SPARE111', 6, 'VISIPRO DDR3 2GB', 'VISIPRO DDR3 2GB', 4, 4, 'Ex 0A010275 EXIM tita', '2025-10-15 15:07:50', NULL, 'ada'),
(246, 'RSPARE113', 6, 'Kingston DDR3 4GB', 'Kingston DDR3 4GB', 4, 4, 'Ex 0A010226 Mie 2 Vita', '2025-10-15 15:07:50', NULL, 'ada'),
(247, 'RSPARE115', 6, 'V-Gen DDR2 1GB', 'V-Gen DDR2 1GB', 4, 4, 'Ex 0A010094 Logistik putri', '2025-10-15 15:07:50', NULL, 'ada'),
(248, 'RSPARE116', 6, 'Hynix DDR2 1GB', 'Hynix DDR2 1GB', 4, 4, 'Ex 0A010094 Logistik putri, C345STTP Fiqih', '2025-10-15 15:07:50', NULL, 'ada'),
(249, 'RSPARE118', 6, 'V-Gen DDR2 1GB PC5300', 'V-Gen DDR2 1GB PC5300', 4, 4, 'Ex 0A010064 fichi P&D', '2025-10-15 15:07:50', NULL, 'ada'),
(250, 'RSPARE120', 6, 'V-Gen DDR4 8GB PC4-2400T 1.20V', 'V-Gen DDR4 8GB PC4-2400T 1.20V', 4, 4, 'Ex Hall Export 0A010383 (garansi)', '2025-10-15 15:07:50', NULL, 'ada'),
(251, 'RSPARE121', 6, 'V-Gen DDR3 1GB', 'V-Gen DDR3 1GB', 4, 4, 'Ex 0A010090 Logistik Antok', '2025-10-15 15:07:50', NULL, 'ada'),
(252, 'RSPARE126', 6, 'DIGIPLUS DDR2 1 GB', 'DIGIPLUS DDR2 1 GB', 4, 4, 'Ex 0A010231 Hall 3 lingga', '2025-10-15 15:07:50', NULL, 'ada'),
(253, 'RSPARE130', 6, 'Kingston DDR2 512MB', 'Kingston DDR2 512MB', 4, 4, 'Ex C344STTP desti ppic prinitng', '2025-10-15 15:07:50', NULL, 'ada'),
(254, 'RSPARE131', 6, 'Merk M DDR2 256MB', 'Merk M DDR2 256MB', 4, 4, 'Ex C344STTP desti ppic printing', '2025-10-15 15:07:50', NULL, 'ada'),
(255, 'RSPARE134', 6, 'V-Gen DDR3 2GB PC10600', 'V-Gen DDR3 2GB PC10600', 4, 4, 'Ex 0A010402 G. Jadi Pusat erma', '2025-10-15 15:07:50', NULL, 'ada'),
(256, 'RSPARE136', 6, 'Kingston DDR3 4GB', 'Kingston DDR3 4GB', 4, 4, 'Ex 0A010230 Hall 3 Lilik', '2025-10-15 15:07:50', NULL, 'ada'),
(257, 'RSPARE140', 6, 'V-Gen DDR3 2GB PC3L 12800U', 'V-Gen DDR3 2GB PC3L 12800U', 4, 4, 'Ex 0A010247 BKP Indah', '2025-10-15 15:07:50', NULL, 'ada'),
(258, 'RSPARE143', 6, 'V-Gen DDR3 1GB', 'V-Gen DDR3 1GB', 4, 4, 'Ex 0A010323 Biscuit Pusat Rani ade', '2025-10-15 15:07:50', NULL, 'ada'),
(259, 'RSPARE144', 6, 'V-Gen DDR3 1GB', 'V-Gen DDR3 1GB', 4, 4, 'Ex 0A010323 Biscuit Pusat Rani ade', '2025-10-15 15:07:50', NULL, 'ada'),
(260, 'RSPARE148', 6, 'V-Gen DDR3 2GB', 'V-Gen DDR3 2GB', 4, 4, 'Ex 0A010306 Cici P&D', '2025-10-15 15:07:50', NULL, 'ada'),
(261, 'RSPARE85', 6, 'Kingston DDR2 2GB', 'Kingston DDR2 2GB', 4, 4, 'Ex 0A010019 Adm Factory lena', '2025-10-15 15:07:50', NULL, 'ada'),
(262, 'RSPARE150', 6, 'V-Gen DDR2 1 GB PC 6400', 'V-Gen DDR2 1 GB PC 6400', 4, 4, 'Ex 0A010257 Bayu BKP', '2025-10-15 15:07:50', NULL, 'ada'),
(263, 'RSPARE108', 6, 'Kingston DDR3 4GB', 'Kingston DDR3 4GB', 4, 4, 'Ex CC 0A010031 Dewi', '2025-10-15 15:07:50', NULL, 'ada'),
(264, 'RSPARE154', 6, 'DDR3 2GB PC-10600 V-Gen', 'DDR3 2GB PC-10600 V-Gen', 4, 4, 'Ex 0A010220 R&D Sweet Fitri', '2025-10-15 15:07:50', NULL, 'ada'),
(265, 'RSPARE159', 6, 'DDR3 4GB Kingston', 'DDR3 4GB Kingston', 4, 4, 'Ex 0A010249 BKP Eko', '2025-10-15 15:07:50', NULL, 'ada'),
(266, 'RSPARE161', 6, 'DDR3 4GB Kingston', 'DDR3 4GB Kingston', 4, 4, 'Ex 0A010205 G. Packing Vikka', '2025-10-15 15:07:50', NULL, 'ada'),
(267, 'RSPARE171', 6, 'DDR3 2GB V-GEN PC-10600', 'DDR3 2GB V-GEN PC-10600', 4, 4, 'EX 0A010340 LOGISTIK KOPI MEGA', '2025-10-15 15:07:50', NULL, 'ada'),
(268, 'RSPARE174', 6, 'DDR3 2GB V-Gen PC-10600', 'DDR3 2GB V-Gen PC-10600', 4, 4, 'EX 0A010399 Hall 2 Sulistianingsih', '2025-10-15 15:07:50', NULL, 'ada'),
(269, 'RSPARE175', 6, 'DDR3 2GB V-Gen PC-12800', 'DDR3 2GB V-Gen PC-12800', 4, 4, 'Ex 0A010463 Marketing Ivella', '2025-10-15 15:07:50', NULL, 'ada'),
(270, 'RSPARE177', 6, 'DDR3L 2GB PC12800', 'DDR3L 2GB PC12800', 4, 4, 'Ex 0A010495 Promosi Btl Thevani', '2025-10-15 15:07:50', NULL, 'ada'),
(271, 'RSPARE178', 6, 'DDR3 2GB V-Gen PC-12800', 'DDR3 2GB V-Gen PC-12800', 4, 4, 'Ex 0A010460 Promosi Btl Nevan', '2025-10-15 15:07:50', NULL, 'ada'),
(272, 'RSPARE179', 6, 'DDR2 1Gb Maestro PC-5300', 'DDR2 1Gb Maestro PC-5300', 4, 4, 'Ex 0A010237 g. Jadi Depan, Ex 0A010390 Utlity Mega', '2025-10-15 15:07:50', NULL, 'ada'),
(273, 'RSPARE180', 6, 'DDR3 2GB V-Gen PC-10600', 'DDR3 2GB V-Gen PC-10600', 4, 4, 'Ex 0A010005 Acc Printing Ifa', '2025-10-15 15:07:50', NULL, 'ada'),
(274, 'RSPARE181', 6, 'DDR3 2GB V-Gen PC-10600', 'DDR3 2GB V-Gen PC-10600', 4, 4, 'Ex 0A010343 Logistik Kopi Indira', '2025-10-15 15:07:50', NULL, 'ada'),
(275, 'RSPARE182', 6, 'DDR3 2GB V-Gen PC-10600', 'DDR3 2GB V-Gen PC-10600', 4, 4, 'Ex 0A010491 Promosi Btl Bella', '2025-10-15 15:07:50', NULL, 'ada'),
(276, 'RSPARE184', 6, 'DDR3 4GB Kingston', 'DDR3 4GB Kingston', 4, 4, 'Ex 0A010216 R&D Seasoning Dayati', '2025-10-15 15:07:50', NULL, 'ada'),
(277, 'RSPARE185', 6, 'DDR4 4GB Samsung PC4-2666v', 'DDR4 4GB Samsung PC4-2666v', 4, 4, 'Ex 0A070090 Beji Sari Budi', '2025-10-15 15:07:50', NULL, 'ada'),
(278, 'RSPARE186', 6, 'DDR3 2gb Kongston PC-1600', 'DDR3 2gb Kongston PC-1600', 4, 4, 'EX 0A010280 FINANCE YUNI', '2025-10-15 15:07:50', NULL, 'ada'),
(279, 'RSPARE187', 6, 'DDR3 4GB Kingston PC-1600', 'DDR3 4GB Kingston PC-1600', 4, 4, 'EX 0A010280 FINANCE YUNI', '2025-10-15 15:07:50', NULL, 'ada'),
(280, 'RSPARE188', 6, 'DDR3 4GB Kingston PC-1600', 'DDR3 4GB Kingston PC-1600', 4, 4, 'EX 0A010281 RIZA ROHWANINGTYAS', '2025-10-15 15:07:50', NULL, 'ada'),
(281, 'RSPARE189', 6, 'DDR3 4GB V-Gen PC-1600', 'DDR3 4GB V-Gen PC-1600', 4, 4, 'Ex 0A010282 Finance Anista Yuliana', '2025-10-15 15:07:50', NULL, 'ada'),
(282, 'RSPARE190', 6, 'DDR3 4GB Kingston PC-1600', 'DDR3 4GB Kingston PC-1600', 4, 4, 'Ex 0A010169 Hr Operations Bella', '2025-10-15 15:07:50', NULL, 'ada'),
(283, 'RSPARE191', 6, 'DDR3 4GB Kingston PC-1600', 'DDR3 4GB Kingston PC-1600', 4, 4, 'Ex 0A010169 Hr Operations Bella', '2025-10-15 15:07:50', NULL, 'ada'),
(284, 'RSPARE192', 6, 'DDR3 4GB Kingston PC-1600', 'DDR3 4GB Kingston PC-1600', 4, 4, 'Ex 0A010111 Heru PPIC', '2025-10-15 15:07:50', NULL, 'ada'),
(285, 'RSPARE193', 6, 'DDR3 4GB Kingston PC-1600', 'DDR3 4GB Kingston PC-1600', 4, 4, 'Ex 0A010080 Feby Purchase', '2025-10-15 15:07:50', NULL, 'ada'),
(286, 'RSPARE194', 6, 'DDR3 4GB Kingston PC-1600', 'DDR3 4GB Kingston PC-1600', 4, 4, 'Ex 0A010122 Fikri P&C / Factory', '2025-10-15 15:07:50', NULL, 'ada'),
(287, 'RSPARE195', 6, 'DDR3 4GB Visipro PC-10600', 'DDR3 4GB Visipro PC-10600', 4, 4, 'Ex 0A010122 Fikri P&C / Factory', '2025-10-15 15:07:50', NULL, 'ada'),
(288, 'RSPARE196', 6, 'DDR4 8GB', 'DDR4 8GB', 4, 4, 'di sperkan di legal', '2025-10-15 15:07:50', NULL, 'ada'),
(344, 'HSPARE3', 8, 'Seagate 40GB IDE 3,5\"', 'Seagate 40GB IDE 3,5\"', 4, 4, 'spare002 g. packing', '2025-10-15 15:13:15', NULL, 'ada'),
(345, 'HSPARE4', 8, 'Seagate 40GB IDE 3,5\"', 'Seagate 40GB IDE 3,5\"', 4, 4, '0a010086 hall 1', '2025-10-15 15:13:15', NULL, 'ada'),
(346, 'HSPARE5', 8, 'Seagate 40GB IDE 3,5\"', 'Seagate 40GB IDE 3,5\"', 4, 4, '0A010135 iso', '2025-10-15 15:13:15', NULL, 'ada'),
(347, 'HSPARE6', 8, 'Seagate 40GB IDE 3,5\"', 'Seagate 40GB IDE 3,5\"', 4, 4, '0A010414 g. baku', '2025-10-15 15:13:15', NULL, 'ada'),
(348, 'HSPARE7', 8, 'Seagate 40GB IDE 3,5\"', 'Seagate 40GB IDE 3,5\"', 4, 4, 'c310sttp factory', '2025-10-15 15:13:15', NULL, 'ada'),
(349, 'HSPARE9', 8, 'Seagate 80GB SATA', 'Seagate 80GB SATA', 4, 4, 'ex stock it, ex 0A010380 Drymix Yatini', '2025-10-15 15:13:15', NULL, 'ada'),
(350, 'HSPARE10', 8, 'Seagate 40GB IDE 3,5\"', 'Seagate 40GB IDE 3,5\"', 7, 4, '0a010147 mie 1', '2025-10-15 15:13:15', NULL, 'ada'),
(351, 'HSPARE17', 8, 'Seagate 40GB IDE 3,5\"', 'Seagate 40GB IDE 3,5\"', 4, 4, NULL, '2025-10-15 15:13:15', NULL, 'ada'),
(352, 'HSPARE22', 8, 'Seagate 160 GB SATA 3,5\"', 'Seagate 160 GB SATA 3,5\"', 4, 4, 'Ex 0A010240 BKP Evi', '2025-10-15 15:13:15', NULL, 'ada'),
(353, 'HSPARE23', 8, 'Seagate 40GB IDE 3,5\"', 'Seagate 40GB IDE 3,5\"', 4, 4, '0A010104 PPIC', '2025-10-15 15:13:15', NULL, 'ada'),
(354, 'HSPARE26', 8, 'WD Blue 1TB SATA 2,5\"', 'WD Blue 1TB SATA 2,5\"', 4, 4, 'N156STTP/0A070038 PPIC', '2025-10-15 15:13:15', NULL, 'ada'),
(355, 'HSPARE27', 8, 'Seagate 1TB SATA 2,5\"', 'Seagate 1TB SATA 2,5\"', 4, 4, 'N187STTP IT', '2025-10-15 15:13:15', NULL, 'ada'),
(356, 'HSPARE28', 8, 'WD Blue 1TB SATA 2,5\"', 'WD Blue 1TB SATA 2,5\"', 4, 4, '0A070123 SALES', '2025-10-15 15:13:15', NULL, 'ada'),
(357, 'HSPARE29', 8, 'WD Blue 1TB SATA 2,5\"', 'WD Blue 1TB SATA 2,5\"', 4, 4, '0A070148 / N154STTP QC Biscuit', '2025-10-15 15:13:15', NULL, 'ada'),
(358, 'HSPARE30', 8, 'Samsung 1TB SATA 2,5\"', 'Samsung 1TB SATA 2,5\"', 4, 4, NULL, '2025-10-15 15:13:15', NULL, 'ada'),
(359, 'HSPARE31', 8, 'TOSHIBA 500GB SATA 2,5\"', 'TOSHIBA 500GB SATA 2,5\"', 4, 4, 'MKT HCO', '2025-10-15 15:13:15', NULL, 'ada'),
(360, 'HSPARE32', 8, 'HGST (hitachi) 500GB SATA 2,5\"', 'HGST (hitachi) 500GB SATA 2,5\"', 4, 4, '0A070085 PAP', '2025-10-15 15:13:15', NULL, 'ada'),
(361, 'HSPARE33', 8, 'HGST (hitachi) 500GB SATA 2,5\"', 'HGST (hitachi) 500GB SATA 2,5\"', 4, 4, 'N093STTP PAP', '2025-10-15 15:13:15', NULL, 'ada'),
(362, 'HSPARE34', 8, 'TOSHIBA 1TB SATA 2,5\"', 'TOSHIBA 1TB SATA 2,5\"', 4, 4, '0A070066 R&D Sweet', '2025-10-15 15:13:15', NULL, 'ada'),
(363, 'HSPARE35', 8, 'TOSHIBA 500GB SATA 2,5\"', 'TOSHIBA 500GB SATA 2,5\"', 4, 4, 'N018STTG Finance', '2025-10-15 15:13:15', NULL, 'ada'),
(364, 'HSPARE36', 8, 'WD Blue 1TB SATA 2,5\"', 'WD Blue 1TB SATA 2,5\"', 4, 4, '0A070020 Acc Tax', '2025-10-15 15:13:15', NULL, 'ada'),
(365, 'HSPARE37', 8, 'TOSHIBA 1TB SATA 2,5\"', 'TOSHIBA 1TB SATA 2,5\"', 4, 4, '0A070043 ISO', '2025-10-15 15:13:15', NULL, 'ada'),
(366, 'HSPARE38', 8, 'Seagate 500GB SATA 2,5\"', 'Seagate 500GB SATA 2,5\"', 4, 4, '0A070073 Acc Costing', '2025-10-15 15:13:15', NULL, 'ada'),
(367, 'HSPARE39', 8, 'Samsung 1TB SATA 2,5\"', 'Samsung 1TB SATA 2,5\"', 4, 4, '0A070042 Factory', '2025-10-15 15:13:15', NULL, 'ada'),
(368, 'HSPARE40', 8, 'Seagate 500GB SATA 2,5\"', 'Seagate 500GB SATA 2,5\"', 4, 4, '0A070143 Acc CC', '2025-10-15 15:13:15', NULL, 'ada'),
(369, 'HSPARE41', 8, 'Seagate 40GB IDE 3,5\"', 'Seagate 40GB IDE 3,5\"', 4, 4, 'Ex 0A010379 Wafer Jabon Bima', '2025-10-15 15:13:15', NULL, 'ada'),
(370, 'HSPARE44', 8, 'Seagate 40GB IDE 3,5\"', 'Seagate 40GB IDE 3,5\"', 4, 4, 'Ex 0A010202 General Services Jumain', '2025-10-15 15:13:15', NULL, 'ada'),
(371, 'HSPARE55', 8, 'WD Green 500GB SATA 3,5\"', 'WD Green 500GB SATA 3,5\"', 4, 4, 'Ex 0A010140 legal produk Eka Nur Seftiarini', '2025-10-15 15:13:15', NULL, 'ada'),
(372, 'HSPARE56', 8, 'WD Blue 1TB SATA 2,5\"', 'WD Blue 1TB SATA 2,5\"', 4, 4, 'Ex 0A070034 logistik titin', '2025-10-15 15:13:15', NULL, 'ada'),
(373, 'HSPARE57', 8, 'WD Blue 1TB SATA 2,5\"', 'WD Blue 1TB SATA 2,5\"', 4, 4, 'Ex 0A070070 bkp didit', '2025-10-15 15:13:15', NULL, 'ada'),
(374, 'HSPARE62', 8, 'Seagate 40GB IDE 3,5\"', 'Seagate 40GB IDE 3,5\"', 4, 4, 'Ex 0A010226 Mie 2 Vita', '2025-10-15 15:13:15', NULL, 'ada'),
(375, 'HSPARE63', 8, 'HGST (hitachi) 500GB SATA 2,5\"', 'HGST (hitachi) 500GB SATA 2,5\"', 4, 4, 'Ex 0A070085 OC Gudang', '2025-10-15 15:13:15', NULL, 'ada'),
(376, 'HSPARE69', 8, 'Seagate 160GB SATA 3,5\"', 'Seagate 160GB SATA 3,5\"', 4, 4, 'Ex 0A010230 Hall 3 Lilik', '2025-10-15 15:13:15', NULL, 'ada'),
(377, 'HSPARE70', 8, 'WD Green 500GB SATA 3,5\"', 'WD Green 500GB SATA 3,5\"', 4, 4, 'Ex 0A010403 G. Jadi Pusat Vivi', '2025-10-15 15:13:15', NULL, 'ada'),
(378, 'HSPARE72', 8, 'Seagate 80GB IDE 3,5\"', 'Seagate 80GB IDE 3,5\"', 4, 4, 'Ex 0A010377 Wafer Jabon jhanua', '2025-10-15 15:13:15', NULL, 'ada'),
(379, 'HSPARE73', 8, 'SATA Seagate 120GB SATA 3.5\"', 'SATA Seagate 120GB SATA 3.5\"', 8, 4, 'Ex 0A010323 Biscuit Pusat Rani ade', '2025-10-15 15:13:15', NULL, 'ada'),
(380, 'HSPARE74', 8, 'SATA WD Blue 500GB 3.5\"', 'SATA WD Blue 500GB 3.5\"', 4, 4, 'Ex 0A010075 Purchase Vita', '2025-10-15 15:13:15', NULL, 'ada'),
(381, 'HSPARE77', 8, 'Seagate 40GB IDE 3.5\"', 'Seagate 40GB IDE 3.5\"', 4, 4, 'Ex 0A010410 G. Jadi Pusat Fadli', '2025-10-15 15:13:15', NULL, 'ada'),
(382, 'HSPARE84', 8, 'SATA 3.5\" Seagate 80GB', 'SATA 3.5\" Seagate 80GB', 4, 4, 'Ex 0A010205 G. Packing Vikka', '2025-10-15 15:13:15', NULL, 'ada'),
(383, 'HSPARE85', 8, 'IDE 3.5\" Seagate 40GB', 'IDE 3.5\" Seagate 40GB', 4, 4, 'Ex 0A010395 G. Sparepart Seno', '2025-10-15 15:13:15', NULL, 'ada'),
(384, 'HSPARE87', 8, 'SATA 2.5\" Seagate 500GB', 'SATA 2.5\" Seagate 500GB', 4, 4, 'Ex 0A070044 Legal Produk Ambar', '2025-10-15 15:13:15', NULL, 'ada'),
(385, 'HSPARE89', 8, 'SATA 3.5\" WD Blue 500 GB', 'SATA 3.5\" WD Blue 500 GB', 4, 4, 'Ex 0A010014 ACC TAX Indah', '2025-10-15 15:13:15', NULL, 'ada'),
(386, 'HSPARE93', 8, 'IDE SEAGATE 40GB', 'IDE SEAGATE 40GB', 4, 4, 'EX 0A010397 HALL 2 FRISKA, EX 0A010382 DRYMIX JABON YOHANES', '2025-10-15 15:13:15', NULL, 'ada'),
(387, 'HSPARE94', 8, 'SATA WD BLUE 500GB 3,5\"', 'SATA WD BLUE 500GB 3,5\"', 4, 4, 'EX 0A010340 LOGISTIK KOPI MEGA', '2025-10-15 15:13:15', NULL, 'ada'),
(388, 'HSPARE95', 8, 'SATA WD BLUE 320GB 3,5\"', 'SATA WD BLUE 320GB 3,5\"', 4, 4, 'EX 0A010221 R& SWEET Zumrotul Ulya', '2025-10-15 15:13:15', NULL, 'ada'),
(389, 'HSPARE96', 8, 'SATA SEAGATE 500 GB', 'SATA SEAGATE 500 GB', 4, 4, 'EX 0A010110 PPIC WIWIK', '2025-10-15 15:13:15', NULL, 'ada'),
(390, 'HSPARE97', 8, 'SATA WD 1TB 2,5\"', 'SATA WD 1TB 2,5\"', 4, 4, 'Ex 0A070015 Acc Aset Bu Nur', '2025-10-15 15:13:15', NULL, 'ada'),
(391, 'HSPARE98', 8, 'SATA TOSHIBA 1TB 2,5\"', 'SATA TOSHIBA 1TB 2,5\"', 4, 4, 'Ex 0A070059 Yuni R&D Seasoning', '2025-10-15 15:13:15', NULL, 'ada'),
(392, 'HSPARE99', 8, 'SATA WD 500GB', 'SATA WD 500GB', 4, 4, 'Ex 0A010124 Factory Kurniawati , Ex 0A010390 Utility Mega', '2025-10-15 15:13:15', NULL, 'ada'),
(393, 'HSPARE100', 8, 'SATA Seagate 500GB 3,5\"', 'SATA Seagate 500GB 3,5\"', 4, 4, 'Ex 0A010216 R&D Seasoning Dayati', '2025-10-15 15:13:15', NULL, 'ada'),
(394, 'HSPARE101', 8, 'SATA WD 160GB 3,5\"', 'SATA WD 160GB 3,5\"', 4, 4, 'Ex 0A010097 Teknik Beji Vina', '2025-10-15 15:13:15', NULL, 'ada'),
(395, 'HSPARE103', 8, 'SATA TOSHIA 500G 2,5\"', 'SATA TOSHIA 500G 2,5\"', 4, 4, 'Ex 0A070019 Acc Stock Yunita', '2025-10-15 15:13:15', NULL, 'ada'),
(396, 'HSPARE104', 8, 'SATA WD Blue 500GB 3,5\"', 'SATA WD Blue 500GB 3,5\"', 4, 4, 'Ex 0A010330 QC Biscuit Pusat Nur Aminah Hodijah', '2025-10-15 15:13:15', NULL, 'ada'),
(397, 'HSPARE105', 8, 'SATA Seagate 500GB 3,5\"', 'SATA Seagate 500GB 3,5\"', 4, 4, 'Ex 0A010256 BKP Pak Dwi', '2025-10-15 15:13:15', NULL, 'ada'),
(398, 'HSPARE111', 8, 'SATA WD Blue 500GB 3,5\"', 'SATA WD Blue 500GB 3,5\"', 4, 4, 'EX 0A010276 EXIM RINA', '2025-10-15 15:13:15', NULL, 'ada'),
(399, 'HSPARE106', 8, 'SATA WD Blue 500GB 3,5\"', 'SATA WD Blue 500GB 3,5\"', 4, 4, 'EX 0A010280 FINANCE YUNI', '2025-10-15 15:13:15', NULL, 'ada'),
(400, 'HSPARE107', 8, 'SATA HGST 500GB 3.3.5\"', 'SATA HGST 500GB 3.3.5\"', 4, 4, 'EX 0A010282 Finance Anista Yuliana Kartika', '2025-10-15 15:13:15', NULL, 'ada'),
(401, 'HSPARE108', 8, 'SATA WD Blue 500GB 3,5\"', 'SATA WD Blue 500GB 3,5\"', 4, 4, 'Ex 0A010111 Heru PPIC', '2025-10-15 15:13:15', NULL, 'ada'),
(402, 'HSPARE109', 8, 'SATA WD Green 500GB 3,5\"', 'SATA WD Green 500GB 3,5\"', 4, 4, 'Ex 0A010080 Feby Purchase', '2025-10-15 15:13:15', NULL, 'ada'),
(403, 'HSPARE110', 8, 'SATA WD Green 500GB 3,5\"', 'SATA WD Green 500GB 3,5\"', 4, 4, 'Ex 0A010122 Fikri P&C / Factory', '2025-10-15 15:13:15', NULL, 'ada'),
(404, 'LSPARE1', 9, 'TP-Link PCI', 'TP-Link PCI', 4, 4, NULL, '2025-10-15 15:16:09', NULL, 'ada'),
(405, 'LSPARE3', 9, '3Com PCI', '3Com PCI', 4, 4, 'c681sttp', '2025-10-15 15:16:09', NULL, 'ada'),
(406, 'LSPARE4', 9, 'Realtek PCI', 'Realtek PCI', 4, 4, 'c458sttp g. packing', '2025-10-15 15:16:09', NULL, 'ada'),
(407, 'LSPARE5', 9, '3Com PCI', '3Com PCI', 4, 4, '0a010010 acc tax', '2025-10-15 15:16:09', NULL, 'ada'),
(408, 'LSPARE7', 9, 'Realtek PCI', 'Realtek PCI', 4, 4, NULL, '2025-10-15 15:16:09', NULL, 'ada'),
(409, 'LSPARE9', 9, 'Realtek PCI', 'Realtek PCI', 4, 4, NULL, '2025-10-15 15:16:09', NULL, 'ada'),
(410, 'LSPARE10', 9, '3Com PCI', '3Com PCI', 4, 4, NULL, '2025-10-15 15:16:09', NULL, 'ada'),
(411, 'LSPARE11', 9, 'Realtek PCI', 'Realtek PCI', 4, 4, 'Ex 0A010140 legal produk Eka Nur Seftiarini', '2025-10-15 15:16:09', NULL, 'ada'),
(412, 'LSPARE13', 9, 'Realtek PCI', 'Realtek PCI', 4, 4, 'Ex 0A010181 P&C Cindi', '2025-10-15 15:16:09', NULL, 'ada'),
(413, 'LSPARE14', 9, 'PCIe', 'PCIe', 4, 4, 'Ex 0A010265 HR DOP Nungki', '2025-10-15 15:16:09', NULL, 'ada'),
(414, 'LSPARE15', 9, 'D-Link PCI', 'D-Link PCI', 4, 4, 'Ex 0A010005 Acc Printing Ifa', '2025-10-15 15:16:09', NULL, 'ada'),
(415, 'LSPARE16', 9, '3Com PCI', '3Com PCI', 4, 4, 'Ex 0A010111 Heru PPIC', '2025-10-15 15:16:09', NULL, 'ada'),
(416, 'FSPARE1', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(417, 'FSPARE2', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(418, 'FSPARE3', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(419, 'FSPARE4', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(420, 'FSPARE5', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(421, 'FSPARE6', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(422, 'FSPARE7', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(423, 'FSPARE8', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(424, 'FSPARE9', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(425, 'FSPARE11', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(426, 'FSPARE12', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'stock IT, Ex C345STTP Costing Printing Fiqih', '2025-10-15 15:18:46', NULL, 'ada'),
(427, 'FSPARE13', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(428, 'FSPARE14', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(429, 'FSPARE15', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(430, 'FSPARE16', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(431, 'FSPARE18', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(432, 'FSPARE20', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(433, 'FSPARE21', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(434, 'FSPARE22', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(435, 'FSPARE23', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(436, 'FSPARE24', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(437, 'FSPARE26', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(438, 'FSPARE27', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(439, 'FSPARE28', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(440, 'FSPARE29', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(441, 'FSPARE33', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(442, 'FSPARE34', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(443, 'FSPARE35', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(444, 'FSPARE37', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(445, 'FSPARE39', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada');
INSERT INTO `tbl_barang` (`id_barang`, `kode_barang`, `id_jenis`, `nama_barang`, `spesifikasi`, `id_status`, `id_lokasi`, `keterangan`, `tgl_masuk`, `id_user`, `status_stok`) VALUES
(446, 'FSPARE40', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0a010240 bkp', '2025-10-15 15:18:46', NULL, 'ada'),
(447, 'FSPARE41', 10, 'Kipas Prosessor', 'Intel', 4, 4, NULL, '2025-10-15 15:18:46', NULL, 'ada'),
(448, 'FSPARE44', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010401 G. Jadi Pusat Yuli', '2025-10-15 15:18:46', NULL, 'ada'),
(449, 'FSPARE46', 10, 'Kipas Prosessor', 'Acer', 4, 4, 'Ex 0A010092 logistik arif', '2025-10-15 15:18:46', NULL, 'ada'),
(450, 'FSPARE47', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010276 EXIM Rina', '2025-10-15 15:18:46', NULL, 'ada'),
(451, 'FSPARE48', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'ex 0A010203 General Services meiga', '2025-10-15 15:18:46', NULL, 'ada'),
(452, 'FSPARE50', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010038 CC APC indriana', '2025-10-15 15:18:46', NULL, 'ada'),
(453, 'FSPARE52', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010159 finane accounting (payroll) bu yuli', '2025-10-15 15:18:46', NULL, 'ada'),
(454, 'FSPARE53', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010202 General Services Jumain', '2025-10-15 15:18:46', NULL, 'ada'),
(455, 'FSPARE55', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010140 legal produk Eka Nur Seftiarini', '2025-10-15 15:18:46', NULL, 'ada'),
(456, 'FSPARE56', 10, 'Kipas Prosessor', 'Deep Cool', 4, 4, 'Ex 0A010105 PPIC Ulan', '2025-10-15 15:18:46', NULL, 'ada'),
(457, 'FSPARE60', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010275 EXIM tita', '2025-10-15 15:18:46', NULL, 'ada'),
(458, 'FSPARE61', 10, 'Kipas Prosessor', 'Deep Cool', 4, 4, 'Ex 0A010263 HR Strategy Devi', '2025-10-15 15:18:46', NULL, 'ada'),
(459, 'FSPARE62', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010071 Purchase Ria', '2025-10-15 15:18:46', NULL, 'ada'),
(460, 'FSPARE63', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010226 Mie 2 Vita', '2025-10-15 15:18:46', NULL, 'ada'),
(461, 'FSPARE64', 10, 'Kipas Prosessor', 'Deep Cool', 4, 4, 'Ex 0A010155 HR Operations Anisa', '2025-10-15 15:18:46', NULL, 'ada'),
(462, 'FSPARE67', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010163 eris HR Operations', '2025-10-15 15:18:46', NULL, 'ada'),
(463, 'FSPARE70', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010103 Kasir ninik', '2025-10-15 15:18:46', NULL, 'ada'),
(464, 'FSPARE71', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010225 Mie 2 Dewi', '2025-10-15 15:18:46', NULL, 'ada'),
(465, 'FSPARE73', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'ex 4A010009 P&D indra', '2025-10-15 15:18:46', NULL, 'ada'),
(466, 'FSPARE76', 10, 'Kipas Prosessor', NULL, 4, 4, 'Ex 0A010230 Hall 3 Lilik', '2025-10-15 15:18:46', NULL, 'ada'),
(467, 'FSPARE77', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010403 G. Jadi Pusat Vivi', '2025-10-15 15:18:46', NULL, 'ada'),
(468, 'FSPARE79', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010180 P&C Yesika', '2025-10-15 15:18:46', NULL, 'ada'),
(469, 'FSPARE82', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010323 Biscuit Pusat Rani ade', '2025-10-15 15:18:46', NULL, 'ada'),
(470, 'FSPARE86', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010257 Bayu BKP', '2025-10-15 15:18:46', NULL, 'ada'),
(471, 'FSPARE87', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010344 Logistik Kopi Sofa', '2025-10-15 15:18:46', NULL, 'ada'),
(472, 'FSPARE89', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010025 Cash Bank Esthi, 0A010389 Utility Novi', '2025-10-15 15:18:46', NULL, 'ada'),
(473, 'FSPARE90', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010123 Factory Yola, Ex 0A010193 Teknik Bagus', '2025-10-15 15:18:46', NULL, 'ada'),
(474, 'FSPARE96', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010213 R&D Seasoning Helena', '2025-10-15 15:18:46', NULL, 'ada'),
(475, 'FSPARE99', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010380 Drymix Yatini', '2025-10-15 15:18:46', NULL, 'ada'),
(476, 'FSPARE100', 10, 'Kipas Prosessor', 'NoMerk', 4, 4, 'Ex 0A010265 HR DOP Nungki', '2025-10-15 15:18:46', NULL, 'ada'),
(477, 'FSPARE102', 10, 'Kipas Prosessor', 'Aero Flow 3', 4, 4, 'Ex 0A010477, Ex 0A010184 QC Snack Maharani', '2025-10-15 15:18:46', NULL, 'ada'),
(478, 'FSPARE103', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010017 Adm Factory Astri', '2025-10-15 15:18:46', NULL, 'ada'),
(479, 'FSPARE104', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'EX 0A010340 LOGISTIK KOPI MEGA', '2025-10-15 15:18:46', NULL, 'ada'),
(480, 'FSPARE105', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'EX 0A010221 R&D SWEET Zumrotul Ulya', '2025-10-15 15:18:46', NULL, 'ada'),
(481, 'FSPARE106', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'EX 0A010110 PPIC WIWIK', '2025-10-15 15:18:46', NULL, 'ada'),
(482, 'FSPARE109', 10, 'Kipas Prosessor', 'Deep Cool', 4, 4, 'Ex 0A010460 Promosi Btl Nevan', '2025-10-15 15:18:46', NULL, 'ada'),
(483, 'FSPARE110', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex C340STTP Costing Printing Fiqih', '2025-10-15 15:18:46', NULL, 'ada'),
(484, 'FSPARE111', 10, 'Kipas Prosessor', 'Deep Cool', 4, 4, 'Ex 0A010390 Utility Mega', '2025-10-15 15:18:46', NULL, 'ada'),
(485, 'FSPARE112', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010005 Acc Printing Ifa', '2025-10-15 15:18:46', NULL, 'ada'),
(486, 'FSPARE113', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010491 Promosi Btl Bella', '2025-10-15 15:18:46', NULL, 'ada'),
(487, 'FSPARE114', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010517 IT Huda', '2025-10-15 15:18:46', NULL, 'ada'),
(488, 'FSPARE115', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010268 HR DOP Valencia', '2025-10-15 15:18:46', NULL, 'ada'),
(489, 'FSPARE116', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010216 R&D Seasoning Dayati', '2025-10-15 15:18:46', NULL, 'ada'),
(490, 'FSPARE118', 10, 'Kipas Prosessor', 'Deep Cool', 4, 4, 'Ex 0A010330 QC Biscuit Pusat Nur Aminah Hodijah', '2025-10-15 15:18:46', NULL, 'ada'),
(491, 'FSPARE119', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'EX 0A010280 FINANCE YUNI', '2025-10-15 15:18:46', NULL, 'ada'),
(492, 'FSPARE120', 10, 'Kipas Prosessor', 'Deep Cool', 4, 4, 'EX 0A010282 Finance Anista Yuliana', '2025-10-15 15:18:46', NULL, 'ada'),
(493, 'FSPARE121', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010169 HR Operations Bella', '2025-10-15 15:18:46', NULL, 'ada'),
(494, 'FSPARE122', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010111 Heru PPIC', '2025-10-15 15:18:46', NULL, 'ada'),
(495, 'FSPARE123', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010080 Feby Purchase', '2025-10-15 15:18:46', NULL, 'ada'),
(496, 'FSPARE124', 10, 'Kipas Prosessor', 'Intel', 4, 4, 'Ex 0A010122 Fikri P&C / Factory CCTV', '2025-10-15 15:18:46', NULL, 'ada'),
(497, '0A030112', 11, 'Printer', 'EPSON LQ-2190', 4, 4, 'Ex. Finance holding Ce Erni', '2025-10-15 15:21:52', NULL, 'ada'),
(498, '0A030131', 11, 'Printer', 'Canon iP2770 Ink Jet', 4, 4, 'Ex IT Lilis', '2025-10-15 15:21:52', NULL, 'ada'),
(499, '0A010333', 12, 'CPU (UNIT)', 'ASUStek Computer 1.70GHz Intel Atom Realtek On Board Intel HD Graphics 256 MB DDR 3 V-Gen 2 GB SATA Seagate 320 GB 100% Windows 7', 4, 5, 'Standby di Pos Security TS2 ( Biscuit Pusat)', '2025-10-15 15:24:52', NULL, 'ada'),
(500, '4A010001', 12, 'CPU (UNIT)', 'Gigabyte GA-H61M-DS2 Intel Core i3 3240 3.40Ghz Realtek On Board DDR 3 VISIPRO 2 GB, 2 GB SATA SSD V-Gen 512 GB 100% Simbadda 380 Watt Windows 7', 4, 6, 'Ex Bella Aulia P&D Disparekan di HR Operations untuk anak magang', '2025-10-15 15:24:52', NULL, 'ada'),
(501, '0A010347', 12, 'CPU (UNIT)', 'ASUSTek Computer 1.70GHz Intel Atom Jmicro On Board Intel HD Graphics 251 MB DDR 3 V-Gen 2 GB SATA Seagate 320 GB Windows 7', 4, 7, 'Standby di Pos Security Logistik Kopi', '2025-10-15 15:24:52', NULL, 'ada'),
(518, '0A020187', 16, 'Monitor', 'VISION CRT', 4, 6, 'Ex Sonia HR Operations (disparekan di HR Operations, syakur)', '2025-10-15 15:29:50', NULL, 'ada'),
(519, '0A020244', 16, 'Monitor', 'SPC LED 19', 18, 12, 'Ex Devi HR Strategy (disparekan di security pusat)', '2025-10-15 15:29:50', NULL, 'ada'),
(520, '0A020060', 16, 'Monitor', 'LG LED 16', 19, 4, 'Ex Indra P&D', '2025-10-15 15:29:50', NULL, 'ada'),
(521, '0A020097', 16, 'Monitor', 'Samsung CRT 591s', 20, 4, 'Ex Afi PPIC', '2025-10-15 15:29:50', NULL, 'ada'),
(522, '0A020500', 16, 'Monitor', 'Monitor DELL CRT 15\"', 4, 4, NULL, '2025-10-15 15:29:50', NULL, 'ada'),
(523, '0Z010062', 17, 'Keyboard', 'Logitech USB', 4, 13, 'Ex P&D Sugeng (disparekan di r&d printing bu ros)', '2025-10-15 15:32:09', NULL, 'ada'),
(524, '0Z010005', 17, 'Keyboard', 'Aopen PS 2', 4, 14, 'Ex Afifah Acc Printing (Di sparekan di RND Base)', '2025-10-15 15:32:09', NULL, 'ada'),
(525, '0Z020325', 18, 'Mouse', 'Logitech PS2', 4, 4, 'Ex Putri Logistik di sparekan ke HR Operations', '2025-10-15 15:33:43', NULL, 'ada'),
(526, '0Z020001', 18, 'Mouse', 'Logitech PS2', 4, 4, 'Ex Afifah Acc Printing', '2025-10-15 15:33:43', NULL, 'ada'),
(527, '4Z020001', 18, 'Mouse', 'Logitech USB', 4, 4, 'Ex Bella Aulia P&D (disparekan ke bu indra staff khusus)', '2025-10-15 15:33:43', NULL, 'ada'),
(528, '0A070071', 19, 'NoteBook', 'Netbook Acer Aspire One Happy N570 (Prosessor Intel Atom, Memory DDR3 2GB, HDD SATA SSD V-Gen 512GB Windows 7 (S/N : LUSED0C0281031A8AD1601)', 21, 15, 'Ex Rumini HR Strategy', '2025-10-15 16:01:45', NULL, 'ada'),
(529, '0A070150', 19, 'NoteBook', 'Notebook Dell Latitude 5400 i5 (Memory 4GB, HDD SATA SSD V-Gen 512GB, Windows 10)', 4, 16, 'Ex pak agus direktur (dipakai pak ferry IT)', '2025-10-15 16:01:45', NULL, 'ada'),
(530, '0A070146', 19, 'NoteBook', 'Notebook Asus ROG GL553VD-FY380 Core i7 7700 (memory DDR4 8GB + 8GB, HDD SATA 1TB + NVMe SSD 128GB Windows 10)', 4, 16, 'Ex. bu indra staff khusus', '2025-10-15 16:01:45', NULL, 'ada'),
(531, '3A070003', 19, 'NoteBook', 'Notebook Dell Inspiron 3511 i5-1135G7 (Intel Core i5-1135G7, RAM DDR4 8GB, SSD 512GB M.2 PCIe NVMe, 15,6\" Windows 10)', 4, 16, 'Ex Lutfi HR Strategy disparekan di staff khusus bu indra', '2025-10-15 16:01:45', NULL, 'ada'),
(532, 'N126 STTP / 0A070145', 19, 'NoteBook', 'Notebook Asus A455LA-WX670D Core i3, Memory DDR3 4GB HDD SSD V-Gen 512GB, Windows 10', 22, 16, 'Ex Fani Mitra UKM R&D Base', '2025-10-15 16:01:45', NULL, 'ada'),
(533, '0A070143', 19, 'NoteBook', 'Notebook Asus X455L Core i3 4030 (HDD SATA SSD V-Gen 512GB, Memory DDR3 2GB, Windows 10)', 23, 16, 'Ex. Dewi CC', '2025-10-15 16:01:45', NULL, 'ada'),
(534, '0A070100', 19, 'NoteBook', 'Notebook HP CORE i5 14S-CF2004TX (8LW66PA) (Memory DDR4 4GB, HDD 1TB + SSD 256GB NVMe, Windows 10)', 4, 17, 'ex marketing yuliana', '2025-10-15 16:01:45', NULL, 'ada'),
(535, '0A070125', 19, 'NoteBook', 'Notebook HP 430 core i3 - 2310m (Memory DDR3 2GB, HDD 500GB, Windows 7)', 24, 17, 'Spare IT', '2025-10-15 16:01:45', NULL, 'ada'),
(536, '0A070124', 19, 'NoteBook', 'Notebook HP CORE i5 14S-CF2004TX (8LW66PA) (memory DDR4 4GB, HDD SATA 1TB, Windows 10)', 25, 18, 'Ex. bu santi marketing,', '2025-10-15 16:01:45', NULL, 'ada'),
(537, 'N100 STTP / 0A070142', 19, 'NoteBook', 'NB Fujitsu Lifebook UH574 Touch Screen Core i7, DDR3 8GB, HDD 1TB, Windows 10', 26, 16, 'Ex . Marketing Pak suwanto', '2025-10-15 16:01:45', NULL, 'ada'),
(538, 'N066 STTP / 0A070047', 19, 'NoteBook', 'Netbook Acer Aspire One Happy N570, Prosessor Intel Celeron, Memory DDR3 2GB, HDD SATA 320GB, Windows 7', 27, 16, 'Ex Bagus General Services', '2025-10-15 16:01:45', NULL, 'ada'),
(539, 'N112 STTP / 0A070088', 19, 'NoteBook', 'Notebook Asus X453-SA ( Intel Celeron N3050 1,60Ghz, Memory DDR3 4GB, HDD SSD V-Gen 512GB, 14\", Windows 10)', 4, 19, 'Ex Debi P&C', '2025-10-15 16:01:45', NULL, 'ada'),
(540, 'NoCode / 0A070126', 19, 'NoteBook', 'Notebook Asus A455 LD Core i5 (RAM 4GB, HDD 1TB, Windows 10)', 4, 20, 'Ex Bryan Promosi BTL', '2025-10-15 16:01:45', NULL, 'ada'),
(541, 'N073 STTP', 19, 'NoteBook', 'Toshiba C840,Prosessor Core i3, Memory DDR3 4GB, HDD 500GB, Windows 7', 28, 16, '(Eks Bu Lisa B&D)', '2025-10-15 16:01:45', NULL, 'ada'),
(542, 'N118 STTP / 0A070087', 19, 'NoteBook', 'Notebook Asus X455 LA-WX410D (Core i3 4030U, DDR3 2GB, SSD 1TB, 14\")', 29, 16, 'Ex Bu Luluk General Services', '2025-10-15 16:01:45', NULL, 'ada'),
(543, 'N082 STTP / 0A070042', 19, 'NoteBook', 'Notebook Lenovo Core i7 (DDR3 4GB, SATA 500GB, Windows 7)', 30, 16, 'Ex Wulansari OC Factory', '2025-10-15 16:01:45', NULL, 'ada'),
(544, 'N168 STTP / 0A070101', 19, 'NoteBook', 'Notebook HP CORE i5 14S-CF2004TX (8LW66PA) DDR4 4GB, HDD 1TB', 4, 17, 'Disparekan Ke Grasiana Galuh Anindya PGC Ex Angelia MKT', '2025-10-15 16:01:45', NULL, 'ada'),
(545, 'N095 STTP / 0A070002', 19, 'NoteBook', 'NB Asus A450CA-WX105/07D Core i3 RAM DDR3 4GB, HDD 500 GB, Windows 7', 31, 16, 'Ex Legal Bu Dian', '2025-10-15 16:01:45', NULL, 'ada'),
(546, 'N121 STTP / 0A070120', 19, 'NoteBook', 'Notebook Asus X-450JB-WX001D Core i7 4720HQ Memory 8GB', 32, 17, 'Ex Nuril MIS', '2025-10-15 16:01:45', NULL, 'ada'),
(547, '0A170005', 20, 'UPS', 'ICA 1200V', 33, 16, 'ex cc ayu', '2025-10-15 16:02:58', NULL, 'ada'),
(548, '0A170006', 20, 'UPS', 'ICA 1200V', 33, 16, 'ex cc mayfida', '2025-10-15 16:02:58', NULL, 'keluar'),
(549, '0A170003', 20, 'UPS', 'ICA 1200V', 4, 21, 'Ex Security Kopi disparekan di hall export', '2025-10-15 16:02:58', NULL, 'keluar'),
(550, '0A050002', 21, 'Scanner', 'Canon canoscan lide 100', 4, 4, 'Ex Eny Cashbank', '2025-10-15 16:24:57', NULL, 'keluar');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_jenis`
--

CREATE TABLE `tbl_jenis` (
  `id_jenis` int(11) NOT NULL,
  `nama_jenis` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_jenis`
--

INSERT INTO `tbl_jenis` (`id_jenis`, `nama_jenis`) VALUES
(12, 'CPU (UNIT)'),
(8, 'Harddisk'),
(17, 'Keyboard'),
(10, 'Kipas Prosessor'),
(9, 'LanCard'),
(6, 'Memory / RAM'),
(16, 'Monitor'),
(4, 'Motherboard'),
(18, 'Mouse'),
(19, 'NoteBook'),
(11, 'Printer'),
(5, 'Processor'),
(21, 'Scanner'),
(20, 'UPS');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_lokasi`
--

CREATE TABLE `tbl_lokasi` (
  `id_lokasi` int(11) NOT NULL,
  `nama_lokasi` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_lokasi`
--

INSERT INTO `tbl_lokasi` (`id_lokasi`, `nama_lokasi`) VALUES
(4, 'IT'),
(5, 'Security Biscuit Pusat'),
(6, 'HR Operations'),
(7, 'Security Logistik Kopi'),
(8, 'BKP'),
(12, 'Security Pusat'),
(13, 'R&D Printing'),
(14, 'R&D Base'),
(15, 'IT WIYUNG (di sparekan di anis STE)'),
(16, 'IT HOLDING'),
(17, 'IT WIYUNG'),
(18, 'FACTORY ( di sparekan di Factory Imron Rosyidi kadiv HSE)'),
(19, 'IT HOLDING di sparekan di OC Factory Wulan'),
(20, 'IT WIYUNG ( di sparekan stephanien export support)'),
(21, 'Hall Export');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pergerakan_barang`
--

CREATE TABLE `tbl_pergerakan_barang` (
  `id_pergerakan` int(11) NOT NULL,
  `id_barang` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `jenis_gerak` enum('stok_baru','keluar_ke_user','kembali_dari_user','lainnya') NOT NULL,
  `jumlah` int(11) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `tanggal_gerak` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_pergerakan_barang`
--

INSERT INTO `tbl_pergerakan_barang` (`id_pergerakan`, `id_barang`, `id_user`, `jenis_gerak`, `jumlah`, `keterangan`, `tanggal_gerak`) VALUES
(2, 157, 2, 'keluar_ke_user', 1, 'tes', '2025-11-07 15:56:59');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_status`
--

CREATE TABLE `tbl_status` (
  `id_status` int(11) NOT NULL,
  `nama_status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_status`
--

INSERT INTO `tbl_status` (`id_status`, `nama_status`) VALUES
(26, '( camera off )'),
(33, 'Baterai Drop'),
(25, 'di sparekan di Factory Imron Rosyidi (kadiv HSE)'),
(28, 'Jika dipakai lama over head'),
(8, 'Kesehatan 68%'),
(22, 'Kodisi LAN ruusak'),
(7, 'Kondisi 93%'),
(32, 'Kondisi engsel rusak, port usb hanya bisa satu, po'),
(27, 'kondisi lemot karena masih pakai harddisk biasa'),
(23, 'kondisi oke ( ssd ) , speaker off'),
(24, 'lambat krn masih hdd'),
(19, 'Layar Rusak'),
(29, 'LCD dan USB sebagian rusak, HDD SSD di sparekan di'),
(31, 'Lemot low spek'),
(21, 'Low spek , wifi eror'),
(20, 'Mati Total'),
(4, 'NORMAL'),
(34, 'RUSAK'),
(18, 'Tampilan Redup'),
(30, 'USB Dan LAN rusak');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_transaksi_keluar`
--

CREATE TABLE `tbl_transaksi_keluar` (
  `id_transaksi` int(11) NOT NULL,
  `id_barang` int(11) NOT NULL,
  `tgl_keluar` date NOT NULL,
  `penerima` varchar(150) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_transaksi_keluar`
--

INSERT INTO `tbl_transaksi_keluar` (`id_transaksi`, `id_barang`, `tgl_keluar`, `penerima`, `keterangan`, `created_at`) VALUES
(8, 550, '2026-01-04', 'tes', '', '2026-01-04 11:50:00'),
(9, 549, '2026-01-04', 'User A', '', '2026-01-04 11:50:55'),
(10, 548, '2026-01-04', 'User B', 'Tes', '2026-01-04 11:51:57');

--
-- Triggers `tbl_transaksi_keluar`
--
DELIMITER $$
CREATE TRIGGER `trg_batal_keluar_otomatis` AFTER DELETE ON `tbl_transaksi_keluar` FOR EACH ROW BEGIN
    -- Mengembalikan status barang menjadi 'ada'
    -- Referensi OLD.id_barang mengambil ID dari baris yang baru saja dihapus
    UPDATE tbl_barang
    SET status_stok = 'ada'
    WHERE id_barang = OLD.id_barang;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_update_stok_keluar` AFTER INSERT ON `tbl_transaksi_keluar` FOR EACH ROW BEGIN
    UPDATE tbl_barang
    SET status_stok = 'keluar'
    WHERE id_barang = NEW.id_barang;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user`
--

CREATE TABLE `tbl_user` (
  `id_user` int(11) NOT NULL,
  `nama_lengkap` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `level` enum('admin','user') NOT NULL DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_user`
--

INSERT INTO `tbl_user` (`id_user`, `nama_lengkap`, `username`, `password`, `level`, `created_at`) VALUES
(1, 'Admin Utama', 'admin', '123', 'admin', '2025-09-30 13:58:13'),
(2, 'Nama Karyawan Baru', 'karyawan1', '$2y$12$bfK2cncSuNKsLabZle4gWeSPmQXVdsyprCfpyzlUAL29mWyHl0si.', 'user', '2025-09-30 14:24:54');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'tes', 'tes', NULL, NULL, NULL),
(2, 'admin', 'admin123', NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `tbl_barang`
--
ALTER TABLE `tbl_barang`
  ADD PRIMARY KEY (`id_barang`),
  ADD UNIQUE KEY `kode_barang` (`kode_barang`),
  ADD KEY `id_jenis` (`id_jenis`),
  ADD KEY `id_status` (`id_status`),
  ADD KEY `id_lokasi` (`id_lokasi`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `tbl_jenis`
--
ALTER TABLE `tbl_jenis`
  ADD PRIMARY KEY (`id_jenis`),
  ADD UNIQUE KEY `nama_jenis` (`nama_jenis`);

--
-- Indexes for table `tbl_lokasi`
--
ALTER TABLE `tbl_lokasi`
  ADD PRIMARY KEY (`id_lokasi`);

--
-- Indexes for table `tbl_pergerakan_barang`
--
ALTER TABLE `tbl_pergerakan_barang`
  ADD PRIMARY KEY (`id_pergerakan`),
  ADD KEY `id_barang` (`id_barang`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `tbl_status`
--
ALTER TABLE `tbl_status`
  ADD PRIMARY KEY (`id_status`),
  ADD UNIQUE KEY `nama_status` (`nama_status`);

--
-- Indexes for table `tbl_transaksi_keluar`
--
ALTER TABLE `tbl_transaksi_keluar`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indexes for table `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_barang`
--
ALTER TABLE `tbl_barang`
  MODIFY `id_barang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=567;

--
-- AUTO_INCREMENT for table `tbl_jenis`
--
ALTER TABLE `tbl_jenis`
  MODIFY `id_jenis` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `tbl_lokasi`
--
ALTER TABLE `tbl_lokasi`
  MODIFY `id_lokasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `tbl_pergerakan_barang`
--
ALTER TABLE `tbl_pergerakan_barang`
  MODIFY `id_pergerakan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_status`
--
ALTER TABLE `tbl_status`
  MODIFY `id_status` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `tbl_transaksi_keluar`
--
ALTER TABLE `tbl_transaksi_keluar`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tbl_user`
--
ALTER TABLE `tbl_user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tbl_barang`
--
ALTER TABLE `tbl_barang`
  ADD CONSTRAINT `tbl_barang_ibfk_1` FOREIGN KEY (`id_jenis`) REFERENCES `tbl_jenis` (`id_jenis`),
  ADD CONSTRAINT `tbl_barang_ibfk_2` FOREIGN KEY (`id_status`) REFERENCES `tbl_status` (`id_status`),
  ADD CONSTRAINT `tbl_barang_ibfk_3` FOREIGN KEY (`id_lokasi`) REFERENCES `tbl_lokasi` (`id_lokasi`),
  ADD CONSTRAINT `tbl_barang_ibfk_4` FOREIGN KEY (`id_user`) REFERENCES `tbl_user` (`id_user`);

--
-- Constraints for table `tbl_pergerakan_barang`
--
ALTER TABLE `tbl_pergerakan_barang`
  ADD CONSTRAINT `tbl_pergerakan_barang_ibfk_1` FOREIGN KEY (`id_barang`) REFERENCES `tbl_barang` (`id_barang`),
  ADD CONSTRAINT `tbl_pergerakan_barang_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `tbl_user` (`id_user`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
