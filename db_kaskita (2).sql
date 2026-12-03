-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 03, 2026 at 09:09 AM
-- Server version: 13.1.2-MariaDB-log
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_kaskita`
--

-- --------------------------------------------------------

--
-- Table structure for table `bendahara`
--

CREATE TABLE `bendahara` (
  `id_bendahara` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `nama_bendahara` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bendahara`
--

INSERT INTO `bendahara` (`id_bendahara`, `id_user`, `nama_bendahara`) VALUES
(1, 1, 'Bendahara');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id_mahasiswa` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `nama_mahasiswa` varchar(100) NOT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `status` enum('Aktif','Nonaktif') DEFAULT 'Aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id_mahasiswa`, `id_user`, `nim`, `nama_mahasiswa`, `no_hp`, `status`) VALUES
(2, 3, '2530521009', 'Raihannisa Fadhilah', '087814993781', 'Aktif'),
(3, 4, '2530521002', 'M. Alif Al-Qirsyi', '087814993781', 'Aktif'),
(4, 5, '2530521024', 'Muhammad Farell Pahlepy', '08123457907', 'Aktif'),
(5, 6, '2530521008', 'Ahmad Gabriel Omar Surya Aranzadi', '0987654322', 'Aktif'),
(6, 7, '2530521001', 'Azizah Hadiqatul Islam', '0908973t273', 'Aktif'),
(7, 8, '2530521007', 'khaila salinaza', '0978637823', 'Aktif'),
(10, 11, '2530521013', 'Suci Aulia Supriatna', '08789238402', 'Aktif'),
(11, 12, '2530521010', 'Yunanda', '087856749273', 'Aktif'),
(12, 13, '2530521014', 'Nurrifani', '09638938778', 'Aktif'),
(13, 14, '2530521026', 'Mohamad Arya Zulhaz', '083879704089', 'Aktif'),
(14, 15, '2530521012', 'Wirayudhabuana Putra Mujiono', '087897364923', 'Aktif'),
(15, 16, '2530521016', 'Fauji', '0878976567', 'Aktif'),
(16, 17, '2530521003', 'Muhamad Rizki Hidayat', '086896483424', 'Aktif'),
(18, 19, '2530521027', 'Muhammad Widya Triyana', '081935621803', 'Aktif'),
(19, 20, '2530521000', 'Irwansyah', '08792784678', 'Aktif'),
(20, 21, '2530521030', 'Amanda', '08798798678', 'Aktif');

-- --------------------------------------------------------

--
-- Table structure for table `metode`
--

CREATE TABLE `metode` (
  `id_metode` int(11) NOT NULL,
  `nama_metode` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `metode`
--

INSERT INTO `metode` (`id_metode`, `nama_metode`) VALUES
(1, 'Transfer'),
(2, 'QRIS'),
(3, 'Tunai');

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id_pembayaran` int(11) NOT NULL,
  `kode_checkout` varchar(30) DEFAULT NULL,
  `id_tagihan_mahasiswa` int(11) NOT NULL,
  `id_metode` int(11) NOT NULL,
  `nominal_pembayaran` decimal(12,2) NOT NULL,
  `tanggal_pembayaran` date NOT NULL,
  `status_pembayaran` enum('menunggu','disetujui','ditolak') DEFAULT 'menunggu',
  `bukti_pembayaran` varchar(255) DEFAULT NULL,
  `status` enum('menunggu','disetujui','ditolak') DEFAULT 'menunggu'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pembayaran`
--

INSERT INTO `pembayaran` (`id_pembayaran`, `kode_checkout`, `id_tagihan_mahasiswa`, `id_metode`, `nominal_pembayaran`, `tanggal_pembayaran`, `status_pembayaran`, `bukti_pembayaran`, `status`) VALUES
(1, NULL, 5, 3, 6000.00, '2026-11-14', 'disetujui', 'bukti_6af7bd5492fc0.png', 'disetujui'),
(2, NULL, 3, 3, 6000.00, '2026-11-28', 'disetujui', NULL, 'disetujui'),
(3, NULL, 21, 3, 6000.00, '2026-11-12', 'disetujui', 'bukti_6af8d88185623.png', 'disetujui'),
(4, NULL, 9, 2, 6000.00, '2026-11-16', 'disetujui', 'bukti_6af8ff10f2dfc.png', 'disetujui'),
(5, NULL, 8, 2, 6000.00, '2026-11-16', 'disetujui', 'bukti_6af9002674646.png', 'disetujui'),
(6, NULL, 23, 3, 6000.00, '2026-11-05', 'disetujui', NULL, 'disetujui'),
(7, NULL, 30, 1, 6000.00, '2026-12-02', 'disetujui', NULL, 'disetujui'),
(8, NULL, 31, 2, 6000.00, '2026-11-15', 'disetujui', 'bukti_6af92ad43b2ce.png', 'disetujui'),
(9, NULL, 34, 2, 5000.00, '2026-11-11', 'disetujui', NULL, 'disetujui'),
(10, NULL, 48, 3, 6000.00, '2026-11-15', 'disetujui', 'bukti_6af93adad9713.png', 'disetujui'),
(11, NULL, 70, 3, 6000.00, '2026-11-15', 'disetujui', NULL, 'disetujui'),
(12, NULL, 92, 2, 6000.00, '2026-11-15', 'disetujui', NULL, 'disetujui'),
(13, NULL, 77, 3, 10000.00, '2026-11-28', 'disetujui', NULL, 'disetujui'),
(14, 'CK-LAMA-001', 36, 2, 5000.00, '2026-12-01', 'disetujui', 'bukti_6b0e6ef1becae.jpg', 'disetujui'),
(15, 'CK-LAMA-001', 79, 2, 10000.00, '2026-12-01', 'disetujui', 'bukti_6b0e6ef1becae.jpg', 'disetujui'),
(16, 'CK20261201072328588', 37, 1, 5000.00, '2026-12-01', 'disetujui', 'bukti_6b0e75f0090a8.jpg', 'disetujui'),
(17, 'CK20261201072328588', 80, 1, 10000.00, '2026-12-01', 'disetujui', 'bukti_6b0e75f0090a8.jpg', 'disetujui'),
(18, 'CK20261201074447481', 25, 2, 6000.00, '2026-12-01', 'disetujui', 'bukti_6b0e7aefb2ea8.jpg', 'disetujui'),
(19, 'CK20261201074447481', 81, 2, 10000.00, '2026-12-01', 'disetujui', 'bukti_6b0e7aefb2ea8.jpg', 'disetujui'),
(20, 'CK20261201074626988', 38, 1, 5000.00, '2026-12-02', 'disetujui', 'bukti_6b0e7b529cc6a.jpg', 'disetujui'),
(21, 'CK20261201074626988', 24, 1, 6000.00, '2026-12-02', 'disetujui', 'bukti_6b0e7b529cc6a.jpg', 'disetujui'),
(22, 'CK20261201074626988', 59, 1, 6000.00, '2026-12-02', 'disetujui', 'bukti_6b0e7b529cc6a.jpg', 'disetujui'),
(23, 'CK20261201084445346', 95, 2, 5000.00, '2026-12-03', 'disetujui', 'bukti_6b0e88fd319ae.jpg', 'disetujui'),
(24, 'CK20261201084445346', 97, 2, 10000.00, '2026-12-03', 'disetujui', 'bukti_6b0e88fd319ae.jpg', 'disetujui'),
(25, 'CK20261201084445346', 93, 2, 6000.00, '2026-12-03', 'disetujui', 'bukti_6b0e88fd319ae.jpg', 'disetujui'),
(26, 'CK20261201084445346', 94, 2, 6000.00, '2026-12-03', 'disetujui', 'bukti_6b0e88fd319ae.jpg', 'disetujui'),
(27, 'CK20261201084445346', 96, 2, 6000.00, '2026-12-03', 'disetujui', 'bukti_6b0e88fd319ae.jpg', 'disetujui'),
(28, 'CK20261201090457785', 4, 2, 6000.00, '2026-12-01', 'disetujui', 'bukti_6b0e8db97ae68.jpg', 'disetujui'),
(29, 'CK20261201090720544', 35, 2, 5000.00, '2026-12-01', 'disetujui', 'bukti_6b0e8e484ba9b.jpg', 'disetujui'),
(30, 'CK20261201090720544', 78, 2, 10000.00, '2026-12-01', 'disetujui', 'bukti_6b0e8e484ba9b.jpg', 'disetujui'),
(31, 'CK20261201090720544', 11, 2, 6000.00, '2026-12-01', 'disetujui', 'bukti_6b0e8e484ba9b.jpg', 'disetujui'),
(32, 'CK20261201090720544', 10, 2, 6000.00, '2026-12-01', 'disetujui', 'bukti_6b0e8e484ba9b.jpg', 'disetujui'),
(33, 'CK20261201090720544', 56, 2, 6000.00, '2026-12-01', 'disetujui', 'bukti_6b0e8e484ba9b.jpg', 'disetujui'),
(34, 'CK20261201102156656', 22, 2, 6000.00, '2026-12-01', 'disetujui', 'bukti_6b0e9fc484033.png', 'disetujui'),
(35, 'CK20261201102156656', 58, 2, 6000.00, '2026-12-01', 'disetujui', 'bukti_6b0e9fc484033.png', 'disetujui'),
(36, 'CK20261201102156656', 101, 2, 10000.00, '2026-12-01', 'disetujui', 'bukti_6b0e9fc484033.png', 'disetujui'),
(37, 'CK20261201131653447', 120, 1, 6000.00, '2026-12-01', 'ditolak', 'bukti_6b0ec8c58b7fb.png', 'ditolak'),
(38, 'CK20261201131653447', 125, 1, 10000.00, '2026-12-01', 'ditolak', 'bukti_6b0ec8c58b7fb.png', 'ditolak'),
(39, 'CK20261201131653447', 123, 1, 5000.00, '2026-12-01', 'ditolak', 'bukti_6b0ec8c58b7fb.png', 'ditolak'),
(40, 'CK20261201131915713', 120, 2, 6000.00, '2026-12-01', 'disetujui', 'bukti_6b0ec953e003e.png', 'disetujui'),
(41, 'CK20261201131915713', 125, 2, 10000.00, '2026-12-01', 'disetujui', 'bukti_6b0ec953e003e.png', 'disetujui'),
(42, 'CK20261201131915713', 123, 2, 5000.00, '2026-12-01', 'disetujui', 'bukti_6b0ec953e003e.png', 'disetujui'),
(43, 'CK20261201133154999', 121, 2, 6000.00, '2026-12-01', 'ditolak', 'bukti_6b0ecc4aa1b07.png', 'ditolak'),
(44, 'CK20261201133154999', 122, 2, 6000.00, '2026-12-01', 'ditolak', 'bukti_6b0ecc4aa1b07.png', 'ditolak'),
(45, 'CK20261201133334562', 121, 2, 6000.00, '2026-12-01', 'disetujui', 'bukti_6b0eccaeb4673.png', 'disetujui'),
(46, 'CK20261201133334562', 122, 2, 6000.00, '2026-12-01', 'disetujui', 'bukti_6b0eccaeb4673.png', 'disetujui'),
(47, 'CK20261201134051909', 127, 3, 6000.00, '2026-12-01', 'ditolak', 'bukti_6b0ece63906ef.png', 'ditolak'),
(48, 'CK20261201134051909', 132, 3, 10000.00, '2026-12-01', 'ditolak', 'bukti_6b0ece63906ef.png', 'ditolak'),
(49, 'CK20261201134148743', 127, 3, 6000.00, '2026-12-01', 'disetujui', 'bukti_6b0ece9c73e75.png', 'disetujui'),
(50, 'CK20261201134148743', 132, 3, 10000.00, '2026-12-01', 'disetujui', 'bukti_6b0ece9c73e75.png', 'disetujui'),
(51, 'CK20261201223749612', 130, 3, 5000.00, '2026-12-01', 'disetujui', NULL, 'disetujui'),
(52, 'CK20261202001135513', 102, 3, 10000.00, '2026-12-02', 'disetujui', 'TUNAI: Dibayar di kelas pas matkul PBO', 'disetujui'),
(53, 'CK20261202002545765', 128, 2, 6000.00, '2026-12-02', 'disetujui', 'bukti_6b0f6589cc162.jpeg', 'disetujui'),
(54, 'CK20261202002545765', 129, 2, 6000.00, '2026-12-02', 'disetujui', 'bukti_6b0f6589cc162.jpeg', 'disetujui'),
(55, 'CK20261202002930542', 113, 1, 6000.00, '2026-12-02', 'disetujui', 'bukti_6b0f666ae07bb.jpg', 'disetujui'),
(56, 'CK20261202002930542', 116, 1, 5000.00, '2026-12-02', 'disetujui', 'bukti_6b0f666ae07bb.jpg', 'disetujui'),
(57, 'CK20261202002930542', 118, 1, 10000.00, '2026-12-02', 'disetujui', 'bukti_6b0f666ae07bb.jpg', 'disetujui'),
(58, 'CK20261202002930542', 114, 1, 6000.00, '2026-12-02', 'disetujui', 'bukti_6b0f666ae07bb.jpg', 'disetujui'),
(59, 'CK20261202002930542', 115, 1, 6000.00, '2026-12-02', 'disetujui', 'bukti_6b0f666ae07bb.jpg', 'disetujui'),
(60, 'CK20261202002930542', 117, 1, 6000.00, '2026-12-02', 'disetujui', 'bukti_6b0f666ae07bb.jpg', 'disetujui'),
(61, 'CK20261202002930542', 119, 1, 10000.00, '2026-12-02', 'disetujui', 'bukti_6b0f666ae07bb.jpg', 'disetujui'),
(62, 'CK20261202003540524', 141, 2, 6000.00, '2026-12-02', 'ditolak', 'bukti_6b0f67dc58332.jpg', 'ditolak'),
(63, 'CK20261202003540524', 146, 2, 10000.00, '2026-12-02', 'ditolak', 'bukti_6b0f67dc58332.jpg', 'ditolak'),
(64, 'CK20261202003540524', 144, 2, 5000.00, '2026-12-02', 'ditolak', 'bukti_6b0f67dc58332.jpg', 'ditolak'),
(65, 'CK20261202004116208', 141, 2, 6000.00, '2026-12-02', 'disetujui', 'bukti_6b0f692c8c000.png', 'disetujui'),
(66, 'CK20261202004116208', 146, 2, 10000.00, '2026-12-02', 'disetujui', 'bukti_6b0f692c8c000.png', 'disetujui'),
(67, 'CK20261202004116208', 144, 2, 5000.00, '2026-12-02', 'disetujui', 'bukti_6b0f692c8c000.png', 'disetujui');

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran_detail`
--

CREATE TABLE `pembayaran_detail` (
  `id_pembayaran_detail` int(11) NOT NULL,
  `id_pembayaran` int(11) NOT NULL,
  `id_tagihan_mahasiswa` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tagihan`
--

CREATE TABLE `tagihan` (
  `id_tagihan` int(11) NOT NULL,
  `nama_tagihan` varchar(100) NOT NULL,
  `nominal_tagihan` decimal(12,2) NOT NULL,
  `tanggal_tagihan` date NOT NULL,
  `jatuh_tempo` date NOT NULL,
  `status` enum('aktif','selesai') DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tagihan`
--

INSERT INTO `tagihan` (`id_tagihan`, `nama_tagihan`, `nominal_tagihan`, `tanggal_tagihan`, `jatuh_tempo`, `status`) VALUES
(1, 'Kas Desember 2026', 6000.00, '2026-12-01', '2026-12-25', 'aktif'),
(2, 'Kas Januari 2027', 6000.00, '2027-01-01', '2027-01-25', 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `tagihan_kas`
--

CREATE TABLE `tagihan_kas` (
  `id_tagihan` int(11) NOT NULL,
  `nama_tagihan` varchar(100) NOT NULL,
  `nominal_tagihan` decimal(12,2) NOT NULL,
  `tanggal_tagihan` date NOT NULL,
  `tanggal_jatuh_tempo` date NOT NULL,
  `status_tagihan` enum('aktif','selesai') DEFAULT 'aktif'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tagihan_kas`
--

INSERT INTO `tagihan_kas` (`id_tagihan`, `nama_tagihan`, `nominal_tagihan`, `tanggal_tagihan`, `tanggal_jatuh_tempo`, `status_tagihan`) VALUES
(1, 'Kas November 2026', 6000.00, '2026-11-25', '2026-11-25', 'aktif'),
(2, 'Kas Desember 2026', 6000.00, '2026-12-25', '2026-12-25', 'aktif'),
(3, 'Kas Januari 2027', 6000.00, '2027-01-25', '2027-01-25', 'aktif'),
(5, 'Ngeliwet', 5000.00, '2026-11-15', '2026-11-30', 'aktif'),
(6, 'Kas Februari 2027', 6000.00, '2026-11-15', '2027-02-25', 'aktif'),
(7, 'Iuran Wisuda', 10000.00, '2026-11-15', '2026-11-30', 'aktif'),
(8, 'Kas Maret 2027', 10000.00, '2026-12-01', '2027-03-31', 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `tagihan_mahasiswa`
--

CREATE TABLE `tagihan_mahasiswa` (
  `id_tagihan_mahasiswa` int(11) NOT NULL,
  `id_mahasiswa` int(11) NOT NULL,
  `id_tagihan` int(11) NOT NULL,
  `status_tagihan` enum('Belum Dibayar','Sudah Dibayar') DEFAULT 'Belum Dibayar'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tagihan_mahasiswa`
--

INSERT INTO `tagihan_mahasiswa` (`id_tagihan_mahasiswa`, `id_mahasiswa`, `id_tagihan`, `status_tagihan`) VALUES
(3, 2, 1, 'Belum Dibayar'),
(4, 3, 1, 'Belum Dibayar'),
(5, 4, 1, 'Belum Dibayar'),
(8, 2, 3, 'Belum Dibayar'),
(9, 2, 2, 'Belum Dibayar'),
(10, 3, 3, 'Belum Dibayar'),
(11, 3, 2, 'Belum Dibayar'),
(12, 4, 3, 'Belum Dibayar'),
(13, 4, 2, 'Belum Dibayar'),
(21, 5, 1, 'Belum Dibayar'),
(22, 5, 2, 'Belum Dibayar'),
(23, 5, 3, 'Belum Dibayar'),
(24, 6, 2, 'Belum Dibayar'),
(25, 6, 1, 'Belum Dibayar'),
(30, 10, 1, 'Belum Dibayar'),
(31, 10, 2, 'Belum Dibayar'),
(32, 10, 3, 'Belum Dibayar'),
(34, 2, 5, 'Belum Dibayar'),
(35, 3, 5, 'Belum Dibayar'),
(36, 4, 5, 'Belum Dibayar'),
(37, 5, 5, 'Belum Dibayar'),
(38, 6, 5, 'Belum Dibayar'),
(39, 7, 5, 'Belum Dibayar'),
(42, 10, 5, 'Belum Dibayar'),
(48, 11, 1, 'Belum Dibayar'),
(49, 11, 2, 'Belum Dibayar'),
(50, 11, 3, 'Belum Dibayar'),
(51, 11, 5, 'Belum Dibayar'),
(55, 2, 6, 'Belum Dibayar'),
(56, 3, 6, 'Belum Dibayar'),
(57, 4, 6, 'Belum Dibayar'),
(58, 5, 6, 'Belum Dibayar'),
(59, 6, 6, 'Belum Dibayar'),
(60, 7, 6, 'Belum Dibayar'),
(61, 10, 6, 'Belum Dibayar'),
(62, 11, 6, 'Belum Dibayar'),
(70, 12, 1, 'Belum Dibayar'),
(71, 12, 2, 'Belum Dibayar'),
(72, 12, 3, 'Belum Dibayar'),
(73, 12, 5, 'Belum Dibayar'),
(74, 12, 6, 'Belum Dibayar'),
(77, 2, 7, 'Belum Dibayar'),
(78, 3, 7, 'Belum Dibayar'),
(79, 4, 7, 'Belum Dibayar'),
(80, 5, 7, 'Belum Dibayar'),
(81, 6, 7, 'Belum Dibayar'),
(82, 7, 7, 'Belum Dibayar'),
(83, 10, 7, 'Belum Dibayar'),
(84, 11, 7, 'Belum Dibayar'),
(85, 12, 7, 'Belum Dibayar'),
(92, 13, 1, 'Belum Dibayar'),
(93, 13, 2, 'Belum Dibayar'),
(94, 13, 3, 'Belum Dibayar'),
(95, 13, 5, 'Belum Dibayar'),
(96, 13, 6, 'Belum Dibayar'),
(97, 13, 7, 'Belum Dibayar'),
(98, 2, 8, 'Belum Dibayar'),
(99, 3, 8, 'Belum Dibayar'),
(100, 4, 8, 'Belum Dibayar'),
(101, 5, 8, 'Belum Dibayar'),
(102, 6, 8, 'Belum Dibayar'),
(103, 7, 8, 'Belum Dibayar'),
(104, 10, 8, 'Belum Dibayar'),
(105, 11, 8, 'Belum Dibayar'),
(106, 12, 8, 'Belum Dibayar'),
(107, 13, 8, 'Belum Dibayar'),
(113, 14, 1, 'Belum Dibayar'),
(114, 14, 2, 'Belum Dibayar'),
(115, 14, 3, 'Belum Dibayar'),
(116, 14, 5, 'Belum Dibayar'),
(117, 14, 6, 'Belum Dibayar'),
(118, 14, 7, 'Belum Dibayar'),
(119, 14, 8, 'Belum Dibayar'),
(120, 15, 1, 'Belum Dibayar'),
(121, 15, 2, 'Belum Dibayar'),
(122, 15, 3, 'Belum Dibayar'),
(123, 15, 5, 'Belum Dibayar'),
(124, 15, 6, 'Belum Dibayar'),
(125, 15, 7, 'Belum Dibayar'),
(126, 15, 8, 'Belum Dibayar'),
(127, 16, 1, 'Belum Dibayar'),
(128, 16, 2, 'Belum Dibayar'),
(129, 16, 3, 'Belum Dibayar'),
(130, 16, 5, 'Belum Dibayar'),
(131, 16, 6, 'Belum Dibayar'),
(132, 16, 7, 'Belum Dibayar'),
(133, 16, 8, 'Belum Dibayar'),
(141, 18, 1, 'Belum Dibayar'),
(142, 18, 2, 'Belum Dibayar'),
(143, 18, 3, 'Belum Dibayar'),
(144, 18, 5, 'Belum Dibayar'),
(145, 18, 6, 'Belum Dibayar'),
(146, 18, 7, 'Belum Dibayar'),
(147, 18, 8, 'Belum Dibayar'),
(148, 6, 3, 'Belum Dibayar'),
(149, 7, 1, 'Belum Dibayar'),
(150, 7, 2, 'Belum Dibayar'),
(151, 7, 3, 'Belum Dibayar'),
(155, 19, 2, 'Belum Dibayar'),
(156, 19, 3, 'Belum Dibayar'),
(157, 19, 5, 'Belum Dibayar'),
(158, 19, 6, 'Belum Dibayar'),
(159, 19, 7, 'Belum Dibayar'),
(160, 19, 8, 'Belum Dibayar'),
(162, 19, 1, 'Belum Dibayar'),
(163, 20, 1, 'Belum Dibayar'),
(164, 20, 2, 'Belum Dibayar'),
(165, 20, 3, 'Belum Dibayar'),
(166, 20, 5, 'Belum Dibayar'),
(167, 20, 6, 'Belum Dibayar'),
(168, 20, 7, 'Belum Dibayar'),
(169, 20, 8, 'Belum Dibayar');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_kas`
--

CREATE TABLE `transaksi_kas` (
  `id_transaksi` int(11) NOT NULL,
  `id_pembayaran` int(11) DEFAULT NULL,
  `nominal_transaksi` decimal(12,2) NOT NULL,
  `tanggal_transaksi` date NOT NULL,
  `jenis_transaksi` enum('pemasukan','pengeluaran') NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi_kas`
--

INSERT INTO `transaksi_kas` (`id_transaksi`, `id_pembayaran`, `nominal_transaksi`, `tanggal_transaksi`, `jenis_transaksi`, `keterangan`) VALUES
(1, NULL, 60000.00, '2026-11-12', 'pengeluaran', 'jajan'),
(2, NULL, 200000.00, '2026-11-14', 'pemasukan', 'Dana Hibah'),
(3, 4, 6000.00, '2026-11-16', 'pemasukan', 'Pembayaran Kas Desember 2026 - Raihannisa Fadhilah'),
(4, 5, 6000.00, '2026-11-16', 'pemasukan', 'Pembayaran Kas Januari 2027 - Raihannisa Fadhilah'),
(5, 6, 6000.00, '2026-11-05', 'pemasukan', 'Pembayaran Kas Januari 2027 - Ahmad Gabriel Omar Surya Aranzadi'),
(6, 8, 6000.00, '2026-11-15', 'pemasukan', 'Pembayaran Kas Desember 2026 - Suci Aulia Supriatna'),
(7, 7, 6000.00, '2026-12-02', 'pemasukan', 'Pembayaran Kas November 2026 - Suci Aulia Supriatna'),
(8, 9, 5000.00, '2026-11-11', 'pemasukan', 'Pembayaran Ngeliwet - Raihannisa Fadhilah'),
(9, 10, 6000.00, '2026-11-15', 'pemasukan', 'Pembayaran Kas November 2026 - Yunanda'),
(10, 11, 6000.00, '2026-11-15', 'pemasukan', 'Pembayaran Kas November 2026 - Nurrifani'),
(11, NULL, 100000.00, '2026-11-15', 'pemasukan', 'bayar kas setahun'),
(12, 12, 6000.00, '2026-11-15', 'pemasukan', 'Pembayaran Kas November 2026 - Mohamad Arya zulhaz'),
(13, 13, 10000.00, '2026-11-28', 'pemasukan', 'Pembayaran Iuran Wisuda - Raihannisa Fadhilah'),
(14, 14, 5000.00, '2026-12-01', 'pemasukan', 'Pembayaran Ngeliwet - Muhammad Farell Pahlepy'),
(15, 16, 5000.00, '2026-12-01', 'pemasukan', 'Pembayaran Ngeliwet - Ahmad Gabriel Omar Surya Aranzadi'),
(16, 17, 10000.00, '2026-12-01', 'pemasukan', 'Pembayaran Iuran Wisuda - Ahmad Gabriel Omar Surya Aranzadi'),
(17, 15, 10000.00, '2026-12-01', 'pemasukan', 'Pembayaran Iuran Wisuda - Muhammad Farell Pahlepy'),
(18, 18, 6000.00, '2026-12-01', 'pemasukan', 'Pembayaran Kas November 2026 - Azizah Hadiqatul Islam'),
(19, 19, 10000.00, '2026-12-01', 'pemasukan', 'Pembayaran Iuran Wisuda - Azizah Hadiqatul Islam'),
(20, 20, 5000.00, '2026-12-02', 'pemasukan', 'Pembayaran Ngeliwet - Azizah Hadiqatul Islam'),
(21, 21, 6000.00, '2026-12-02', 'pemasukan', 'Pembayaran Kas Desember 2026 - Azizah Hadiqatul Islam'),
(22, 22, 6000.00, '2026-12-02', 'pemasukan', 'Pembayaran Kas Februari 2027 - Azizah Hadiqatul Islam'),
(23, 23, 5000.00, '2026-12-03', 'pemasukan', 'Pembayaran Ngeliwet - Mohamad Arya zulhaz'),
(24, 24, 10000.00, '2026-12-03', 'pemasukan', 'Pembayaran Iuran Wisuda - Mohamad Arya zulhaz'),
(25, 25, 6000.00, '2026-12-03', 'pemasukan', 'Pembayaran Kas Desember 2026 - Mohamad Arya zulhaz'),
(26, 26, 6000.00, '2026-12-03', 'pemasukan', 'Pembayaran Kas Januari 2027 - Mohamad Arya zulhaz'),
(27, 27, 6000.00, '2026-12-03', 'pemasukan', 'Pembayaran Kas Februari 2027 - Mohamad Arya zulhaz'),
(28, 28, 6000.00, '2026-12-01', 'pemasukan', 'Pembayaran Kas November 2026 - M. Alif Al-Qirsyi'),
(29, 29, 5000.00, '2026-12-01', 'pemasukan', 'Pembayaran Ngeliwet - M. Alif Al-Qirsyi'),
(30, 30, 10000.00, '2026-12-01', 'pemasukan', 'Pembayaran Iuran Wisuda - M. Alif Al-Qirsyi'),
(31, 31, 6000.00, '2026-12-01', 'pemasukan', 'Pembayaran Kas Desember 2026 - M. Alif Al-Qirsyi'),
(32, 32, 6000.00, '2026-12-01', 'pemasukan', 'Pembayaran Kas Januari 2027 - M. Alif Al-Qirsyi'),
(33, 33, 6000.00, '2026-12-01', 'pemasukan', 'Pembayaran Kas Februari 2027 - M. Alif Al-Qirsyi'),
(34, NULL, 40000.00, '2026-12-01', 'pengeluaran', 'Pembelian Terminal'),
(35, 34, 6000.00, '2026-12-01', 'pemasukan', 'Pembayaran Kas Desember 2026 - Ahmad Gabriel Omar Surya Aranzadi'),
(36, 35, 6000.00, '2026-12-01', 'pemasukan', 'Pembayaran Kas Februari 2027 - Ahmad Gabriel Omar Surya Aranzadi'),
(37, 36, 10000.00, '2026-12-01', 'pemasukan', 'Pembayaran Kas Maret 2027 - Ahmad Gabriel Omar Surya Aranzadi'),
(38, 40, 6000.00, '2026-12-01', 'pemasukan', 'Pembayaran Kas November 2026 - Fauji'),
(39, 41, 10000.00, '2026-12-01', 'pemasukan', 'Pembayaran Iuran Wisuda - Fauji'),
(40, 42, 5000.00, '2026-12-01', 'pemasukan', 'Pembayaran Ngeliwet - Fauji'),
(41, 45, 6000.00, '2026-12-01', 'pemasukan', 'Pembayaran Kas Desember 2026 - Fauji'),
(42, 46, 6000.00, '2026-12-01', 'pemasukan', 'Pembayaran Kas Januari 2027 - Fauji'),
(43, 49, 6000.00, '2026-12-01', 'pemasukan', 'Pembayaran Kas November 2026 - Muhamad Rizki Hidayat'),
(44, 50, 10000.00, '2026-12-01', 'pemasukan', 'Pembayaran Iuran Wisuda - Muhamad Rizki Hidayat'),
(45, 51, 5000.00, '2026-12-01', 'pemasukan', 'Pembayaran Ngeliwet - Muhamad Rizki Hidayat'),
(46, 52, 10000.00, '2026-12-02', 'pemasukan', 'Pembayaran Kas Maret 2027 - Azizah Hadiqatul Islam'),
(47, 53, 6000.00, '2026-12-02', 'pemasukan', 'Pembayaran Kas Desember 2026 - Muhamad Rizki Hidayat'),
(48, 54, 6000.00, '2026-12-02', 'pemasukan', 'Pembayaran Kas Januari 2027 - Muhamad Rizki Hidayat'),
(49, 55, 6000.00, '2026-12-02', 'pemasukan', 'Pembayaran Kas November 2026 - Wirayudhabuana Putra Mujiono'),
(50, 56, 5000.00, '2026-12-02', 'pemasukan', 'Pembayaran Ngeliwet - Wirayudhabuana Putra Mujiono'),
(51, 57, 10000.00, '2026-12-02', 'pemasukan', 'Pembayaran Iuran Wisuda - Wirayudhabuana Putra Mujiono'),
(52, 58, 6000.00, '2026-12-02', 'pemasukan', 'Pembayaran Kas Desember 2026 - Wirayudhabuana Putra Mujiono'),
(53, 59, 6000.00, '2026-12-02', 'pemasukan', 'Pembayaran Kas Januari 2027 - Wirayudhabuana Putra Mujiono'),
(54, 60, 6000.00, '2026-12-02', 'pemasukan', 'Pembayaran Kas Februari 2027 - Wirayudhabuana Putra Mujiono'),
(55, 61, 10000.00, '2026-12-02', 'pemasukan', 'Pembayaran Kas Maret 2027 - Wirayudhabuana Putra Mujiono'),
(56, 65, 6000.00, '2026-12-02', 'pemasukan', 'Pembayaran Kas November 2026 - Muhammad Widya Triyana'),
(57, 66, 10000.00, '2026-12-02', 'pemasukan', 'Pembayaran Iuran Wisuda - Muhammad Widya Triyana'),
(58, 67, 5000.00, '2026-12-02', 'pemasukan', 'Pembayaran Ngeliwet - Muhammad Widya Triyana'),
(59, NULL, 40000.00, '2026-12-02', 'pengeluaran', 'Iuran Kas Angkatan Bulan Desember');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('bendahara','mahasiswa') NOT NULL,
  `nama` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `password`, `role`, `nama`) VALUES
(1, 'bendahara', '12345', 'bendahara', 'Bendahara'),
(3, '2530521009', 'nisa3227', 'mahasiswa', 'Raihannisa Fadhilah'),
(4, '2530521002', 'alif123', 'mahasiswa', 'M. Alif Al-Qirsyi'),
(5, '2530521024', 'apenn', 'mahasiswa', 'Muhammad Farell Pahlepy'),
(6, '2530521008', 'anjay', 'mahasiswa', 'Ahmad Gabriel Omar Surya Aranzadi'),
(7, '2530521001', 'jijah', 'mahasiswa', 'Azizah Hadiqatul Islam'),
(8, '2530521007', 'aila1234', 'mahasiswa', 'khaila salinaza'),
(11, '2530521013', 'suci123', 'mahasiswa', 'Suci Aulia Supriatna'),
(12, '2530521010', '1234567', 'mahasiswa', 'Yunanda'),
(13, '2530521014', '09876', 'mahasiswa', 'Nurrifani'),
(14, '2530521026', 'arya1234', 'mahasiswa', 'Mohamad Arya Zulhaz'),
(15, '2530521012', 'yuda1234', 'mahasiswa', 'Wirayudhabuana Putra Mujiono'),
(16, '2530521016', 'fauji098', 'mahasiswa', 'Fauji'),
(17, '2530521003', 'dayat000', 'mahasiswa', 'Muhamad Rizki Hidayat'),
(19, '2530521027', 'yanakasepakuda25', 'mahasiswa', 'Muhammad Widya Triyana'),
(20, '2530521000', NULL, 'mahasiswa', 'Irwansyah'),
(21, '2530521030', NULL, 'mahasiswa', 'Amanda');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bendahara`
--
ALTER TABLE `bendahara`
  ADD PRIMARY KEY (`id_bendahara`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id_mahasiswa`),
  ADD UNIQUE KEY `nim` (`nim`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `metode`
--
ALTER TABLE `metode`
  ADD PRIMARY KEY (`id_metode`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id_pembayaran`),
  ADD KEY `id_tagihan_mahasiswa` (`id_tagihan_mahasiswa`),
  ADD KEY `id_metode` (`id_metode`);

--
-- Indexes for table `pembayaran_detail`
--
ALTER TABLE `pembayaran_detail`
  ADD PRIMARY KEY (`id_pembayaran_detail`),
  ADD KEY `id_pembayaran` (`id_pembayaran`),
  ADD KEY `id_tagihan_mahasiswa` (`id_tagihan_mahasiswa`);

--
-- Indexes for table `tagihan`
--
ALTER TABLE `tagihan`
  ADD PRIMARY KEY (`id_tagihan`);

--
-- Indexes for table `tagihan_kas`
--
ALTER TABLE `tagihan_kas`
  ADD PRIMARY KEY (`id_tagihan`);

--
-- Indexes for table `tagihan_mahasiswa`
--
ALTER TABLE `tagihan_mahasiswa`
  ADD PRIMARY KEY (`id_tagihan_mahasiswa`),
  ADD KEY `id_mahasiswa` (`id_mahasiswa`),
  ADD KEY `id_tagihan` (`id_tagihan`);

--
-- Indexes for table `transaksi_kas`
--
ALTER TABLE `transaksi_kas`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD KEY `id_pembayaran` (`id_pembayaran`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bendahara`
--
ALTER TABLE `bendahara`
  MODIFY `id_bendahara` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id_mahasiswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `metode`
--
ALTER TABLE `metode`
  MODIFY `id_metode` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id_pembayaran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT for table `pembayaran_detail`
--
ALTER TABLE `pembayaran_detail`
  MODIFY `id_pembayaran_detail` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tagihan`
--
ALTER TABLE `tagihan`
  MODIFY `id_tagihan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tagihan_kas`
--
ALTER TABLE `tagihan_kas`
  MODIFY `id_tagihan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tagihan_mahasiswa`
--
ALTER TABLE `tagihan_mahasiswa`
  MODIFY `id_tagihan_mahasiswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=170;

--
-- AUTO_INCREMENT for table `transaksi_kas`
--
ALTER TABLE `transaksi_kas`
  MODIFY `id_transaksi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bendahara`
--
ALTER TABLE `bendahara`
  ADD CONSTRAINT `bendahara_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD CONSTRAINT `mahasiswa_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`id_tagihan_mahasiswa`) REFERENCES `tagihan_mahasiswa` (`id_tagihan_mahasiswa`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pembayaran_ibfk_2` FOREIGN KEY (`id_metode`) REFERENCES `metode` (`id_metode`) ON UPDATE CASCADE;

--
-- Constraints for table `pembayaran_detail`
--
ALTER TABLE `pembayaran_detail`
  ADD CONSTRAINT `1` FOREIGN KEY (`id_pembayaran`) REFERENCES `pembayaran` (`id_pembayaran`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `2` FOREIGN KEY (`id_tagihan_mahasiswa`) REFERENCES `tagihan_mahasiswa` (`id_tagihan_mahasiswa`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tagihan_mahasiswa`
--
ALTER TABLE `tagihan_mahasiswa`
  ADD CONSTRAINT `tagihan_mahasiswa_ibfk_1` FOREIGN KEY (`id_mahasiswa`) REFERENCES `mahasiswa` (`id_mahasiswa`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tagihan_mahasiswa_ibfk_2` FOREIGN KEY (`id_tagihan`) REFERENCES `tagihan_kas` (`id_tagihan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transaksi_kas`
--
ALTER TABLE `transaksi_kas`
  ADD CONSTRAINT `transaksi_kas_ibfk_1` FOREIGN KEY (`id_pembayaran`) REFERENCES `pembayaran` (`id_pembayaran`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
