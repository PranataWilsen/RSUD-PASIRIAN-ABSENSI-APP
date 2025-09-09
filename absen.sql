-- phpMyAdmin SQL Dump
-- version 5.1.1deb5ubuntu1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Sep 02, 2025 at 09:30 AM
-- Server version: 10.6.22-MariaDB-0ubuntu0.22.04.1
-- PHP Version: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `absen`
--

-- --------------------------------------------------------

--
-- Table structure for table `cabang`
--

CREATE TABLE `cabang` (
  `kode_cabang` char(3) NOT NULL,
  `nama_cabang` varchar(50) NOT NULL,
  `alamat_cabang` varchar(100) NOT NULL,
  `telepon_cabang` varchar(13) NOT NULL,
  `lokasi_cabang` varchar(255) NOT NULL,
  `radius_cabang` smallint(6) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `cabang`
--

INSERT INTO `cabang` (`kode_cabang`, `nama_cabang`, `alamat_cabang`, `telepon_cabang`, `lokasi_cabang`, `radius_cabang`, `created_at`, `updated_at`) VALUES
('RSP', 'PEGAWAI BLUD', 'RSUD PASIRIAN', '0334572217', '-8.20860593025982, 113.11582874761528', 60, '2025-07-04 09:28:45', '2025-07-18 08:01:49');

-- --------------------------------------------------------

--
-- Table structure for table `cuti`
--

CREATE TABLE `cuti` (
  `kode_cuti` char(3) NOT NULL,
  `jenis_cuti` varchar(255) NOT NULL,
  `jumlah_hari` smallint(6) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `cuti`
--

INSERT INTO `cuti` (`kode_cuti`, `jenis_cuti`, `jumlah_hari`, `created_at`, `updated_at`) VALUES
('MHL', 'MELAHIRKAN', 90, '2025-07-05 12:27:13', '2025-07-05 12:27:13');

-- --------------------------------------------------------

--
-- Table structure for table `denda`
--

CREATE TABLE `denda` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `dari` smallint(6) NOT NULL,
  `sampai` smallint(6) NOT NULL,
  `denda` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `departemen`
--

CREATE TABLE `departemen` (
  `kode_dept` char(3) NOT NULL,
  `nama_dept` varchar(30) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `departemen`
--

INSERT INTO `departemen` (`kode_dept`, `nama_dept`, `created_at`, `updated_at`) VALUES
('BLU', 'RSUD PASIRIAN', '2025-07-04 08:55:17', '2025-07-05 11:30:49'),
('BZM', 'BERZAMUT', '2025-07-14 07:47:41', '2025-07-14 07:47:41'),
('ICU', 'INTENSIVE CARE UNIT', '2025-07-14 07:43:04', '2025-07-14 07:43:04'),
('IGD', 'INSTALASI GAWAT DARURAT', '2025-07-14 07:43:28', '2025-07-14 07:43:28'),
('IPS', 'INSTALASI PEMELIHARAAN SARANA', '2025-07-14 07:29:28', '2025-07-14 07:41:43'),
('LAB', 'LABOLATORIUM', '2025-07-14 07:24:34', '2025-07-14 07:24:34'),
('NEO', 'NEONATOLOGI', '2025-07-14 07:42:14', '2025-07-14 07:42:14'),
('SFP', 'SHIF MINGGU 1', '2025-07-14 07:22:49', '2025-07-14 07:22:49'),
('SHA', 'SAPHIRE', '2025-07-14 07:42:29', '2025-07-14 07:42:29'),
('UPK', 'UNIT PENJAMINAN KESEHATAN', '2025-07-14 07:44:00', '2025-07-14 07:44:00'),
('UTI', 'UNIT TEKNOLOGI INFORMASI', '2025-07-14 07:48:56', '2025-07-14 07:48:56');

-- --------------------------------------------------------

--
-- Table structure for table `detailtunjangans`
--

CREATE TABLE `detailtunjangans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `hari_libur`
--

CREATE TABLE `hari_libur` (
  `kode_libur` char(7) NOT NULL,
  `tanggal` date NOT NULL,
  `kode_cabang` char(3) NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `hari_libur`
--

INSERT INTO `hari_libur` (`kode_libur`, `tanggal`, `kode_cabang`, `keterangan`, `created_at`, `updated_at`) VALUES
('LB25001', '2025-08-15', 'RSP', 'LIBUR HUT RSUD PASIRIAN', '2025-07-31 10:07:18', '2025-07-31 10:07:18');

-- --------------------------------------------------------

--
-- Table structure for table `hari_libur_detail`
--

CREATE TABLE `hari_libur_detail` (
  `kode_libur` char(7) NOT NULL,
  `nik` char(9) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `jabatan`
--

CREATE TABLE `jabatan` (
  `kode_jabatan` char(3) NOT NULL,
  `nama_jabatan` varchar(30) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `jabatan`
--

INSERT INTO `jabatan` (`kode_jabatan`, `nama_jabatan`, `created_at`, `updated_at`) VALUES
('J01', 'PEMULASARAAN JENAZAH', '2025-07-05 11:16:39', '2025-07-05 11:17:25'),
('J02', 'TEKNISI ELEKTROMEDIS', '2025-07-05 11:16:48', '2025-07-05 11:17:41'),
('J03', 'IT', '2025-07-04 08:55:35', '2025-07-04 08:55:35'),
('J04', 'PRANATA LABORATORIUM KESEHATAN', '2025-07-05 11:17:03', '2025-07-05 11:18:07'),
('J05', 'PERAWAT', '2025-07-05 11:18:21', '2025-07-05 11:18:21');

-- --------------------------------------------------------

--
-- Table structure for table `jenis_tunjangan`
--

CREATE TABLE `jenis_tunjangan` (
  `kode_jenis_tunjangan` char(4) NOT NULL,
  `jenis_tunjangan` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `karyawan`
--

CREATE TABLE `karyawan` (
  `nik` char(9) NOT NULL,
  `no_ktp` varchar(16) NOT NULL,
  `nama_karyawan` varchar(100) NOT NULL,
  `tempat_lahir` varchar(20) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `jenis_kelamin` char(1) NOT NULL,
  `kode_status_kawin` char(2) DEFAULT NULL,
  `pendidikan_terakhir` varchar(4) DEFAULT NULL,
  `kode_cabang` char(3) NOT NULL,
  `kode_dept` char(3) NOT NULL,
  `kode_jabatan` char(3) NOT NULL,
  `tanggal_masuk` date NOT NULL,
  `status_karyawan` char(1) NOT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `kode_jadwal` char(5) DEFAULT NULL,
  `pin` smallint(6) DEFAULT NULL,
  `tanggal_nonaktif` date DEFAULT NULL,
  `tanggal_off_gaji` date DEFAULT NULL,
  `lock_location` char(1) NOT NULL,
  `lock_jam_kerja` char(1) NOT NULL DEFAULT '1',
  `status_aktif_karyawan` char(1) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `karyawan`
--

INSERT INTO `karyawan` (`nik`, `no_ktp`, `nama_karyawan`, `tempat_lahir`, `tanggal_lahir`, `alamat`, `no_hp`, `jenis_kelamin`, `kode_status_kawin`, `pendidikan_terakhir`, `kode_cabang`, `kode_dept`, `kode_jabatan`, `tanggal_masuk`, `status_karyawan`, `foto`, `kode_jadwal`, `pin`, `tanggal_nonaktif`, `tanggal_off_gaji`, `lock_location`, `lock_jam_kerja`, `status_aktif_karyawan`, `password`, `created_at`, `updated_at`) VALUES
('80.01.202', '800122025097', 'HAERTANTO', 'LUMAJANG', '1991-04-01', 'LUMAJANG', '0825230703508', 'L', 'K1', 'S1', 'RSP', 'UTI', 'J03', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$vsFuMCsWFZcIeiohFLygQe8FpB5E5.eUsVkcF/dWp4j2TuzG3Pvgq', '2025-07-05 11:23:53', '2025-07-15 07:29:30'),
('80.01.220', '800122025111', 'FIRDIAN YUDHA PRATAMA', 'TEMPEH', '2001-07-01', 'DSN KEBONSARI RT/RW 024/003 DESA TEMPEH TENGAH KECAMATAN TEMPEH KABUPATEN LUMAJANG', '085334517135', 'L', 'TK', 'SMA', 'RSP', 'BLU', 'J01', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$lvxzSwe3PZmApfGWuTd3U.MPJUaUTxa38wBychsGlQGU0Y1Ic4yi2', '2025-07-05 11:16:09', '2025-07-14 07:54:11'),
('80.01.221', '800122025115', 'DWI PUTRI PUSPITASARl', 'LUMAJANG', '2000-07-01', 'LUMAJANG', '085236125889', 'P', 'TK', 'D4', 'RSP', 'LAB', 'J04', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$6aZFew2307mPsaouFmQST.VncZGpaPvEFXNuQBBkS6jjFcRpHaEtW', '2025-07-05 11:22:12', '2025-07-14 07:33:22'),
('80.01.223', '3508041305960002', 'ARIO BUDIAJI', 'LUMAJANG', '1996-05-13', 'Pasirian', '088294941996', 'L', 'TK', 'S1', 'RSP', 'UTI', 'J03', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$v7dfMEHJGRK0rGjR9nhe0.YuCVy0gXwQ76r/FdTyTWYgL7BKEZKBW', '2025-07-04 09:29:58', '2025-07-14 07:51:53'),
('80.01.224', '800122025069', 'IKA MEI SURYANl', 'LUMAJANG', '2025-07-05', 'LUMAJANG', '08123456789', 'P', 'TK', 'S1', 'RSP', 'BLU', 'J05', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$0Ttwl/YRVqFlkKJXWHj7ROCbmeLo4SYoyd7MqoenBTgwQV4ErFoLa', '2025-07-05 12:55:53', '2025-07-05 12:55:53'),
('80.01.225', '800122025118', 'MUHAMMAD  FAJRUL ISLAMUDIN', 'LUMAJANG', '1996-12-01', 'LUMAJANG', '082132610797', 'L', 'K1', 'D4', 'RSP', 'IPS', 'J02', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$IVMHOnSTEtG0LI18RCTWpONJqtR6IhShjRTfi9Bmb9IChvU4LhaF6', '2025-07-05 11:29:41', '2025-07-14 07:33:14'),
('80.01.226', '800122025084', 'WAHYU AGUS SUNARYO', 'LUMAJANG', '2000-07-01', 'LUMAJANG', '081234567890', 'L', 'TK', 'D4', 'RSP', 'BLU', 'J05', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$1f5pKTpagCHHsZjPd5jUJO3J7TrjM0cUu20N.kjLaNn7/oSKB/Pu2', '2025-07-05 12:48:22', '2025-07-05 12:48:22'),
('80.01.227', '800122025048', 'TUGAS TRISNIASIH', 'LUMAJANG', '2025-07-05', 'LUMAJANG', '08123456789', 'P', 'TK', 'S1', 'RSP', 'NEO', 'J05', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$Lx2lNs/hGCcz88NGiGwHwOGf9J6/wOKRd7NX/TMmHBNpfSGevJhva', '2025-07-05 12:49:26', '2025-07-14 07:55:19'),
('80.01.229', '800122025068', 'SITI MABRUROH', 'LUMAJANG', '2025-07-05', 'LUMAJANG', '08123456789', 'P', 'TK', 'S1', 'RSP', 'BLU', 'J05', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$5KltBB.4NF3WF8oOdXRp6u7zHTD/qAfkslF899TlnCNfGKSBtMuF6', '2025-07-05 12:53:05', '2025-07-14 07:11:02'),
('80.01.234', '12345678987654', 'NOVA OVITALIA FEBRIYANI', 'Lumajang', '2025-07-01', 'LIMAJANG', '08123456789', 'P', 'TK', 'D4', 'RSP', 'BLU', 'J05', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$HFrRPEblSIbDOLTGYlVc9.CYwF5mjMHlsOFM2Q7ptMUmKQf9oQl0m', '2025-07-16 10:26:08', '2025-07-24 00:40:00'),
('80.08.232', '12345678987655', 'SIGIT KAMSENO', 'Lumajang', '2025-07-16', 'Lumajang', '08123456789', 'L', 'TK', 'D4', 'RSP', 'BLU', 'J05', '2025-07-01', 'K', '.jpg', NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$BmlkH1hfXszfiP4T/YtLLu.gTMDpDs2jfTGcbAftNyiXFzbi2l.MK', '2025-07-16 10:22:51', '2025-07-24 08:08:08'),
('80.08.233', '1234567798765', 'KETTRYN NAJWATORY', 'Lumajang', '2025-07-01', 'Lumajang', '08123456789', 'L', 'TK', 'D3', 'RSP', 'BLU', 'J05', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$s1yi.pwxByYbr/3GM.yWXe0hb1BiFWz9iyZJ.Kpzrm1wkNBOK1Jcm', '2025-07-16 10:24:37', '2025-07-24 00:40:13'),
('8001230', '3513204207020002', 'SANIK WARAS, S.Kep.,Ns', 'LUMAJANG', '2025-07-14', '-', '-', 'P', 'TK', 'S1', 'RSP', 'BLU', 'J05', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$HYzDRWq34uICszzys4xvT.1yfvai2ykhVzSEUFrOI2H2yptAU6I/u', '2025-07-14 07:18:50', '2025-07-14 07:18:50'),
('8001331', '3508047012990002', 'LAROZA ARIFIANTI RAMADHANI, AMd.Kep', 'LUMAJANG', '1999-12-30', '-', '-', 'P', 'TK', 'D3', 'RSP', 'UPK', 'J05', '2024-04-08', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$z/Tl0dZxwYPiHukkezd/OuxIFIXkyVDJaXY0KRxF.S4Kz0AzAQaKG', '2025-07-14 08:20:17', '2025-07-14 08:20:17'),
('8001335', '12345678988765', 'RENSANIA NANCY FITRIA BAYUNINGTIAS', 'Lumajang', '2025-07-18', 'LUMAJANG', '083140693360', 'L', 'TK', 'D4', 'RSP', 'BLU', 'J05', '2025-07-01', 'K', NULL, NULL, NULL, NULL, NULL, '1', '1', '1', '$2y$12$YaQai9K5SNzOSyifcBU79.pVo8jsopbEXtCSY7.XT/tZPQ4o4TpZS', '2025-07-18 06:28:51', '2025-07-20 06:58:36');

-- --------------------------------------------------------

--
-- Table structure for table `karyawan_bpjskesehatan`
--

CREATE TABLE `karyawan_bpjskesehatan` (
  `kode_bpjs_kesehatan` char(7) NOT NULL,
  `nik` char(10) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `tanggal_berlaku` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `karyawan_bpjstenagakerja`
--

CREATE TABLE `karyawan_bpjstenagakerja` (
  `kode_bpjs_tk` char(7) NOT NULL,
  `nik` char(10) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `tanggal_berlaku` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `karyawan_gaji_pokok`
--

CREATE TABLE `karyawan_gaji_pokok` (
  `kode_gaji` char(7) NOT NULL,
  `nik` char(10) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `tanggal_berlaku` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `karyawan_penyesuaian_gaji`
--

CREATE TABLE `karyawan_penyesuaian_gaji` (
  `kode_penyesuaian_gaji` char(9) NOT NULL,
  `bulan` smallint(6) NOT NULL,
  `tahun` smallint(6) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `karyawan_penyesuaian_gaji`
--

INSERT INTO `karyawan_penyesuaian_gaji` (`kode_penyesuaian_gaji`, `bulan`, `tahun`, `created_at`, `updated_at`) VALUES
('PYG052025', 5, 2025, '2025-06-08 07:30:22', '2025-06-08 09:40:19');

-- --------------------------------------------------------

--
-- Table structure for table `karyawan_penyesuaian_gaji_detail`
--

CREATE TABLE `karyawan_penyesuaian_gaji_detail` (
  `kode_penyesuaian_gaji` char(9) NOT NULL,
  `nik` char(9) NOT NULL,
  `penambah` int(11) NOT NULL,
  `pengurang` int(11) NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `karyawan_tunjangan`
--

CREATE TABLE `karyawan_tunjangan` (
  `kode_tunjangan` char(7) NOT NULL,
  `nik` char(10) NOT NULL,
  `tanggal_berlaku` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `karyawan_tunjangan_detail`
--

CREATE TABLE `karyawan_tunjangan_detail` (
  `kode_tunjangan` char(7) NOT NULL,
  `kode_jenis_tunjangan` char(4) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `karyawan_wajah`
--

CREATE TABLE `karyawan_wajah` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nik` char(9) NOT NULL,
  `wajah` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `karyawan_wajah`
--

INSERT INTO `karyawan_wajah` (`id`, `nik`, `wajah`, `created_at`, `updated_at`) VALUES
(41, '80.01.223', '1.png', '2025-07-14 07:10:41', '2025-07-14 07:10:41');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2024_01_13_163827_add_username_field_to_users', 1),
(6, '2024_01_14_065610_create_permission_tables', 1),
(7, '2024_01_15_170203_create_permission_groups_table', 1),
(8, '2024_01_16_081416_add_id_permission_group_to_permissions', 1),
(9, '2024_01_16_082530_add_relation_from_permissions_to_permission_groups', 1),
(10, '2024_04_27_133940_create_karyawans_table', 2),
(11, '2024_04_27_134826_create_cabangs_table', 3),
(12, '2024_04_27_140209_create_departemens_table', 4),
(13, '2024_04_27_140736_create_jabatans_table', 5),
(14, '2024_04_27_141507_crate_table_status_kawin', 6),
(15, '2024_05_25_080125_add_column_to_karyawan', 7),
(16, '2024_06_01_151030_create_relation_karyawan_to_departemen', 8),
(17, '2024_06_15_075718_create_cutis_table', 9),
(19, '2024_12_01_143041_create_jamkerjas_table', 10),
(21, '2024_12_17_221256_create_setjamkerjas_table', 11),
(22, '2024_12_25_141314_create_hariliburs_table', 12),
(23, '2024_12_30_143453_create_detailhariliburs_table', 13),
(24, '2025_01_13_152829_create_setjamkerjabydates_table', 14),
(25, '2025_01_21_074359_create_userkaryawans_table', 15),
(26, '2025_01_22_150849_create_presensis_table', 16),
(27, '2025_01_22_153134_create_setjamkerjabydepts_table', 17),
(28, '2025_01_22_153959_create_detailsetjamkerjabydepts_table', 18),
(29, '2025_01_27_083520_create_izinabsens_table', 19),
(32, '2025_01_28_225208_create_approveizinabsens_table', 20),
(33, '2025_01_29_110840_create_izinsakits_table', 21),
(34, '2025_01_29_235629_create_approveizinsakits_table', 22),
(35, '2025_01_31_052651_create_izincutis_table', 23),
(36, '2025_02_01_221452_create_approveizincutis_table', 24),
(37, '2025_03_01_215021_add_relation_karyawan_jabatan', 25),
(38, '2025_03_10_233534_create_pengaturanumums_table', 26),
(39, '2025_03_12_210910_add_column_periode_laporan', 27),
(40, '2025_03_12_213803_create_dendas_table', 28),
(41, '2025_03_21_070306_create_facerecognitions_table', 29),
(43, '2025_03_24_145610_add_facerecognition', 30),
(44, '2025_03_24_151107_add_cloud_id_token', 31),
(45, '2025_04_28_194528_change_cascade_userskaryawan', 32),
(46, '2025_04_28_195903_change_cascade_harilibur', 32),
(47, '2025_04_28_200136_change_cascade_presensi_jamkerja_bydate', 32),
(48, '2025_04_28_200151_change_cascade_presensi_jamkerja_byday', 32),
(49, '2025_04_28_200326_change_cascade_presensi_izinabsen', 32),
(50, '2025_04_28_200341_change_cascade_presensi_izincuti', 32),
(51, '2025_04_28_200352_change_cascade_presensi_izinsakit', 32),
(52, '2025_04_28_200644_change_cascade_presensi', 32),
(53, '2025_04_28_201020_change_cascase_presensi_izinabsen_approve', 32),
(54, '2025_04_28_201036_change_cascase_presensi_izincuti_approve', 33),
(55, '2025_04_28_201055_change_cascase_presensi_izinsakit_approve', 33),
(56, '2025_04_28_205629_add_logo_and_domain_email_to_pengaturanumums_table', 34),
(57, '2025_05_13_172741_create_sessions_table', 35),
(58, '2025_05_19_200108_add_domian_wa_gateway', 36),
(59, '2025_05_25_182126_create_jobs_table', 37),
(61, '2025_05_28_160332_create_gajipokoks_table', 38),
(63, '2025_05_29_144500_create_jenistunjangans_table', 39),
(64, '2025_05_30_154217_create_tunjangans_table', 40),
(66, '2025_05_30_154419_create_detailtunjangans_table', 41),
(67, '2025_05_31_162620_add_column_batasi_absen_jam_batasi_absen', 42),
(68, '2025_06_06_131732_create_bpjskesehatans_table', 43),
(70, '2025_06_06_144606_create_bpjstenagakerjas_table', 44),
(71, '2025_06_08_140901_create_penyesuaiangajis_table', 45),
(74, '2025_06_08_141250_create_detailpenyesuaiangajis_table', 46),
(75, '2025_06_10_162258_create_wamessages_table', 47),
(76, '2025_06_10_163230_add_column_wa_api_key_to_pengaturan_umum', 48);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(1, 'App\\Models\\User', 28),
(3, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 3),
(3, 'App\\Models\\User', 4),
(3, 'App\\Models\\User', 5),
(3, 'App\\Models\\User', 6),
(3, 'App\\Models\\User', 7),
(3, 'App\\Models\\User', 8),
(3, 'App\\Models\\User', 9),
(3, 'App\\Models\\User', 10),
(3, 'App\\Models\\User', 11),
(3, 'App\\Models\\User', 12),
(3, 'App\\Models\\User', 13),
(3, 'App\\Models\\User', 14),
(3, 'App\\Models\\User', 15),
(3, 'App\\Models\\User', 16),
(3, 'App\\Models\\User', 17),
(3, 'App\\Models\\User', 18),
(3, 'App\\Models\\User', 19),
(3, 'App\\Models\\User', 20),
(3, 'App\\Models\\User', 21),
(3, 'App\\Models\\User', 22),
(3, 'App\\Models\\User', 23),
(3, 'App\\Models\\User', 24),
(3, 'App\\Models\\User', 25),
(3, 'App\\Models\\User', 26),
(3, 'App\\Models\\User', 27),
(3, 'App\\Models\\User', 29),
(3, 'App\\Models\\User', 30),
(3, 'App\\Models\\User', 31),
(3, 'App\\Models\\User', 32),
(3, 'App\\Models\\User', 33),
(3, 'App\\Models\\User', 34);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `pengaturan_umum`
--

CREATE TABLE `pengaturan_umum` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_perusahaan` varchar(255) NOT NULL,
  `alamat` varchar(255) NOT NULL,
  `telepon` varchar(255) NOT NULL,
  `logo` varchar(255) NOT NULL,
  `total_jam_bulan` int(11) NOT NULL,
  `denda` tinyint(1) NOT NULL DEFAULT 1,
  `face_recognition` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `periode_laporan_dari` smallint(6) NOT NULL,
  `periode_laporan_sampai` smallint(6) NOT NULL,
  `periode_laporan_next_bulan` tinyint(1) NOT NULL,
  `cloud_id` varchar(255) DEFAULT NULL,
  `api_key` varchar(255) DEFAULT NULL,
  `domain_email` varchar(255) DEFAULT NULL,
  `domain_wa_gateway` varchar(255) DEFAULT NULL,
  `wa_api_key` varchar(255) NOT NULL,
  `batasi_absen` tinyint(1) NOT NULL DEFAULT 0,
  `batas_jam_absen` smallint(6) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `pengaturan_umum`
--

INSERT INTO `pengaturan_umum` (`id`, `nama_perusahaan`, `alamat`, `telepon`, `logo`, `total_jam_bulan`, `denda`, `face_recognition`, `created_at`, `updated_at`, `periode_laporan_dari`, `periode_laporan_sampai`, `periode_laporan_next_bulan`, `cloud_id`, `api_key`, `domain_email`, `domain_wa_gateway`, `wa_api_key`, `batasi_absen`, `batas_jam_absen`) VALUES
(1, 'RSUD PASIRAIN', 'Jl. Raya Pasirian No.225A, Kebonan, Pasirian, Kec. Pasirian.', '(0334) 5761114', '1752133294.png', 173, 0, 0, '2025-03-12 14:19:58', '2025-07-31 12:40:33', 1, 31, 1, NULL, NULL, 'rsudpasirian.com', 'http://localhost:3000', 'supersecretapikey123', 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `id_permission_group` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`, `id_permission_group`) VALUES
(1, 'karyawan.index', 'web', '2024-03-14 09:46:35', '2024-03-14 09:46:35', 1),
(2, 'karyawan.create', 'web', '2024-03-14 09:46:44', '2024-03-14 09:46:44', 1),
(3, 'karyawan.edit', 'web', '2024-03-14 09:46:54', '2024-03-14 09:46:54', 1),
(4, 'karyawan.show', 'web', '2024-03-14 09:48:11', '2024-03-14 09:48:11', 1),
(5, 'karyawan.delete', 'web', '2024-03-14 09:48:18', '2024-03-14 09:48:18', 1),
(6, 'departemen.index', 'web', '2024-03-14 09:56:41', '2024-03-14 09:56:41', 2),
(7, 'departemen.create', 'web', '2024-03-14 09:57:08', '2024-03-14 09:57:08', 2),
(8, 'departemen.edit', 'web', '2024-03-14 09:57:16', '2024-03-14 09:57:16', 2),
(9, 'departemen.delete', 'web', '2024-03-14 09:57:32', '2024-03-14 09:57:32', 2),
(10, 'cabang.index', 'web', '2024-03-14 10:12:07', '2024-03-14 10:12:07', 3),
(11, 'cabang.create', 'web', '2024-03-14 10:12:15', '2024-03-14 10:12:15', 3),
(12, 'cabang.edit', 'web', '2024-03-14 10:12:25', '2024-03-14 10:12:25', 3),
(13, 'cabang.delete', 'web', '2024-03-14 10:12:41', '2024-03-14 10:12:41', 3),
(14, 'cuti.index', 'web', '2024-03-14 10:15:53', '2024-03-14 10:15:53', 4),
(15, 'cuti.create', 'web', '2024-03-14 10:16:00', '2024-03-14 10:16:00', 4),
(16, 'cuti.edit', 'web', '2024-03-14 10:16:09', '2024-03-14 10:16:09', 4),
(17, 'cuti.delete', 'web', '2024-03-14 10:16:20', '2024-03-14 10:16:20', 4),
(18, 'presensi.index', 'web', '2024-03-14 10:22:37', '2025-01-22 14:15:52', 10),
(19, 'karyawan.lockunlocklocation', 'web', '2024-05-25 08:39:29', '2024-05-25 08:39:29', 1),
(20, 'karyawan.lockunlockjamkerja', 'web', '2024-05-25 08:39:40', '2024-05-25 08:39:40', 1),
(21, 'karyawan.setjamkerja', 'web', '2024-10-14 13:38:16', '2024-10-14 13:38:16', 1),
(22, 'jamkerja.index', 'web', '2024-12-01 14:41:55', '2024-12-01 14:41:55', 6),
(23, 'jamkerja.create', 'web', '2024-12-01 14:41:55', '2024-12-01 14:41:55', 6),
(24, 'jamkerja.edit', 'web', '2024-12-01 14:41:55', '2024-12-01 14:41:55', 6),
(25, 'jamkerja.show', 'web', '2024-12-01 14:41:55', '2024-12-01 14:41:55', 6),
(26, 'jamkerja.delete', 'web', '2024-12-01 14:41:55', '2024-12-01 14:41:55', 6),
(27, 'suratjalancabang.index', 'web', '2024-12-01 14:41:55', '2024-12-01 14:41:55', 6),
(28, 'harilibur.index', 'web', '2024-12-25 14:16:11', '2024-12-25 14:16:11', 7),
(29, 'harilibur.create', 'web', '2024-12-25 14:16:11', '2024-12-25 14:16:11', 7),
(30, 'harilibur.edit', 'web', '2024-12-25 14:16:11', '2024-12-25 14:16:11', 7),
(31, 'harilibur.show', 'web', '2024-12-25 14:16:11', '2024-12-25 14:16:11', 7),
(32, 'harilibur.delete', 'web', '2024-12-25 14:16:11', '2024-12-25 14:16:11', 7),
(33, 'harilibur.setharilibur', 'web', '2024-12-25 14:44:03', '2024-12-25 14:44:03', 7),
(34, 'users.index', 'web', '2025-01-21 08:02:01', '2025-01-21 08:02:01', 8),
(35, 'users.create', 'web', '2025-01-21 08:02:09', '2025-01-21 08:02:09', 8),
(36, 'users.edit', 'web', '2025-01-21 08:02:20', '2025-01-21 08:02:20', 8),
(37, 'users.delete', 'web', '2025-01-21 08:02:31', '2025-01-21 08:02:31', 8),
(38, 'presensi.create', 'web', '2025-01-22 14:14:08', '2025-01-22 14:14:08', 10),
(39, 'presensi.edit', 'web', '2025-01-22 14:14:08', '2025-01-22 14:14:08', 10),
(40, 'presensi.delete', 'web', '2025-01-22 14:14:08', '2025-01-22 14:14:08', 10),
(41, 'jamkerjabydept.index', 'web', '2025-01-22 15:42:39', '2025-01-22 15:42:39', 11),
(42, 'jamkerjabydept.create', 'web', '2025-01-22 15:42:39', '2025-01-22 15:42:39', 11),
(43, 'jamkerjabydept.edit', 'web', '2025-01-22 15:42:39', '2025-01-22 15:42:39', 11),
(44, 'jamkerjabydept.delete', 'web', '2025-01-22 15:42:39', '2025-01-22 15:42:39', 11),
(45, 'izinabsen.index', 'web', '2025-01-27 01:40:48', '2025-01-27 01:40:48', 12),
(46, 'izinabsen.create', 'web', '2025-01-27 01:40:48', '2025-01-27 01:40:48', 12),
(47, 'izinabsen.edit', 'web', '2025-01-27 01:40:48', '2025-01-27 01:40:48', 12),
(48, 'izinabsen.delete', 'web', '2025-01-27 01:40:48', '2025-01-27 01:40:48', 12),
(49, 'izinsakit.index', 'web', '2025-01-29 14:10:31', '2025-01-29 14:10:31', 13),
(50, 'izinsakit.create', 'web', '2025-01-29 14:10:31', '2025-01-29 14:10:31', 13),
(51, 'izinsakit.edit', 'web', '2025-01-29 14:10:31', '2025-01-29 14:10:31', 13),
(52, 'izinsakit.delete', 'web', '2025-01-29 14:10:31', '2025-01-29 14:10:31', 13),
(53, 'izinsakit.approve', 'web', '2025-01-29 14:52:51', '2025-01-29 14:52:51', 13),
(54, 'izincuti.index', 'web', '2025-02-01 13:20:35', '2025-02-01 13:20:35', 14),
(55, 'izincuti.create', 'web', '2025-02-01 13:20:35', '2025-02-01 13:20:35', 14),
(56, 'izincuti.edit', 'web', '2025-02-01 13:20:35', '2025-02-01 13:20:35', 14),
(57, 'izincuti.delete', 'web', '2025-02-01 13:20:35', '2025-02-01 13:20:35', 14),
(58, 'izincuti.approve', 'web', '2025-02-01 13:20:35', '2025-02-01 13:20:35', 14),
(59, 'izinabsen.approve', 'web', '2025-02-01 15:46:19', '2025-02-01 15:46:19', 12),
(60, 'jabatan.index', 'web', '2025-03-01 14:27:48', '2025-03-01 14:27:48', 15),
(61, 'jabatan.create', 'web', '2025-03-01 14:27:48', '2025-03-01 14:27:48', 15),
(62, 'jabatan.edit', 'web', '2025-03-01 14:27:48', '2025-03-01 14:27:48', 15),
(63, 'jabatan.show', 'web', '2025-03-01 14:27:48', '2025-03-01 14:27:48', 15),
(64, 'jabatan.delete', 'web', '2025-03-01 14:27:48', '2025-03-01 14:27:48', 15),
(65, 'generalsetting.index', 'web', '2025-03-12 11:49:24', '2025-03-12 11:49:24', 16),
(66, 'generalsetting.create', 'web', '2025-03-12 11:49:24', '2025-03-12 11:49:24', 16),
(67, 'generalsetting.edit', 'web', '2025-03-12 11:49:24', '2025-03-12 11:49:24', 16),
(68, 'generalsetting.show', 'web', '2025-03-12 11:49:24', '2025-03-12 11:49:24', 16),
(69, 'generalsetting.delete', 'web', '2025-03-12 11:49:24', '2025-03-12 11:49:24', 16),
(70, 'laporan.presensi', 'web', '2025-03-12 17:36:30', '2025-03-12 17:36:30', 17),
(71, 'wagateway.index', 'web', '2025-05-19 13:11:48', '2025-05-19 13:11:48', 18),
(72, 'gajipokok.index', 'web', '2025-05-28 09:08:43', '2025-05-28 09:08:43', 19),
(73, 'gajipokok.create', 'web', '2025-05-28 09:08:43', '2025-05-28 09:08:43', 19),
(74, 'gajipokok.edit', 'web', '2025-05-28 09:08:43', '2025-05-28 09:08:43', 19),
(75, 'gajipokok.show', 'web', '2025-05-28 09:08:43', '2025-05-28 09:08:43', 19),
(76, 'gajipokok.delete', 'web', '2025-05-28 09:08:43', '2025-05-28 09:08:43', 19),
(77, 'jenistunjangan.index', 'web', '2025-05-29 07:48:28', '2025-05-29 07:48:28', 20),
(78, 'jenistunjangan.create', 'web', '2025-05-29 07:48:28', '2025-05-29 07:48:28', 20),
(79, 'jenistunjangan.edit', 'web', '2025-05-29 07:48:28', '2025-05-29 07:48:28', 20),
(80, 'jenistunjangan.show', 'web', '2025-05-29 07:48:28', '2025-05-29 07:48:28', 20),
(81, 'jenistunjangan.delete', 'web', '2025-05-29 07:48:28', '2025-05-29 07:48:28', 20),
(82, 'tunjangan.index', 'web', '2025-05-30 08:47:12', '2025-05-30 08:47:12', 21),
(83, 'tunjangan.create', 'web', '2025-05-30 08:47:12', '2025-05-30 08:47:12', 21),
(84, 'tunjangan.edit', 'web', '2025-05-30 08:47:12', '2025-05-30 08:47:12', 21),
(85, 'tunjangan.show', 'web', '2025-05-30 08:47:12', '2025-05-30 08:47:12', 21),
(86, 'tunjangan.delete', 'web', '2025-05-30 08:47:12', '2025-05-30 08:47:12', 21),
(87, 'bpjskesehatan.index', 'web', '2025-06-06 06:20:52', '2025-06-06 06:20:52', 22),
(88, 'bpjskesehatan.create', 'web', '2025-06-06 06:20:52', '2025-06-06 06:20:52', 22),
(89, 'bpjskesehatan.edit', 'web', '2025-06-06 06:20:52', '2025-06-06 06:20:52', 22),
(90, 'bpjskesehatan.show', 'web', '2025-06-06 06:20:52', '2025-06-06 06:20:52', 22),
(91, 'bpjskesehatan.delete', 'web', '2025-06-06 06:20:52', '2025-06-06 06:20:52', 22),
(92, 'bpjstenagakerja.index', 'web', '2025-06-06 07:48:32', '2025-06-06 07:48:32', 23),
(93, 'bpjstenagakerja.create', 'web', '2025-06-06 07:48:32', '2025-06-06 07:48:32', 23),
(94, 'bpjstenagakerja.edit', 'web', '2025-06-06 07:48:32', '2025-06-06 07:48:32', 23),
(95, 'bpjstenagakerja.show', 'web', '2025-06-06 07:48:32', '2025-06-06 07:48:32', 23),
(96, 'bpjstenagakerja.delete', 'web', '2025-06-06 07:48:32', '2025-06-06 07:48:32', 23),
(97, 'penyesuaiangaji.index', 'web', '2025-06-08 07:15:37', '2025-06-08 07:15:37', 24),
(98, 'penyesuaiangaji.create', 'web', '2025-06-08 07:15:37', '2025-06-08 07:15:37', 24),
(99, 'penyesuaiangaji.edit', 'web', '2025-06-08 07:15:37', '2025-06-08 07:15:37', 24),
(100, 'penyesuaiangaji.show', 'web', '2025-06-08 07:15:37', '2025-06-08 07:15:37', 24),
(101, 'penyesuaiangaji.delete', 'web', '2025-06-08 07:15:37', '2025-06-08 07:15:37', 24);

-- --------------------------------------------------------

--
-- Table structure for table `permission_groups`
--

CREATE TABLE `permission_groups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `permission_groups`
--

INSERT INTO `permission_groups` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Karyawan', '2024-03-14 09:46:22', '2024-03-14 09:46:22'),
(2, 'Departemen', '2024-03-14 09:55:53', '2024-03-14 09:55:53'),
(3, 'Cabang', '2024-03-14 10:09:23', '2024-03-14 10:09:23'),
(4, 'Cuti', '2024-03-14 10:15:40', '2024-03-14 10:15:40'),
(5, 'Presensi', '2024-03-14 10:22:00', '2024-03-14 10:22:00'),
(6, 'Jam Kerja', '2024-12-01 14:41:55', '2024-12-01 14:41:55'),
(7, 'Haril Libur', '2024-12-25 14:16:11', '2024-12-25 14:16:11'),
(8, 'User', '2025-01-21 08:01:51', '2025-01-21 08:01:51'),
(10, 'Presensi', '2025-01-22 14:14:08', '2025-01-22 14:14:08'),
(11, 'Jam Kerja Departemen', '2025-01-22 15:42:39', '2025-01-22 15:42:39'),
(12, 'Izin Absen', '2025-01-27 01:40:47', '2025-01-27 01:40:47'),
(13, 'Izin Sakit', '2025-01-29 14:10:31', '2025-01-29 14:10:31'),
(14, 'Izin Cuti', '2025-02-01 13:20:35', '2025-02-01 13:20:35'),
(15, 'Jabatan', '2025-03-01 14:27:48', '2025-03-01 14:27:48'),
(16, 'General Setting', '2025-03-12 11:49:24', '2025-03-12 11:49:24'),
(17, 'Laporan', '2025-03-12 17:36:30', '2025-03-12 17:36:30'),
(18, 'WA Gateway', '2025-05-19 13:11:48', '2025-05-19 13:11:48'),
(19, 'Gaji Pokok', '2025-05-28 09:08:43', '2025-05-28 09:08:43'),
(20, 'Jenis Tunjangan', '2025-05-29 07:48:28', '2025-05-29 07:48:28'),
(21, 'Tunjangan', '2025-05-30 08:47:12', '2025-05-30 08:47:12'),
(22, 'Bpjs Kesehatan', '2025-06-06 06:20:52', '2025-06-06 06:20:52'),
(23, 'Bpjs Tenaga Kerja', '2025-06-06 07:48:31', '2025-06-06 07:48:31'),
(24, 'Penyesuaian Gaji', '2025-06-08 07:15:37', '2025-06-08 07:15:37');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `presensi`
--

CREATE TABLE `presensi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nik` char(9) NOT NULL,
  `tanggal` date NOT NULL,
  `jam_in` datetime DEFAULT NULL,
  `jam_out` datetime DEFAULT NULL,
  `foto_in` varchar(255) DEFAULT NULL,
  `foto_out` varchar(255) DEFAULT NULL,
  `lokasi_in` varchar(255) DEFAULT NULL,
  `lokasi_out` varchar(255) DEFAULT NULL,
  `kode_jam_kerja` char(4) NOT NULL,
  `status` char(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `presensi`
--

INSERT INTO `presensi` (`id`, `nik`, `tanggal`, `jam_in`, `jam_out`, `foto_in`, `foto_out`, `lokasi_in`, `lokasi_out`, `kode_jam_kerja`, `status`, `created_at`, `updated_at`) VALUES
(69, '80.01.223', '2025-07-07', '2025-07-07 07:20:00', '2025-07-07 15:31:00', '80.01.223-2025-07-07-in.png', NULL, '-8.2088634,113.1158804', NULL, '0107', 'h', '2025-07-07 00:50:20', '2025-07-07 00:50:20'),
(70, '80.01.221', '2025-07-07', '2025-07-07 07:20:00', '2025-07-07 15:31:00', '80.01.221-2025-07-07-in.png', NULL, '-8.2088779,113.1158872', NULL, '0107', 'h', '2025-07-07 01:02:28', '2025-07-07 01:02:28'),
(71, '80.01.202', '2025-07-07', '2025-07-07 07:25:00', '2025-07-08 15:46:15', '80.01.222-2025-07-07-in.png', NULL, '-8.2088736,113.1158906', NULL, '0107', 'h', '2025-07-07 01:02:56', '2025-07-07 01:02:56'),
(73, '80.01.223', '2025-07-08', '2025-07-08 07:27:00', '2025-07-08 15:46:15', '80.01.223-2025-07-08-in.png', NULL, '-8.2088695,113.1158948', NULL, '0107', 'h', '2025-07-08 00:27:49', '2025-07-08 00:27:49'),
(74, '80.01.223', '2025-07-09', '2025-07-09 07:45:00', '2025-07-09 15:48:00', '80.01.223-2025-07-09-in.png', '80.01.223-2025-07-09-out.png', '-8.2088675,113.1158793', '-8.2088668,113.115892', '0107', 'h', '2025-07-09 00:45:09', '2025-07-09 08:48:28'),
(75, '80.01.223', '2025-07-10', '2025-07-10 07:00:00', '2025-07-10 15:32:00', '80.01.223-2025-07-10-in.png', '80.01.223-2025-07-10-out.png', '-8.208864,113.115887', '-8.208384,113.1085824', '0107', 'h', '2025-07-10 00:00:21', '2025-07-10 08:32:47'),
(76, '80.01.202', '2025-07-10', NULL, '2025-07-10 15:33:00', NULL, '80.01.222-2025-07-10-out.png', NULL, '-8.208384,113.1085824', '0107', 'h', '2025-07-10 08:33:38', '2025-07-10 08:33:38'),
(77, '80.01.223', '2025-07-11', '2025-07-11 06:23:00', NULL, '80.01.223-2025-07-11-in.png', NULL, '-8.2088643,113.1158868', NULL, '0987', 'h', '2025-07-10 23:23:53', '2025-07-10 23:23:53'),
(78, '80.01.229', '2025-07-14', '2025-07-14 07:01:00', '2025-07-14 13:54:00', '80.01.229-2025-07-14-in.png', '80.01.229-2025-07-14-out.png', '-8.2085758,113.1158865', '-8.208575,113.1158067', '0107', 'h', '2025-07-14 00:01:59', '2025-07-14 06:54:06'),
(79, '80.01.223', '2025-07-14', '2025-07-14 07:05:00', '2025-07-14 15:33:00', '80.01.223-2025-07-14-in.png', '80.01.223-2025-07-14-out.png', '-8.2088732,113.1158916', '-8.208868,113.115885', '0107', 'h', '2025-07-14 00:05:49', '2025-07-14 08:33:31'),
(80, '80.01.224', '2025-07-14', '2025-07-14 07:24:00', '2025-07-14 13:30:00', '80.01.224-2025-07-14-in.png', NULL, '-8.2088003,113.1157694', NULL, '0107', 'h', '2025-07-14 00:24:11', '2025-07-14 07:18:40'),
(81, '80.01.202', '2025-07-14', '2025-07-14 07:24:00', NULL, '80.01.222-2025-07-14-in.png', NULL, '-8.2088679,113.1158766', NULL, '0107', 'h', '2025-07-14 00:24:48', '2025-07-14 00:24:48'),
(82, '80.01.225', '2025-07-14', '2025-07-14 07:25:00', '2025-07-14 14:58:00', '80.01.225-2025-07-14-in.png', NULL, '-8.2086177,113.1155174', NULL, '0107', 'h', '2025-07-14 00:31:11', '2025-07-14 07:58:37'),
(83, '80.01.221', '2025-07-14', '2025-07-14 07:33:00', '2025-07-14 14:09:00', '80.01.221-2025-07-14-in.png', '80.01.221-2025-07-14-out.png', '-8.2086876,113.1158734', '-8.2086461,113.115852', '0107', 'h', '2025-07-14 00:33:22', '2025-07-14 07:09:09'),
(84, '80.01.220', '2025-07-14', '2025-07-14 07:41:00', NULL, '80.01.220-2025-07-14-in.png', NULL, '-8.2085959,113.115743', NULL, '0107', 'h', '2025-07-14 00:41:51', '2025-07-14 00:41:51'),
(85, '8001331', '2025-07-14', NULL, '2025-07-14 15:35:00', NULL, '8001331-2025-07-14-out.png', NULL, '-8.20876280995297,113.11593628631447', 'MNGN', 'h', '2025-07-14 08:35:30', '2025-07-14 08:35:30'),
(86, '80.01.229', '2025-07-15', '2025-07-15 06:56:00', '2025-07-15 13:30:00', '80.01.229-2025-07-15-in.png', NULL, '-8.2085861,113.1158908', NULL, '0107', 'h', '2025-07-14 23:56:47', '2025-07-15 07:27:56'),
(87, '80.01.224', '2025-07-15', '2025-07-15 07:01:00', '2025-07-15 13:32:00', '80.01.224-2025-07-15-in.png', '80.01.224-2025-07-15-out.png', '-8.2087899,113.1159675', '-8.2088103,113.1157876', '0107', 'h', '2025-07-15 00:01:32', '2025-07-15 06:32:25'),
(88, '80.01.220', '2025-07-15', '2025-07-15 07:20:00', '2025-07-15 15:37:00', '80.01.220-2025-07-15-in.png', '80.01.220-2025-07-15-out.png', '-8.2085381,113.1155361', '-8.208462,113.1156402', '0107', 'h', '2025-07-15 00:20:30', '2025-07-15 08:37:23'),
(89, '80.01.221', '2025-07-15', '2025-07-15 07:25:00', '2025-07-15 13:47:00', '80.01.221-2025-07-15-in.png', '80.01.221-2025-07-15-out.png', '-8.2086048,113.1157741', '-8.2086905,113.1159202', 'ATLM', 'h', '2025-07-15 00:25:08', '2025-07-15 06:47:53'),
(90, '80.01.223', '2025-07-15', '2025-07-15 07:26:00', '2025-07-15 15:30:00', '80.01.223-2025-07-15-in.png', '80.01.223-2025-07-15-out.png', '-8.2088757,113.1158952', '-8.208878399328842,113.11584942086664', '0107', 'h', '2025-07-15 00:26:08', '2025-07-15 08:30:25'),
(91, '80.01.225', '2025-07-15', '2025-07-15 07:29:00', '2025-07-15 14:34:00', '80.01.225-2025-07-15-in.png', '80.01.225-2025-07-15-out.png', '-8.2086183,113.1155226', '-8.2086173,113.1155272', 'ATEM', 'h', '2025-07-15 00:29:30', '2025-07-15 07:34:53'),
(92, '8001331', '2025-07-15', '2025-07-15 07:30:00', '2025-07-15 15:30:00', NULL, NULL, NULL, NULL, 'MNGN', 'h', '2025-07-15 00:45:02', '2025-07-15 08:32:38'),
(93, '8001230', '2025-07-15', NULL, NULL, NULL, NULL, NULL, NULL, '0107', 'h', '2025-07-15 07:20:21', '2025-07-15 07:59:16'),
(94, '80.01.227', '2025-07-15', '2025-07-15 13:25:00', '2025-07-15 19:35:00', NULL, '80.01.227-2025-07-15-out.png', NULL, '-8.2088079,113.1157818', 'SFSR', 'h', '2025-07-15 08:00:00', '2025-07-15 12:35:02'),
(95, '80.01.202', '2025-07-15', '2025-07-15 07:20:00', '2025-07-15 15:30:00', NULL, NULL, NULL, NULL, '0107', 'h', '2025-07-15 08:02:04', '2025-07-15 08:31:50'),
(96, '80.01.229', '2025-07-16', '2025-07-16 07:11:00', '2025-07-16 14:15:00', '80.01.229-2025-07-16-in.png', '80.01.229-2025-07-16-out.png', '-8.2085968,113.1158965', '-8.2084745,113.1156621', '0107', 'h', '2025-07-16 00:11:22', '2025-07-16 07:15:36'),
(97, '80.01.225', '2025-07-16', '2025-07-16 07:13:00', '2025-07-16 14:53:00', '80.01.225-2025-07-16-in.png', '80.01.225-2025-07-16-out.png', '-8.2086143,113.11552', '-8.2086177,113.1155254', 'ATEM', 'h', '2025-07-16 00:13:47', '2025-07-16 07:53:00'),
(98, '80.01.220', '2025-07-16', '2025-07-16 07:19:00', '2025-07-16 15:35:00', '80.01.220-2025-07-16-in.png', '80.01.220-2025-07-16-out.png', '-8.2084827,113.115475', '-8.2085847,113.1158145', '0107', 'h', '2025-07-16 00:19:54', '2025-07-16 08:35:14'),
(99, '80.01.221', '2025-07-16', '2025-07-16 07:24:00', '2025-07-16 13:40:00', '80.01.221-2025-07-16-in.png', '80.01.221-2025-07-16-out.png', '-8.2087256,113.1159624', '-8.2086109,113.1158125', 'ATLM', 'h', '2025-07-16 00:24:33', '2025-07-16 06:40:56'),
(100, '80.01.224', '2025-07-16', '2025-07-16 07:27:00', '2025-07-16 14:13:00', '80.01.224-2025-07-16-in.png', '80.01.224-2025-07-16-out.png', '-8.2088089,113.1157817', '-8.2084618,113.115651', '0107', 'h', '2025-07-16 00:27:59', '2025-07-16 07:13:58'),
(101, '80.01.223', '2025-07-16', '2025-07-16 07:28:00', '2025-07-16 15:31:00', '80.01.223-2025-07-16-in.png', '80.01.223-2025-07-16-out.png', '-8.208595572874168,113.11558464870176', '-8.208977773369684,113.1159403369876', '0107', 'h', '2025-07-16 00:28:11', '2025-07-16 08:31:01'),
(102, '8001331', '2025-07-16', '2025-07-16 07:20:00', NULL, NULL, NULL, NULL, NULL, '0107', 'h', '2025-07-16 00:55:33', '2025-07-16 00:55:33'),
(103, '80.01.202', '2025-07-16', '2025-07-16 07:20:00', NULL, '80.01.202-2025-07-16-in.png', NULL, '-8.2089264,113.1158077', NULL, '0107', 'h', '2025-07-16 01:20:20', '2025-07-16 01:20:20'),
(104, '80.01.229', '2025-07-17', '2025-07-17 06:57:00', '2025-07-17 13:35:00', '80.01.229-2025-07-17-in.png', '80.01.229-2025-07-17-out.png', '-8.2085745,113.1158279', '-8.2087224,113.1159643', '0107', 'h', '2025-07-16 23:57:35', '2025-07-17 06:35:53'),
(105, '8001230', '2025-07-17', '2025-07-17 06:58:00', NULL, '8001230-2025-07-17-in.png', NULL, '-8.2086026,113.1157996', NULL, '0107', 'h', '2025-07-16 23:58:50', '2025-07-16 23:58:50'),
(106, '80.01.220', '2025-07-17', '2025-07-17 07:09:00', NULL, '80.01.220-2025-07-17-in.png', NULL, '-8.2084758,113.1154805', NULL, '0107', 'h', '2025-07-17 00:09:03', '2025-07-17 00:09:03'),
(107, '80.01.226', '2025-07-17', '2025-07-17 07:22:00', NULL, '80.01.226-2025-07-17-in.png', NULL, '-8.208631,113.1160149', NULL, '0107', 'h', '2025-07-17 00:22:50', '2025-07-17 00:22:50'),
(108, '80.01.221', '2025-07-17', '2025-07-17 07:24:00', '2025-07-17 13:32:00', '80.01.221-2025-07-17-in.png', '80.01.221-2025-07-17-out.png', '-8.2087298,113.1158753', '-8.2086085,113.1157383', 'ATLM', 'h', '2025-07-17 00:24:55', '2025-07-17 06:32:37'),
(109, '80.01.224', '2025-07-17', '2025-07-17 07:25:00', '2025-07-17 13:40:00', '80.01.224-2025-07-17-in.png', '80.01.224-2025-07-17-out.png', '-8.2088076,113.1157762', '-8.2088098,113.1157866', '0107', 'h', '2025-07-17 00:25:51', '2025-07-17 06:40:49'),
(110, '80.01.225', '2025-07-17', '2025-07-17 07:29:00', '2025-07-17 14:40:00', '80.01.225-2025-07-17-in.png', '80.01.225-2025-07-17-out.png', '-8.2086142,113.1155159', '-8.2086168,113.1155215', 'ATEM', 'h', '2025-07-17 00:29:04', '2025-07-17 07:40:24'),
(111, '80.01.223', '2025-07-17', '2025-07-17 07:29:00', '2025-07-17 15:30:00', '80.01.223-2025-07-17-in.png', '80.01.223-2025-07-17-out.png', '-8.208605488473452,113.11568646069911', '-8.208879882630372,113.11594512424142', '0107', 'h', '2025-07-17 00:29:59', '2025-07-17 08:30:33'),
(112, '80.08.232', '2025-07-17', '2025-07-17 07:30:00', '2025-07-17 14:07:00', '80.08.232-2025-07-17-in.png', '80.08.232-2025-07-17-out.png', '-8.2085807,113.1159162', '-8.2088869,113.115824', 'ATLM', 'h', '2025-07-17 00:30:41', '2025-07-17 07:07:16'),
(113, '80.01.234', '2025-07-17', '2025-07-17 07:37:00', '2025-07-17 13:43:00', '8001234-2025-07-17-in.png', '8001234-2025-07-17-out.png', '-8.2088107,113.1157845', '-8.2088098,113.1157866', 'ATLM', 'h', '2025-07-17 00:37:30', '2025-07-17 06:43:31'),
(114, '80.01.202', '2025-07-17', '2025-07-17 07:38:00', '2025-07-17 15:31:00', '80.01.202-2025-07-17-in.png', '80.01.202-2025-07-17-out.png', '-8.2088745,113.1158625', '-8.2088835,113.1158697', '0107', 'h', '2025-07-17 00:38:34', '2025-07-17 08:31:38'),
(115, '8001331', '2025-07-17', '2025-07-17 07:25:00', NULL, NULL, NULL, NULL, NULL, 'MNGN', 'h', '2025-07-17 01:34:05', '2025-07-17 01:34:05'),
(116, '80.01.227', '2025-07-17', '2025-07-17 13:40:00', '2025-07-17 19:36:00', '80.01.227-2025-07-17-in.png', '80.01.227-2025-07-17-out.png', '-8.208819,113.1157936', '-8.208726,113.1158969', 'SFSR', 'h', '2025-07-17 06:40:53', '2025-07-17 12:36:13'),
(117, '80.08.233', '2025-07-17', '2025-07-17 13:41:00', '2025-07-17 19:31:00', '80.08.233-2025-07-17-in.png', '80.08.233-2025-07-17-out.png', '-8.2087548,113.1159598', '-8.2088574,113.1158164', 'SFSR', 'h', '2025-07-17 06:41:43', '2025-07-17 12:31:57'),
(118, '80.01.202', '2025-07-18', '2025-07-18 06:14:00', '2025-07-18 15:00:00', '80.01.202-2025-07-18-in.png', '80.01.202-2025-07-18-out.png', '-8.2088869,113.1158639', '-8.2088702,113.1158627', '0987', 'h', '2025-07-17 23:14:40', '2025-07-18 08:00:58'),
(119, '80.01.225', '2025-07-18', '2025-07-18 06:16:00', '2025-07-18 15:30:00', '80.01.225-2025-07-18-in.png', NULL, '-8.2086157,113.1155223', NULL, 'JUMA', 'h', '2025-07-17 23:16:25', '2025-07-18 08:32:13'),
(120, '80.01.220', '2025-07-18', '2025-07-18 06:56:00', NULL, '80.01.220-2025-07-18-in.png', NULL, '-8.2084936,113.1156005', NULL, '0987', 'h', '2025-07-17 23:56:55', '2025-07-17 23:56:55'),
(121, '80.08.232', '2025-07-18', '2025-07-18 06:57:00', '2025-07-18 13:42:00', '80.08.232-2025-07-18-in.png', '80.08.232-2025-07-18-out.png', '-8.2086011,113.1159249', '-8.2085734,113.1158713', 'SFPG', 'h', '2025-07-17 23:57:14', '2025-07-18 06:42:20'),
(122, '80.01.229', '2025-07-18', '2025-07-18 06:57:00', '2025-07-18 14:38:00', '80.01.229-2025-07-18-in.png', '80.01.229-2025-07-18-out.png', '-8.208583,113.1159075', '-8.2085898,113.1158204', '0987', 'h', '2025-07-17 23:57:59', '2025-07-18 07:38:15'),
(123, '80.01.223', '2025-07-18', '2025-07-18 07:00:00', '2025-07-18 15:02:00', '80.01.223-2025-07-18-in.png', '80.01.223-2025-07-18-out.png', '-8.208556995724258,113.11559499617935', '-8.208857225808014,113.11592306608146', '0987', 'h', '2025-07-18 00:00:20', '2025-07-18 08:02:07'),
(124, '8001331', '2025-07-18', '2025-07-18 06:05:00', '2025-07-18 16:41:00', NULL, '8001331-2025-07-18-out.png', NULL, '-8.208812159733306,113.11596308263657', '0987', 'h', '2025-07-18 00:05:13', '2025-07-18 09:41:38'),
(125, '80.01.221', '2025-07-18', '2025-07-18 07:22:00', '2025-07-18 13:38:00', '80.01.221-2025-07-18-in.png', '80.01.221-2025-07-18-out.png', '-8.2087342,113.1159599', '-8.2086378,113.1158583', 'ATLM', 'h', '2025-07-18 00:22:44', '2025-07-18 06:38:36'),
(126, '80.01.234', '2025-07-18', '2025-07-18 07:28:00', '2025-07-18 13:36:00', '8001234-2025-07-18-in.png', '8001234-2025-07-18-out.png', '-8.2088025,113.1157823', '-8.208757371867048,113.11574679655783', 'SFPG', 'h', '2025-07-18 00:28:39', '2025-07-18 06:43:23'),
(127, '80.08.233', '2025-07-18', '2025-07-18 07:48:00', '2025-07-18 13:31:00', '80.08.233-2025-07-18-in.png', '80.08.233-2025-07-18-out.png', '-8.2088029,113.1157884', '-8.2088234,113.1157982', 'SFPG', 'h', '2025-07-18 00:48:05', '2025-07-18 06:31:07'),
(128, '80.01.224', '2025-07-18', '2025-07-18 06:30:00', '2025-07-18 13:36:00', NULL, '80.01.224-2025-07-18-out.png', NULL, '-8.2088107,113.1157792', 'SFPG', 'h', '2025-07-18 01:49:05', '2025-07-18 06:36:15'),
(129, '80.01.227', '2025-07-18', '2025-07-18 13:34:00', '2025-07-18 19:31:00', '80.01.227-2025-07-18-in.png', '80.01.227-2025-07-18-out.png', '-8.2088043,113.1157834', '-8.2087435,113.1159016', 'SFSR', 'h', '2025-07-18 06:34:48', '2025-07-18 12:31:33'),
(130, '8001335', '2025-07-18', '2025-07-18 13:40:00', '2025-07-18 19:33:00', '8001335-2025-07-18-in.png', '8001335-2025-07-18-out.png', '-8.2088141,113.1158236', '-8.2088246,113.1157952', 'SFSR', 'h', '2025-07-18 06:40:32', '2025-07-18 12:33:17'),
(131, '80.01.225', '2025-07-19', '2025-07-19 07:09:00', '2025-07-19 13:40:00', '80.01.225-2025-07-19-in.png', '80.01.225-2025-07-19-out.png', '-8.2086173,113.1155234', '-8.2086032,113.1154933', 'SFPG', 'h', '2025-07-19 00:09:57', '2025-07-19 06:40:13'),
(132, '80.08.232', '2025-07-19', '2025-07-19 07:10:00', '2025-07-19 13:33:00', '80.08.232-2025-07-19-in.png', '80.08.232-2025-07-19-out.png', '-8.2085817,113.1159005', '-8.2085922,113.1159169', 'SFPG', 'h', '2025-07-19 00:10:43', '2025-07-19 06:33:22'),
(133, '80.01.234', '2025-07-19', '2025-07-19 07:13:00', '2025-07-19 13:38:00', '8001234-2025-07-19-in.png', '8001234-2025-07-19-out.png', '-8.208759771884576,113.11574910686865', '-8.208778043671053,113.11576147622121', 'SFPG', 'h', '2025-07-19 00:13:56', '2025-07-19 06:38:33'),
(134, '80.01.221', '2025-07-19', '2025-07-19 07:23:00', '2025-07-19 13:57:00', '80.01.221-2025-07-19-in.png', '80.01.221-2025-07-19-out.png', '-8.2086986,113.1159193', '-8.2086102,113.1158029', 'ATLM', 'h', '2025-07-19 00:23:06', '2025-07-19 06:57:33'),
(135, '80.01.229', '2025-07-19', '2025-07-19 07:23:00', '2025-07-19 13:32:00', '80.01.229-2025-07-19-in.png', '80.01.229-2025-07-19-out.png', '-8.2085856,113.1159022', '-8.2085922,113.1159169', 'SFPG', 'h', '2025-07-19 00:23:17', '2025-07-19 06:32:02'),
(136, '80.01.224', '2025-07-19', '2025-07-19 07:32:00', '2025-07-19 13:43:00', '80.01.224-2025-07-19-in.png', '80.01.224-2025-07-19-out.png', '-8.2087955,113.1157873', '-8.2085597,113.1157425', 'SFPG', 'h', '2025-07-19 00:32:08', '2025-07-19 06:43:25'),
(137, '80.08.233', '2025-07-19', '2025-07-19 08:21:00', '2025-07-19 13:32:00', '80.08.233-2025-07-19-in.png', '80.08.233-2025-07-19-out.png', '-8.2088169,113.1157867', '-8.2088022,113.1157849', 'SFPG', 'h', '2025-07-19 01:21:41', '2025-07-19 06:32:31'),
(138, '80.01.227', '2025-07-19', '2025-07-19 13:38:00', '2025-07-19 19:40:00', '80.01.227-2025-07-19-in.png', '80.01.227-2025-07-19-out.png', '-8.208807,113.115803', '-8.2088044,113.1157828', 'SFSR', 'h', '2025-07-19 06:38:44', '2025-07-19 12:40:49'),
(139, '80.01.227', '2025-07-20', '2025-07-20 13:19:00', '2025-07-20 19:36:00', '80.01.227-2025-07-20-in.png', '80.01.227-2025-07-20-out.png', '-8.2088407,113.1158024', '-8.2088172,113.1157763', 'SFSR', 'h', '2025-07-20 06:19:43', '2025-07-20 12:36:12'),
(140, '8001335', '2025-07-20', '2025-07-20 13:29:00', '2025-07-20 19:38:00', '8001335-2025-07-20-in.png', '8001335-2025-07-20-out.png', '-8.2088209,113.1158489', '-8.2088113,113.1157757', 'SFSR', 'h', '2025-07-20 06:29:08', '2025-07-20 12:38:59'),
(141, '80.08.232', '2025-07-21', '2025-07-21 06:57:00', '2025-07-21 14:03:00', '80.08.232-2025-07-21-in.png', '80.08.232-2025-07-21-out.png', '-8.208584,113.1158988', '-8.2085898,113.1158946', 'ATLM', 'h', '2025-07-20 23:57:09', '2025-07-21 07:03:18'),
(142, '80.01.229', '2025-07-21', '2025-07-21 06:57:00', '2025-07-21 14:02:00', '80.01.229-2025-07-21-in.png', '80.01.229-2025-07-21-out.png', '-8.2085793,113.1158843', '-8.208587,113.1158412', 'SFPG', 'h', '2025-07-20 23:57:57', '2025-07-21 07:02:30'),
(143, '80.01.220', '2025-07-21', '2025-07-21 07:05:00', '2025-07-21 15:34:00', '80.01.220-2025-07-21-in.png', '80.01.220-2025-07-21-out.png', '-8.2085281,113.1155585', '-8.2085195,113.1155308', '0107', 'h', '2025-07-21 00:05:21', '2025-07-21 08:34:47'),
(144, '80.01.234', '2025-07-21', '2025-07-21 07:23:00', '2025-07-21 13:30:00', '8001234-2025-07-21-in.png', NULL, '-8.208771349770085,113.11575502780029', NULL, 'SFPG', 'h', '2025-07-21 00:23:56', '2025-07-21 08:23:08'),
(145, '80.01.221', '2025-07-21', '2025-07-21 07:24:00', '2025-07-21 13:39:00', '80.01.221-2025-07-21-in.png', '80.01.221-2025-07-21-out.png', '-8.2086391,113.1158498', '-8.2087746,113.1159614', 'ATLM', 'h', '2025-07-21 00:24:09', '2025-07-21 06:39:26'),
(146, '80.01.223', '2025-07-21', '2025-07-21 07:24:00', '2025-07-21 15:31:00', '80.01.223-2025-07-21-in.png', '80.01.223-2025-07-21-out.png', '-8.208912572480045,113.11582543740035', '-8.208909425838685,113.11586523940478', '0107', 'h', '2025-07-21 00:24:25', '2025-07-21 08:31:03'),
(147, '80.01.225', '2025-07-21', '2025-07-21 07:26:00', '2025-07-21 15:24:00', '80.01.225-2025-07-21-in.png', '80.01.225-2025-07-21-out.png', '-8.2085589,113.1155633', '-8.2086283,113.11532', 'ATEM', 'h', '2025-07-21 00:26:34', '2025-07-21 08:24:59'),
(148, '80.01.224', '2025-07-21', '2025-07-21 07:28:00', '2025-07-21 13:39:00', '80.01.224-2025-07-21-in.png', '80.01.224-2025-07-21-out.png', '-8.208725,113.1158944', '-8.2087951,113.1157751', '0107', 'h', '2025-07-21 00:28:09', '2025-07-21 06:39:25'),
(149, '80.01.202', '2025-07-21', '2025-07-21 07:31:00', '2025-07-21 15:39:00', '80.01.202-2025-07-21-in.png', '80.01.202-2025-07-21-out.png', '-8.2084433,113.1156775', '-8.2084238,113.1156753', '0107', 'h', '2025-07-21 00:31:39', '2025-07-21 08:39:44'),
(150, '80.08.233', '2025-07-21', '2025-07-21 07:33:00', '2025-07-21 20:50:00', '80.08.233-2025-07-21-in.png', '80.08.233-2025-07-21-out.png', '-8.2088674,113.1158597', '-8.2090132,113.115886', 'SFPG', 'h', '2025-07-21 00:33:40', '2025-07-21 13:50:30'),
(151, '8001331', '2025-07-21', '2025-07-21 07:35:00', '2025-07-21 15:33:00', '8001331-2025-07-21-in.png', '8001331-2025-07-21-out.png', '-8.208838935199676,113.11582978859529', '-8.208801432841732,113.11597405950815', 'MNGN', 'h', '2025-07-21 00:35:10', '2025-07-21 08:33:10'),
(152, '80.01.227', '2025-07-21', '2025-07-21 13:19:00', '2025-07-21 19:43:00', '80.01.227-2025-07-21-in.png', '80.01.227-2025-07-21-out.png', '-8.2088048,113.115785', '-8.2088106,113.1157826', 'SFSR', 'h', '2025-07-21 06:19:10', '2025-07-21 12:43:21'),
(153, '8001230', '2025-07-21', '2025-07-21 13:21:00', '2025-07-21 19:51:00', '8001230-2025-07-21-in.png', '8001230-2025-07-21-out.png', '-8.2085544,113.1156276', '-8.2085745,113.1157269', 'SFSR', 'h', '2025-07-21 06:21:57', '2025-07-21 12:51:18'),
(154, '8001335', '2025-07-21', '2025-07-21 13:28:00', '2025-07-21 19:31:00', '8001335-2025-07-21-in.png', '8001335-2025-07-21-out.png', '-8.2090062,113.1158786', '-8.2088088,113.115775', 'SFSR', 'h', '2025-07-21 06:28:00', '2025-07-21 12:31:14'),
(155, '80.08.232', '2025-07-22', '2025-07-22 06:54:00', NULL, '80.08.232-2025-07-22-in.png', NULL, '-8.2085978,113.1157189', NULL, 'ATLM', 'h', '2025-07-21 23:54:16', '2025-07-21 23:54:16'),
(156, '80.01.229', '2025-07-22', '2025-07-22 06:55:00', '2025-07-22 13:30:00', '80.01.229-2025-07-22-in.png', NULL, '-8.208586,113.1159199', NULL, 'SFPG', 'h', '2025-07-21 23:55:05', '2025-07-22 15:03:17'),
(157, '80.01.220', '2025-07-22', '2025-07-22 07:06:00', NULL, '80.01.220-2025-07-22-in.png', NULL, '-8.2085435,113.1155168', NULL, '0107', 'h', '2025-07-22 00:06:18', '2025-07-22 00:06:18'),
(158, '80.01.225', '2025-07-22', '2025-07-22 07:09:00', '2025-07-22 16:00:00', '80.01.225-2025-07-22-in.png', NULL, '-8.2086093,113.115494', NULL, 'ATEM', 'h', '2025-07-22 00:09:03', '2025-07-22 10:16:25'),
(159, '80.01.234', '2025-07-22', '2025-07-22 07:17:00', '2025-07-22 13:50:00', '8001234-2025-07-22-in.png', '8001234-2025-07-22-out.png', '-8.208790707030438,113.11576816046872', '-8.208774616870311,113.11575492850125', 'SFPG', 'h', '2025-07-22 00:17:38', '2025-07-22 06:50:46'),
(160, '8001230', '2025-07-22', '2025-07-22 07:19:00', '2025-07-22 13:53:00', '8001230-2025-07-22-in.png', '8001230-2025-07-22-out.png', '-8.2085071,113.1155994', '-8.2086096,113.1156954', 'SFPG', 'h', '2025-07-22 00:19:20', '2025-07-22 06:53:15'),
(161, '80.01.224', '2025-07-22', '2025-07-22 07:22:00', '2025-07-22 13:50:00', '80.01.224-2025-07-22-in.png', '80.01.224-2025-07-22-out.png', '-8.2088054,113.1157753', '-8.2088122,113.1157798', '0107', 'h', '2025-07-22 00:22:40', '2025-07-22 06:50:37'),
(162, '80.01.221', '2025-07-22', '2025-07-22 07:25:00', '2025-07-22 13:43:00', '80.01.221-2025-07-22-in.png', '80.01.221-2025-07-22-out.png', '-8.2087022,113.1159359', '-8.2087473,113.1159824', 'ATLM', 'h', '2025-07-22 00:25:33', '2025-07-22 06:43:29'),
(163, '80.01.223', '2025-07-22', '2025-07-22 07:29:00', '2025-07-22 15:31:00', '80.01.223-2025-07-22-in.png', '80.01.223-2025-07-22-out.png', '-8.208960186256032,113.11584872898896', '-8.208813178367555,113.11592416380788', '0107', 'h', '2025-07-22 00:29:39', '2025-07-22 08:31:28'),
(164, '8001335', '2025-07-22', '2025-07-22 07:30:00', '2025-07-22 13:40:00', '8001335-2025-07-22-in.png', '8001335-2025-07-22-out.png', '-8.2088296,113.1157955', '-8.2088049,113.1157923', 'SFPG', 'h', '2025-07-22 00:30:19', '2025-07-22 06:40:29'),
(165, '80.01.202', '2025-07-22', '2025-07-22 07:31:00', NULL, '80.01.202-2025-07-22-in.png', NULL, '-8.2087362,113.1158684', NULL, '0107', 'h', '2025-07-22 00:31:04', '2025-07-22 00:31:04'),
(166, '8001331', '2025-07-22', '2025-07-22 07:34:00', '2025-07-22 15:37:00', '8001331-2025-07-22-in.png', '8001331-2025-07-22-out.png', '-8.20878063166323,113.11598335155333', '-8.208772074781612,113.11593532176092', 'MNGN', 'h', '2025-07-22 00:34:51', '2025-07-22 08:37:34'),
(167, '80.08.233', '2025-07-22', '2025-07-22 13:32:00', '2025-07-22 19:30:00', '80.08.233-2025-07-22-in.png', '80.08.233-2025-07-22-out.png', '-8.2088409,113.1158067', '-8.2088007,113.1157982', 'SFSR', 'h', '2025-07-22 06:32:58', '2025-07-22 12:30:55'),
(168, '80.01.229', '2025-07-23', '2025-07-23 06:54:00', '2025-07-23 14:06:00', '80.01.229-2025-07-23-in.png', '80.01.229-2025-07-23-out.png', '-8.2085842,113.1159228', '-8.2085787,113.1158722', 'SFPG', 'h', '2025-07-22 23:54:45', '2025-07-23 07:06:40'),
(169, '80.08.232', '2025-07-23', '2025-07-23 06:55:00', '2025-07-23 14:03:00', '80.08.232-2025-07-23-in.png', '80.08.232-2025-07-23-out.png', '-8.2085744,113.1158662', '-8.208556,113.1158183', 'ATLM', 'h', '2025-07-22 23:55:20', '2025-07-23 07:03:02'),
(170, '80.01.220', '2025-07-23', '2025-07-23 07:07:00', '2025-07-23 15:36:00', '80.01.220-2025-07-23-in.png', '80.01.220-2025-07-23-out.png', '-8.2085262,113.1155284', '-8.2085927,113.1155284', '0107', 'h', '2025-07-23 00:07:12', '2025-07-23 08:36:10'),
(171, '80.01.234', '2025-07-23', '2025-07-23 07:19:00', '2025-07-23 13:34:00', '8001234-2025-07-23-in.png', '8001234-2025-07-23-out.png', '-8.208771074807936,113.11575186668911', '-8.208731939669997,113.11570657895832', 'SFPG', 'h', '2025-07-23 00:19:08', '2025-07-23 06:34:18'),
(172, '80.01.221', '2025-07-23', '2025-07-23 07:22:00', '2025-07-23 13:33:00', '80.01.221-2025-07-23-in.png', '80.01.221-2025-07-23-out.png', '-8.2085935,113.1157833', '-8.2086596,113.1158861', 'ATLM', 'h', '2025-07-23 00:22:57', '2025-07-23 06:33:47'),
(173, '80.01.225', '2025-07-23', '2025-07-23 07:23:00', '2025-07-23 16:30:00', '80.01.225-2025-07-23-in.png', '80.01.225-2025-07-23-out.png', '-8.2086025,113.1155281', '-8.2086184,113.115519', 'ATEM', 'h', '2025-07-23 00:23:18', '2025-07-23 09:30:41'),
(174, '8001230', '2025-07-23', '2025-07-23 07:23:00', '2025-07-23 14:01:00', '8001230-2025-07-23-in.png', '8001230-2025-07-23-out.png', '-8.2085159,113.1156477', '-8.2084899,113.1156809', 'SFPG', 'h', '2025-07-23 00:23:55', '2025-07-23 07:01:54'),
(175, '80.01.202', '2025-07-23', '2025-07-23 07:26:00', '2025-07-23 15:31:00', '80.01.202-2025-07-23-in.png', '80.01.202-2025-07-23-out.png', '-8.2086139,113.1157342', '-8.2089187,113.1158398', '0107', 'h', '2025-07-23 00:26:30', '2025-07-23 08:31:13'),
(176, '8001331', '2025-07-23', '2025-07-23 07:32:00', '2025-07-23 15:38:00', '8001331-2025-07-23-in.png', '8001331-2025-07-23-out.png', '-8.20879066415613,113.11596780428796', '-8.208742318305529,113.11595288019862', 'MNGN', 'h', '2025-07-23 00:32:24', '2025-07-23 08:38:49'),
(177, '80.08.233', '2025-07-23', '2025-07-23 07:34:00', '2025-07-23 13:34:00', '80.08.233-2025-07-23-in.png', '80.08.233-2025-07-23-out.png', '-8.2089248,113.1158529', '-8.2088369,113.1158146', 'SFPG', 'h', '2025-07-23 00:34:05', '2025-07-23 06:34:30'),
(178, '80.01.223', '2025-07-23', '2025-07-23 07:37:00', '2025-07-23 15:31:00', '80.01.223-2025-07-23-in.png', '80.01.223-2025-07-23-out.png', '-8.208910316035164,113.11577951251215', '-8.209099786971281,113.11589045072563', '0107', 'h', '2025-07-23 00:37:48', '2025-07-23 08:31:00'),
(179, '80.01.224', '2025-07-23', '2025-07-23 07:40:00', '2025-07-23 13:34:00', '80.01.224-2025-07-23-in.png', '80.01.224-2025-07-23-out.png', '-8.2088155,113.1157897', '-8.2088059,113.1157792', '0107', 'h', '2025-07-23 00:40:58', '2025-07-23 06:34:11'),
(180, '8001335', '2025-07-23', '2025-07-23 13:26:00', '2025-07-23 19:45:00', '8001335-2025-07-23-in.png', '8001335-2025-07-23-out.png', '-8.2088045,113.1157853', '-8.2088838,113.1159031', 'SFSR', 'h', '2025-07-23 06:26:15', '2025-07-23 12:45:51'),
(181, '80.01.227', '2025-07-23', '2025-07-23 13:20:00', '2025-07-23 19:34:00', NULL, '80.01.227-2025-07-23-out.png', NULL, '-8.2088135,113.1157874', 'SFSR', 'h', '2025-07-23 07:13:42', '2025-07-23 12:34:21'),
(182, '80.08.232', '2025-07-24', '2025-07-24 06:57:00', '2025-07-24 13:55:00', '80.08.232-2025-07-24-in.png', '80.08.232-2025-07-24-out.png', '-8.2085691,113.1158962', '-8.2085701,113.1158192', 'ATLM', 'h', '2025-07-23 23:57:17', '2025-07-24 06:55:29'),
(183, '80.01.229', '2025-07-24', '2025-07-24 06:58:00', '2025-07-24 13:55:00', '80.01.229-2025-07-24-in.png', '80.01.229-2025-07-24-out.png', '-8.2085712,113.1158982', '-8.2085701,113.1158192', 'SFPG', 'h', '2025-07-23 23:58:25', '2025-07-24 06:55:59'),
(184, '80.01.220', '2025-07-24', '2025-07-24 07:07:00', '2025-07-24 15:32:00', '80.01.220-2025-07-24-in.png', '80.01.220-2025-07-24-out.png', '-8.208525,113.1155287', '-8.2085976,113.1155087', '0107', 'h', '2025-07-24 00:07:26', '2025-07-24 08:32:02'),
(185, '80.01.226', '2025-07-24', '2025-07-24 07:16:00', '2025-07-24 13:28:00', '80.01.226-2025-07-24-in.png', '80.01.226-2025-07-24-out.png', '-8.2086034,113.1159195', '-8.2085982,113.1159191', '0107', 'h', '2025-07-24 00:16:16', '2025-07-24 06:28:18'),
(186, '80.01.234', '2025-07-24', '2025-07-24 07:19:00', '2025-07-24 13:37:00', '8001234-2025-07-24-in.png', '80.01.234-2025-07-24-out.png', '-8.208765953547635,113.11574977654202', '-8.208761456779394,113.11574496959153', 'SFPG', 'h', '2025-07-24 00:19:18', '2025-07-24 06:37:14'),
(187, '80.01.202', '2025-07-24', '2025-07-24 07:19:00', '2025-07-24 15:31:00', '80.01.202-2025-07-24-in.png', '80.01.202-2025-07-24-out.png', '-8.2088868,113.1158667', '-8.2088852,113.1158677', '0107', 'h', '2025-07-24 00:19:57', '2025-07-24 08:31:30'),
(188, '80.01.224', '2025-07-24', '2025-07-24 07:20:00', '2025-07-24 13:36:00', '80.01.224-2025-07-24-in.png', '80.01.224-2025-07-24-out.png', '-8.2088081,113.1157904', '-8.2088017,113.1157842', '0107', 'h', '2025-07-24 00:20:00', '2025-07-24 06:36:47'),
(189, '80.01.221', '2025-07-24', '2025-07-24 07:23:00', '2025-07-24 13:40:00', '80.01.221-2025-07-24-in.png', '80.01.221-2025-07-24-out.png', '-8.2087203,113.1159327', '-8.2085761,113.1157794', 'ATLM', 'h', '2025-07-24 00:23:36', '2025-07-24 06:40:53'),
(190, '8001335', '2025-07-24', '2025-07-24 07:30:00', '2025-07-24 13:37:00', '8001335-2025-07-24-in.png', '8001335-2025-07-24-out.png', '-8.2088119,113.1157808', '-8.2088382,113.1158524', 'SFPG', 'h', '2025-07-24 00:30:01', '2025-07-24 06:37:21'),
(191, '80.01.223', '2025-07-24', '2025-07-24 07:30:00', '2025-07-24 15:31:00', '80.01.223-2025-07-24-in.png', '80.01.223-2025-07-24-out.png', '-8.209094999999996,113.11589049999996', '-8.208872356764614,113.1159260780422', '0107', 'h', '2025-07-24 00:30:53', '2025-07-24 08:31:00'),
(192, '80.01.225', '2025-07-24', '2025-07-24 07:32:00', '2025-07-24 15:29:00', '80.01.225-2025-07-24-in.png', '80.01.225-2025-07-24-out.png', '-8.2086129,113.1155096', '-8.2085938,113.1155208', 'ATEM', 'h', '2025-07-24 00:32:42', '2025-07-24 08:29:38'),
(193, '8001331', '2025-07-24', '2025-07-24 07:38:00', '2025-07-24 15:36:00', '8001331-2025-07-24-in.png', '8001331-2025-07-24-out.png', '-8.208745949865893,113.11612092888208', '-8.208797829533154,113.11587945935155', 'MNGN', 'h', '2025-07-24 00:38:01', '2025-07-24 08:36:27'),
(194, '80.01.227', '2025-07-24', '2025-07-24 13:08:00', '2025-07-24 19:39:00', '80.01.227-2025-07-24-in.png', '80.01.227-2025-07-24-out.png', '-8.2088001,113.1157795', '-8.2088013,113.1157854', 'SFSR', 'h', '2025-07-24 06:08:34', '2025-07-24 12:39:27'),
(195, '80.08.233', '2025-07-24', '2025-07-24 13:37:00', '2025-07-24 19:48:00', '80.08.233-2025-07-24-in.png', '80.08.233-2025-07-24-out.png', '-8.2090742,113.1156115', '-8.2088096,113.115784', 'SFSR', 'h', '2025-07-24 06:37:22', '2025-07-24 12:48:35'),
(196, '8001230', '2025-07-24', '2025-07-24 19:18:00', '2025-07-25 07:49:00', '8001230-2025-07-24-in.png', '8001230-2025-07-24-out.png', '-8.2085238,113.1156133', '-8.2086569,113.1158017', 'SFML', 'h', '2025-07-24 12:18:36', '2025-07-25 00:49:54'),
(197, '80.01.202', '2025-07-25', '2025-07-25 06:09:00', '2025-07-25 15:00:00', '80.01.202-2025-07-25-in.png', '80.01.202-2025-07-25-out.png', '-8.2084348,113.1156849', '-8.2088819,113.1158633', '0987', 'h', '2025-07-24 23:09:08', '2025-07-25 08:00:17'),
(198, '80.01.225', '2025-07-25', '2025-07-25 06:16:00', '2025-07-25 13:05:00', '80.01.225-2025-07-25-in.png', '80.01.225-2025-07-25-out.png', '-8.2086588,113.1154321', '-8.208626,113.1155586', 'JUMA', 'h', '2025-07-24 23:16:25', '2025-07-25 06:05:38'),
(199, '80.01.220', '2025-07-25', '2025-07-25 06:59:00', NULL, '80.01.220-2025-07-25-in.png', NULL, '-8.2085369,113.1155807', NULL, '0987', 'h', '2025-07-24 23:59:13', '2025-07-24 23:59:13'),
(200, '80.08.232', '2025-07-25', '2025-07-25 07:07:00', '2025-07-25 14:01:00', '80.08.232-2025-07-25-in.png', '80.08.232-2025-07-25-out.png', '-8.2085873,113.1158277', '-8.2085946,113.1158094', 'SFPG', 'h', '2025-07-25 00:07:05', '2025-07-25 07:01:54'),
(201, '80.01.229', '2025-07-25', '2025-07-25 07:07:00', '2025-07-25 14:02:00', '80.01.229-2025-07-25-in.png', '80.01.229-2025-07-25-out.png', '-8.2085874,113.1159061', '-8.2085946,113.1158094', 'SFPG', 'h', '2025-07-25 00:07:30', '2025-07-25 07:02:36'),
(202, '80.01.223', '2025-07-25', '2025-07-25 05:30:00', '2025-07-25 15:00:00', NULL, NULL, NULL, NULL, '0987', 'h', '2025-07-25 00:09:28', '2025-07-25 08:01:51'),
(203, '80.01.234', '2025-07-25', '2025-07-25 07:21:00', '2025-07-25 13:30:00', '80.01.234-2025-07-25-in.png', '80.01.234-2025-07-25-out.png', '-8.208774883750374,113.11575844038352', '-8.208733247034987,113.11572150759285', 'SFPG', 'h', '2025-07-25 00:21:52', '2025-07-25 06:30:52'),
(204, '80.08.233', '2025-07-25', '2025-07-25 07:29:00', '2025-07-25 13:58:00', '80.08.233-2025-07-25-in.png', '80.08.233-2025-07-25-out.png', '-8.2088081,113.1157927', '-8.2088199,113.1157967', 'SFPG', 'h', '2025-07-25 00:29:07', '2025-07-25 06:58:15'),
(205, '80.01.221', '2025-07-25', '2025-07-25 07:32:00', '2025-07-25 13:33:00', '80.01.221-2025-07-25-in.png', '80.01.221-2025-07-25-out.png', '-8.2087294,113.1159512', '-8.2087252,113.1159421', 'ATLM', 'h', '2025-07-25 00:32:12', '2025-07-25 06:33:39'),
(206, '80.01.224', '2025-07-25', '2025-07-25 07:20:00', '2025-07-25 13:30:00', NULL, '80.01.224-2025-07-25-out.png', NULL, '-8.2088017,113.1157827', 'SFPG', 'h', '2025-07-25 01:14:04', '2025-07-25 06:30:20'),
(207, '80.01.227', '2025-07-25', '2025-07-25 13:12:00', '2025-07-25 19:36:00', '80.01.227-2025-07-25-in.png', '80.01.227-2025-07-25-out.png', '-8.2088015,113.1157878', '-8.2088043,113.1157862', 'SFSR', 'h', '2025-07-25 06:12:12', '2025-07-25 12:36:20'),
(208, '8001335', '2025-07-25', '2025-07-25 13:27:00', '2025-07-25 19:47:00', '8001335-2025-07-25-in.png', '8001335-2025-07-25-out.png', '-8.2088073,113.1157973', '-8.2088238,113.1157981', 'SFSR', 'h', '2025-07-25 06:27:21', '2025-07-25 12:47:18'),
(209, '8001331', '2025-07-25', NULL, '2025-07-25 15:03:00', NULL, '8001331-2025-07-25-out.png', NULL, '-8.208821787461703,113.1159066408095', '0987', 'h', '2025-07-25 08:03:53', '2025-07-25 08:03:53'),
(210, '80.01.229', '2025-07-26', '2025-07-26 06:55:00', '2025-07-26 13:44:00', '80.01.229-2025-07-26-in.png', '80.01.229-2025-07-26-out.png', '-8.208576,113.1157639', '-8.2085607,113.1158005', 'SFPG', 'h', '2025-07-25 23:55:32', '2025-07-26 06:44:13'),
(211, '80.08.232', '2025-07-26', '2025-07-26 06:56:00', '2025-07-26 13:43:00', '80.08.232-2025-07-26-in.png', '80.08.232-2025-07-26-out.png', '-8.2085587,113.1158167', '-8.2085621,113.1158057', 'SFPG', 'h', '2025-07-25 23:56:05', '2025-07-26 06:43:39'),
(212, '80.01.234', '2025-07-26', '2025-07-26 07:16:00', '2025-07-26 13:43:00', '80.01.234-2025-07-26-in.png', '80.01.234-2025-07-26-out.png', '-8.208772627129472,113.11579030298965', '-8.208779033899377,113.11581304109099', 'SFPG', 'h', '2025-07-26 00:16:00', '2025-07-26 06:43:43'),
(213, '80.01.225', '2025-07-26', '2025-07-26 07:19:00', '2025-07-26 13:52:00', '80.01.225-2025-07-26-in.png', '80.01.225-2025-07-26-out.png', '-8.2086181,113.1155189', '-8.2086135,113.1155176', 'SFPG', 'h', '2025-07-26 00:19:37', '2025-07-26 06:52:14'),
(214, '80.01.221', '2025-07-26', '2025-07-26 07:23:00', '2025-07-26 13:33:00', '80.01.221-2025-07-26-in.png', '80.01.221-2025-07-26-out.png', '-8.2086219,113.1158533', '-8.2085857,113.1157642', 'ATLM', 'h', '2025-07-26 00:23:18', '2025-07-26 06:33:57'),
(215, '80.01.224', '2025-07-26', '2025-07-26 07:25:00', '2025-07-26 13:43:00', '80.01.224-2025-07-26-in.png', '80.01.224-2025-07-26-out.png', '-8.2087965,113.1157807', '-8.2087759,113.115695', 'SFPG', 'h', '2025-07-26 00:25:05', '2025-07-26 06:43:24'),
(216, '8001230', '2025-07-26', '2025-07-25 19:23:00', '2025-07-26 07:30:00', NULL, NULL, NULL, NULL, 'SFML', 'h', '2025-07-26 05:23:42', '2025-07-26 05:23:42'),
(217, '80.01.227', '2025-07-26', '2025-07-26 13:03:00', '2025-07-26 19:34:00', '80.01.227-2025-07-26-in.png', '80.01.227-2025-07-26-out.png', '-8.208804,113.115793', '-8.2088062,113.1157947', 'SFSR', 'h', '2025-07-26 06:03:50', '2025-07-26 12:34:09'),
(218, '8001335', '2025-07-27', '2025-07-27 07:31:00', '2025-07-27 13:45:00', '8001335-2025-07-27-in.png', '8001335-2025-07-27-out.png', '-8.208812,113.1157953', '-8.2088066,113.1157854', 'SFPG', 'h', '2025-07-27 00:31:36', '2025-07-27 06:45:09'),
(219, '80.01.227', '2025-07-27', '2025-07-27 13:07:00', '2025-07-27 19:33:00', '80.01.227-2025-07-27-in.png', '80.01.227-2025-07-27-out.png', '-8.2088016,113.1157797', '-8.2088082,113.1157933', 'SFSR', 'h', '2025-07-27 06:07:46', '2025-07-27 12:33:49'),
(220, '80.08.233', '2025-07-27', '2025-07-27 13:30:00', '2025-07-27 19:31:00', '80.08.233-2025-07-27-in.png', '80.08.233-2025-07-27-out.png', '-8.2088089,113.1157857', '-8.2088214,113.1157969', 'SFSR', 'h', '2025-07-27 06:30:51', '2025-07-27 12:31:19'),
(221, '80.08.232', '2025-07-28', '2025-07-28 06:56:00', '2025-07-28 14:07:00', '80.08.232-2025-07-28-in.png', '80.08.232-2025-07-28-out.png', '-8.208596,113.1159307', '-8.2085872,113.1159098', 'SFPG', 'h', '2025-07-27 23:56:37', '2025-07-28 07:07:44'),
(222, '80.01.229', '2025-07-28', '2025-07-28 06:57:00', '2025-07-28 14:08:00', '80.01.229-2025-07-28-in.png', '80.01.229-2025-07-28-out.png', '-8.208577,113.1158652', '-8.2085897,113.1158273', 'SFPG', 'h', '2025-07-27 23:57:06', '2025-07-28 07:08:06'),
(223, '80.01.220', '2025-07-28', '2025-07-28 07:03:00', NULL, '80.01.220-2025-07-28-in.png', NULL, '-8.2085092,113.1156058', NULL, '0107', 'h', '2025-07-28 00:03:42', '2025-07-28 00:03:42'),
(224, '80.01.224', '2025-07-28', '2025-07-28 07:15:00', '2025-07-28 14:04:00', '80.01.224-2025-07-28-in.png', '80.01.224-2025-07-28-out.png', '-8.2088077,113.1157869', '-8.2087964,113.1157624', '0107', 'h', '2025-07-28 00:15:48', '2025-07-28 07:04:55'),
(225, '80.01.225', '2025-07-28', '2025-07-28 07:16:00', '2025-07-28 14:46:00', '80.01.225-2025-07-28-in.png', '80.01.225-2025-07-28-out.png', '-8.2086109,113.1155254', '-8.2086173,113.1155201', 'ATEM', 'h', '2025-07-28 00:16:18', '2025-07-28 07:46:17'),
(226, '80.01.223', '2025-07-28', '2025-07-28 07:16:00', '2025-07-28 15:31:00', '80.01.223-2025-07-28-in.png', '80.01.223-2025-07-28-out.png', '-8.208521916658233,113.11561603829534', '-8.209015823171915,113.11588754642625', '0107', 'h', '2025-07-28 00:16:54', '2025-07-28 08:31:27'),
(227, '80.01.234', '2025-07-28', '2025-07-28 07:24:00', '2025-07-28 14:05:00', '80.01.234-2025-07-28-in.png', '80.01.234-2025-07-28-out.png', '-8.208770135460389,113.11576133793612', '-8.208833777525609,113.11584333994054', 'SFPG', 'h', '2025-07-28 00:24:30', '2025-07-28 07:05:13'),
(228, '80.01.221', '2025-07-28', '2025-07-28 07:26:00', '2025-07-28 13:33:00', '80.01.221-2025-07-28-in.png', '80.01.221-2025-07-28-out.png', '-8.2084572,113.1156954', '-8.2087453,113.115937', 'ATLM', 'h', '2025-07-28 00:26:30', '2025-07-28 06:33:29'),
(229, '80.08.233', '2025-07-28', '2025-07-28 07:28:00', '2025-07-28 13:31:00', '80.08.233-2025-07-28-in.png', '80.08.233-2025-07-28-out.png', '-8.208801,113.1157838', '-8.2088132,113.1157811', 'SFPG', 'h', '2025-07-28 00:28:53', '2025-07-28 06:31:54'),
(230, '80.01.202', '2025-07-28', '2025-07-28 07:33:00', NULL, '80.01.202-2025-07-28-in.png', NULL, '-8.2088872,113.1158649', NULL, '0107', 'h', '2025-07-28 00:33:09', '2025-07-28 00:33:09'),
(231, '8001331', '2025-07-28', '2025-07-28 07:35:00', '2025-07-28 15:32:00', '8001331-2025-07-28-in.png', '8001331-2025-07-28-out.png', '-8.208800143144076,113.1160640152932', '-8.208763727869934,113.11596262834684', 'MNGN', 'h', '2025-07-28 00:35:12', '2025-07-28 08:32:44'),
(232, '80.01.227', '2025-07-28', '2025-07-28 13:10:00', '2025-07-28 19:36:00', '80.01.227-2025-07-28-in.png', '80.01.227-2025-07-28-out.png', '-8.2088005,113.1157866', '-8.2088021,113.1157885', 'SFSR', 'h', '2025-07-28 06:10:46', '2025-07-28 12:36:06'),
(233, '8001230', '2025-07-28', '2025-07-28 13:19:00', '2025-07-28 19:39:00', '8001230-2025-07-28-in.png', '8001230-2025-07-28-out.png', '-8.2084601,113.1156454', '-8.2085829,113.1157169', 'SFSR', 'h', '2025-07-28 06:19:20', '2025-07-28 12:39:50'),
(234, '8001335', '2025-07-28', '2025-07-28 13:25:00', '2025-07-28 19:45:00', '8001335-2025-07-28-in.png', '8001335-2025-07-28-out.png', '-8.2087935,113.1157928', '-8.2088494,113.1158238', 'SFSR', 'h', '2025-07-28 06:25:26', '2025-07-28 12:45:14'),
(235, '80.01.223', '2025-07-29', '2025-07-29 06:47:00', '2025-07-29 15:36:00', NULL, '80.01.223-2025-07-29-out.png', NULL, '-8.209058160313509,113.11591776819839', '0107', 'h', '2025-07-28 23:47:41', '2025-07-29 08:36:13'),
(236, '80.08.232', '2025-07-29', '2025-07-29 07:02:00', '2025-07-29 14:42:00', '80.08.232-2025-07-29-in.png', '80.08.232-2025-07-29-out.png', '-8.2085688,113.1158131', '-8.2087408,113.1157116', 'SFPG', 'h', '2025-07-29 00:02:02', '2025-07-29 07:42:41'),
(237, '80.01.229', '2025-07-29', '2025-07-29 07:02:00', '2025-07-29 14:20:00', '80.01.229-2025-07-29-in.png', '80.01.229-2025-07-29-out.png', '-8.2085688,113.1158131', '-8.2087538,113.1159613', 'SFPG', 'h', '2025-07-29 00:02:43', '2025-07-29 07:20:42'),
(238, '80.01.220', '2025-07-29', '2025-07-29 07:13:00', NULL, '80.01.220-2025-07-29-in.png', NULL, '-8.2084805,113.1155312', NULL, 'JNZH', 'h', '2025-07-29 00:13:09', '2025-07-29 00:13:09'),
(239, '80.01.224', '2025-07-29', '2025-07-29 07:24:00', '2025-07-29 14:03:00', '80.01.224-2025-07-29-in.png', '80.01.224-2025-07-29-out.png', '-8.2088006,113.1157833', '-8.2087411,113.115958', '0107', 'h', '2025-07-29 00:24:10', '2025-07-29 07:03:14'),
(240, '80.01.221', '2025-07-29', '2025-07-29 07:28:00', '2025-07-29 14:39:00', '80.01.221-2025-07-29-in.png', '80.01.221-2025-07-29-out.png', '-8.2085791,113.115772', '-8.2084607,113.115644', 'ATLM', 'h', '2025-07-29 00:28:48', '2025-07-29 07:39:41'),
(241, '80.01.234', '2025-07-29', '2025-07-29 07:30:00', '2025-07-29 14:03:00', '80.01.234-2025-07-29-in.png', '80.01.234-2025-07-29-out.png', '-8.208558992756396,113.1157010847103', '-8.208806550571401,113.11595599649107', 'SFPG', 'h', '2025-07-29 00:30:21', '2025-07-29 07:03:20'),
(242, '80.01.225', '2025-07-29', '2025-07-29 07:30:00', NULL, '80.01.225-2025-07-29-in.png', NULL, '-8.2086122,113.1155123', NULL, 'ATEM', 'h', '2025-07-29 00:30:47', '2025-07-29 00:30:47'),
(243, '8001335', '2025-07-29', '2025-07-29 07:34:00', '2025-07-29 14:37:00', '8001335-2025-07-29-in.png', '8001335-2025-07-29-out.png', '-8.2088774,113.1158577', '-8.2087999,113.1157905', 'SFPG', 'h', '2025-07-29 00:34:02', '2025-07-29 07:37:23'),
(244, '80.01.202', '2025-07-29', '2025-07-29 07:36:00', '2025-07-29 15:36:00', '80.01.202-2025-07-29-in.png', '80.01.202-2025-07-29-out.png', '-8.208884,113.1158588', '-8.2088005,113.115831', '0107', 'h', '2025-07-29 00:36:03', '2025-07-29 08:36:45'),
(245, '8001331', '2025-07-29', '2025-07-29 07:39:00', '2025-07-29 18:08:00', '8001331-2025-07-29-in.png', '8001331-2025-07-29-out.png', '-8.208793692075915,113.11601715082217', '-8.208802559107815,113.11594476180605', 'MNGN', 'h', '2025-07-29 00:39:01', '2025-07-29 11:08:05'),
(246, '80.08.233', '2025-07-29', '2025-07-29 13:51:00', '2025-07-29 19:35:00', '80.08.233-2025-07-29-in.png', '80.08.233-2025-07-29-out.png', '-8.2087418,113.1159528', '-8.208815,113.1158157', 'SFSR', 'h', '2025-07-29 06:51:24', '2025-07-29 12:35:47'),
(247, '80.01.225', '2025-07-30', '2025-07-30 07:01:00', '2025-07-30 15:34:00', '80.01.225-2025-07-30-in.png', '80.01.225-2025-07-30-out.png', '-8.2086222,113.1155145', '-8.2086097,113.1155057', 'ATEM', 'h', '2025-07-30 00:01:25', '2025-07-30 08:34:32'),
(248, '80.01.220', '2025-07-30', '2025-07-30 07:03:00', '2025-07-30 15:41:00', '80.01.220-2025-07-30-in.png', '80.01.220-2025-07-30-out.png', '-8.2085185,113.115561', '-8.208609,113.1155168', 'JNZH', 'h', '2025-07-30 00:03:50', '2025-07-30 08:41:20'),
(249, '8001230', '2025-07-30', '2025-07-30 07:19:00', '2025-07-30 13:45:00', '8001230-2025-07-30-in.png', '8001230-2025-07-30-out.png', '-8.2084624,113.1156397', '-8.2085578,113.1157665', 'SFPG', 'h', '2025-07-30 00:19:46', '2025-07-30 06:45:35'),
(250, '80.08.232', '2025-07-30', '2025-07-30 07:23:00', '2025-07-30 14:15:00', '80.08.232-2025-07-30-in.png', '80.08.232-2025-07-30-out.png', '-8.2085792,113.1159226', '-8.2085841,113.1157641', 'SFPG', 'h', '2025-07-30 00:23:40', '2025-07-30 07:15:06'),
(251, '80.01.221', '2025-07-30', '2025-07-30 07:23:00', '2025-07-30 13:51:00', '80.01.221-2025-07-30-in.png', '80.01.221-2025-07-30-out.png', '-8.2086941,113.1159062', '-8.2086527,113.115821', 'ATLM', 'h', '2025-07-30 00:23:59', '2025-07-30 06:51:50'),
(252, '80.01.224', '2025-07-30', '2025-07-30 07:27:00', '2025-07-30 13:30:00', '80.01.224-2025-07-30-in.png', NULL, '-8.2088058,113.1157885', NULL, 'SFPG', 'h', '2025-07-30 00:27:04', '2025-07-30 22:14:47'),
(253, '80.08.233', '2025-07-30', '2025-07-30 07:29:00', '2025-07-30 14:25:00', '80.08.233-2025-07-30-in.png', '80.08.233-2025-07-30-out.png', '-8.2087924,113.1158186', '-8.2088101,113.1158163', 'SFPG', 'h', '2025-07-30 00:29:13', '2025-07-30 07:25:56'),
(254, '80.01.223', '2025-07-30', '2025-07-30 07:30:00', '2025-07-30 15:33:00', NULL, '80.01.223-2025-07-30-out.png', NULL, '-8.208955326001824,113.11591490939082', '0107', 'h', '2025-07-30 00:30:32', '2025-07-30 08:33:05'),
(255, '80.01.229', '2025-07-30', '2025-07-30 07:34:00', '2025-07-30 14:15:00', '80.01.229-2025-07-30-in.png', '80.01.229-2025-07-30-out.png', '-8.2085667,113.1157975', '-8.2085968,113.115918', 'SFPG', 'h', '2025-07-30 00:34:44', '2025-07-30 07:15:28'),
(256, '80.01.202', '2025-07-30', '2025-07-30 07:42:00', NULL, '80.01.202-2025-07-30-in.png', NULL, '-8.2089935,113.1159471', NULL, '0107', 'h', '2025-07-30 00:42:55', '2025-07-30 00:42:55'),
(257, '8001331', '2025-07-30', '2025-07-30 07:47:00', '2025-07-30 15:52:00', '8001331-2025-07-30-in.png', '8001331-2025-07-30-out.png', '-8.20874553136556,113.11596651236482', '-8.208796872653696,113.11592349874742', 'MNGN', 'h', '2025-07-30 00:47:28', '2025-07-30 08:52:07'),
(258, '80.01.227', '2025-07-30', '2025-07-30 13:16:00', '2025-07-30 19:43:00', '80.01.227-2025-07-30-in.png', '80.01.227-2025-07-30-out.png', '-8.2088082,113.1157912', '-8.2088096,113.1157915', 'SFSR', 'h', '2025-07-30 06:16:09', '2025-07-30 12:43:13'),
(259, '80.01.234', '2025-07-30', '2025-07-30 13:21:00', '2025-07-30 19:31:00', '80.01.234-2025-07-30-in.png', '80.01.234-2025-07-30-out.png', '-8.208645398666633,113.11574542103152', '-8.208797482879401,113.11578369781792', 'SFSR', 'h', '2025-07-30 06:21:33', '2025-07-30 12:31:37'),
(260, '8001335', '2025-07-30', '2025-07-30 13:25:00', '2025-07-30 19:50:00', '8001335-2025-07-30-in.png', '8001335-2025-07-30-out.png', '-8.2088403,113.1157799', '-8.2088169,113.1157862', 'SFSR', 'h', '2025-07-30 06:25:17', '2025-07-30 12:50:05'),
(261, '80.08.232', '2025-07-31', '2025-07-31 07:07:00', '2025-07-31 14:14:00', '80.08.232-2025-07-31-in.png', '80.08.232-2025-07-31-out.png', '-8.2085915,113.1158759', '-8.2085761,113.1157622', 'SFPG', 'h', '2025-07-31 00:07:00', '2025-07-31 07:14:50'),
(262, '80.01.229', '2025-07-31', '2025-07-31 07:07:00', '2025-07-31 14:15:00', '80.01.229-2025-07-31-in.png', '80.01.229-2025-07-31-out.png', '-8.2085851,113.1158808', '-8.2085903,113.1157896', 'SFPG', 'h', '2025-07-31 00:07:25', '2025-07-31 07:15:20'),
(263, '80.01.220', '2025-07-31', '2025-07-31 07:10:00', '2025-07-31 15:35:00', '80.01.220-2025-07-31-in.png', '80.01.220-2025-07-31-out.png', '-8.2085116,113.1156074', '-8.2084931,113.1155534', 'JNZH', 'h', '2025-07-31 00:10:48', '2025-07-31 08:35:30'),
(264, '80.01.223', '2025-07-31', '2025-07-31 07:15:00', '2025-07-31 15:31:00', '80.01.223-2025-07-31-in.png', '80.01.223-2025-07-31-out.png', '-8.208978118606916,113.11582813290659', '-8.209029858560845,113.1159069514366', '0107', 'h', '2025-07-31 00:15:32', '2025-07-31 08:31:10'),
(265, '80.01.225', '2025-07-31', '2025-07-31 07:16:00', '2025-07-31 15:27:00', '80.01.225-2025-07-31-in.png', '80.01.225-2025-07-31-out.png', '-8.2086112,113.1155256', '-8.2086247,113.1154717', 'ATEM', 'h', '2025-07-31 00:16:58', '2025-07-31 08:27:23'),
(266, '80.01.234', '2025-07-31', '2025-07-31 07:24:00', '2025-07-31 13:30:00', '80.01.234-2025-07-31-in.png', NULL, '-8.208770693710909,113.1157503695398', NULL, 'SFPG', 'h', '2025-07-31 00:24:46', '2025-07-31 12:38:38'),
(267, '8001230', '2025-07-31', '2025-07-31 07:24:00', '2025-07-31 14:39:00', '8001230-2025-07-31-in.png', '8001230-2025-07-31-out.png', '-8.2084336,113.1156814', '-8.208433,113.1156883', 'SFPG', 'h', '2025-07-31 00:24:53', '2025-07-31 07:39:26'),
(268, '80.01.202', '2025-07-31', '2025-07-31 07:28:00', '2025-07-31 15:32:00', '80.01.202-2025-07-31-in.png', '80.01.202-2025-07-31-out.png', '-8.2084686,113.1156447', '-8.2088935,113.1158631', '0107', 'h', '2025-07-31 00:28:24', '2025-07-31 08:32:19'),
(269, '80.01.224', '2025-07-31', '2025-07-31 07:30:00', '2025-07-31 14:12:00', '80.01.224-2025-07-31-in.png', '80.01.224-2025-07-31-out.png', '-8.2087953,113.115781', '-8.2088011,113.1157761', 'SFPG', 'h', '2025-07-31 00:30:20', '2025-07-31 12:41:11'),
(270, '8001335', '2025-07-31', '2025-07-31 07:30:00', '2025-07-31 14:11:00', '8001335-2025-07-31-in.png', '8001335-2025-07-31-out.png', '-8.2088015,113.1157831', '-8.208856,113.1158294', 'SFPG', 'h', '2025-07-31 00:30:42', '2025-07-31 07:11:56'),
(271, '8001331', '2025-07-31', '2025-07-31 07:33:00', '2025-07-31 15:34:00', '8001331-2025-07-31-in.png', '8001331-2025-07-31-out.png', '-8.208780389798019,113.11600750777339', '-8.208748750829429,113.11595909752162', 'MNGN', 'h', '2025-07-31 00:33:46', '2025-07-31 08:34:08'),
(272, '80.01.227', '2025-07-31', '2025-07-31 13:34:00', '2025-07-31 19:30:00', '80.01.227-2025-07-31-in.png', NULL, '-8.2088042,113.1157759', NULL, 'SFSR', 'h', '2025-07-31 06:34:04', '2025-07-31 12:39:04'),
(273, '80.01.221', '2025-07-31', '2025-07-31 07:00:00', '2025-07-31 14:03:00', NULL, '80.01.221-2025-07-31-out.png', NULL, '-8.2085815,113.115783', 'ATLM', 'h', '2025-07-31 07:03:08', '2025-07-31 07:03:10'),
(274, '80.08.233', '2025-07-31', '2025-07-31 13:20:00', '2025-07-31 19:30:00', NULL, '80.08.233-2025-07-31-out.png', NULL, '-8.2088047,113.1158302', 'SFSR', 'h', '2025-07-31 07:29:21', '2025-07-31 12:30:09'),
(275, '80.01.223', '2025-08-01', '2025-08-01 06:00:00', '2025-08-01 15:01:00', NULL, NULL, NULL, NULL, '0987', 'h', '2025-07-31 22:48:37', '2025-08-01 11:36:06'),
(276, '80.01.202', '2025-08-01', '2025-08-01 06:00:00', NULL, '80.01.202-2025-08-01-in.png', NULL, '-8.2084751,113.1156287', NULL, '0987', 'h', '2025-07-31 23:10:16', '2025-07-31 23:15:01');
INSERT INTO `presensi` (`id`, `nik`, `tanggal`, `jam_in`, `jam_out`, `foto_in`, `foto_out`, `lokasi_in`, `lokasi_out`, `kode_jam_kerja`, `status`, `created_at`, `updated_at`) VALUES
(277, '80.01.225', '2025-08-01', '2025-08-01 06:00:00', '2025-08-01 13:01:00', '80.01.225-2025-08-01-in.png', '80.01.225-2025-08-01-out.png', '-8.2086211,113.1155173', '-8.2086178,113.1155141', 'JUMA', 'h', '2025-07-31 23:25:16', '2025-08-01 06:01:57'),
(278, '80.01.224', '2025-08-01', '2025-08-01 06:53:00', '2025-08-01 13:49:00', '80.01.224-2025-08-01-in.png', '80.01.224-2025-08-01-out.png', '-8.2085904,113.1159162', '-8.2085713,113.1157928', 'SFPG', 'h', '2025-07-31 23:53:53', '2025-08-01 06:49:58'),
(279, '8001331', '2025-08-01', '2025-08-01 06:00:00', '2025-08-01 15:01:00', '8001331-2025-08-01-in.png', '8001331-2025-08-01-out.png', '-8.208586258526191,113.11577194238207', '-8.208822644903261,113.11595658706882', '0987', 'h', '2025-07-31 23:55:24', '2025-08-01 08:01:08'),
(280, '80.01.227', '2025-08-01', '2025-08-01 07:01:00', '2025-08-01 13:42:00', '80.01.227-2025-08-01-in.png', '80.01.227-2025-08-01-out.png', '-8.2085923,113.1159091', '-8.2085889,113.1160207', 'SFPG', 'h', '2025-08-01 00:01:17', '2025-08-01 06:42:01'),
(281, '80.01.234', '2025-08-01', '2025-08-01 07:09:00', '2025-08-01 13:45:00', '80.01.234-2025-08-01-in.png', '80.01.234-2025-08-01-out.png', '-8.208570568979194,113.11575973792728', '-8.20866044012067,113.11567616680968', 'SFPG', 'h', '2025-08-01 00:09:30', '2025-08-01 06:45:25'),
(282, '8001335', '2025-08-01', '2025-08-01 07:17:00', '2025-08-01 15:07:00', '8001335-2025-08-01-in.png', '8001335-2025-08-01-out.png', '-8.2085948,113.115831', '-8.2085871,113.1160076', 'SFPG', 'h', '2025-08-01 00:17:45', '2025-08-01 08:07:16'),
(283, '80.01.221', '2025-08-01', '2025-08-01 07:24:00', '2025-08-01 13:38:00', '80.01.221-2025-08-01-in.png', '80.01.221-2025-08-01-out.png', '-8.2086537,113.1157971', '-8.2087137,113.1159311', 'ATLM', 'h', '2025-08-01 00:24:47', '2025-08-01 06:38:52'),
(284, '80.08.233', '2025-08-01', '2025-08-01 07:24:00', '2025-08-01 14:23:00', '80.08.233-2025-08-01-in.png', '80.08.233-2025-08-01-out.png', '-8.2088047,113.1158191', '-8.208614703949547,113.11566104573343', 'SFPG', 'h', '2025-08-01 00:24:59', '2025-08-01 07:23:08'),
(285, '8001230', '2025-08-01', '2025-08-01 07:27:00', '2025-08-01 14:19:00', '8001230-2025-08-01-in.png', '8001230-2025-08-01-out.png', '-8.2088042,113.115804', '-8.2087162,113.1156192', 'SFPG', 'h', '2025-08-01 00:27:14', '2025-08-01 07:19:15'),
(286, '80.08.232', '2025-08-01', '2025-08-01 12:59:00', '2025-08-01 19:55:00', '80.08.232-2025-08-01-in.png', '80.08.232-2025-08-01-out.png', '-8.2090267,113.1160487', '-8.2089997,113.115923', 'SFSR', 'h', '2025-08-01 05:59:08', '2025-08-01 12:55:42'),
(287, '80.01.229', '2025-08-01', '2025-08-01 13:26:00', '2025-08-01 20:14:00', NULL, NULL, NULL, NULL, 'SFSR', 'h', '2025-08-01 11:35:01', '2025-08-01 13:14:32'),
(288, '80.01.224', '2025-08-02', '2025-08-02 06:50:00', '2025-08-02 13:50:00', '80.01.224-2025-08-02-in.png', '80.01.224-2025-08-02-out.png', '-8.2085888,113.1158781', '-8.2085588,113.1158078', 'SFPG', 'h', '2025-08-01 23:50:15', '2025-08-02 06:50:42'),
(289, '80.01.229', '2025-08-02', '2025-08-02 07:06:00', '2025-08-02 13:42:00', '80.01.229-2025-08-02-in.png', '80.01.229-2025-08-02-out.png', '-8.2087675,113.115833', '-8.2088141,113.1158019', 'SFPG', 'h', '2025-08-02 00:06:10', '2025-08-02 06:42:14'),
(290, '80.01.227', '2025-08-02', '2025-08-02 07:06:00', '2025-08-02 13:42:00', '80.01.227-2025-08-02-in.png', '80.01.227-2025-08-02-out.png', '-8.2086379,113.1159348', '-8.2085918,113.1160212', 'SFPG', 'h', '2025-08-02 00:06:59', '2025-08-02 06:42:09'),
(291, '80.01.234', '2025-08-02', '2025-08-02 07:08:00', '2025-08-02 13:59:00', '80.01.234-2025-08-02-in.png', '80.01.234-2025-08-02-out.png', '-8.20853080420425,113.11552743001776', '-8.208625634036515,113.11573208561394', 'SFPG', 'h', '2025-08-02 00:08:39', '2025-08-02 06:59:24'),
(292, '80.01.225', '2025-08-02', '2025-08-02 07:20:00', '2025-08-02 13:52:00', '80.01.225-2025-08-02-in.png', '80.01.225-2025-08-02-out.png', '-8.208601,113.1155296', '-8.2086193,113.1155218', 'SFPG', 'h', '2025-08-02 00:20:55', '2025-08-02 06:52:59'),
(293, '8001230', '2025-08-02', '2025-08-02 07:20:00', '2025-08-02 13:45:00', '8001230-2025-08-02-in.png', '8001230-2025-08-02-out.png', '-8.2085604,113.1156827', '-8.2084924,113.1156021', 'SFPG', 'h', '2025-08-02 00:20:56', '2025-08-02 06:45:17'),
(294, '80.01.221', '2025-08-02', '2025-08-02 07:23:00', '2025-08-02 13:31:00', '80.01.221-2025-08-02-in.png', '80.01.221-2025-08-02-out.png', '-8.2085814,113.1157653', '-8.2086154,113.1157943', 'ATLM', 'h', '2025-08-02 00:23:16', '2025-08-02 06:31:11'),
(295, '80.08.233', '2025-08-02', '2025-08-02 07:25:00', '2025-08-02 13:45:00', '80.08.233-2025-08-02-in.png', '80.08.233-2025-08-02-out.png', '-8.2088043,113.1157823', '-8.2084269,113.1156934', 'SFPG', 'h', '2025-08-02 00:25:15', '2025-08-02 06:45:26'),
(296, '80.01.226', '2025-08-02', '2025-08-02 13:23:00', '2025-08-02 19:48:00', '80.01.226-2025-08-02-in.png', '80.01.226-2025-08-02-out.png', '-8.2090648,113.115686', '-8.2091442,113.1158894', 'SFSR', 'h', '2025-08-02 06:23:40', '2025-08-02 12:48:44'),
(297, '80.01.220', '2025-08-02', '2025-08-02 13:56:00', '2025-08-02 20:49:00', '80.01.220-2025-08-02-in.png', '80.01.220-2025-08-02-out.png', '-8.2083443,113.1153895', '-8.2082543,113.1154392', 'JNZS', 'h', '2025-08-02 06:56:44', '2025-08-02 13:49:55'),
(298, '80.08.232', '2025-08-03', '2025-08-03 12:54:00', '2025-08-03 19:43:00', '80.08.232-2025-08-03-in.png', '80.08.232-2025-08-03-out.png', '-8.2090991,113.1157934', '-8.2090255,113.1160216', 'SFSR', 'h', '2025-08-03 05:54:55', '2025-08-03 12:43:00'),
(299, '8001335', '2025-08-03', '2025-08-03 13:12:00', '2025-08-03 19:56:00', '8001335-2025-08-03-in.png', '8001335-2025-08-03-out.png', '-8.208573,113.1159029', '-8.2085541,113.115811', 'SFSR', 'h', '2025-08-03 06:12:53', '2025-08-03 12:56:59'),
(300, '80.01.226', '2025-08-03', '2025-08-03 07:00:00', '2025-08-03 13:48:00', NULL, '80.01.226-2025-08-03-out.png', NULL, '-8.2088029,113.1157901', 'SFPG', 'h', '2025-08-03 06:48:40', '2025-08-03 07:11:55'),
(301, '80.08.232', '2025-08-04', '2025-08-04 07:01:00', '2025-08-04 14:24:00', '80.08.232-2025-08-04-in.png', '80.08.232-2025-08-04-out.png', '-8.2090428,113.1157018', '-8.2090429,113.1159118', 'SFPG', 'h', '2025-08-04 00:01:35', '2025-08-04 07:24:08'),
(302, '80.01.224', '2025-08-04', '2025-08-04 07:02:00', '2025-08-04 16:01:00', '80.01.224-2025-08-04-in.png', '80.01.224-2025-08-04-out.png', '-8.2085886,113.1158097', '-8.2084688,113.1157246', 'SFPG', 'h', '2025-08-04 00:02:36', '2025-08-04 09:01:29'),
(303, '8001335', '2025-08-04', '2025-08-04 07:08:00', '2025-08-04 14:46:00', '8001335-2025-08-04-in.png', '8001335-2025-08-04-out.png', '-8.2085749,113.1159182', '-8.2085829,113.1159122', 'SFPG', 'h', '2025-08-04 00:08:53', '2025-08-04 07:46:50'),
(304, '80.01.225', '2025-08-04', '2025-08-04 07:12:00', '2025-08-04 15:28:00', '80.01.225-2025-08-04-in.png', '80.01.225-2025-08-04-out.png', '-8.2086049,113.1155244', '-8.2086062,113.1155241', 'ATEM', 'h', '2025-08-04 00:12:07', '2025-08-04 08:28:01'),
(305, '80.01.234', '2025-08-04', '2025-08-04 07:14:00', '2025-08-04 13:41:00', '80.01.234-2025-08-04-in.png', '80.01.234-2025-08-04-out.png', '-8.20864659149942,113.11569685290205', '-8.208643852125466,113.11570132468927', 'SFPG', 'h', '2025-08-04 00:14:20', '2025-08-04 06:41:08'),
(306, '80.01.220', '2025-08-04', '2025-08-04 07:15:00', '2025-08-04 15:00:00', '80.01.220-2025-08-04-in.png', '80.01.220-2025-08-04-out.png', '-8.2084341,113.1156845', '-8.2084425,113.1156698', 'JNZH', 'h', '2025-08-04 00:15:44', '2025-08-04 08:00:43'),
(307, '80.01.223', '2025-08-04', '2025-08-04 07:20:00', '2025-08-04 15:30:00', '80.01.223-2025-08-04-in.png', '80.01.223-2025-08-04-out.png', '-8.208960050878856,113.11592075444513', '-8.208943447538637,113.11594869681184', '0107', 'h', '2025-08-04 00:20:33', '2025-08-04 08:30:23'),
(308, '80.01.221', '2025-08-04', '2025-08-04 07:24:00', '2025-08-04 13:31:00', '80.01.221-2025-08-04-in.png', '80.01.221-2025-08-04-out.png', '-8.2087345,113.1159517', '-8.208633,113.1158222', 'ATLM', 'h', '2025-08-04 00:24:07', '2025-08-04 06:31:22'),
(309, '80.01.202', '2025-08-04', '2025-08-04 07:27:00', '2025-08-04 15:33:00', '80.01.202-2025-08-04-in.png', '80.01.202-2025-08-04-out.png', '-8.2086174,113.1155233', '-8.208806,113.1159144', '0107', 'h', '2025-08-04 00:27:40', '2025-08-04 08:33:20'),
(310, '8001331', '2025-08-04', '2025-08-04 07:36:00', '2025-08-04 15:33:00', '8001331-2025-08-04-in.png', '8001331-2025-08-04-out.png', '-8.208742284781499,113.11598113014156', '-8.208728920611266,113.11598706963609', 'MNGN', 'h', '2025-08-04 00:36:47', '2025-08-04 08:33:53'),
(311, '80.01.229', '2025-08-04', '2025-08-04 13:03:00', '2025-08-04 19:38:00', '80.01.229-2025-08-04-in.png', '80.01.229-2025-08-04-out.png', '-8.208819,113.1157936', '-8.2088217,113.1157949', 'SFSR', 'h', '2025-08-04 06:03:25', '2025-08-04 12:38:35'),
(312, '80.01.227', '2025-08-04', '2025-08-04 13:27:00', '2025-08-04 19:39:00', '80.01.227-2025-08-04-in.png', '80.01.227-2025-08-04-out.png', '-8.2086285,113.1160304', '-8.2085772,113.1160094', 'SFSR', 'h', '2025-08-04 06:27:34', '2025-08-04 12:39:24'),
(313, '80.08.232', '2025-08-05', '2025-08-05 07:01:00', '2025-08-05 13:59:00', '80.08.232-2025-08-05-in.png', '80.08.232-2025-08-05-out.png', '-8.2089516,113.115982', '-8.2088159,113.1157931', 'SFPG', 'h', '2025-08-05 00:01:49', '2025-08-05 06:59:18'),
(314, '80.01.224', '2025-08-05', '2025-08-05 07:04:00', '2025-08-05 13:45:00', '80.01.224-2025-08-05-in.png', '80.01.224-2025-08-05-out.png', '-8.2085881,113.1159194', '-8.2087347,113.1159687', 'SFPG', 'h', '2025-08-05 00:04:52', '2025-08-05 06:45:08'),
(315, '80.01.220', '2025-08-05', '2025-08-05 07:04:00', '2025-08-05 14:14:00', '80.01.220-2025-08-05-in.png', '80.01.220-2025-08-05-out.png', '-8.2084931,113.1154194', '-8.2084201,113.1155079', 'JNZH', 'h', '2025-08-05 00:04:54', '2025-08-05 07:14:03'),
(316, '80.01.234', '2025-08-05', '2025-08-05 07:07:00', '2025-08-05 13:47:00', '80.01.234-2025-08-05-in.png', '80.01.234-2025-08-05-out.png', '-8.208649231275697,113.11574531946924', '-8.208795257566972,113.1159300639496', 'SFPG', 'h', '2025-08-05 00:07:51', '2025-08-05 06:47:19'),
(317, '8001335', '2025-08-05', '2025-08-05 07:08:00', '2025-08-05 14:24:00', '8001335-2025-08-05-in.png', '8001335-2025-08-05-out.png', '-8.2085823,113.1159021', '-8.2085699,113.1157675', 'SFPG', 'h', '2025-08-05 00:08:52', '2025-08-05 07:24:35'),
(318, '80.08.233', '2025-08-05', '2025-08-05 07:16:00', '2025-08-05 14:30:00', '80.08.233-2025-08-05-in.png', '80.08.233-2025-08-05-out.png', '-8.2088006,113.1157812', '-8.2085371,113.1157564', 'SFPG', 'h', '2025-08-05 00:16:17', '2025-08-05 07:30:27'),
(319, '80.01.223', '2025-08-05', '2025-08-05 07:18:00', '2025-08-05 15:34:00', '80.01.223-2025-08-05-in.png', '80.01.223-2025-08-05-out.png', '-8.208911128159349,113.1159046212871', '-8.208947639489725,113.11581922097237', '0107', 'h', '2025-08-05 00:18:25', '2025-08-05 08:34:44'),
(320, '80.01.202', '2025-08-05', '2025-08-05 07:21:00', NULL, '80.01.202-2025-08-05-in.png', NULL, '-8.2086001,113.1155297', NULL, '0107', 'h', '2025-08-05 00:21:05', '2025-08-05 00:21:05'),
(321, '80.01.221', '2025-08-05', '2025-08-05 07:26:00', '2025-08-05 14:17:00', '80.01.221-2025-08-05-in.png', '80.01.221-2025-08-05-out.png', '-8.2086029,113.115778', '-8.2088044,113.1157821', 'ATLM', 'h', '2025-08-05 00:26:22', '2025-08-05 07:17:53'),
(322, '80.01.225', '2025-08-05', '2025-08-05 07:26:00', '2025-08-05 15:40:00', '80.01.225-2025-08-05-in.png', '80.01.225-2025-08-05-out.png', '-8.2086118,113.1155253', '-8.2086193,113.1155031', 'ATEM', 'h', '2025-08-05 00:26:41', '2025-08-05 08:40:48'),
(323, '8001331', '2025-08-05', '2025-08-05 07:31:00', '2025-08-05 15:41:00', '8001331-2025-08-05-in.png', '8001331-2025-08-05-out.png', '-8.208850282073756,113.11601390902115', '-8.208728920611266,113.11598706963609', 'MNGN', 'h', '2025-08-05 00:31:48', '2025-08-05 08:41:45'),
(324, '80.01.227', '2025-08-05', '2025-08-05 13:04:00', '2025-08-05 19:35:00', '80.01.227-2025-08-05-in.png', '80.01.227-2025-08-05-out.png', '-8.2085968,113.1159159', '-8.2085827,113.1160224', 'SFSR', 'h', '2025-08-05 06:04:47', '2025-08-05 12:35:32'),
(325, '80.01.226', '2025-08-05', '2025-08-05 13:30:00', '2025-08-05 19:36:00', '80.01.226-2025-08-05-in.png', '80.01.226-2025-08-05-out.png', '-8.2085671,113.1160352', '-8.2085815,113.1160152', 'SFSR', 'h', '2025-08-05 06:30:02', '2025-08-05 12:36:19'),
(326, '80.01.229', '2025-08-05', '2025-08-05 13:39:00', '2025-08-05 19:48:00', '80.01.229-2025-08-05-in.png', '80.01.229-2025-08-05-out.png', '-8.2088183,113.1158031', '-8.2088162,113.1158028', 'SFSR', 'h', '2025-08-05 06:39:55', '2025-08-05 12:48:17'),
(327, '80.01.227', '2025-08-06', '2025-08-06 07:02:00', '2025-08-06 13:38:00', '80.01.227-2025-08-06-in.png', '80.01.227-2025-08-06-out.png', '-8.2086441,113.1159036', '-8.2085822,113.1160208', 'SFPG', 'h', '2025-08-06 00:02:23', '2025-08-06 06:38:26'),
(328, '80.08.232', '2025-08-06', '2025-08-06 07:04:00', '2025-08-06 13:48:00', '80.08.232-2025-08-06-in.png', '80.08.232-2025-08-06-out.png', '-8.20914,113.1158426', '-8.2088392,113.1158221', 'SFPG', 'h', '2025-08-06 00:04:19', '2025-08-06 06:48:01'),
(329, '80.01.220', '2025-08-06', '2025-08-06 07:05:00', '2025-08-06 14:05:00', '80.01.220-2025-08-06-in.png', '80.01.220-2025-08-06-out.png', '-8.2085343,113.115501', '-8.2086102,113.1154995', 'JNZH', 'h', '2025-08-06 00:05:28', '2025-08-06 07:05:11'),
(330, '80.01.224', '2025-08-06', '2025-08-06 07:10:00', '2025-08-06 13:45:00', '80.01.224-2025-08-06-in.png', '80.01.224-2025-08-06-out.png', '-8.2085846,113.1158893', '-8.2085747,113.1158018', 'SFPG', 'h', '2025-08-06 00:10:46', '2025-08-06 06:45:36'),
(331, '8001335', '2025-08-06', '2025-08-06 07:10:00', '2025-08-06 14:39:00', '8001335-2025-08-06-in.png', '8001335-2025-08-06-out.png', '-8.2085588,113.1158779', '-8.2085669,113.1157975', 'SFPG', 'h', '2025-08-06 00:10:56', '2025-08-06 07:39:19'),
(332, '8001230', '2025-08-06', '2025-08-06 07:16:00', NULL, '8001230-2025-08-06-in.png', NULL, '-8.2084574,113.1156286', NULL, 'SFPG', 'h', '2025-08-06 00:16:05', '2025-08-06 00:16:05'),
(333, '80.01.223', '2025-08-06', '2025-08-06 07:17:00', '2025-08-06 15:38:00', NULL, '80.01.223-2025-08-06-out.png', NULL, '-8.208588728086538,113.11551674632334', 'SFPG', 'h', '2025-08-06 00:17:50', '2025-08-06 08:38:58'),
(334, '80.01.225', '2025-08-06', '2025-08-06 07:22:00', '2025-08-06 15:31:00', '80.01.225-2025-08-06-in.png', '80.01.225-2025-08-06-out.png', '-8.208567,113.1155156', '-8.2086301,113.1154575', 'ATEM', 'h', '2025-08-06 00:22:29', '2025-08-06 08:31:17'),
(335, '80.08.233', '2025-08-06', '2025-08-06 07:22:00', '2025-08-06 13:47:00', '80.08.233-2025-08-06-in.png', '80.08.233-2025-08-06-out.png', '-8.2088007,113.1157837', '-8.2088047,113.1157821', 'SFPG', 'h', '2025-08-06 00:22:42', '2025-08-06 06:47:03'),
(336, '80.01.221', '2025-08-06', '2025-08-06 07:23:00', '2025-08-06 13:44:00', '80.01.221-2025-08-06-in.png', '80.01.221-2025-08-06-out.png', '-8.2087508,113.1159236', '-8.2086974,113.1156579', 'ATLM', 'h', '2025-08-06 00:23:53', '2025-08-06 06:44:49'),
(337, '80.01.202', '2025-08-06', '2025-08-06 07:30:00', '2025-08-06 15:38:00', '80.01.202-2025-08-06-in.png', '80.01.202-2025-08-06-out.png', '-8.2084419,113.1156784', '-8.208432,113.1156878', '0107', 'h', '2025-08-06 00:30:23', '2025-08-06 08:38:52'),
(338, '80.01.234', '2025-08-06', '2025-08-06 07:30:00', '2025-08-06 14:04:00', '80.01.234-2025-08-06-in.png', '80.01.234-2025-08-06-out.png', '-8.208631795819866,113.11570922522277', '-8.208653566495386,113.11567427710871', 'SFPG', 'h', '2025-08-06 00:30:44', '2025-08-06 07:04:43'),
(339, '8001331', '2025-08-06', '2025-08-06 07:32:00', '2025-08-06 15:34:00', '8001331-2025-08-06-in.png', '8001331-2025-08-06-out.png', '-8.208735343996235,113.11604814733741', '-8.208748056559148,113.11595769994919', 'MNGN', 'h', '2025-08-06 00:32:03', '2025-08-06 08:34:48'),
(340, '80.01.229', '2025-08-06', '2025-08-06 12:56:00', NULL, '80.01.229-2025-08-06-in.png', NULL, '-8.2088104,113.1157942', NULL, 'SFSR', 'h', '2025-08-06 05:56:40', '2025-08-06 05:56:40'),
(341, '80.01.224', '2025-08-07', '2025-08-07 06:55:00', '2025-08-07 14:24:00', '80.01.224-2025-08-07-in.png', '80.01.224-2025-08-07-out.png', '-8.208589,113.1158799', '-8.2085566,113.1155727', 'SFPG', 'h', '2025-08-06 23:55:54', '2025-08-07 07:24:14'),
(342, '80.01.220', '2025-08-07', '2025-08-07 07:10:00', '2025-08-07 14:33:00', '80.01.220-2025-08-07-in.png', '80.01.220-2025-08-07-out.png', '-8.2085281,113.1155457', '-8.2085756,113.1155201', 'JNZH', 'h', '2025-08-07 00:10:15', '2025-08-07 07:33:48'),
(343, '80.01.229', '2025-08-07', '2025-08-07 07:12:00', '2025-08-07 13:52:00', '80.01.229-2025-08-07-in.png', '80.01.229-2025-08-07-out.png', '-8.2088116,113.1158139', '-8.2088244,113.1157995', 'SFPG', 'h', '2025-08-07 00:12:15', '2025-08-07 06:52:10'),
(344, '80.01.225', '2025-08-07', '2025-08-07 07:12:00', '2025-08-07 15:29:00', '80.01.225-2025-08-07-in.png', '80.01.225-2025-08-07-out.png', '-8.2086174,113.1155152', '-8.2086182,113.1155127', 'ATEM', 'h', '2025-08-07 00:12:25', '2025-08-07 08:29:11'),
(345, '80.08.233', '2025-08-07', '2025-08-07 07:17:00', '2025-08-07 13:52:00', '80.08.233-2025-08-07-in.png', '80.08.233-2025-08-07-out.png', '-8.2088013,113.1157959', '-8.2088081,113.1157951', 'SFPG', 'h', '2025-08-07 00:17:53', '2025-08-07 06:52:10'),
(346, '80.01.234', '2025-08-07', '2025-08-07 07:20:00', '2025-08-07 14:35:00', '80.01.234-2025-08-07-in.png', '80.01.234-2025-08-07-out.png', '-8.208625747937198,113.11549982530607', '-8.20862826158218,113.115725123346', 'SFPG', 'h', '2025-08-07 00:20:14', '2025-08-07 07:35:29'),
(347, '80.01.226', '2025-08-07', '2025-08-07 07:22:00', NULL, '80.01.226-2025-08-07-in.png', NULL, '-8.2085929,113.1159148', NULL, 'SFPG', 'h', '2025-08-07 00:22:07', '2025-08-07 00:22:07'),
(348, '8001230', '2025-08-07', '2025-08-07 07:23:00', '2025-08-07 13:57:00', '8001230-2025-08-07-in.png', '8001230-2025-08-07-out.png', '-8.2084418,113.1156753', '-8.2084514,113.1156525', 'SFPG', 'h', '2025-08-07 00:23:48', '2025-08-07 06:57:33'),
(349, '80.01.202', '2025-08-07', '2025-08-07 07:24:00', '2025-08-07 15:43:00', '80.01.202-2025-08-07-in.png', '80.01.202-2025-08-07-out.png', '-8.2086171,113.115512', '-8.2088657,113.1159036', '0107', 'h', '2025-08-07 00:24:28', '2025-08-07 08:43:16'),
(350, '80.01.221', '2025-08-07', '2025-08-07 07:26:00', '2025-08-07 13:46:00', '80.01.221-2025-08-07-in.png', '80.01.221-2025-08-07-out.png', '-8.2085878,113.1157735', '-8.2087344,113.1159589', 'ATLM', 'h', '2025-08-07 00:26:41', '2025-08-07 06:46:54'),
(351, '80.01.223', '2025-08-07', '2025-08-07 07:20:00', NULL, NULL, NULL, NULL, NULL, '0107', 'h', '2025-08-07 00:32:05', '2025-08-07 00:32:05'),
(352, '8001331', '2025-08-07', '2025-08-07 07:36:00', '2025-08-07 15:45:00', '8001331-2025-08-07-in.png', '8001331-2025-08-07-out.png', '-8.208786592094052,113.11599240897355', '-8.208773824171454,113.11596851793647', 'MNGN', 'h', '2025-08-07 00:36:38', '2025-08-07 08:45:06'),
(353, '80.08.232', '2025-08-07', '2025-08-07 13:02:00', '2025-08-07 19:47:00', '80.08.232-2025-08-07-in.png', '80.08.232-2025-08-07-out.png', '-8.2090836,113.1159607', '-8.2088028,113.1157886', 'SFSR', 'h', '2025-08-07 06:02:55', '2025-08-07 12:47:37'),
(354, '80.01.227', '2025-08-07', '2025-08-07 19:13:00', '2025-08-08 08:00:00', '80.01.227-2025-08-07-in.png', NULL, '-8.2086016,113.1159229', NULL, 'SFML', 'h', '2025-08-07 12:13:13', '2025-08-08 03:26:11'),
(355, '8001335', '2025-08-07', '2025-08-07 19:17:00', '2025-08-08 08:04:00', '8001335-2025-08-07-in.png', '8001335-2025-08-07-out.png', '-8.2085886,113.1159215', '-8.2085673,113.1157968', 'SFML', 'h', '2025-08-07 12:17:03', '2025-08-08 01:04:24'),
(356, '80.01.223', '2025-08-08', '2025-08-08 05:50:00', '2025-08-08 15:00:00', NULL, '80.01.223-2025-08-08-out.png', NULL, '-8.208881558430953,113.1159432689189', '0987', 'h', '2025-08-07 22:50:27', '2025-08-08 08:00:46'),
(357, '80.01.202', '2025-08-08', '2025-08-08 05:59:00', '2025-08-08 15:01:00', '80.01.202-2025-08-08-in.png', '80.01.202-2025-08-08-out.png', '-8.20844,113.1156608', '-8.2088906,113.1158536', '0987', 'h', '2025-08-07 23:06:12', '2025-08-08 08:01:16'),
(358, '80.01.225', '2025-08-08', '2025-08-08 05:58:00', '2025-08-08 13:55:00', '80.01.225-2025-08-08-in.png', '80.01.225-2025-08-08-out.png', '-8.2086065,113.1155191', '-8.2086192,113.1155185', 'JUMA', 'h', '2025-08-07 23:08:50', '2025-08-08 06:55:30'),
(359, '8001331', '2025-08-08', '2025-08-08 06:23:00', '2025-08-08 15:02:00', '8001331-2025-08-08-in.png', '8001331-2025-08-08-out.png', '-8.208790033527025,113.11603586206067', '-8.208792389165938,113.1159941517794', '0987', 'h', '2025-08-07 23:23:02', '2025-08-08 08:02:03'),
(360, '80.01.229', '2025-08-08', '2025-08-08 06:28:00', '2025-08-08 13:32:00', '80.01.229-2025-08-08-in.png', '80.01.229-2025-08-08-out.png', '-8.208819,113.1157957', '-8.2088084,113.1157988', 'SFPG', 'h', '2025-08-07 23:28:44', '2025-08-08 06:32:32'),
(361, '80.08.233', '2025-08-08', '2025-08-08 06:30:00', '2025-08-08 13:45:00', '80.08.233-2025-08-08-in.png', '80.08.233-2025-08-08-out.png', '-8.2088329,113.1157876', '-8.2088196,113.1157905', 'SFPG', 'h', '2025-08-07 23:30:41', '2025-08-08 06:45:07'),
(362, '8001230', '2025-08-08', '2025-08-08 06:42:00', '2025-08-08 13:44:00', '8001230-2025-08-08-in.png', '8001230-2025-08-08-out.png', '-8.2088179,113.1157997', '-8.2088022,113.1157853', 'SFPG', 'h', '2025-08-07 23:42:41', '2025-08-08 06:44:01'),
(363, '80.01.224', '2025-08-08', '2025-08-08 06:47:00', '2025-08-08 14:16:00', '80.01.224-2025-08-08-in.png', '80.01.224-2025-08-08-out.png', '-8.2085845,113.1159037', '-8.2086866,113.1159496', 'SFPG', 'h', '2025-08-07 23:47:02', '2025-08-08 07:16:46'),
(364, '80.01.234', '2025-08-08', '2025-08-08 07:19:00', '2025-08-08 14:08:00', '80.01.234-2025-08-08-in.png', '80.01.234-2025-08-08-out.png', '-8.208571121679418,113.11565673308499', '-8.20862847186357,113.11568016071493', 'SFPG', 'h', '2025-08-08 00:19:38', '2025-08-08 07:08:06'),
(365, '80.01.221', '2025-08-08', '2025-08-08 07:21:00', '2025-08-08 13:31:00', '80.01.221-2025-08-08-in.png', '80.01.221-2025-08-08-out.png', '-8.2086368,113.1159005', '-8.2086256,113.1158217', 'ATLM', 'h', '2025-08-08 00:21:38', '2025-08-08 06:31:47'),
(366, '80.01.227', '2025-08-08', '2025-08-08 19:15:00', '2025-08-09 07:35:00', NULL, '80.01.227-2025-08-08-out.png', NULL, '-8.2085738,113.1160244', 'SFML', 'h', '2025-08-08 03:25:12', '2025-08-09 00:35:08'),
(367, '80.01.220', '2025-08-08', '2025-08-08 14:12:00', NULL, '80.01.220-2025-08-08-in.png', NULL, '-8.2084929,113.1155356', NULL, 'JNZS', 'h', '2025-08-08 07:12:10', '2025-08-08 07:12:10'),
(368, '8001335', '2025-08-08', '2025-08-08 19:26:00', '2025-08-09 07:30:00', NULL, NULL, NULL, NULL, 'SFML', 'h', '2025-08-08 12:25:07', '2025-08-08 12:46:58'),
(369, '80.01.225', '2025-08-09', '2025-08-09 07:01:00', '2025-08-09 15:11:00', '80.01.225-2025-08-09-in.png', '80.01.225-2025-08-09-out.png', '-8.2085963,113.1155728', '-8.2086181,113.1155273', 'SFPG', 'h', '2025-08-09 00:01:04', '2025-08-09 08:11:31'),
(370, '80.01.224', '2025-08-09', '2025-08-09 07:04:00', '2025-08-09 13:48:00', '80.01.224-2025-08-09-in.png', '80.01.224-2025-08-09-out.png', '-8.2085699,113.1158603', '-8.2085598,113.1158031', 'SFPG', 'h', '2025-08-09 00:04:07', '2025-08-09 06:48:33'),
(371, '80.01.229', '2025-08-09', '2025-08-09 07:14:00', '2025-08-09 13:37:00', '80.01.229-2025-08-09-in.png', '80.01.229-2025-08-09-out.png', '-8.2087489,113.1156939', '-8.2084652,113.11565', 'SFPG', 'h', '2025-08-09 00:14:40', '2025-08-09 06:37:07'),
(372, '8001230', '2025-08-09', '2025-08-09 07:17:00', '2025-08-09 13:37:00', '8001230-2025-08-09-in.png', '8001230-2025-08-09-out.png', '-8.2084177,113.1156776', '-8.2084465,113.1156565', 'SFPG', 'h', '2025-08-09 00:17:59', '2025-08-09 06:37:11'),
(373, '80.01.234', '2025-08-09', '2025-08-09 07:19:00', '2025-08-09 14:07:00', '80.01.234-2025-08-09-in.png', '80.01.234-2025-08-09-out.png', '-8.208524717351217,113.11554522643235', '-8.208628090170865,113.11571524101464', 'SFPG', 'h', '2025-08-09 00:19:48', '2025-08-09 07:07:55'),
(374, '80.08.233', '2025-08-09', '2025-08-09 07:24:00', '2025-08-09 13:34:00', '80.08.233-2025-08-09-in.png', '80.08.233-2025-08-09-out.png', '-8.2088126,113.1157867', '-8.2088108,113.1157751', 'SFPG', 'h', '2025-08-09 00:24:13', '2025-08-09 06:34:08'),
(375, '80.01.221', '2025-08-09', '2025-08-09 07:24:00', '2025-08-09 13:41:00', '80.01.221-2025-08-09-in.png', '80.01.221-2025-08-09-out.png', '-8.208638,113.1158311', '-8.2086651,113.115865', 'ATLM', 'h', '2025-08-09 00:24:25', '2025-08-09 06:41:07'),
(376, '80.08.232', '2025-08-09', '2025-08-09 13:15:00', '2025-08-09 19:35:00', '80.08.232-2025-08-09-in.png', '80.08.232-2025-08-09-out.png', '-8.2088222,113.1158079', '-8.2088004,113.1157989', 'SFSR', 'h', '2025-08-09 06:15:50', '2025-08-09 12:35:51'),
(377, '80.01.220', '2025-08-09', '2025-08-09 13:43:00', '2025-08-09 20:32:00', '80.01.220-2025-08-09-in.png', '80.01.220-2025-08-09-out.png', '-8.2087033,113.1159405', '-8.2086291,113.1154864', 'JNZS', 'h', '2025-08-09 06:43:06', '2025-08-09 13:32:07'),
(378, '80.08.232', '2025-08-10', '2025-08-10 13:13:00', '2025-08-10 19:31:00', '80.08.232-2025-08-10-in.png', '80.08.232-2025-08-10-out.png', '-8.2088252,113.1158145', '-8.2088734,113.1158134', 'SFSR', 'h', '2025-08-10 06:13:39', '2025-08-10 12:31:30'),
(379, '80.01.224', '2025-08-11', '2025-08-11 07:07:00', '2025-08-11 14:26:00', '80.01.224-2025-08-11-in.png', '80.01.224-2025-08-11-out.png', '-8.2085953,113.1159149', '-8.2085626,113.1158427', 'SFPG', 'h', '2025-08-11 00:07:33', '2025-08-11 07:26:50'),
(380, '8001335', '2025-08-11', '2025-08-11 07:08:00', '2025-08-11 14:26:00', '8001335-2025-08-11-in.png', '8001335-2025-08-11-out.png', '-8.2085809,113.1159171', '-8.208558,113.1157979', 'SFPG', 'h', '2025-08-11 00:08:24', '2025-08-11 07:26:49'),
(381, '80.01.225', '2025-08-11', '2025-08-11 07:10:00', '2025-08-11 15:54:00', '80.01.225-2025-08-11-in.png', '80.01.225-2025-08-11-out.png', '-8.2085872,113.1155337', '-8.2086162,113.1155076', 'ATEM', 'h', '2025-08-11 00:10:50', '2025-08-11 08:54:19'),
(382, '80.01.223', '2025-08-11', '2025-08-11 07:11:00', NULL, '80.01.223-2025-08-11-in.png', NULL, '-8.208572015307606,113.11562080592067', NULL, '0107', 'h', '2025-08-11 00:11:35', '2025-08-11 00:11:35'),
(383, '80.01.234', '2025-08-11', '2025-08-11 07:16:00', '2025-08-11 14:00:00', '80.01.234-2025-08-11-in.png', '80.01.234-2025-08-11-out.png', '-8.20864801618215,113.1157503972471', '-8.2086344588788,113.11573493906864', 'SFPG', 'h', '2025-08-11 00:16:53', '2025-08-11 07:00:08'),
(384, '80.01.220', '2025-08-11', '2025-08-11 07:19:00', '2025-08-11 15:55:00', '80.01.220-2025-08-11-in.png', '80.01.220-2025-08-11-out.png', '-8.2085802,113.1155133', '-8.2083997,113.115426', 'JNZH', 'h', '2025-08-11 00:19:36', '2025-08-11 08:55:02'),
(385, '80.01.202', '2025-08-11', '2025-08-11 07:25:00', '2025-08-11 15:34:00', '80.01.202-2025-08-11-in.png', '80.01.202-2025-08-11-out.png', '-8.2086704,113.1156611', '-8.2088806,113.1158506', '0107', 'h', '2025-08-11 00:25:15', '2025-08-11 08:34:23'),
(386, '80.01.221', '2025-08-11', '2025-08-11 07:25:00', '2025-08-11 13:48:00', '80.01.221-2025-08-11-in.png', '80.01.221-2025-08-11-out.png', '-8.2086088,113.115772', '-8.2086593,113.1158844', 'ATLM', 'h', '2025-08-11 00:25:26', '2025-08-11 06:48:55'),
(387, '8001331', '2025-08-11', '2025-08-11 07:32:00', '2025-08-11 15:47:00', '8001331-2025-08-11-in.png', '8001331-2025-08-11-out.png', '-8.208786759868127,113.11620374551227', '-8.208776334115372,113.1159536374228', 'MNGN', 'h', '2025-08-11 00:32:48', '2025-08-11 08:47:42'),
(388, '80.01.227', '2025-08-11', '2025-08-11 07:15:00', '2025-08-11 13:30:00', NULL, NULL, NULL, NULL, 'SFPG', 'h', '2025-08-11 01:01:49', '2025-08-11 07:07:54'),
(389, '80.01.229', '2025-08-11', '2025-08-11 12:59:00', '2025-08-11 19:31:00', '80.01.229-2025-08-11-in.png', '80.01.229-2025-08-11-out.png', '-8.2087265,113.1156192', '-8.2088027,113.115787', 'SFSR', 'h', '2025-08-11 05:59:47', '2025-08-11 12:31:42'),
(390, '80.08.232', '2025-08-11', '2025-08-11 13:26:00', '2025-08-11 19:36:00', '80.08.232-2025-08-11-in.png', '80.08.232-2025-08-11-out.png', '-8.2088323,113.1157889', '-8.2088439,113.1158136', 'SFSR', 'h', '2025-08-11 06:26:25', '2025-08-11 12:36:20'),
(391, '80.08.233', '2025-08-11', '2025-08-11 13:36:00', NULL, '80.08.233-2025-08-11-in.png', NULL, '-8.2088237,113.1157952', NULL, 'SFSR', 'h', '2025-08-11 06:36:00', '2025-08-11 06:36:00'),
(392, '8001230', '2025-08-11', '2025-08-11 13:36:00', NULL, '8001230-2025-08-11-in.png', NULL, '-8.2088121,113.1157967', NULL, 'SFSR', 'h', '2025-08-11 06:36:38', '2025-08-11 06:36:38'),
(393, '80.01.224', '2025-08-12', '2025-08-12 07:02:00', '2025-08-12 14:34:00', '80.01.224-2025-08-12-in.png', '80.01.224-2025-08-12-out.png', '-8.2085818,113.1158981', '-8.2085785,113.1159247', 'SFPG', 'h', '2025-08-12 00:02:06', '2025-08-12 07:34:45'),
(394, '80.01.225', '2025-08-12', '2025-08-12 07:05:00', '2025-08-12 15:17:00', '80.01.225-2025-08-12-in.png', '80.01.225-2025-08-12-out.png', '-8.2086114,113.1155045', '-8.2086138,113.1155218', 'ATEM', 'h', '2025-08-12 00:05:39', '2025-08-12 08:17:05'),
(395, '8001335', '2025-08-12', '2025-08-12 07:08:00', '2025-08-12 14:35:00', '8001335-2025-08-12-in.png', '8001335-2025-08-12-out.png', '-8.2085645,113.1158376', '-8.2085909,113.1159267', 'SFPG', 'h', '2025-08-12 00:08:06', '2025-08-12 07:35:21'),
(396, '80.01.234', '2025-08-12', '2025-08-12 07:13:00', '2025-08-12 13:36:00', '80.01.234-2025-08-12-in.png', '80.01.234-2025-08-12-out.png', '-8.20846768805491,113.11564863282732', '-8.208666408831663,113.1157596051564', 'SFPG', 'h', '2025-08-12 00:13:02', '2025-08-12 06:36:06'),
(397, '8001230', '2025-08-12', '2025-08-12 07:17:00', '2025-08-12 13:40:00', '8001230-2025-08-12-in.png', '8001230-2025-08-12-out.png', '-8.2084397,113.1156769', '-8.2084577,113.1156594', 'SFPG', 'h', '2025-08-12 00:17:17', '2025-08-12 06:40:49'),
(398, '80.01.220', '2025-08-12', '2025-08-12 07:18:00', '2025-08-12 15:59:00', '80.01.220-2025-08-12-in.png', '80.01.220-2025-08-12-out.png', '-8.2084694,113.1155818', '-8.2085255,113.1155488', 'JNZH', 'h', '2025-08-12 00:18:13', '2025-08-12 08:59:17'),
(399, '80.08.233', '2025-08-12', '2025-08-12 07:22:00', '2025-08-12 13:41:00', '80.08.233-2025-08-12-in.png', '80.08.233-2025-08-12-out.png', '-8.2088032,113.1157935', '-8.2084594,113.1156384', 'SFPG', 'h', '2025-08-12 00:22:59', '2025-08-12 06:41:31'),
(400, '80.01.202', '2025-08-12', '2025-08-12 07:23:00', '2025-08-12 15:38:00', '80.01.202-2025-08-12-in.png', '80.01.202-2025-08-12-out.png', '-8.2086073,113.1156541', '-8.2084362,113.1156734', '0107', 'h', '2025-08-12 00:23:26', '2025-08-12 08:38:09'),
(401, '8001331', '2025-08-12', '2025-08-12 07:25:00', '2025-08-12 15:34:00', '8001331-2025-08-12-in.png', '8001331-2025-08-12-out.png', '-8.20867300848032,113.1160309573189', '-8.20874037263279,113.11600323372453', 'MNGN', 'h', '2025-08-12 00:25:06', '2025-08-12 08:34:11'),
(402, '80.01.221', '2025-08-12', '2025-08-12 07:27:00', '2025-08-12 13:35:00', '80.01.221-2025-08-12-in.png', '80.01.221-2025-08-12-out.png', '-8.2085817,113.1157613', '-8.2086164,113.1157066', 'ATLM', 'h', '2025-08-12 00:27:00', '2025-08-12 06:35:39'),
(403, '80.01.223', '2025-08-12', '2025-08-12 07:32:00', NULL, '80.01.223-2025-08-12-in.png', NULL, '-8.208904337873728,113.11591432946378', NULL, '0107', 'h', '2025-08-12 00:32:28', '2025-08-12 00:32:28'),
(404, '80.01.229', '2025-08-12', '2025-08-12 12:56:00', '2025-08-12 19:37:00', '80.01.229-2025-08-12-in.png', '80.01.229-2025-08-12-out.png', '-8.2086466,113.1156937', '-8.2088029,113.1157901', 'SFSR', 'h', '2025-08-12 05:56:40', '2025-08-12 12:37:12'),
(405, '80.01.227', '2025-08-12', '2025-08-12 12:57:00', '2025-08-12 19:33:00', '80.01.227-2025-08-12-in.png', '80.01.227-2025-08-12-out.png', '-8.2087077,113.1159387', '-8.2085778,113.116022', 'SFSR', 'h', '2025-08-12 05:57:56', '2025-08-12 12:33:04'),
(406, '80.08.232', '2025-08-12', '2025-08-12 13:21:00', '2025-08-12 19:35:00', '80.08.232-2025-08-12-in.png', '80.08.232-2025-08-12-out.png', '-8.2089529,113.115874', '-8.2088123,113.1158524', 'SFSR', 'h', '2025-08-12 06:21:08', '2025-08-12 12:35:51'),
(407, '80.01.224', '2025-08-13', '2025-08-13 07:01:00', '2025-08-13 13:35:00', '80.01.224-2025-08-13-in.png', NULL, '-8.2085815,113.1158689', NULL, 'SFPG', 'h', '2025-08-13 00:01:35', '2025-08-15 09:03:42'),
(408, '8001335', '2025-08-13', '2025-08-13 07:12:00', '2025-08-13 14:21:00', '8001335-2025-08-13-in.png', '8001335-2025-08-13-out.png', '-8.208564,113.1158221', '-8.2085837,113.1158319', 'SFPG', 'h', '2025-08-13 00:12:43', '2025-08-13 07:21:54'),
(409, '80.01.223', '2025-08-13', '2025-08-13 07:13:00', '2025-08-13 15:30:00', NULL, '80.01.223-2025-08-13-out.png', NULL, '-8.208911599632831,113.11589016188096', '0107', 'h', '2025-08-13 00:13:45', '2025-08-13 08:30:42'),
(410, '80.01.220', '2025-08-13', '2025-08-13 07:14:00', NULL, '80.01.220-2025-08-13-in.png', NULL, '-8.2084931,113.1155682', NULL, 'JNZH', 'h', '2025-08-13 00:14:28', '2025-08-13 00:14:28'),
(411, '80.01.225', '2025-08-13', '2025-08-13 07:17:00', '2025-08-13 18:43:00', '80.01.225-2025-08-13-in.png', '80.01.225-2025-08-13-out.png', '-8.2085662,113.1155509', '-8.2086212,113.1155092', 'ATEM', 'h', '2025-08-13 00:17:43', '2025-08-13 11:43:47'),
(412, '80.08.233', '2025-08-13', '2025-08-13 07:17:00', '2025-08-13 13:45:00', '80.08.233-2025-08-13-in.png', '80.08.233-2025-08-13-out.png', '-8.2087307,113.1158568', '-8.2088083,113.1157926', 'SFPG', 'h', '2025-08-13 00:17:54', '2025-08-13 06:45:16'),
(413, '80.01.229', '2025-08-13', '2025-08-13 07:19:00', '2025-08-13 13:43:00', '80.01.229-2025-08-13-in.png', '80.01.229-2025-08-13-out.png', '-8.2086057,113.1156904', '-8.2088138,113.1157965', 'SFPG', 'h', '2025-08-13 00:19:10', '2025-08-13 06:43:23'),
(414, '80.01.202', '2025-08-13', '2025-08-13 07:20:00', '2025-08-13 15:36:00', '80.01.202-2025-08-13-in.png', '80.01.202-2025-08-13-out.png', '-8.2087049,113.1156331', '-8.2089037,113.1158554', '0107', 'h', '2025-08-13 00:20:06', '2025-08-13 08:36:52'),
(415, '8001230', '2025-08-13', '2025-08-13 07:20:00', '2025-08-13 13:49:00', '8001230-2025-08-13-in.png', '8001230-2025-08-13-out.png', '-8.2084386,113.1156779', '-8.2086351,113.1156197', 'SFPG', 'h', '2025-08-13 00:20:48', '2025-08-13 06:49:15'),
(416, '80.01.234', '2025-08-13', '2025-08-13 07:22:00', '2025-08-13 13:44:00', '80.01.234-2025-08-13-in.png', '80.01.234-2025-08-13-out.png', '-8.20859862791506,113.11566598222913', '-8.208653652245067,113.11575513917772', 'SFPG', 'h', '2025-08-13 00:22:11', '2025-08-13 06:44:43'),
(417, '8001331', '2025-08-13', '2025-08-13 07:24:00', '2025-08-13 15:35:00', '8001331-2025-08-13-in.png', '8001331-2025-08-13-out.png', '-8.208770622003046,113.11604085291937', '-8.20881974379282,113.11598165349427', 'MNGN', 'h', '2025-08-13 00:24:53', '2025-08-13 08:35:03'),
(418, '80.01.221', '2025-08-13', '2025-08-13 07:26:00', '2025-08-13 13:43:00', '80.01.221-2025-08-13-in.png', '80.01.221-2025-08-13-out.png', '-8.2085825,113.1157654', '-8.2087317,113.1157862', 'ATLM', 'h', '2025-08-13 00:26:44', '2025-08-13 06:43:48'),
(419, '80.08.232', '2025-08-13', '2025-08-13 13:05:00', '2025-08-13 19:31:00', '80.08.232-2025-08-13-in.png', '80.08.232-2025-08-13-out.png', '-8.209097,113.1157865', '-8.2088212,113.1158098', 'SFSR', 'h', '2025-08-13 06:05:29', '2025-08-13 12:31:33'),
(420, '80.01.227', '2025-08-13', '2025-08-13 13:16:00', '2025-08-13 19:35:00', '80.01.227-2025-08-13-in.png', '80.01.227-2025-08-13-out.png', '-8.2085837,113.1160248', '-8.2085825,113.1160261', 'SFSR', 'h', '2025-08-13 06:16:02', '2025-08-13 12:35:21'),
(421, '80.01.225', '2025-08-14', '2025-08-14 05:30:00', '2025-08-14 17:42:00', '80.01.225-2025-08-14-in.png', '80.01.225-2025-08-14-out.png', '-8.2086133,113.1155139', '-8.2086157,113.115507', 'ATEM', 'h', '2025-08-13 22:30:15', '2025-08-14 10:42:25'),
(422, '8001331', '2025-08-14', '2025-08-14 05:37:00', '2025-08-14 15:39:00', '8001331-2025-08-14-in.png', '8001331-2025-08-14-out.png', '-8.208793303838789,113.11586136367617', '-8.208745306388693,113.11594736544747', 'MNGN', 'h', '2025-08-13 22:37:21', '2025-08-14 08:39:12'),
(423, '80.01.223', '2025-08-14', '2025-08-14 05:38:00', '2025-08-14 16:00:00', '80.01.223-2025-08-14-in.png', '80.01.223-2025-08-14-out.png', '-8.208676547572741,113.1156540826912', '-8.208958220792592,113.1159027090668', '0107', 'h', '2025-08-13 22:38:54', '2025-08-14 09:00:31'),
(424, '80.01.202', '2025-08-14', '2025-08-14 05:40:00', '2025-08-14 15:32:00', '80.01.202-2025-08-14-in.png', '80.01.202-2025-08-14-out.png', '-8.2088868,113.1158811', '-8.2088905,113.1158619', '0107', 'h', '2025-08-13 22:40:29', '2025-08-14 08:32:44'),
(425, '8001230', '2025-08-14', '2025-08-14 06:17:00', '2025-08-14 14:12:00', '8001230-2025-08-14-in.png', '8001230-2025-08-14-out.png', '-8.2087097,113.1160269', '-8.208549,113.1155488', 'SFPG', 'h', '2025-08-13 23:17:45', '2025-08-14 07:12:35'),
(426, '80.01.224', '2025-08-14', '2025-08-14 07:11:00', '2025-08-14 13:30:00', '80.01.224-2025-08-14-in.png', '80.01.224-2025-08-14-out.png', '-8.2085934,113.1159054', '-8.2084087,113.1158382', 'SFPG', 'h', '2025-08-14 00:11:08', '2025-08-14 06:30:13'),
(427, '80.01.234', '2025-08-14', '2025-08-14 07:13:00', '2025-08-14 13:34:00', '80.01.234-2025-08-14-in.png', '80.01.234-2025-08-14-out.png', '-8.20858129217875,113.11567316999333', '-8.208673505632797,113.11566808231171', 'SFPG', 'h', '2025-08-14 00:13:40', '2025-08-14 06:34:05'),
(428, '80.08.233', '2025-08-14', '2025-08-14 07:19:00', '2025-08-14 14:12:00', '80.08.233-2025-08-14-in.png', '80.08.233-2025-08-14-out.png', '-8.2088048,113.1157883', '-8.2084272,113.1156779', 'SFPG', 'h', '2025-08-14 00:19:14', '2025-08-14 07:12:20'),
(429, '80.01.221', '2025-08-14', '2025-08-14 08:00:00', '2025-08-14 13:39:00', '80.01.221-2025-08-14-in.png', '80.01.221-2025-08-14-out.png', '-8.2086879,113.1158485', '-8.2087402,113.1157828', 'ATLM', 'h', '2025-08-14 01:00:49', '2025-08-14 06:39:44'),
(430, '8001335', '2025-08-14', '2025-08-14 13:29:00', '2025-08-14 19:57:00', '8001335-2025-08-14-in.png', '8001335-2025-08-14-out.png', '-8.2085975,113.1158352', '-8.2085648,113.1158685', 'SFSR', 'h', '2025-08-14 06:29:13', '2025-08-14 12:57:06'),
(431, '80.01.229', '2025-08-14', '2025-08-14 13:11:00', '2025-08-14 19:39:00', NULL, '80.01.229-2025-08-14-out.png', NULL, '-8.2088077,113.1157926', 'SFSR', 'h', '2025-08-14 09:12:05', '2025-08-14 12:39:00'),
(432, '80.08.232', '2025-08-14', '2025-08-14 13:12:00', '2025-08-14 19:32:00', NULL, '80.08.232-2025-08-14-out.png', NULL, '-8.2088059,113.1157854', 'SFSR', 'h', '2025-08-14 09:12:23', '2025-08-14 12:32:04'),
(433, '80.01.227', '2025-08-14', '2025-08-14 19:19:00', '2025-08-15 07:35:00', '80.01.227-2025-08-14-in.png', '80.01.227-2025-08-14-out.png', '-8.2085814,113.1160274', '-8.2085808,113.1160155', 'SFML', 'h', '2025-08-14 12:19:36', '2025-08-15 00:35:14'),
(434, '80.01.225', '2025-08-15', '2025-08-15 05:29:00', '2025-08-15 14:52:00', '80.01.225-2025-08-15-in.png', '80.01.225-2025-08-15-out.png', '-8.2086095,113.1155023', '-8.2085996,113.1153497', 'JUMA', 'h', '2025-08-14 22:29:39', '2025-08-15 07:52:16'),
(435, '8001331', '2025-08-15', '2025-08-15 05:33:00', '2025-08-15 15:20:00', '8001331-2025-08-15-in.png', '8001331-2025-08-15-out.png', '-8.208878299993579,113.11603696490207', '-8.208899952376079,113.11608539579186', '0987', 'h', '2025-08-14 22:33:19', '2025-08-15 08:20:21'),
(436, '80.01.202', '2025-08-15', '2025-08-15 06:06:00', '2025-08-15 15:04:00', '80.01.202-2025-08-15-in.png', '80.01.202-2025-08-15-out.png', '-8.2088824,113.1158599', '-8.2088773,113.1158562', '0987', 'h', '2025-08-14 23:06:19', '2025-08-15 08:04:04'),
(437, '80.01.229', '2025-08-15', '2025-08-15 06:09:00', '2025-08-15 14:21:00', '80.01.229-2025-08-15-in.png', '80.01.229-2025-08-15-out.png', '-8.2088197,113.1158002', '-8.2085695,113.1156941', 'SFPG', 'h', '2025-08-14 23:09:25', '2025-08-15 07:21:42'),
(438, '80.01.234', '2025-08-15', '2025-08-15 06:16:00', '2025-08-15 13:35:00', '80.01.234-2025-08-15-in.png', '80.01.234-2025-08-15-out.png', '-8.2088153,113.1157947', '-8.20869442905237,113.11580993478586', 'SFPG', 'h', '2025-08-14 23:16:13', '2025-08-15 06:35:20'),
(439, '80.08.233', '2025-08-15', '2025-08-15 06:16:00', '2025-08-15 14:21:00', '80.08.233-2025-08-15-in.png', '80.08.233-2025-08-15-out.png', '-8.2088072,113.1157935', '-8.2085523,113.1156896', 'SFPG', 'h', '2025-08-14 23:16:24', '2025-08-15 07:21:43'),
(440, '8001230', '2025-08-15', '2025-08-15 06:51:00', NULL, '8001230-2025-08-15-in.png', NULL, '-8.20864264785376,113.11569391433838', NULL, 'SFPG', 'h', '2025-08-14 23:51:39', '2025-08-14 23:51:39'),
(441, '80.01.224', '2025-08-15', '2025-08-15 07:18:00', '2025-08-15 13:55:00', '80.01.224-2025-08-15-in.png', '80.01.224-2025-08-15-out.png', '-8.2085617,113.1158551', '-8.2087487,113.1159701', 'SFPG', 'h', '2025-08-15 00:18:01', '2025-08-15 06:55:09'),
(442, '80.01.221', '2025-08-15', '2025-08-15 07:34:00', '2025-08-15 13:43:00', '80.01.221-2025-08-15-in.png', '80.01.221-2025-08-15-out.png', '-8.2088592,113.1160869', '-8.2085767,113.1157722', 'ATLM', 'h', '2025-08-15 00:34:41', '2025-08-15 06:43:23'),
(443, '80.08.232', '2025-08-15', '2025-08-15 13:16:00', '2025-08-15 19:30:00', '80.08.232-2025-08-15-in.png', '80.08.232-2025-08-15-out.png', '-8.2088078,113.1157832', '-8.2088398,113.1158097', 'SFSR', 'h', '2025-08-15 06:16:04', '2025-08-15 12:30:35'),
(444, '80.01.220', '2025-08-15', '2025-08-15 14:20:00', NULL, '80.01.220-2025-08-15-in.png', NULL, '-8.2085739,113.1156961', NULL, 'JNZS', 'h', '2025-08-15 07:20:02', '2025-08-15 07:20:02'),
(445, '80.01.227', '2025-08-15', '2025-08-15 19:21:00', '2025-08-16 07:31:00', NULL, '80.01.227-2025-08-15-out.png', NULL, '-8.2087029,113.1158828', 'SFML', 'h', '2025-08-15 12:21:38', '2025-08-16 00:31:50'),
(446, '8001335', '2025-08-15', '2025-08-15 19:21:00', '2025-08-16 07:34:00', '8001335-2025-08-15-in.png', '8001335-2025-08-15-out.png', '-8.2085869,113.1158903', '-8.2085662,113.1157975', 'SFML', 'h', '2025-08-15 12:21:57', '2025-08-16 00:34:45'),
(447, '80.01.229', '2025-08-16', '2025-08-16 07:06:00', '2025-08-16 13:43:00', '80.01.229-2025-08-16-in.png', '80.01.229-2025-08-16-out.png', '-8.2087384,113.1156001', '-8.2087299,113.1156666', 'SFPG', 'h', '2025-08-16 00:06:33', '2025-08-16 06:43:35'),
(448, '80.01.234', '2025-08-16', '2025-08-16 07:11:00', '2025-08-16 13:32:00', '80.01.234-2025-08-16-in.png', '80.01.234-2025-08-16-out.png', '-8.208678391429139,113.11566786449762', '-8.208675578032484,113.11569679963438', 'SFPG', 'h', '2025-08-16 00:11:42', '2025-08-16 06:32:04'),
(449, '80.01.224', '2025-08-16', '2025-08-16 07:12:00', '2025-08-16 13:37:00', '80.01.224-2025-08-16-in.png', '80.01.224-2025-08-16-out.png', '-8.2085832,113.1159001', '-8.2085617,113.1157989', 'SFPG', 'h', '2025-08-16 00:12:23', '2025-08-16 06:37:39'),
(450, '80.01.225', '2025-08-16', '2025-08-16 07:12:00', '2025-08-16 14:16:00', '80.01.225-2025-08-16-in.png', '80.01.225-2025-08-16-out.png', '-8.2085978,113.1155253', '-8.2086285,113.1154646', 'SFPG', 'h', '2025-08-16 00:12:27', '2025-08-16 07:16:17'),
(451, '80.08.233', '2025-08-16', '2025-08-16 07:20:00', '2025-08-16 13:44:00', '80.08.233-2025-08-16-in.png', '80.08.233-2025-08-16-out.png', '-8.2088069,113.1157926', '-8.2087013,113.1156334', 'SFPG', 'h', '2025-08-16 00:20:25', '2025-08-16 06:44:06'),
(452, '8001230', '2025-08-16', '2025-08-16 07:23:00', '2025-08-16 13:49:00', '8001230-2025-08-16-in.png', '8001230-2025-08-16-out.png', '-8.2088061,113.1157857', '-8.2085807,113.1155251', 'SFPG', 'h', '2025-08-16 00:23:15', '2025-08-16 06:49:05'),
(453, '80.01.221', '2025-08-16', '2025-08-16 07:26:00', '2025-08-16 13:32:00', '80.01.221-2025-08-16-in.png', '80.01.221-2025-08-16-out.png', '-8.208588,113.11581', '-8.2087566,113.1159342', 'ATLM', 'h', '2025-08-16 00:26:04', '2025-08-16 06:32:07'),
(454, '80.01.220', '2025-08-16', '2025-08-16 13:48:00', '2025-08-16 20:39:00', '80.01.220-2025-08-16-in.png', '80.01.220-2025-08-16-out.png', '-8.2085127,113.1155371', '-8.2082953,113.1155424', 'JNZS', 'h', '2025-08-16 06:48:40', '2025-08-16 13:39:05'),
(455, '80.01.227', '2025-08-16', '2025-08-16 19:19:00', '2025-08-17 07:46:00', NULL, '80.01.227-2025-08-16-out.png', NULL, '-8.2085765,113.1160155', 'SFML', 'h', '2025-08-16 12:20:07', '2025-08-17 00:46:16'),
(456, '8001335', '2025-08-16', '2025-08-16 19:25:00', '2025-08-17 07:36:00', NULL, '8001335-2025-08-16-out.png', NULL, '-8.2085549,113.1158035', 'SFML', 'h', '2025-08-16 12:49:40', '2025-08-17 00:36:44'),
(457, '80.08.232', '2025-08-17', '2025-08-17 13:15:00', '2025-08-17 19:31:00', '80.08.232-2025-08-17-in.png', '80.08.232-2025-08-17-out.png', '-8.2088366,113.1157901', '-8.2088132,113.1157968', 'SFSR', 'h', '2025-08-17 06:15:27', '2025-08-17 12:31:01'),
(458, '80.01.234', '2025-08-18', '2025-08-18 07:11:00', '2025-08-18 13:37:00', '80.01.234-2025-08-18-in.png', '80.01.234-2025-08-18-out.png', '-8.20849174425105,113.11578020775517', '-8.208678173234242,113.11566875729923', 'SFPG', 'h', '2025-08-18 00:11:36', '2025-08-18 06:37:18'),
(459, '80.01.220', '2025-08-18', '2025-08-18 07:13:00', NULL, '80.01.220-2025-08-18-in.png', NULL, '-8.2085117,113.1155341', NULL, 'JNZH', 'h', '2025-08-18 00:13:29', '2025-08-18 00:13:29'),
(460, '80.01.221', '2025-08-18', '2025-08-18 07:23:00', '2025-08-18 13:33:00', '80.01.221-2025-08-18-in.png', '80.01.221-2025-08-18-out.png', '-8.2085475,113.1156437', '-8.2087139,113.1159182', 'ATLM', 'h', '2025-08-18 00:23:54', '2025-08-18 06:33:16'),
(461, '80.08.232', '2025-08-18', '2025-08-18 07:24:00', '2025-08-18 13:31:00', '80.08.232-2025-08-18-in.png', '80.08.232-2025-08-18-out.png', '-8.2088396,113.1158094', '-8.2088579,113.1158383', 'SFPG', 'h', '2025-08-18 00:24:35', '2025-08-18 06:31:27'),
(462, '80.01.229', '2025-08-18', '2025-08-18 13:18:00', '2025-08-18 19:31:00', '80.01.229-2025-08-18-in.png', '80.01.229-2025-08-18-out.png', '-8.2087946,113.1157409', '-8.2088146,113.1157968', 'SFSR', 'h', '2025-08-18 06:18:23', '2025-08-18 12:31:58'),
(463, '80.01.224', '2025-08-18', '2025-08-18 13:23:00', '2025-08-18 19:54:00', '80.01.224-2025-08-18-in.png', '80.01.224-2025-08-18-out.png', '-8.2085809,113.1158875', '-8.2085645,113.1158174', 'SFSR', 'h', '2025-08-18 06:23:30', '2025-08-18 12:54:47'),
(464, '80.01.226', '2025-08-18', '2025-08-18 13:28:00', NULL, '80.01.226-2025-08-18-in.png', NULL, '-8.2085785,113.1160253', NULL, 'SFSR', 'h', '2025-08-18 06:28:24', '2025-08-18 06:28:24'),
(465, '8001335', '2025-08-19', '2025-08-19 07:04:00', '2025-08-19 13:52:00', '8001335-2025-08-19-in.png', '8001335-2025-08-19-out.png', '-8.2085796,113.1159198', '-8.2085816,113.1158806', 'SFPG', 'h', '2025-08-19 00:04:08', '2025-08-19 06:52:00'),
(466, '8001230', '2025-08-19', '2025-08-19 07:15:00', '2025-08-19 13:35:00', '8001230-2025-08-19-in.png', '8001230-2025-08-19-out.png', '-8.208805,113.1157912', '-8.2088027,113.115783', 'SFPG', 'h', '2025-08-19 00:15:23', '2025-08-19 06:35:26'),
(467, '80.01.234', '2025-08-19', '2025-08-19 07:16:00', '2025-08-19 14:09:00', '80.01.234-2025-08-19-in.png', '80.01.234-2025-08-19-out.png', '-8.208529301747332,113.11564079773089', '-8.208633484554314,113.11572587837955', 'SFPG', 'h', '2025-08-19 00:16:12', '2025-08-19 07:09:51'),
(468, '80.01.220', '2025-08-19', '2025-08-19 07:16:00', '2025-08-19 14:03:00', '80.01.220-2025-08-19-in.png', '80.01.220-2025-08-19-out.png', '-8.2085173,113.1155366', '-8.2084499,113.115649', 'JNZH', 'h', '2025-08-19 00:16:33', '2025-08-19 07:03:34'),
(469, '80.08.232', '2025-08-19', '2025-08-19 07:18:00', '2025-08-19 13:35:00', '80.08.232-2025-08-19-in.png', '80.08.232-2025-08-19-out.png', '-8.2088155,113.1158029', '-8.2088506,113.1158285', 'SFPG', 'h', '2025-08-19 00:18:54', '2025-08-19 06:35:23'),
(470, '80.08.233', '2025-08-19', '2025-08-19 07:20:00', '2025-08-19 13:35:00', '80.08.233-2025-08-19-in.png', '80.08.233-2025-08-19-out.png', '-8.2087104,113.1156212', '-8.2088201,113.1157992', 'SFPG', 'h', '2025-08-19 00:20:37', '2025-08-19 06:35:08'),
(471, '80.01.225', '2025-08-19', '2025-08-19 07:24:00', '2025-08-19 15:27:00', '80.01.225-2025-08-19-in.png', '80.01.225-2025-08-19-out.png', '-8.2086765,113.1154655', '-8.2086174,113.1155077', 'ATEM', 'h', '2025-08-19 00:24:53', '2025-08-19 08:27:05'),
(472, '80.01.202', '2025-08-19', '2025-08-19 07:27:00', '2025-08-19 15:36:00', '80.01.202-2025-08-19-in.png', '80.01.202-2025-08-19-out.png', '-8.208602,113.1155169', '-8.2085892,113.1155057', '0107', 'h', '2025-08-19 00:27:50', '2025-08-19 08:36:15'),
(473, '80.01.221', '2025-08-19', '2025-08-19 07:30:00', '2025-08-19 13:38:00', '80.01.221-2025-08-19-in.png', '80.01.221-2025-08-19-out.png', '-8.2086079,113.1157732', '-8.2085805,113.1157782', 'ATLM', 'h', '2025-08-19 00:30:44', '2025-08-19 06:38:25'),
(474, '8001331', '2025-08-19', '2025-08-19 07:31:00', '2025-08-19 15:32:00', '8001331-2025-08-19-in.png', '8001331-2025-08-19-out.png', '-8.20872857449803,113.11606034310346', '-8.208784219265722,113.1159818171111', 'MNGN', 'h', '2025-08-19 00:31:48', '2025-08-19 08:32:39'),
(475, '80.01.229', '2025-08-19', '2025-08-19 13:21:00', '2025-08-19 19:39:00', '80.01.229-2025-08-19-in.png', '80.01.229-2025-08-19-out.png', '-8.2086986,113.1156212', '-8.2088084,113.1157932', 'SFSR', 'h', '2025-08-19 06:21:41', '2025-08-19 12:39:20'),
(476, '80.01.224', '2025-08-19', '2025-08-19 13:23:00', '2025-08-19 19:30:00', '80.01.224-2025-08-19-in.png', NULL, '-8.2085784,113.1159012', NULL, 'SFSR', 'h', '2025-08-19 06:23:55', '2025-08-21 13:23:28'),
(477, '80.01.227', '2025-08-19', '2025-08-19 19:30:00', '2025-08-20 07:31:00', '80.01.227-2025-08-19-in.png', '80.01.227-2025-08-19-out.png', '-8.208577,113.1160202', '-8.2085805,113.1160125', 'SFML', 'h', '2025-08-19 12:30:14', '2025-08-20 00:31:11'),
(478, '80.08.232', '2025-08-20', '2025-08-20 07:06:00', '2025-08-20 14:15:00', '80.08.232-2025-08-20-in.png', '80.08.232-2025-08-20-out.png', '-8.208873,113.1158397', '-8.2088237,113.1158009', 'SFPG', 'h', '2025-08-20 00:06:33', '2025-08-20 07:15:53');
INSERT INTO `presensi` (`id`, `nik`, `tanggal`, `jam_in`, `jam_out`, `foto_in`, `foto_out`, `lokasi_in`, `lokasi_out`, `kode_jam_kerja`, `status`, `created_at`, `updated_at`) VALUES
(479, '8001335', '2025-08-20', '2025-08-20 07:12:00', '2025-08-20 13:57:00', '8001335-2025-08-20-in.png', '8001335-2025-08-20-out.png', '-8.2085742,113.1158164', '-8.2085598,113.1158429', 'SFPG', 'h', '2025-08-20 00:12:19', '2025-08-20 06:57:22'),
(480, '80.01.220', '2025-08-20', '2025-08-20 07:18:00', '2025-08-20 14:00:00', '80.01.220-2025-08-20-in.png', '80.01.220-2025-08-20-out.png', '-8.2085669,113.1155615', '-8.2082946,113.1154236', 'JNZH', 'h', '2025-08-20 00:18:00', '2025-08-20 07:00:52'),
(481, '80.08.233', '2025-08-20', '2025-08-20 07:18:00', '2025-08-20 13:10:00', '80.08.233-2025-08-20-in.png', '80.08.233-2025-08-20-out.png', '-8.2087213,113.1156003', '-8.2088071,113.1157927', 'SFPG', 'h', '2025-08-20 00:18:59', '2025-08-20 06:10:26'),
(482, '80.01.225', '2025-08-20', '2025-08-20 07:24:00', '2025-08-20 15:42:00', '80.01.225-2025-08-20-in.png', '80.01.225-2025-08-20-out.png', '-8.2086129,113.1155135', '-8.2086064,113.1154821', 'ATEM', 'h', '2025-08-20 00:24:12', '2025-08-20 08:42:58'),
(483, '80.01.234', '2025-08-20', '2025-08-20 07:24:00', '2025-08-20 13:42:00', '80.01.234-2025-08-20-in.png', '80.01.234-2025-08-20-out.png', '-8.208493682291799,113.11562933533376', '-8.208680180075424,113.11569350433693', 'SFPG', 'h', '2025-08-20 00:24:37', '2025-08-20 06:42:54'),
(484, '80.01.202', '2025-08-20', '2025-08-20 07:26:00', '2025-08-20 15:35:00', '80.01.202-2025-08-20-in.png', '80.01.202-2025-08-20-out.png', '-8.2085023,113.1158291', '-8.2089644,113.1158264', '0107', 'h', '2025-08-20 00:26:48', '2025-08-20 08:35:53'),
(485, '80.01.221', '2025-08-20', '2025-08-20 07:36:00', '2025-08-20 13:39:00', '80.01.221-2025-08-20-in.png', '80.01.221-2025-08-20-out.png', '-8.2086324,113.1158252', '-8.2087228,113.1158005', 'ATLM', 'h', '2025-08-20 00:36:16', '2025-08-20 06:39:20'),
(486, '8001331', '2025-08-20', '2025-08-20 07:47:00', '2025-08-20 15:31:00', '8001331-2025-08-20-in.png', '8001331-2025-08-20-out.png', '-8.20879211333637,113.11609089433831', '-8.208775648574402,113.11596438081787', 'MNGN', 'h', '2025-08-20 00:47:52', '2025-08-20 08:31:48'),
(487, '8001230', '2025-08-20', NULL, '2025-08-20 13:09:00', NULL, '8001230-2025-08-20-out.png', NULL, '-8.208805,113.1157932', 'SFPG', 'h', '2025-08-20 06:09:44', '2025-08-20 06:09:44'),
(488, '80.01.229', '2025-08-20', '2025-08-20 13:15:00', '2025-08-20 19:33:00', '80.01.229-2025-08-20-in.png', '80.01.229-2025-08-20-out.png', '-8.2088009,113.1157824', '-8.2088088,113.1157874', 'SFSR', 'h', '2025-08-20 06:15:18', '2025-08-20 12:33:32'),
(489, '80.01.224', '2025-08-20', '2025-08-20 19:27:00', '2025-08-21 08:00:00', '80.01.224-2025-08-20-in.png', '80.01.224-2025-08-20-out.png', '-8.2085701,113.1158131', '-8.208512,113.1156828', 'SFML', 'h', '2025-08-20 12:27:50', '2025-08-21 01:00:49'),
(490, '80.01.227', '2025-08-20', '2025-08-20 19:54:00', '2025-08-21 07:34:00', NULL, '80.01.227-2025-08-20-out.png', NULL, '-8.2085816,113.1160097', 'SFML', 'h', '2025-08-20 12:54:18', '2025-08-21 00:34:59'),
(491, '8001335', '2025-08-21', '2025-08-21 07:04:00', '2025-08-21 14:02:00', '8001335-2025-08-21-in.png', '8001335-2025-08-21-out.png', '-8.2085852,113.1159374', '-8.2085915,113.1158942', 'SFPG', 'h', '2025-08-21 00:04:27', '2025-08-21 07:02:55'),
(492, '80.08.232', '2025-08-21', '2025-08-21 07:17:00', '2025-08-21 13:30:00', '80.08.232-2025-08-21-in.png', '80.08.232-2025-08-21-out.png', '-8.208892,113.1159965', '-8.2088488,113.1158221', 'SFPG', 'h', '2025-08-21 00:17:58', '2025-08-21 06:30:09'),
(493, '80.01.225', '2025-08-21', '2025-08-21 07:19:00', '2025-08-21 15:42:00', '80.01.225-2025-08-21-in.png', '80.01.225-2025-08-21-out.png', '-8.2086002,113.1155083', '-8.2086203,113.1154991', 'ATEM', 'h', '2025-08-21 00:19:24', '2025-08-21 08:42:18'),
(494, '80.01.220', '2025-08-21', '2025-08-21 07:19:00', '2025-08-21 14:10:00', '80.01.220-2025-08-21-in.png', '80.01.220-2025-08-21-out.png', '-8.2085096,113.1155429', '-8.208446,113.1156589', 'JNZH', 'h', '2025-08-21 00:19:36', '2025-08-21 07:10:36'),
(495, '80.08.233', '2025-08-21', '2025-08-21 07:20:00', NULL, '80.08.233-2025-08-21-in.png', NULL, '-8.2087871,113.1157906', NULL, 'SFPG', 'h', '2025-08-21 00:20:58', '2025-08-21 00:20:58'),
(496, '8001230', '2025-08-21', '2025-08-21 07:24:00', '2025-08-21 13:44:00', '8001230-2025-08-21-in.png', '8001230-2025-08-21-out.png', '-8.2087914,113.1157865', '-8.208779,113.1159252', 'SFPG', 'h', '2025-08-21 00:24:47', '2025-08-21 06:44:33'),
(497, '80.01.223', '2025-08-21', '2025-08-21 07:24:00', '2025-08-21 17:36:00', '80.01.223-2025-08-21-in.png', '80.01.223-2025-08-21-out.png', '-8.208617239870028,113.11552406029149', '-8.208567935103625,113.11558639481271', '0107', 'h', '2025-08-21 00:24:53', '2025-08-21 10:36:30'),
(498, '80.01.221', '2025-08-21', '2025-08-21 07:25:00', '2025-08-21 13:49:00', '80.01.221-2025-08-21-in.png', '80.01.221-2025-08-21-out.png', '-8.2085722,113.1157802', '-8.2086976,113.1159599', 'ATLM', 'h', '2025-08-21 00:25:19', '2025-08-21 06:49:23'),
(499, '80.01.229', '2025-08-21', '2025-08-21 07:27:00', '2025-08-21 13:42:00', '80.01.229-2025-08-21-in.png', '80.01.229-2025-08-21-out.png', '-8.2088032,113.1157889', '-8.2087974,113.11579', 'SFPG', 'h', '2025-08-21 00:27:16', '2025-08-21 06:42:48'),
(500, '80.01.202', '2025-08-21', '2025-08-21 07:27:00', '2025-08-21 15:33:00', '80.01.202-2025-08-21-in.png', '80.01.202-2025-08-21-out.png', '-8.2086174,113.1155119', '-8.2088916,113.1158514', '0107', 'h', '2025-08-21 00:27:33', '2025-08-21 08:33:04'),
(501, '80.01.234', '2025-08-21', '2025-08-21 07:28:00', '2025-08-21 13:34:00', '80.01.234-2025-08-21-in.png', '80.01.234-2025-08-21-out.png', '-8.208692577179638,113.11572464715394', '-8.208715173694692,113.11569341428995', 'SFPG', 'h', '2025-08-21 00:28:59', '2025-08-21 06:34:56'),
(502, '8001331', '2025-08-21', '2025-08-21 07:34:00', '2025-08-21 15:40:00', '8001331-2025-08-21-in.png', '8001331-2025-08-21-out.png', '-8.208601454866873,113.11544844209695', '-8.208604465691526,113.11588723197734', 'MNGN', 'h', '2025-08-21 00:34:37', '2025-08-21 08:40:34'),
(503, '80.01.224', '2025-08-21', '2025-08-21 19:10:00', '2025-08-22 07:30:00', NULL, '80.01.224-2025-08-21-out.png', NULL, '-8.2085529,113.1158056', 'SFML', 'h', '2025-08-21 13:06:48', '2025-08-22 00:30:11'),
(504, '80.01.223', '2025-08-22', '2025-08-22 06:03:00', '2025-08-22 15:10:00', NULL, '80.01.223-2025-08-22-out.png', NULL, '-8.208845697296036,113.11591981124192', '0987', 'h', '2025-08-21 16:43:33', '2025-08-22 08:10:46'),
(505, '80.01.225', '2025-08-22', '2025-08-22 05:52:00', '2025-08-22 14:14:00', '80.01.225-2025-08-22-in.png', '80.01.225-2025-08-22-out.png', '-8.2086048,113.1155139', '-8.2086042,113.1154577', 'JUMA', 'h', '2025-08-21 22:52:42', '2025-08-22 07:14:34'),
(506, '80.01.202', '2025-08-22', '2025-08-22 06:16:00', NULL, '80.01.202-2025-08-22-in.png', NULL, '-8.2085833,113.1155293', NULL, '0987', 'h', '2025-08-21 23:16:22', '2025-08-21 23:16:22'),
(507, '8001331', '2025-08-22', '2025-08-22 06:40:00', '2025-08-22 15:16:00', '8001331-2025-08-22-in.png', '8001331-2025-08-22-out.png', '-8.208572857768361,113.11557099928788', '-8.208754888221392,113.11593823603828', '0987', 'h', '2025-08-21 23:40:12', '2025-08-22 08:16:42'),
(508, '8001335', '2025-08-22', '2025-08-22 07:10:00', '2025-08-22 13:38:00', '8001335-2025-08-22-in.png', '8001335-2025-08-22-out.png', '-8.2085952,113.115933', '-8.208581,113.1158603', 'SFPG', 'h', '2025-08-22 00:10:54', '2025-08-22 06:38:49'),
(509, '8001230', '2025-08-22', '2025-08-22 07:17:00', '2025-08-22 13:08:00', '8001230-2025-08-22-in.png', '8001230-2025-08-22-out.png', '-8.2087906,113.1157744', '-8.2088012,113.1157881', 'SFPG', 'h', '2025-08-22 00:17:35', '2025-08-22 06:08:50'),
(510, '80.08.232', '2025-08-22', '2025-08-22 07:17:00', '2025-08-22 13:35:00', '80.08.232-2025-08-22-in.png', '80.08.232-2025-08-22-out.png', '-8.208804,113.1157851', '-8.2089068,113.1158343', '0987', 'h', '2025-08-22 00:17:48', '2025-08-22 06:35:37'),
(511, '80.01.234', '2025-08-22', '2025-08-22 07:17:00', '2025-08-22 13:46:00', '80.01.234-2025-08-22-in.png', '80.01.234-2025-08-22-out.png', '-8.208563554978207,113.11563154399022', '-8.208677050280139,113.11566724001044', 'SFPG', 'h', '2025-08-22 00:17:55', '2025-08-22 06:46:42'),
(512, '80.01.221', '2025-08-22', '2025-08-22 07:28:00', '2025-08-22 13:36:00', '80.01.221-2025-08-22-in.png', '80.01.221-2025-08-22-out.png', '-8.2085388,113.1156726', '-8.2086029,113.1158021', 'ATLM', 'h', '2025-08-22 00:28:19', '2025-08-22 06:36:06'),
(513, '80.01.229', '2025-08-22', '2025-08-22 13:08:00', '2025-08-22 19:32:00', '80.01.229-2025-08-22-in.png', '80.01.229-2025-08-22-out.png', '-8.208824,113.1157987', '-8.2088039,113.1157951', 'SFSR', 'h', '2025-08-22 06:08:46', '2025-08-22 12:32:09'),
(514, '80.01.220', '2025-08-22', '2025-08-22 13:55:00', NULL, '80.01.220-2025-08-22-in.png', NULL, '-8.2084701,113.1154688', NULL, 'JNZS', 'h', '2025-08-22 06:55:09', '2025-08-22 06:55:09'),
(515, '80.01.225', '2025-08-23', '2025-08-23 06:58:00', '2025-08-23 13:35:00', '80.01.225-2025-08-23-in.png', '80.01.225-2025-08-23-out.png', '-8.2084215,113.1155619', '-8.2086137,113.11551', 'SFPG', 'h', '2025-08-22 23:58:26', '2025-08-23 06:35:04'),
(516, '8001335', '2025-08-23', '2025-08-23 07:09:00', '2025-08-23 13:34:00', '8001335-2025-08-23-in.png', '8001335-2025-08-23-out.png', '-8.2085548,113.115832', '-8.208562,113.1158229', 'SFPG', 'h', '2025-08-23 00:09:57', '2025-08-23 06:34:29'),
(517, '8001230', '2025-08-23', '2025-08-23 07:17:00', '2025-08-23 13:36:00', '8001230-2025-08-23-in.png', '8001230-2025-08-23-out.png', '-8.2087932,113.1157858', '-8.2087917,113.1157913', 'SFPG', 'h', '2025-08-23 00:17:11', '2025-08-23 06:36:16'),
(518, '80.01.221', '2025-08-23', '2025-08-23 07:26:00', '2025-08-23 13:32:00', '80.01.221-2025-08-23-in.png', '80.01.221-2025-08-23-out.png', '-8.208564,113.115804', '-8.2086151,113.1157851', 'ATLM', 'h', '2025-08-23 00:26:53', '2025-08-23 06:32:19'),
(519, '80.01.234', '2025-08-23', '2025-08-23 07:26:00', '2025-08-23 13:48:00', '80.01.234-2025-08-23-in.png', '80.01.234-2025-08-23-out.png', '-8.208584540797034,113.11566092604417', '-8.208673525003842,113.1157062977974', 'SFPG', 'h', '2025-08-23 00:26:56', '2025-08-23 06:48:58'),
(520, '80.01.227', '2025-08-23', '2025-08-23 13:01:00', '2025-08-23 19:36:00', '80.01.227-2025-08-23-in.png', '80.01.227-2025-08-23-out.png', '-8.2085807,113.1160212', '-8.2085782,113.1160208', 'SFSR', 'h', '2025-08-23 06:01:10', '2025-08-23 12:36:26'),
(521, '80.01.220', '2025-08-23', '2025-08-23 13:58:00', '2025-08-23 20:47:00', '80.01.220-2025-08-23-in.png', '80.01.220-2025-08-23-out.png', '-8.2084806,113.1155322', '-8.2085971,113.1155488', 'JNZS', 'h', '2025-08-23 06:58:50', '2025-08-23 13:47:06'),
(522, '80.01.229', '2025-08-23', '2025-08-23 19:29:00', '2025-08-24 07:30:00', NULL, '80.01.229-2025-08-23-out.png', NULL, '-8.2086035,113.1154959', 'SFML', 'h', '2025-08-23 13:48:44', '2025-08-24 00:30:50'),
(523, '80.01.224', '2025-08-24', '2025-08-24 06:59:00', '2025-08-24 14:04:00', '80.01.224-2025-08-24-in.png', '80.01.224-2025-08-24-out.png', '-8.2085617,113.1158251', '-8.2085577,113.1158129', 'SFPG', 'h', '2025-08-23 23:59:45', '2025-08-24 07:04:13'),
(524, '80.01.227', '2025-08-24', '2025-08-24 13:09:00', '2025-08-24 19:39:00', '80.01.227-2025-08-24-in.png', '80.01.227-2025-08-24-out.png', '-8.2085782,113.1160249', '-8.208582,113.1160212', 'SFSR', 'h', '2025-08-24 06:09:30', '2025-08-24 12:39:53'),
(525, '80.08.232', '2025-08-24', '2025-08-24 13:24:00', '2025-08-24 19:53:00', '80.08.232-2025-08-24-in.png', NULL, '-8.2087963,113.1157933', NULL, 'SFSR', 'h', '2025-08-24 06:24:14', '2025-08-24 12:53:26'),
(526, '80.01.229', '2025-08-24', '2025-08-24 19:26:00', '2025-08-25 07:49:00', NULL, '80.01.229-2025-08-24-out.png', NULL, '-8.2088058,113.1157745', 'SFML', 'h', '2025-08-24 12:52:37', '2025-08-25 00:49:52'),
(527, '8001335', '2025-08-25', '2025-08-25 07:07:00', '2025-08-25 14:13:00', '8001335-2025-08-25-in.png', '8001335-2025-08-25-out.png', '-8.2085965,113.1159134', '-8.2085917,113.1159243', 'SFPG', 'h', '2025-08-25 00:07:54', '2025-08-25 07:13:08'),
(528, '80.01.202', '2025-08-25', '2025-08-25 07:20:00', '2025-08-25 15:31:00', '80.01.202-2025-08-25-in.png', '80.01.202-2025-08-25-out.png', '-8.2086929,113.1156016', '-8.2088922,113.1158508', '0107', 'h', '2025-08-25 00:20:44', '2025-08-25 08:31:57'),
(529, '80.01.220', '2025-08-25', '2025-08-25 07:20:00', '2025-08-25 14:00:00', '80.01.220-2025-08-25-in.png', '80.01.220-2025-08-25-out.png', '-8.208609,113.115508', '-8.2083671,113.1154573', 'JNZH', 'h', '2025-08-25 00:20:49', '2025-08-25 07:00:56'),
(530, '80.08.232', '2025-08-25', '2025-08-25 07:22:00', '2025-08-25 13:32:00', '80.08.232-2025-08-25-in.png', '80.08.232-2025-08-25-out.png', '-8.2087951,113.1157978', '-8.2087947,113.1157913', 'SFPG', 'h', '2025-08-25 00:22:04', '2025-08-25 06:32:59'),
(531, '80.01.234', '2025-08-25', '2025-08-25 07:22:00', '2025-08-25 13:58:00', '80.01.234-2025-08-25-in.png', '80.01.234-2025-08-25-out.png', '-8.208574162300195,113.11562785319049', '-8.208658563585349,113.11568406461576', 'SFPG', 'h', '2025-08-25 00:22:58', '2025-08-25 06:58:21'),
(532, '80.01.225', '2025-08-25', '2025-08-25 07:24:00', '2025-08-25 15:42:00', '80.01.225-2025-08-25-in.png', '80.01.225-2025-08-25-out.png', '-8.208601,113.1155032', '-8.2086187,113.1154999', 'ATEM', 'h', '2025-08-25 00:24:08', '2025-08-25 08:42:50'),
(533, '80.01.221', '2025-08-25', '2025-08-25 07:30:00', '2025-08-25 13:32:00', '80.01.221-2025-08-25-in.png', '80.01.221-2025-08-25-out.png', '-8.2085449,113.1156614', '-8.2086546,113.1157991', 'ATLM', 'h', '2025-08-25 00:30:04', '2025-08-25 06:32:07'),
(534, '80.01.223', '2025-08-25', '2025-08-25 07:33:00', NULL, '80.01.223-2025-08-25-in.png', NULL, '-8.208600852532348,113.11551237391095', NULL, '0107', 'h', '2025-08-25 00:33:24', '2025-08-25 00:33:24'),
(535, '8001331', '2025-08-25', '2025-08-25 07:40:00', '2025-08-25 15:36:00', '8001331-2025-08-25-in.png', '8001331-2025-08-25-out.png', '-8.208508393689048,113.11565411258573', '-8.20878459739919,113.11592731453156', 'MNGN', 'h', '2025-08-25 00:40:29', '2025-08-25 08:36:07'),
(536, '80.01.227', '2025-08-25', '2025-08-25 13:13:00', '2025-08-25 19:40:00', '80.01.227-2025-08-25-in.png', '80.01.227-2025-08-25-out.png', '-8.2085805,113.1160156', '-8.2085769,113.1160235', 'SFSR', 'h', '2025-08-25 06:13:55', '2025-08-25 12:40:06'),
(537, '80.01.224', '2025-08-25', '2025-08-25 13:30:00', '2025-08-25 19:33:00', '80.01.224-2025-08-25-in.png', '80.01.224-2025-08-25-out.png', '-8.2085596,113.1158206', '-8.2085568,113.115818', 'SFSR', 'h', '2025-08-25 06:30:44', '2025-08-25 12:33:13'),
(538, '8001335', '2025-08-26', '2025-08-26 07:04:00', '2025-08-26 14:24:00', '8001335-2025-08-26-in.png', '8001335-2025-08-26-out.png', '-8.208574,113.1159053', '-8.2085804,113.1159114', 'SFPG', 'h', '2025-08-26 00:04:44', '2025-08-26 07:24:00'),
(539, '8001230', '2025-08-26', '2025-08-26 07:11:00', '2025-08-26 13:31:00', '8001230-2025-08-26-in.png', '8001230-2025-08-26-out.png', '-8.208688,113.115614', '-8.2087933,113.1157847', 'SFPG', 'h', '2025-08-26 00:11:02', '2025-08-26 06:31:22'),
(540, '80.01.220', '2025-08-26', '2025-08-26 07:15:00', '2025-08-26 14:03:00', '80.01.220-2025-08-26-in.png', '80.01.220-2025-08-26-out.png', '-8.2085063,113.1155919', '-8.2085646,113.1155518', 'JNZH', 'h', '2025-08-26 00:15:39', '2025-08-26 07:03:57'),
(541, '80.08.232', '2025-08-26', '2025-08-26 07:17:00', '2025-08-26 13:38:00', '80.08.232-2025-08-26-in.png', '80.08.232-2025-08-26-out.png', '-8.2088922,113.1158848', '-8.2088018,113.1157923', 'SFPG', 'h', '2025-08-26 00:17:56', '2025-08-26 06:38:43'),
(542, '80.01.225', '2025-08-26', '2025-08-26 07:23:00', '2025-08-26 15:20:00', '80.01.225-2025-08-26-in.png', '80.01.225-2025-08-26-out.png', '-8.208612,113.1155078', '-8.2086058,113.1155118', 'ATEM', 'h', '2025-08-26 00:23:45', '2025-08-26 08:20:39'),
(543, '80.01.221', '2025-08-26', '2025-08-26 07:28:00', '2025-08-26 13:41:00', '80.01.221-2025-08-26-in.png', '80.01.221-2025-08-26-out.png', '-8.2085589,113.1158129', '-8.2087048,113.1158983', 'ATLM', 'h', '2025-08-26 00:28:18', '2025-08-26 06:41:58'),
(544, '80.01.202', '2025-08-26', '2025-08-26 07:28:00', '2025-08-26 15:31:00', '80.01.202-2025-08-26-in.png', '80.01.202-2025-08-26-out.png', '-8.2087154,113.1156947', '-8.2088943,113.1158449', '0107', 'h', '2025-08-26 00:28:57', '2025-08-26 08:31:08'),
(545, '80.01.234', '2025-08-26', '2025-08-26 07:31:00', '2025-08-26 14:15:00', '80.01.234-2025-08-26-in.png', '80.01.234-2025-08-26-out.png', '-8.20858304366108,113.11556480059848', '-8.208654050650726,113.1156344579773', 'SFPG', 'h', '2025-08-26 00:31:38', '2025-08-26 07:15:35'),
(546, '8001331', '2025-08-26', '2025-08-26 07:34:00', '2025-08-26 15:32:00', '8001331-2025-08-26-in.png', '8001331-2025-08-26-out.png', '-8.208722407589656,113.11619546272624', '-8.208778682462034,113.11599104645104', 'MNGN', 'h', '2025-08-26 00:34:14', '2025-08-26 08:32:41'),
(547, '80.01.229', '2025-08-26', '2025-08-26 13:16:00', '2025-08-26 19:34:00', '80.01.229-2025-08-26-in.png', '80.01.229-2025-08-26-out.png', '-8.2087925,113.1158076', '-8.2088288,113.1157935', 'SFSR', 'h', '2025-08-26 06:16:12', '2025-08-26 12:34:54'),
(548, '80.01.226', '2025-08-26', '2025-08-26 13:26:00', NULL, '80.01.226-2025-08-26-in.png', NULL, '-8.2085733,113.1160272', NULL, 'SFSR', 'h', '2025-08-26 06:26:55', '2025-08-26 06:26:55'),
(549, '80.08.233', '2025-08-26', NULL, '2025-08-26 13:30:00', NULL, '80.08.233-2025-08-26-out.png', NULL, '-8.2087933,113.1157847', 'SFPG', 'h', '2025-08-26 06:30:56', '2025-08-26 06:30:56'),
(550, '80.01.227', '2025-08-26', '2025-08-26 19:07:00', '2025-08-27 07:34:00', '80.01.227-2025-08-26-in.png', '80.01.227-2025-08-26-out.png', '-8.2086093,113.1159594', '-8.2085767,113.116024', 'SFML', 'h', '2025-08-26 12:07:28', '2025-08-27 00:34:29'),
(551, '80.01.224', '2025-08-26', '2025-08-26 19:30:00', '2025-08-27 07:41:00', '80.01.224-2025-08-26-in.png', '80.01.224-2025-08-26-out.png', '-8.2085582,113.1158326', '-8.2085794,113.1159099', 'SFML', 'h', '2025-08-26 12:30:43', '2025-08-27 00:41:40'),
(552, '80.08.232', '2025-08-27', '2025-08-27 06:07:00', '2025-08-27 13:33:00', '80.08.232-2025-08-27-in.png', '80.08.232-2025-08-27-out.png', '-8.2087963,113.1157913', '-8.2088569,113.1158231', 'SFPG', 'h', '2025-08-26 23:07:58', '2025-08-27 06:33:01'),
(553, '8001335', '2025-08-27', '2025-08-27 07:05:00', '2025-08-27 13:33:00', '8001335-2025-08-27-in.png', '8001335-2025-08-27-out.png', '-8.2085839,113.1159327', '-8.208578,113.11594', 'SFPG', 'h', '2025-08-27 00:05:45', '2025-08-27 06:33:16'),
(554, '80.01.225', '2025-08-27', '2025-08-27 07:07:00', '2025-08-27 14:31:00', '80.01.225-2025-08-27-in.png', '80.01.225-2025-08-27-out.png', '-8.2086127,113.1155095', '-8.2086249,113.1155089', 'ATEM', 'h', '2025-08-27 00:07:05', '2025-08-27 07:31:23'),
(555, '80.01.220', '2025-08-27', '2025-08-27 07:15:00', '2025-08-27 14:23:00', '80.01.220-2025-08-27-in.png', '80.01.220-2025-08-27-out.png', '-8.2084023,113.1155532', '-8.2085635,113.1155113', 'JNZH', 'h', '2025-08-27 00:15:44', '2025-08-27 07:23:15'),
(556, '80.01.229', '2025-08-27', '2025-08-27 07:16:00', '2025-08-27 19:36:00', '80.01.229-2025-08-27-in.png', '80.01.229-2025-08-27-out.png', '-8.2086818,113.1155802', '-8.2087964,113.1157954', 'pgtn', 'h', '2025-08-27 00:16:30', '2025-08-27 12:36:06'),
(557, '80.01.234', '2025-08-27', '2025-08-27 07:20:00', '2025-08-27 13:36:00', '80.01.234-2025-08-27-in.png', '80.01.234-2025-08-27-out.png', '-8.208579962445098,113.1155648398839', '-8.208670960791297,113.11566767468878', 'SFPG', 'h', '2025-08-27 00:20:39', '2025-08-27 06:36:16'),
(558, '8001230', '2025-08-27', '2025-08-27 07:21:00', '2025-08-27 13:28:00', '8001230-2025-08-27-in.png', '8001230-2025-08-27-out.png', '-8.2087932,113.1157858', '-8.2088,113.1157883', 'SFPG', 'h', '2025-08-27 00:21:11', '2025-08-27 06:28:26'),
(559, '80.01.202', '2025-08-27', '2025-08-27 07:23:00', '2025-08-27 15:32:00', '80.01.202-2025-08-27-in.png', '80.01.202-2025-08-27-out.png', '-8.2085864,113.1156353', '-8.2089049,113.115862', '0107', 'h', '2025-08-27 00:23:28', '2025-08-27 08:32:25'),
(560, '80.08.233', '2025-08-27', '2025-08-27 07:24:00', '2025-08-27 13:34:00', '80.08.233-2025-08-27-in.png', '80.08.233-2025-08-27-out.png', '-8.2087932,113.1157858', '-8.2087949,113.1157884', 'SFPG', 'h', '2025-08-27 00:24:56', '2025-08-27 06:34:26'),
(561, '80.01.221', '2025-08-27', '2025-08-27 07:28:00', '2025-08-27 13:33:00', '80.01.221-2025-08-27-in.png', '80.01.221-2025-08-27-out.png', '-8.2085778,113.1157846', '-8.2087171,113.1159072', 'ATLM', 'h', '2025-08-27 00:28:21', '2025-08-27 06:33:59'),
(562, '80.01.223', '2025-08-27', '2025-08-27 07:34:00', '2025-08-27 15:32:00', '80.01.223-2025-08-27-in.png', '80.01.223-2025-08-27-out.png', '-8.208573298450672,113.11556238543106', '-8.208943224894687,113.11593758711435', '0107', 'h', '2025-08-27 00:34:02', '2025-08-27 08:32:01'),
(563, '8001331', '2025-08-27', '2025-08-27 07:37:00', '2025-08-27 15:33:00', '8001331-2025-08-27-in.png', '8001331-2025-08-27-out.png', '-8.208719046393774,113.11602612414241', '-8.2087517025071,113.11594008868495', 'MNGN', 'h', '2025-08-27 00:37:06', '2025-08-27 08:33:52'),
(564, '80.01.224', '2025-08-27', '2025-08-27 19:20:00', '2025-08-28 07:49:00', NULL, '80.01.224-2025-08-27-out.png', NULL, '-8.2085677,113.1158466', 'SFML', 'h', '2025-08-27 12:55:06', '2025-08-28 00:49:01'),
(565, '80.01.225', '2025-08-28', '2025-08-28 06:56:00', NULL, '80.01.225-2025-08-28-in.png', NULL, '-8.2086049,113.1154842', NULL, 'ATEM', 'h', '2025-08-27 23:56:26', '2025-08-27 23:56:26'),
(566, '8001335', '2025-08-28', '2025-08-28 07:11:00', '2025-08-28 13:41:00', '8001335-2025-08-28-in.png', '8001335-2025-08-28-out.png', '-8.2085547,113.1158163', '-8.2085904,113.1158978', 'SFPG', 'h', '2025-08-28 00:11:09', '2025-08-28 06:41:42'),
(567, '80.08.233', '2025-08-28', '2025-08-28 07:18:00', '2025-08-28 13:44:00', '80.08.233-2025-08-28-in.png', '80.08.233-2025-08-28-out.png', '-8.2087237,113.1159168', '-8.2088064,113.115793', 'SFPG', 'h', '2025-08-28 00:18:39', '2025-08-28 06:44:34'),
(568, '80.01.220', '2025-08-28', '2025-08-28 07:24:00', '2025-08-28 14:17:00', '80.01.220-2025-08-28-in.png', '80.01.220-2025-08-28-out.png', '-8.2085299,113.1155793', '-8.208769,113.1155015', 'JNZH', 'h', '2025-08-28 00:24:33', '2025-08-28 07:17:45'),
(569, '8001230', '2025-08-28', '2025-08-28 07:26:00', NULL, '8001230-2025-08-28-in.png', NULL, '-8.2087943,113.1157831', NULL, 'SFPG', 'h', '2025-08-28 00:26:40', '2025-08-28 00:26:40'),
(570, '80.01.234', '2025-08-28', '2025-08-28 07:27:00', '2025-08-28 13:46:00', '80.01.234-2025-08-28-in.png', '80.01.234-2025-08-28-out.png', '-8.208588906182463,113.11562544289966', '-8.208610143561023,113.11571746618046', 'SFPG', 'h', '2025-08-28 00:27:10', '2025-08-28 06:46:37'),
(571, '80.01.221', '2025-08-28', '2025-08-28 07:33:00', '2025-08-28 13:55:00', '80.01.221-2025-08-28-in.png', '80.01.221-2025-08-28-out.png', '-8.2085883,113.1157026', '-8.2086933,113.1158717', 'ATLM', 'h', '2025-08-28 00:33:58', '2025-08-28 06:55:57'),
(572, '80.01.223', '2025-08-28', '2025-08-28 07:43:00', NULL, '80.01.223-2025-08-28-in.png', NULL, '-8.20854781679199,113.1155957373499', NULL, '0107', 'h', '2025-08-28 00:43:22', '2025-08-28 00:43:22'),
(573, '8001331', '2025-08-28', '2025-08-28 07:45:00', NULL, '8001331-2025-08-28-in.png', NULL, '-8.20872326190674,113.11601426018211', NULL, 'MNGN', 'h', '2025-08-28 00:45:29', '2025-08-28 00:45:29'),
(574, '80.01.202', '2025-08-28', '2025-08-28 07:49:00', NULL, '80.01.202-2025-08-28-in.png', NULL, '-8.2087386,113.1156801', NULL, '0107', 'h', '2025-08-28 00:49:20', '2025-08-28 00:49:20'),
(575, '80.08.232', '2025-08-28', '2025-08-28 13:20:00', NULL, '80.08.232-2025-08-28-in.png', NULL, '-8.2088234,113.1158635', NULL, 'SFSR', 'h', '2025-08-28 06:20:31', '2025-08-28 06:20:31');

-- --------------------------------------------------------

--
-- Table structure for table `presensi_izinabsen`
--

CREATE TABLE `presensi_izinabsen` (
  `kode_izin` char(255) NOT NULL,
  `tanggal` date NOT NULL,
  `dari` date NOT NULL,
  `sampai` date NOT NULL,
  `nik` char(9) NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `keterangan_hrd` varchar(255) DEFAULT NULL,
  `status` char(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `presensi_izinabsen_approve`
--

CREATE TABLE `presensi_izinabsen_approve` (
  `id_presensi` bigint(20) UNSIGNED NOT NULL,
  `kode_izin` char(10) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `presensi_izincuti`
--

CREATE TABLE `presensi_izincuti` (
  `kode_izin_cuti` char(12) NOT NULL,
  `nik` char(9) NOT NULL,
  `tanggal` date NOT NULL,
  `dari` date NOT NULL,
  `sampai` date NOT NULL,
  `kode_cuti` char(3) NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `keterangan_hrd` varchar(255) DEFAULT NULL,
  `status` char(1) NOT NULL,
  `id_user` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `presensi_izincuti_approve`
--

CREATE TABLE `presensi_izincuti_approve` (
  `id_presensi` bigint(20) UNSIGNED NOT NULL,
  `kode_izin_cuti` char(10) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `presensi_izinsakit`
--

CREATE TABLE `presensi_izinsakit` (
  `kode_izin_sakit` char(12) NOT NULL,
  `nik` char(9) NOT NULL,
  `tanggal` date NOT NULL,
  `dari` date NOT NULL,
  `sampai` date NOT NULL,
  `doc_sid` varchar(255) DEFAULT NULL,
  `keterangan` varchar(255) NOT NULL,
  `keterangan_hrd` varchar(255) DEFAULT NULL,
  `status` char(1) NOT NULL,
  `id_user` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `presensi_izinsakit_approve`
--

CREATE TABLE `presensi_izinsakit_approve` (
  `id_presensi` bigint(20) UNSIGNED NOT NULL,
  `kode_izin_sakit` char(10) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `presensi_jamkerja`
--

CREATE TABLE `presensi_jamkerja` (
  `kode_jam_kerja` char(4) NOT NULL,
  `nama_jam_kerja` varchar(255) NOT NULL,
  `jam_masuk` time NOT NULL,
  `jam_pulang` time NOT NULL,
  `istirahat` char(1) NOT NULL,
  `jam_awal_istirahat` time DEFAULT NULL,
  `jam_akhir_istirahat` time DEFAULT NULL,
  `total_jam` smallint(6) NOT NULL,
  `lintashari` char(1) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `presensi_jamkerja`
--

INSERT INTO `presensi_jamkerja` (`kode_jam_kerja`, `nama_jam_kerja`, `jam_masuk`, `jam_pulang`, `istirahat`, `jam_awal_istirahat`, `jam_akhir_istirahat`, `total_jam`, `lintashari`, `keterangan`, `created_at`, `updated_at`) VALUES
('0107', 'PEGAWAI', '07:30:00', '15:30:00', '1', '11:30:00', '12:30:00', 8, '0', 'SENIN SAMPAI KAMIS', '2025-07-04 14:35:48', '2025-07-05 12:22:47'),
('0987', 'PEGAWAI JUMAT', '06:00:00', '15:00:00', '1', '11:00:00', '12:30:00', 7, '0', 'PERAWAT SHIFT PAGI', '2025-07-04 14:24:14', '2025-07-30 21:23:27'),
('ATEM', 'TEKNISI ELEKTROMEDIS', '07:30:00', '14:30:00', '0', NULL, NULL, 7, '0', 'JAM KERJA ATEM', '2025-07-14 07:30:23', '2025-07-30 21:22:00'),
('ATLM', 'PRANANTA LAB KESEHATAN', '07:30:00', '13:30:00', '0', NULL, NULL, 7, '0', 'LAB PRANATA', '2025-07-14 07:27:58', '2025-07-14 07:27:58'),
('JNZH', 'OPERATOR LAYANAN KESEHATAN', '07:30:00', '14:00:00', '0', NULL, NULL, 7, '0', 'OPERATOR LAYANAN KESEHATAN', '2025-07-28 06:34:11', '2025-08-04 08:28:15'),
('JNZS', 'OPERATOR LAYANAN KESEHATAN SIANG', '14:00:00', '20:30:00', '0', NULL, NULL, 7, '0', 'OPERATOR LAYANAN KESEHATAN', '2025-07-28 06:36:56', '2025-07-28 06:43:19'),
('JUMA', 'JAM KERJA JUMAT 6 HARI', '06:00:00', '11:00:00', '0', NULL, NULL, 5, '0', 'JUMAT BERKAH', '2025-07-14 07:30:59', '2025-07-14 07:30:59'),
('MNGN', 'MANAJEMEN', '07:30:00', '15:30:00', '0', NULL, NULL, 8, '0', '-', '2025-07-14 08:22:09', '2025-07-14 08:22:09'),
('pgtn', 'pagi siang', '07:30:00', '19:30:00', '0', NULL, NULL, 12, '0', 'pergantian perawat pagi siang', '2025-08-26 14:02:15', '2025-08-26 14:02:15'),
('SFML', 'PERAWAT MALAM', '19:30:00', '07:30:00', '0', NULL, NULL, 12, '1', 'SHIFT MALAM', '2025-07-07 02:44:36', '2025-08-16 12:19:29'),
('SFPG', 'PERAWAT PAGI', '07:30:00', '13:30:00', '0', '07:30:00', '13:30:00', 6, '0', 'PAGI', '2025-07-07 02:43:10', '2025-07-30 21:22:48'),
('SFSR', 'PERAWAT SIANG', '13:30:00', '19:30:00', '0', NULL, NULL, 6, '0', 'SHIFT SIANG', '2025-07-07 02:43:53', '2025-07-30 21:21:36');

-- --------------------------------------------------------

--
-- Table structure for table `presensi_jamkerja_bydate`
--

CREATE TABLE `presensi_jamkerja_bydate` (
  `nik` char(9) NOT NULL,
  `tanggal` date NOT NULL,
  `kode_jam_kerja` char(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `presensi_jamkerja_bydate`
--

INSERT INTO `presensi_jamkerja_bydate` (`nik`, `tanggal`, `kode_jam_kerja`, `created_at`, `updated_at`) VALUES
('80.01.226', '2025-08-02', 'SFSR', '2025-07-30 20:56:19', '2025-07-30 20:56:19'),
('80.01.226', '2025-08-03', 'SFPG', '2025-07-30 20:56:45', '2025-07-30 20:56:45'),
('80.01.226', '2025-08-04', 'SFSR', '2025-07-30 20:57:03', '2025-07-30 20:57:03'),
('80.01.226', '2025-08-05', 'SFSR', '2025-07-30 20:57:11', '2025-07-30 20:57:11'),
('80.01.226', '2025-08-06', 'SFSR', '2025-07-30 20:57:17', '2025-07-30 20:57:17'),
('80.01.226', '2025-08-07', 'SFPG', '2025-07-30 20:57:40', '2025-07-30 20:57:40'),
('80.01.226', '2025-08-08', 'SFSR', '2025-07-30 20:57:48', '2025-07-30 20:57:48'),
('80.01.226', '2025-08-10', 'SFSR', '2025-07-30 20:58:09', '2025-07-30 20:58:09'),
('80.01.226', '2025-08-11', 'SFPG', '2025-07-30 20:58:34', '2025-07-30 20:58:34'),
('80.01.226', '2025-08-12', 'SFPG', '2025-07-30 20:58:39', '2025-07-30 20:58:39'),
('80.01.226', '2025-08-13', 'SFPG', '2025-07-30 20:58:45', '2025-07-30 20:58:45'),
('80.01.226', '2025-08-14', 'SFSR', '2025-07-30 20:59:05', '2025-07-30 20:59:05'),
('80.01.226', '2025-08-16', 'SFSR', '2025-07-30 20:59:53', '2025-07-30 20:59:53'),
('80.01.226', '2025-08-17', 'SFPG', '2025-07-30 21:00:04', '2025-07-30 21:00:04'),
('80.01.226', '2025-08-18', 'SFSR', '2025-07-30 21:00:14', '2025-07-30 21:00:14'),
('80.01.226', '2025-08-19', 'SFPG', '2025-07-30 21:00:19', '2025-07-30 21:00:19'),
('80.01.226', '2025-08-20', 'SFSR', '2025-07-30 21:00:25', '2025-07-30 21:00:25'),
('80.01.226', '2025-08-21', 'SFPG', '2025-07-30 21:00:47', '2025-07-30 21:00:47'),
('80.01.226', '2025-08-22', 'SFSR', '2025-07-30 21:01:02', '2025-07-30 21:01:02'),
('80.01.226', '2025-08-24', 'SFPG', '2025-07-30 21:01:25', '2025-07-30 21:01:25'),
('80.01.226', '2025-08-25', 'SFSR', '2025-07-30 21:01:53', '2025-07-30 21:01:53'),
('80.01.226', '2025-08-26', 'SFSR', '2025-07-30 21:01:59', '2025-07-30 21:01:59'),
('80.01.226', '2025-08-27', 'SFSR', '2025-07-30 21:02:05', '2025-07-30 21:02:05'),
('80.01.226', '2025-08-28', 'SFPG', '2025-07-30 21:02:18', '2025-07-30 21:02:18'),
('80.01.226', '2025-08-29', 'SFPG', '2025-07-30 21:02:25', '2025-07-30 21:02:25'),
('80.01.226', '2025-08-30', 'SFML', '2025-07-30 21:02:31', '2025-07-30 21:02:31'),
('80.08.232', '2025-08-01', 'SFSR', '2025-07-30 21:05:42', '2025-07-30 21:05:42'),
('80.08.232', '2025-09-03', 'SFSR', '2025-07-30 21:06:01', '2025-07-30 21:06:01'),
('80.08.232', '2025-09-04', 'SFPG', '2025-07-30 21:06:08', '2025-07-30 21:06:08'),
('80.08.232', '2025-09-05', 'SFPG', '2025-07-30 21:06:16', '2025-07-30 21:06:16'),
('80.08.232', '2025-07-31', 'SFPG', '2025-07-30 21:07:00', '2025-07-30 21:07:00'),
('80.08.232', '2025-08-03', 'SFSR', '2025-07-30 21:07:28', '2025-07-30 21:07:28'),
('80.08.232', '2025-08-04', 'SFPG', '2025-07-30 21:07:43', '2025-07-30 21:07:43'),
('80.08.232', '2025-08-05', 'SFPG', '2025-07-30 21:07:49', '2025-07-30 21:07:49'),
('80.08.232', '2025-08-06', 'SFPG', '2025-07-30 21:07:54', '2025-07-30 21:07:54'),
('80.08.232', '2025-08-09', 'SFSR', '2025-07-30 21:08:16', '2025-07-30 21:08:16'),
('80.08.232', '2025-08-11', 'SFSR', '2025-07-30 21:08:35', '2025-07-30 21:08:35'),
('80.08.232', '2025-08-12', 'SFSR', '2025-07-30 21:09:24', '2025-07-30 21:09:24'),
('80.08.232', '2025-08-13', 'SFSR', '2025-07-30 21:09:30', '2025-07-30 21:09:30'),
('80.08.232', '2025-08-15', 'SFSR', '2025-07-30 21:09:46', '2025-07-30 21:09:46'),
('80.08.232', '2025-08-16', 'SFPG', '2025-07-30 21:10:06', '2025-07-30 21:10:06'),
('80.08.232', '2025-08-17', 'SFSR', '2025-07-30 21:10:26', '2025-07-30 21:10:26'),
('80.08.232', '2025-08-18', 'SFPG', '2025-07-30 21:10:54', '2025-07-30 21:10:54'),
('80.08.232', '2025-08-19', 'SFPG', '2025-07-30 21:11:02', '2025-07-30 21:11:02'),
('80.08.232', '2025-08-20', 'SFPG', '2025-07-30 21:11:08', '2025-07-30 21:11:08'),
('80.08.232', '2025-08-23', 'SFSR', '2025-07-30 21:11:36', '2025-07-30 21:11:36'),
('80.08.232', '2025-08-24', 'SFSR', '2025-07-30 21:11:42', '2025-07-30 21:11:42'),
('80.08.232', '2025-08-25', 'SFPG', '2025-07-30 21:11:54', '2025-07-30 21:11:54'),
('80.08.232', '2025-08-26', 'SFPG', '2025-07-30 21:12:00', '2025-07-30 21:12:00'),
('80.08.232', '2025-08-27', 'SFPG', '2025-07-30 21:12:19', '2025-07-30 21:12:19'),
('80.08.232', '2025-08-28', 'SFSR', '2025-07-30 21:12:25', '2025-07-30 21:12:25'),
('80.08.232', '2025-08-29', 'SFML', '2025-07-30 21:12:32', '2025-07-30 21:12:32'),
('80.08.232', '2025-08-31', 'SFPG', '2025-07-30 21:12:40', '2025-07-30 21:12:40'),
('80.08.232', '2025-08-07', 'SFSR', '2025-08-07 00:32:59', '2025-08-07 00:32:59'),
('80.08.232', '2025-08-10', 'SFSR', '2025-08-09 06:52:54', '2025-08-09 06:52:54'),
('8001335', '2025-08-21', 'SFPG', '2025-08-10 13:13:44', '2025-08-10 13:13:44'),
('8001335', '2025-08-19', 'SFPG', '2025-08-10 13:14:00', '2025-08-10 13:14:00'),
('8001335', '2025-08-20', 'SFPG', '2025-08-10 13:14:07', '2025-08-10 13:14:07'),
('8001335', '2025-08-22', 'SFPG', '2025-08-10 13:14:26', '2025-08-10 13:14:26'),
('8001335', '2025-08-23', 'SFPG', '2025-08-10 13:14:42', '2025-08-10 13:14:42'),
('8001335', '2025-08-25', 'SFPG', '2025-08-10 13:15:03', '2025-08-10 13:15:03'),
('8001335', '2025-08-26', 'SFPG', '2025-08-10 13:15:08', '2025-08-10 13:15:08'),
('8001335', '2025-08-27', 'SFPG', '2025-08-10 13:15:13', '2025-08-10 13:15:13'),
('8001335', '2025-08-28', 'SFPG', '2025-08-10 13:15:18', '2025-08-10 13:15:18'),
('8001335', '2025-08-29', 'SFPG', '2025-08-10 13:15:24', '2025-08-10 13:15:24'),
('8001335', '2025-08-30', 'SFPG', '2025-08-10 13:15:34', '2025-08-10 13:15:34'),
('80.01.224', '2025-08-18', 'SFSR', '2025-08-10 13:16:19', '2025-08-10 13:16:19'),
('80.01.224', '2025-08-19', 'SFSR', '2025-08-10 13:16:27', '2025-08-10 13:16:27'),
('80.01.224', '2025-08-20', 'SFML', '2025-08-10 13:16:32', '2025-08-10 13:16:32'),
('80.01.224', '2025-08-21', 'SFML', '2025-08-10 13:16:38', '2025-08-10 13:16:38'),
('80.01.224', '2025-08-24', 'SFPG', '2025-08-10 13:16:51', '2025-08-10 13:16:51'),
('80.01.224', '2025-08-25', 'SFSR', '2025-08-10 13:17:10', '2025-08-10 13:17:10'),
('80.01.224', '2025-08-26', 'SFML', '2025-08-10 13:17:15', '2025-08-10 13:17:15'),
('80.01.224', '2025-08-27', 'SFML', '2025-08-10 13:17:21', '2025-08-10 13:17:21'),
('80.01.224', '2025-08-30', 'SFPG', '2025-08-10 13:17:43', '2025-08-10 13:17:43'),
('80.01.224', '2025-08-31', 'SFSR', '2025-08-10 13:17:49', '2025-08-10 13:17:49'),
('80.08.232', '2025-08-14', 'SFSR', '2025-08-14 09:11:28', '2025-08-14 09:11:28'),
('80.08.232', '2025-08-21', 'SFPG', '2025-08-20 14:09:13', '2025-08-20 14:09:13');

-- --------------------------------------------------------

--
-- Table structure for table `presensi_jamkerja_byday`
--

CREATE TABLE `presensi_jamkerja_byday` (
  `nik` char(9) NOT NULL,
  `hari` varchar(255) NOT NULL,
  `kode_jam_kerja` char(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `presensi_jamkerja_byday`
--

INSERT INTO `presensi_jamkerja_byday` (`nik`, `hari`, `kode_jam_kerja`, `created_at`, `updated_at`) VALUES
('8001331', 'Senin', 'MNGN', '2025-07-14 08:24:18', '2025-07-14 08:24:18'),
('8001331', 'Selasa', 'MNGN', '2025-07-14 08:24:18', '2025-07-14 08:24:18'),
('8001331', 'Rabu', 'MNGN', '2025-07-14 08:24:18', '2025-07-14 08:24:18'),
('8001331', 'Kamis', 'MNGN', '2025-07-14 08:24:18', '2025-07-14 08:24:18'),
('8001331', 'Jumat', '0987', '2025-07-14 08:24:18', '2025-07-14 08:24:18'),
('80.01.220', 'Senin', 'JNZH', '2025-07-28 06:39:47', '2025-07-28 06:39:47'),
('80.01.220', 'Selasa', 'JNZH', '2025-07-28 06:39:47', '2025-07-28 06:39:47'),
('80.01.220', 'Rabu', 'JNZH', '2025-07-28 06:39:47', '2025-07-28 06:39:47'),
('80.01.220', 'Kamis', 'JNZH', '2025-07-28 06:39:47', '2025-07-28 06:39:47'),
('80.01.220', 'Jumat', 'JNZS', '2025-07-28 06:39:47', '2025-07-28 06:39:47'),
('80.01.220', 'Sabtu', 'JNZS', '2025-07-28 06:39:47', '2025-07-28 06:39:47'),
('8001230', 'Senin', 'SFSR', '2025-07-30 21:15:48', '2025-07-30 21:15:48'),
('8001230', 'Selasa', 'SFPG', '2025-07-30 21:15:48', '2025-07-30 21:15:48'),
('8001230', 'Rabu', 'SFPG', '2025-07-30 21:15:48', '2025-07-30 21:15:48'),
('8001230', 'Kamis', 'SFPG', '2025-07-30 21:15:48', '2025-07-30 21:15:48'),
('8001230', 'Jumat', 'SFPG', '2025-07-30 21:15:48', '2025-07-30 21:15:48'),
('8001230', 'Sabtu', 'SFPG', '2025-07-30 21:15:48', '2025-07-30 21:15:48'),
('8001230', 'Minggu', 'SFPG', '2025-07-30 21:15:48', '2025-07-30 21:15:48'),
('80.08.233', 'Senin', 'SFSR', '2025-07-30 21:16:18', '2025-07-30 21:16:18'),
('80.08.233', 'Selasa', 'SFPG', '2025-07-30 21:16:18', '2025-07-30 21:16:18'),
('80.08.233', 'Rabu', 'SFPG', '2025-07-30 21:16:18', '2025-07-30 21:16:18'),
('80.08.233', 'Kamis', 'SFPG', '2025-07-30 21:16:18', '2025-07-30 21:16:18'),
('80.08.233', 'Jumat', 'SFPG', '2025-07-30 21:16:18', '2025-07-30 21:16:18'),
('80.08.233', 'Sabtu', 'SFPG', '2025-07-30 21:16:18', '2025-07-30 21:16:18'),
('80.08.233', 'Minggu', 'SFPG', '2025-07-30 21:16:18', '2025-07-30 21:16:18'),
('80.01.234', 'Senin', 'SFPG', '2025-07-31 08:23:07', '2025-07-31 08:23:07'),
('80.01.234', 'Selasa', 'SFPG', '2025-07-31 08:23:07', '2025-07-31 08:23:07'),
('80.01.234', 'Rabu', 'SFPG', '2025-07-31 08:23:07', '2025-07-31 08:23:07'),
('80.01.234', 'Kamis', 'SFPG', '2025-07-31 08:23:07', '2025-07-31 08:23:07'),
('80.01.234', 'Jumat', 'SFPG', '2025-07-31 08:23:07', '2025-07-31 08:23:07'),
('80.01.234', 'Sabtu', 'SFPG', '2025-07-31 08:23:07', '2025-07-31 08:23:07'),
('80.01.234', 'Minggu', 'SFPG', '2025-07-31 08:23:07', '2025-07-31 08:23:07'),
('8001335', 'Senin', 'SFPG', '2025-08-10 13:05:13', '2025-08-10 13:05:13'),
('8001335', 'Selasa', 'SFPG', '2025-08-10 13:05:13', '2025-08-10 13:05:13'),
('8001335', 'Rabu', 'SFPG', '2025-08-10 13:05:13', '2025-08-10 13:05:13'),
('8001335', 'Kamis', 'SFSR', '2025-08-10 13:05:13', '2025-08-10 13:05:13'),
('8001335', 'Jumat', 'SFML', '2025-08-10 13:05:13', '2025-08-10 13:05:13'),
('8001335', 'Sabtu', 'SFML', '2025-08-10 13:05:13', '2025-08-10 13:05:13'),
('80.01.227', 'Senin', 'SFSR', '2025-08-23 05:35:19', '2025-08-23 05:35:19'),
('80.01.227', 'Selasa', 'SFML', '2025-08-23 05:35:19', '2025-08-23 05:35:19'),
('80.01.227', 'Rabu', 'SFML', '2025-08-23 05:35:19', '2025-08-23 05:35:19'),
('80.01.227', 'Kamis', 'SFML', '2025-08-23 05:35:19', '2025-08-23 05:35:19'),
('80.01.227', 'Jumat', 'SFML', '2025-08-23 05:35:19', '2025-08-23 05:35:19'),
('80.01.227', 'Sabtu', 'SFSR', '2025-08-23 05:35:19', '2025-08-23 05:35:19'),
('80.01.227', 'Minggu', 'SFSR', '2025-08-23 05:35:19', '2025-08-23 05:35:19'),
('80.01.229', 'Senin', 'SFSR', '2025-08-26 14:02:38', '2025-08-26 14:02:38'),
('80.01.229', 'Selasa', 'SFSR', '2025-08-26 14:02:38', '2025-08-26 14:02:38'),
('80.01.229', 'Rabu', 'pgtn', '2025-08-26 14:02:38', '2025-08-26 14:02:38'),
('80.01.229', 'Kamis', 'SFPG', '2025-08-26 14:02:38', '2025-08-26 14:02:38'),
('80.01.229', 'Jumat', 'SFSR', '2025-08-26 14:02:38', '2025-08-26 14:02:38'),
('80.01.229', 'Sabtu', 'SFML', '2025-08-26 14:02:38', '2025-08-26 14:02:38'),
('80.01.229', 'Minggu', 'SFML', '2025-08-26 14:02:38', '2025-08-26 14:02:38'),
('80.01.224', 'Senin', 'SFSR', '2025-08-27 12:54:43', '2025-08-27 12:54:43'),
('80.01.224', 'Selasa', 'SFPG', '2025-08-27 12:54:43', '2025-08-27 12:54:43'),
('80.01.224', 'Rabu', 'SFML', '2025-08-27 12:54:43', '2025-08-27 12:54:43'),
('80.01.224', 'Kamis', 'SFPG', '2025-08-27 12:54:43', '2025-08-27 12:54:43'),
('80.01.224', 'Jumat', 'SFPG', '2025-08-27 12:54:43', '2025-08-27 12:54:43'),
('80.01.224', 'Sabtu', 'SFPG', '2025-08-27 12:54:43', '2025-08-27 12:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `presensi_jamkerja_bydept`
--

CREATE TABLE `presensi_jamkerja_bydept` (
  `kode_jk_dept` char(7) NOT NULL,
  `kode_cabang` char(3) NOT NULL,
  `kode_dept` char(3) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `presensi_jamkerja_bydept`
--

INSERT INTO `presensi_jamkerja_bydept` (`kode_jk_dept`, `kode_cabang`, `kode_dept`, `created_at`, `updated_at`) VALUES
('JRSPATM', 'RSP', 'ATM', '2025-07-14 07:31:53', '2025-07-14 07:31:53'),
('JRSPBLU', 'RSP', 'BLU', '2025-07-04 14:37:26', '2025-07-04 14:37:26'),
('JRSPIPS', 'RSP', 'IPS', '2025-07-14 17:57:38', '2025-07-14 17:57:38'),
('JRSPLAB', 'RSP', 'LAB', '2025-07-14 07:28:50', '2025-07-14 07:28:50'),
('JRSPUTI', 'RSP', 'UTI', '2025-07-14 08:32:55', '2025-07-14 08:32:55');

-- --------------------------------------------------------

--
-- Table structure for table `presensi_jamkerja_bydept_detail`
--

CREATE TABLE `presensi_jamkerja_bydept_detail` (
  `kode_jk_dept` char(7) NOT NULL,
  `hari` varchar(255) NOT NULL,
  `kode_jam_kerja` char(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `presensi_jamkerja_bydept_detail`
--

INSERT INTO `presensi_jamkerja_bydept_detail` (`kode_jk_dept`, `hari`, `kode_jam_kerja`, `created_at`, `updated_at`) VALUES
('JRSPATM', 'Senin', 'ATEM', '2025-07-14 07:31:53', '2025-07-14 07:31:53'),
('JRSPATM', 'Selasa', 'ATEM', '2025-07-14 07:31:53', '2025-07-14 07:31:53'),
('JRSPATM', 'Rabu', 'ATEM', '2025-07-14 07:31:53', '2025-07-14 07:31:53'),
('JRSPATM', 'Kamis', 'ATEM', '2025-07-14 07:31:53', '2025-07-14 07:31:53'),
('JRSPATM', 'Jumat', 'JUMA', '2025-07-14 07:31:53', '2025-07-14 07:31:53'),
('JRSPATM', 'Sabtu', 'ATLM', '2025-07-14 07:31:53', '2025-07-14 07:31:53'),
('JRSPLAB', 'Senin', 'ATLM', '2025-07-14 08:04:17', '2025-07-14 08:04:17'),
('JRSPLAB', 'Selasa', 'ATLM', '2025-07-14 08:04:17', '2025-07-14 08:04:17'),
('JRSPLAB', 'Rabu', 'ATLM', '2025-07-14 08:04:17', '2025-07-14 08:04:17'),
('JRSPLAB', 'Kamis', 'ATLM', '2025-07-14 08:04:17', '2025-07-14 08:04:17'),
('JRSPLAB', 'Jumat', 'ATLM', '2025-07-14 08:04:17', '2025-07-14 08:04:17'),
('JRSPLAB', 'Sabtu', 'ATLM', '2025-07-14 08:04:17', '2025-07-14 08:04:17'),
('JRSPBLU', 'Senin', '0107', '2025-07-14 08:31:56', '2025-07-14 08:31:56'),
('JRSPBLU', 'Selasa', '0107', '2025-07-14 08:31:56', '2025-07-14 08:31:56'),
('JRSPBLU', 'Rabu', '0107', '2025-07-14 08:31:56', '2025-07-14 08:31:56'),
('JRSPBLU', 'Kamis', '0107', '2025-07-14 08:31:56', '2025-07-14 08:31:56'),
('JRSPBLU', 'Jumat', '0987', '2025-07-14 08:31:56', '2025-07-14 08:31:56'),
('JRSPUTI', 'Senin', '0107', '2025-07-14 08:32:55', '2025-07-14 08:32:55'),
('JRSPUTI', 'Selasa', '0107', '2025-07-14 08:32:55', '2025-07-14 08:32:55'),
('JRSPUTI', 'Rabu', '0107', '2025-07-14 08:32:55', '2025-07-14 08:32:55'),
('JRSPUTI', 'Kamis', '0107', '2025-07-14 08:32:55', '2025-07-14 08:32:55'),
('JRSPUTI', 'Jumat', '0987', '2025-07-14 08:32:55', '2025-07-14 08:32:55'),
('JRSPIPS', 'Senin', 'ATEM', '2025-07-14 17:57:38', '2025-07-14 17:57:38'),
('JRSPIPS', 'Selasa', 'ATEM', '2025-07-14 17:57:38', '2025-07-14 17:57:38'),
('JRSPIPS', 'Rabu', 'ATEM', '2025-07-14 17:57:38', '2025-07-14 17:57:38'),
('JRSPIPS', 'Kamis', 'ATEM', '2025-07-14 17:57:38', '2025-07-14 17:57:38'),
('JRSPIPS', 'Jumat', 'JUMA', '2025-07-14 17:57:38', '2025-07-14 17:57:38'),
('JRSPIPS', 'Sabtu', 'SFPG', '2025-07-14 17:57:38', '2025-07-14 17:57:38');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'super admin', 'web', '2024-03-14 09:31:06', '2024-03-14 09:31:06'),
(2, 'admin departemen', 'web', '2024-03-14 09:51:49', '2024-03-14 09:51:49'),
(3, 'karyawan', 'web', '2025-01-21 07:42:30', '2025-01-21 07:42:30');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(18, 3),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(38, 3),
(39, 1),
(39, 3),
(40, 1),
(40, 3),
(41, 1),
(42, 1),
(43, 1),
(44, 1),
(45, 1),
(45, 3),
(46, 1),
(46, 3),
(47, 1),
(47, 3),
(48, 1),
(48, 3),
(49, 1),
(49, 3),
(50, 1),
(50, 3),
(51, 1),
(51, 3),
(52, 1),
(52, 3),
(53, 1),
(54, 1),
(54, 3),
(55, 1),
(55, 3),
(56, 1),
(56, 3),
(57, 1),
(57, 3),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(62, 1),
(63, 1),
(64, 1),
(65, 1),
(66, 1),
(67, 1),
(68, 1),
(69, 1),
(70, 1),
(71, 1),
(72, 1),
(73, 1),
(74, 1),
(75, 1),
(76, 1),
(77, 1),
(78, 1),
(79, 1),
(80, 1),
(81, 1),
(82, 1),
(83, 1),
(84, 1),
(85, 1),
(86, 1),
(87, 1),
(88, 1),
(89, 1),
(90, 1),
(91, 1),
(92, 1),
(93, 1),
(94, 1),
(95, 1),
(96, 1),
(97, 1),
(98, 1),
(99, 1),
(100, 1),
(101, 1);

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `status_kawin`
--

CREATE TABLE `status_kawin` (
  `kode_status_kawin` char(2) NOT NULL,
  `status_kawin` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `status_kawin`
--

INSERT INTO `status_kawin` (`kode_status_kawin`, `status_kawin`, `created_at`, `updated_at`) VALUES
('HB', 'Telah Berpisah Secara Hukum / Janda / Duda', '2024-04-27 14:20:47', '2024-04-27 14:20:47'),
('K0', 'Kawin Belum Punya Tanggungan', '2024-04-27 14:20:47', '2024-04-27 14:20:47'),
('K1', 'Kawin Punya Tanggungan 1', '2024-04-27 14:20:47', '2024-04-27 14:20:47'),
('K2', 'Kawin PUnya Tanggungan 2', '2024-04-27 14:20:47', '2024-04-27 14:20:47'),
('K3', 'Kawin PUnya Tanggungan 3', '2024-04-27 14:20:47', '2024-04-27 14:20:47'),
('TK', 'Tidak Kawin', '2024-04-27 14:20:47', '2024-04-27 14:20:47');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin RSUD Pasirian', 'rsud', 'rsudpasirian@gmail.com', NULL, '$2y$12$VJbtK3Nr9qeywqIem/LWLOLhH5I0kDDGcyCxsz9bRWCtC3yagUdDq', 'hJ4aweSHqHoNhzsFOi5DZ6lYISJt57iIbmaeKrGaRhJOf4mF1IKN6SZPq33t', NULL, '2025-07-04 09:23:06'),
(18, 'DWI PUTRI PUSPITASARl', '80.01.221', '8001221@rsudpasirian.com', NULL, '$2y$12$Fxtrc5LLmpgaKKHC0qHUpunj18tq0MJ6Si/LwN2q0SMnMD3nxusxW', 'ewwUUlh3Cqqn7KKgLP9Xv4FIXmGKIeJo5tD1kgTPobYI7mLblYbx7xdB084I', '2025-07-05 11:24:09', '2025-07-05 11:24:09'),
(19, 'FIRDIAN YUDHA PRATAMA', '80.01.220', '8001220@rsudpasirian.com', NULL, '$2y$12$YkEUkYlwqkvBX7nM/vYGa.eKENxAQXkiLNnPVTYZMUC1KMpW8.yZm', 'xtU1ZoBarhZViDGQWgib0YGg2jchaY96P8GXh50hV2fxIVQmB84OJrxRjlv0', '2025-07-05 11:24:14', '2025-07-14 01:33:21'),
(20, 'HAERTANTO', '80.01.202', '8001202@rsudpasirian.com', NULL, '$2y$12$x0/ddfromuyExJ2dWRd2KeGoML5JAKtETfztd602a2y.6teSY7YFO', 'b9cmK5CqSNusypzBu5npMPNYEAU0BXbp2KAYrgbWvbyEZ3y1q9694xerm62p', '2025-07-05 11:24:20', '2025-07-05 11:24:20'),
(21, 'MUHAMMAD  FAJRUL ISLAMUDIN', '80.01.225', '8001225@rsudpasirian.com', NULL, '$2y$12$OskC6Zx4UsTGF0XPQ.p.6OEYcZm0GNpy9MME8xG7gtA4N5r8h.DYe', 'xsDzbFF7z31CAL8SVW1pM9z4V0V6Pe9O7jRgRXcs5QgSnBqf3PRpf4oDH7Th', '2025-07-05 11:29:46', '2025-07-05 11:29:46'),
(22, 'ARIO BUDIAJI', '80.01.223', '8001223@rsudpasirian.com', NULL, '$2y$12$AVw4p9Ag6Q0AIEBFsV.1t.ITNlhzzYidBTtssKQN7NIEqqQ2xRAte', NULL, '2025-07-05 12:19:46', '2025-07-05 12:19:46'),
(23, 'TUGAS TRISNIASIH', '80.01.227', '8001227@rsudpasirian.com', NULL, '$2y$12$5gcB0fCS7x3Yte81Bt7x/ur0BF3/HSxzOcFm.BMVpb2OSpdJdHeby', 'TIxU9mNzg3BUfmzBQziTXixH4ZgfHQxOMMwMvJmnxQiomFJg9Qrt7aHlBgSY', '2025-07-05 12:49:35', '2025-07-05 12:49:35'),
(24, 'WAHYU AGUS SUNARYO', '80.01.226', '8001226@rsudpasirian.com', NULL, '$2y$12$k6JDTS6jkKOLDPyxKYKHB.8ca7thEJw6LeXfNgZFjpyIlBnm/ccLq', 'mNAPgOGeUJMHBniGN9nhvZhFiC9AYki4aOysmZtvgqik8YTeFMetSTRTQMP5', '2025-07-05 12:49:41', '2025-07-05 12:49:41'),
(26, 'SITI MABRUROH', '80.01.229', '8001229@rsudpasirian.com', NULL, '$2y$12$VC3PxXvn97MLd/5tTwfzn.a5z/ZEtKIZmNcdDHZrXIzhnTwzIvjxi', '34AKpuIXK54V3W5E3CFa8HeO4XSVqojmwwxfxS3IK9Bjt1cNW38grNAQXimk', '2025-07-05 12:53:19', '2025-07-14 00:05:28'),
(27, 'IKA MEI SURYANl', '80.01.224', '8001224@rsudpasirian.com', NULL, '$2y$12$RfAR4PSZG0O1/pTk4YxQ7u5ZLo9gcV6llx3bd4oozT7xa9.o5dh.y', 'qlu1PNSxBqHLdpfkfSZ8Pilu7NaCLGng8tC7HZNyccH0N03G9PhnuXOwG3Vk', '2025-07-05 12:56:01', '2025-07-05 12:56:01'),
(28, 'Kepegawaian', 'kepegawaian', 'kepegawaian@gmail.com', NULL, '$2y$12$CG0mdwptX.qwYFEKqGC26.syp4QhG5Mpgpbn3RqVSh.ePvB/ElB0S', NULL, '2025-07-05 13:02:35', '2025-07-05 13:07:34'),
(29, 'SANIK WARAS, S.Kep.,Ns', '8001230', '8001230@rsudpasirian.com', NULL, '$2y$12$JULbX5o.YDN1jR.K6LW9jOrGqcAJyr8KVsGnpXLKMevY0Q0ZOkW7a', 'HBehoDzeJfrhJErssgJFqv4fYqEkcZIwrEaOBkKjUulXT9cdeQp7M1APy5sC', '2025-07-14 07:50:54', '2025-07-14 07:50:54'),
(30, 'LAROZA ARIFIANTI RAMADHANI, AMd.Kep', '8001331', '8001331@rsudpasirian.com', NULL, '$2y$12$smXrwouHN4ZiSOVsxkaELegXP3Omv1T6AoDV/fJ77WTwHlTX4NhLC', 'TEhwzd4xsSEKUV07gXDbhjKUzSMSyu8v71wbXtZRytHtNjqqnoz79LI6I9ST', '2025-07-14 08:25:02', '2025-07-14 08:25:02'),
(31, 'SIGIT KAMSENO', '80.08.232', '8008232@rsudpasirian.com', NULL, '$2y$12$0wlvgMUjdqkvtyICB8qUf.VMpVLtg9UNA/Zp799toYaWFbDhAwsAu', '4Ho0lyFWHg4rLgzKaGRbiZgCZn0E1ndA9XMxB0qcpaOQkBiNnNu0rcOdxNun', '2025-07-16 10:23:35', '2025-07-24 08:08:09'),
(32, 'NOVA OVITALIA FEBRIYANI', '8001234', '8001234@rsudpasirian.com', NULL, '$2y$12$QcWt05tRIAZL6Orcu.ZXF.XgRqoF/llOzDsV0mysfGuK4Nu5Sy4u6', 'qRIqnMjPxn2q0BuRKmxRjGAVZL8R1q50SJyOOXLsquUUnARbvQUPUXgC83Wd', '2025-07-16 10:26:14', '2025-07-16 10:26:14'),
(33, 'KETTRYN NAJWATORY', '80.08.233', '8008233@rsudpasirian.com', NULL, '$2y$12$.08p22WEOFU4lLsh0n5r0On3BFiHoxLCLreMnvoo0WlwE5KZ29xdO', 'RfH9Mr8caD5Eh8Ph1AE43EW1MJRvIpgbvS3gDa7RMwQsMXVZaVD2BdqU3F16', '2025-07-16 10:26:21', '2025-07-16 10:26:21'),
(34, 'RENSANIA NANCY FITRIA BAYUNINGTIAS', '8001335', '8001335@rsudpasirian.com', NULL, '$2y$12$yEO.9Ol.rzo3ghZ1cbny9eRLr7S2wmQCieH856c4Z6aI2ap2qbmEe', 'TAyKNLtoCGq5FGe62oeTHhCFgMraEm64XXehQGceByHLNYRXKF1QyRVnJeGk', '2025-07-18 06:28:58', '2025-07-20 06:58:36');

-- --------------------------------------------------------

--
-- Table structure for table `users_karyawan`
--

CREATE TABLE `users_karyawan` (
  `nik` char(10) NOT NULL,
  `id_user` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `users_karyawan`
--

INSERT INTO `users_karyawan` (`nik`, `id_user`, `created_at`, `updated_at`) VALUES
('80.01.221', 18, '2025-07-05 11:24:09', '2025-07-05 11:24:09'),
('80.01.220', 19, '2025-07-05 11:24:14', '2025-07-05 11:24:14'),
('80.01.202', 20, '2025-07-05 11:24:20', '2025-07-05 11:24:20'),
('80.01.225', 21, '2025-07-05 11:29:46', '2025-07-05 11:29:46'),
('80.01.223', 22, '2025-07-05 12:19:46', '2025-07-05 12:19:46'),
('80.01.227', 23, '2025-07-05 12:49:35', '2025-07-05 12:49:35'),
('80.01.226', 24, '2025-07-05 12:49:41', '2025-07-05 12:49:41'),
('80.01.229', 26, '2025-07-05 12:53:19', '2025-07-05 12:53:19'),
('80.01.224', 27, '2025-07-05 12:56:01', '2025-07-05 12:56:01'),
('8001230', 29, '2025-07-14 07:50:54', '2025-07-14 07:50:54'),
('8001331', 30, '2025-07-14 08:25:02', '2025-07-14 08:25:02'),
('80.08.232', 31, '2025-07-16 10:23:35', '2025-07-16 10:23:35'),
('80.01.234', 32, '2025-07-16 10:26:14', '2025-07-16 10:26:14'),
('80.08.233', 33, '2025-07-16 10:26:21', '2025-07-16 10:26:21'),
('8001335', 34, '2025-07-18 06:28:58', '2025-07-18 06:28:58');

-- --------------------------------------------------------

--
-- Table structure for table `wamessages`
--

CREATE TABLE `wamessages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sender` varchar(255) NOT NULL,
  `receiver` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `error_message` text DEFAULT NULL,
  `sent_at` timestamp NOT NULL DEFAULT '2025-06-10 09:26:41',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

--
-- Dumping data for table `wamessages`
--

INSERT INTO `wamessages` (`id`, `sender`, `receiver`, `message`, `status`, `error_message`, `sent_at`, `created_at`, `updated_at`) VALUES
(1, '6282220804021:56@s.whatsapp.net', '6289670444321@s.whatsapp.net', 'test lagi', 1, NULL, '2025-06-10 09:26:41', NULL, NULL),
(2, '6282220804021:56@s.whatsapp.net', '6289670444321@s.whatsapp.net', 'test kirim', 1, NULL, '2025-06-10 09:26:41', NULL, NULL),
(3, '6282220804021:56@s.whatsapp.net', '6289670444321@s.whatsapp.net', 'Terimakasih, Hari ini Adam Adifa absen masuk pada 2025-06-10 16:47 Semagat Bekerja', 1, NULL, '2025-06-10 09:26:41', NULL, NULL),
(4, '6282220804021:56@s.whatsapp.net', '6289670444321@s.whatsapp.net', 'Terimakasih, Hari ini Adam Adifa absen Pulang pada 2025-06-10 16:50Hati Hati di Jalan', 1, NULL, '2025-06-10 09:26:41', NULL, NULL),
(5, '6282220804021:56@s.whatsapp.net', '6289670444321@s.whatsapp.net', 'Terimakasih, Hari ini Adam Adifa absen masuk pada 2025-06-10 17:21 Semagat Bekerja', 1, NULL, '2025-06-10 09:26:41', NULL, NULL),
(6, '6282220804021:56@s.whatsapp.net', '6289670444321@s.whatsapp.net', 'Terimakasih, Hari ini Adam Adifa absen Pulang pada 2025-06-10 17:21Hati Hati di Jalan', 1, NULL, '2025-06-10 09:26:41', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cabang`
--
ALTER TABLE `cabang`
  ADD PRIMARY KEY (`kode_cabang`) USING BTREE;

--
-- Indexes for table `cuti`
--
ALTER TABLE `cuti`
  ADD PRIMARY KEY (`kode_cuti`) USING BTREE;

--
-- Indexes for table `denda`
--
ALTER TABLE `denda`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `departemen`
--
ALTER TABLE `departemen`
  ADD PRIMARY KEY (`kode_dept`) USING BTREE;

--
-- Indexes for table `detailtunjangans`
--
ALTER TABLE `detailtunjangans`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`) USING BTREE;

--
-- Indexes for table `hari_libur`
--
ALTER TABLE `hari_libur`
  ADD PRIMARY KEY (`kode_libur`) USING BTREE,
  ADD KEY `hari_libur_kode_cabang_foreign` (`kode_cabang`) USING BTREE;

--
-- Indexes for table `hari_libur_detail`
--
ALTER TABLE `hari_libur_detail`
  ADD KEY `hari_libur_detail_kode_libur_foreign` (`kode_libur`) USING BTREE,
  ADD KEY `hari_libur_detail_nik_foreign` (`nik`) USING BTREE;

--
-- Indexes for table `jabatan`
--
ALTER TABLE `jabatan`
  ADD PRIMARY KEY (`kode_jabatan`) USING BTREE;

--
-- Indexes for table `jenis_tunjangan`
--
ALTER TABLE `jenis_tunjangan`
  ADD PRIMARY KEY (`kode_jenis_tunjangan`) USING BTREE;

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD KEY `jobs_queue_index` (`queue`) USING BTREE;

--
-- Indexes for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD PRIMARY KEY (`nik`) USING BTREE,
  ADD KEY `karyawan_kode_dept_foreign` (`kode_dept`) USING BTREE,
  ADD KEY `karyawan_kode_jabatan_foreign` (`kode_jabatan`) USING BTREE;

--
-- Indexes for table `karyawan_bpjskesehatan`
--
ALTER TABLE `karyawan_bpjskesehatan`
  ADD PRIMARY KEY (`kode_bpjs_kesehatan`) USING BTREE,
  ADD KEY `karyawan_bpjskesehatan_nik_foreign` (`nik`) USING BTREE;

--
-- Indexes for table `karyawan_bpjstenagakerja`
--
ALTER TABLE `karyawan_bpjstenagakerja`
  ADD PRIMARY KEY (`kode_bpjs_tk`) USING BTREE,
  ADD KEY `karyawan_bpjstenagakerja_nik_foreign` (`nik`) USING BTREE;

--
-- Indexes for table `karyawan_gaji_pokok`
--
ALTER TABLE `karyawan_gaji_pokok`
  ADD PRIMARY KEY (`kode_gaji`) USING BTREE,
  ADD KEY `karyawan_gaji_pokok_nik_foreign` (`nik`) USING BTREE;

--
-- Indexes for table `karyawan_penyesuaian_gaji`
--
ALTER TABLE `karyawan_penyesuaian_gaji`
  ADD PRIMARY KEY (`kode_penyesuaian_gaji`) USING BTREE;

--
-- Indexes for table `karyawan_penyesuaian_gaji_detail`
--
ALTER TABLE `karyawan_penyesuaian_gaji_detail`
  ADD KEY `karyawan_penyesuaian_gaji_detail_nik_foreign` (`nik`) USING BTREE,
  ADD KEY `karyawan_penyesuaian_gaji_detail_kode_penyesuaian_gaji_foreign` (`kode_penyesuaian_gaji`) USING BTREE;

--
-- Indexes for table `karyawan_tunjangan`
--
ALTER TABLE `karyawan_tunjangan`
  ADD PRIMARY KEY (`kode_tunjangan`) USING BTREE,
  ADD KEY `karyawan_tunjangan_nik_foreign` (`nik`) USING BTREE;

--
-- Indexes for table `karyawan_tunjangan_detail`
--
ALTER TABLE `karyawan_tunjangan_detail`
  ADD KEY `karyawan_tunjangan_detail_kode_tunjangan_foreign` (`kode_tunjangan`) USING BTREE,
  ADD KEY `karyawan_tunjangan_detail_kode_jenis_tunjangan_foreign` (`kode_jenis_tunjangan`) USING BTREE;

--
-- Indexes for table `karyawan_wajah`
--
ALTER TABLE `karyawan_wajah`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD KEY `karyawan_wajah_nik_foreign` (`nik`) USING BTREE;

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`) USING BTREE,
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`) USING BTREE;

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`) USING BTREE,
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`) USING BTREE;

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`) USING BTREE;

--
-- Indexes for table `pengaturan_umum`
--
ALTER TABLE `pengaturan_umum`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`) USING BTREE,
  ADD KEY `permissions_id_permission_group_foreign` (`id_permission_group`) USING BTREE;

--
-- Indexes for table `permission_groups`
--
ALTER TABLE `permission_groups`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`) USING BTREE,
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`) USING BTREE;

--
-- Indexes for table `presensi`
--
ALTER TABLE `presensi`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD KEY `presensi_nik_foreign` (`nik`) USING BTREE,
  ADD KEY `presensi_kode_jam_kerja_foreign` (`kode_jam_kerja`) USING BTREE;

--
-- Indexes for table `presensi_izinabsen`
--
ALTER TABLE `presensi_izinabsen`
  ADD PRIMARY KEY (`kode_izin`) USING BTREE,
  ADD KEY `presensi_izinabsen_nik_foreign` (`nik`) USING BTREE;

--
-- Indexes for table `presensi_izinabsen_approve`
--
ALTER TABLE `presensi_izinabsen_approve`
  ADD PRIMARY KEY (`id_presensi`) USING BTREE,
  ADD KEY `presensi_izinabsen_approve_kode_izin_foreign` (`kode_izin`) USING BTREE;

--
-- Indexes for table `presensi_izincuti`
--
ALTER TABLE `presensi_izincuti`
  ADD PRIMARY KEY (`kode_izin_cuti`) USING BTREE,
  ADD KEY `presensi_izincuti_nik_foreign` (`nik`) USING BTREE,
  ADD KEY `presensi_izincuti_kode_cuti_foreign` (`kode_cuti`) USING BTREE;

--
-- Indexes for table `presensi_izincuti_approve`
--
ALTER TABLE `presensi_izincuti_approve`
  ADD PRIMARY KEY (`id_presensi`) USING BTREE,
  ADD KEY `presensi_izincuti_approve_kode_izin_cuti_foreign` (`kode_izin_cuti`) USING BTREE;

--
-- Indexes for table `presensi_izinsakit`
--
ALTER TABLE `presensi_izinsakit`
  ADD PRIMARY KEY (`kode_izin_sakit`) USING BTREE,
  ADD KEY `presensi_izinsakit_nik_foreign` (`nik`) USING BTREE;

--
-- Indexes for table `presensi_izinsakit_approve`
--
ALTER TABLE `presensi_izinsakit_approve`
  ADD PRIMARY KEY (`id_presensi`) USING BTREE,
  ADD KEY `presensi_izinsakit_approve_kode_izin_sakit_foreign` (`kode_izin_sakit`) USING BTREE;

--
-- Indexes for table `presensi_jamkerja`
--
ALTER TABLE `presensi_jamkerja`
  ADD PRIMARY KEY (`kode_jam_kerja`) USING BTREE;

--
-- Indexes for table `presensi_jamkerja_bydate`
--
ALTER TABLE `presensi_jamkerja_bydate`
  ADD KEY `presensi_jamkerja_bydate_nik_foreign` (`nik`) USING BTREE,
  ADD KEY `presensi_jamkerja_bydate_kode_jam_kerja_foreign` (`kode_jam_kerja`) USING BTREE;

--
-- Indexes for table `presensi_jamkerja_byday`
--
ALTER TABLE `presensi_jamkerja_byday`
  ADD KEY `presensi_jamkerja_byday_nik_foreign` (`nik`) USING BTREE,
  ADD KEY `presensi_jamkerja_byday_kode_jam_kerja_foreign` (`kode_jam_kerja`) USING BTREE;

--
-- Indexes for table `presensi_jamkerja_bydept`
--
ALTER TABLE `presensi_jamkerja_bydept`
  ADD PRIMARY KEY (`kode_jk_dept`) USING BTREE;

--
-- Indexes for table `presensi_jamkerja_bydept_detail`
--
ALTER TABLE `presensi_jamkerja_bydept_detail`
  ADD KEY `presensi_jamkerja_bydate_detail_kode_jam_kerja_foreign` (`kode_jam_kerja`) USING BTREE,
  ADD KEY `presensi_jamkerja_bydate_detail_kode_jk_dept_foreign` (`kode_jk_dept`) USING BTREE;

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`) USING BTREE;

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`) USING BTREE,
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`) USING BTREE;

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD KEY `sessions_user_id_index` (`user_id`) USING BTREE,
  ADD KEY `sessions_last_activity_index` (`last_activity`) USING BTREE;

--
-- Indexes for table `status_kawin`
--
ALTER TABLE `status_kawin`
  ADD PRIMARY KEY (`kode_status_kawin`) USING BTREE;

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`) USING BTREE,
  ADD UNIQUE KEY `users_email_unique` (`email`) USING BTREE;

--
-- Indexes for table `users_karyawan`
--
ALTER TABLE `users_karyawan`
  ADD KEY `users_karyawan_nik_foreign` (`nik`) USING BTREE;

--
-- Indexes for table `wamessages`
--
ALTER TABLE `wamessages`
  ADD PRIMARY KEY (`id`) USING BTREE;

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `denda`
--
ALTER TABLE `denda`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `detailtunjangans`
--
ALTER TABLE `detailtunjangans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `karyawan_wajah`
--
ALTER TABLE `karyawan_wajah`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `pengaturan_umum`
--
ALTER TABLE `pengaturan_umum`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;

--
-- AUTO_INCREMENT for table `permission_groups`
--
ALTER TABLE `permission_groups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `presensi`
--
ALTER TABLE `presensi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=576;

--
-- AUTO_INCREMENT for table `presensi_izinabsen_approve`
--
ALTER TABLE `presensi_izinabsen_approve`
  MODIFY `id_presensi` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `presensi_izincuti_approve`
--
ALTER TABLE `presensi_izincuti_approve`
  MODIFY `id_presensi` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `presensi_izinsakit_approve`
--
ALTER TABLE `presensi_izinsakit_approve`
  MODIFY `id_presensi` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `wamessages`
--
ALTER TABLE `wamessages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `hari_libur`
--
ALTER TABLE `hari_libur`
  ADD CONSTRAINT `hari_libur_kode_cabang_foreign` FOREIGN KEY (`kode_cabang`) REFERENCES `cabang` (`kode_cabang`) ON UPDATE CASCADE;

--
-- Constraints for table `hari_libur_detail`
--
ALTER TABLE `hari_libur_detail`
  ADD CONSTRAINT `hari_libur_detail_kode_libur_foreign` FOREIGN KEY (`kode_libur`) REFERENCES `hari_libur` (`kode_libur`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `hari_libur_detail_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `karyawan`
--
ALTER TABLE `karyawan`
  ADD CONSTRAINT `karyawan_kode_dept_foreign` FOREIGN KEY (`kode_dept`) REFERENCES `departemen` (`kode_dept`) ON UPDATE CASCADE,
  ADD CONSTRAINT `karyawan_kode_jabatan_foreign` FOREIGN KEY (`kode_jabatan`) REFERENCES `jabatan` (`kode_jabatan`) ON UPDATE CASCADE;

--
-- Constraints for table `karyawan_bpjskesehatan`
--
ALTER TABLE `karyawan_bpjskesehatan`
  ADD CONSTRAINT `karyawan_bpjskesehatan_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `karyawan_bpjstenagakerja`
--
ALTER TABLE `karyawan_bpjstenagakerja`
  ADD CONSTRAINT `karyawan_bpjstenagakerja_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `karyawan_gaji_pokok`
--
ALTER TABLE `karyawan_gaji_pokok`
  ADD CONSTRAINT `karyawan_gaji_pokok_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `karyawan_penyesuaian_gaji_detail`
--
ALTER TABLE `karyawan_penyesuaian_gaji_detail`
  ADD CONSTRAINT `karyawan_penyesuaian_gaji_detail_kode_penyesuaian_gaji_foreign` FOREIGN KEY (`kode_penyesuaian_gaji`) REFERENCES `karyawan_penyesuaian_gaji` (`kode_penyesuaian_gaji`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `karyawan_penyesuaian_gaji_detail_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `karyawan_tunjangan`
--
ALTER TABLE `karyawan_tunjangan`
  ADD CONSTRAINT `karyawan_tunjangan_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `karyawan_tunjangan_detail`
--
ALTER TABLE `karyawan_tunjangan_detail`
  ADD CONSTRAINT `karyawan_tunjangan_detail_kode_jenis_tunjangan_foreign` FOREIGN KEY (`kode_jenis_tunjangan`) REFERENCES `jenis_tunjangan` (`kode_jenis_tunjangan`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `karyawan_tunjangan_detail_kode_tunjangan_foreign` FOREIGN KEY (`kode_tunjangan`) REFERENCES `karyawan_tunjangan` (`kode_tunjangan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `karyawan_wajah`
--
ALTER TABLE `karyawan_wajah`
  ADD CONSTRAINT `karyawan_wajah_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `permissions`
--
ALTER TABLE `permissions`
  ADD CONSTRAINT `permissions_id_permission_group_foreign` FOREIGN KEY (`id_permission_group`) REFERENCES `permission_groups` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `presensi`
--
ALTER TABLE `presensi`
  ADD CONSTRAINT `presensi_kode_jam_kerja_foreign` FOREIGN KEY (`kode_jam_kerja`) REFERENCES `presensi_jamkerja` (`kode_jam_kerja`) ON UPDATE CASCADE,
  ADD CONSTRAINT `presensi_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `presensi_izinabsen`
--
ALTER TABLE `presensi_izinabsen`
  ADD CONSTRAINT `presensi_izinabsen_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `presensi_izinabsen_approve`
--
ALTER TABLE `presensi_izinabsen_approve`
  ADD CONSTRAINT `presensi_izinabsen_approve_id_presensi_foreign` FOREIGN KEY (`id_presensi`) REFERENCES `presensi` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `presensi_izinabsen_approve_kode_izin_foreign` FOREIGN KEY (`kode_izin`) REFERENCES `presensi_izinabsen` (`kode_izin`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `presensi_izincuti`
--
ALTER TABLE `presensi_izincuti`
  ADD CONSTRAINT `presensi_izincuti_kode_cuti_foreign` FOREIGN KEY (`kode_cuti`) REFERENCES `cuti` (`kode_cuti`) ON UPDATE CASCADE,
  ADD CONSTRAINT `presensi_izincuti_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `presensi_izincuti_approve`
--
ALTER TABLE `presensi_izincuti_approve`
  ADD CONSTRAINT `presensi_izincuti_approve_id_presensi_foreign` FOREIGN KEY (`id_presensi`) REFERENCES `presensi` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `presensi_izincuti_approve_kode_izin_cuti_foreign` FOREIGN KEY (`kode_izin_cuti`) REFERENCES `presensi_izincuti` (`kode_izin_cuti`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `presensi_izinsakit`
--
ALTER TABLE `presensi_izinsakit`
  ADD CONSTRAINT `presensi_izinsakit_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `presensi_izinsakit_approve`
--
ALTER TABLE `presensi_izinsakit_approve`
  ADD CONSTRAINT `presensi_izinsakit_approve_id_presensi_foreign` FOREIGN KEY (`id_presensi`) REFERENCES `presensi` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `presensi_izinsakit_approve_kode_izin_sakit_foreign` FOREIGN KEY (`kode_izin_sakit`) REFERENCES `presensi_izinsakit` (`kode_izin_sakit`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `presensi_jamkerja_bydate`
--
ALTER TABLE `presensi_jamkerja_bydate`
  ADD CONSTRAINT `presensi_jamkerja_bydate_kode_jam_kerja_foreign` FOREIGN KEY (`kode_jam_kerja`) REFERENCES `presensi_jamkerja` (`kode_jam_kerja`) ON UPDATE CASCADE,
  ADD CONSTRAINT `presensi_jamkerja_bydate_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `presensi_jamkerja_byday`
--
ALTER TABLE `presensi_jamkerja_byday`
  ADD CONSTRAINT `presensi_jamkerja_byday_kode_jam_kerja_foreign` FOREIGN KEY (`kode_jam_kerja`) REFERENCES `presensi_jamkerja` (`kode_jam_kerja`) ON UPDATE CASCADE,
  ADD CONSTRAINT `presensi_jamkerja_byday_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `presensi_jamkerja_bydept_detail`
--
ALTER TABLE `presensi_jamkerja_bydept_detail`
  ADD CONSTRAINT `presensi_jamkerja_bydate_detail_kode_jam_kerja_foreign` FOREIGN KEY (`kode_jam_kerja`) REFERENCES `presensi_jamkerja` (`kode_jam_kerja`) ON UPDATE CASCADE,
  ADD CONSTRAINT `presensi_jamkerja_bydate_detail_kode_jk_dept_foreign` FOREIGN KEY (`kode_jk_dept`) REFERENCES `presensi_jamkerja_bydept` (`kode_jk_dept`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users_karyawan`
--
ALTER TABLE `users_karyawan`
  ADD CONSTRAINT `users_karyawan_nik_foreign` FOREIGN KEY (`nik`) REFERENCES `karyawan` (`nik`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
