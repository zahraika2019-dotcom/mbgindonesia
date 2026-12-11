-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2026 at 05:39 AM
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
-- Database: `db_sistem_mbg`
--

-- --------------------------------------------------------

--
-- Table structure for table `bahan_baku`
--

CREATE TABLE `bahan_baku` (
  `id_bahan` varchar(15) NOT NULL,
  `nama_bahan` varchar(100) NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `stok` decimal(10,2) NOT NULL DEFAULT 0.00,
  `satuan` varchar(20) NOT NULL
) ;

--
-- Dumping data for table `bahan_baku`
--

INSERT INTO `bahan_baku` (`id_bahan`, `nama_bahan`, `kategori`, `stok`, `satuan`) VALUES
('BHN-01', 'Beras Putih', 'Karbohidrat', 1400000.00, 'gram'),
('BHN-02', 'Dada Ayam', 'Protein Hewani', 450000.00, 'gram'),
('BHN-03', 'Telur Ayam', 'Protein Hewani', 300000.00, 'gram'),
('BHN-04', 'Ikan Dori Fillet', 'Protein Hewani', 350000.00, 'gram'),
('BHN-05', 'Brokoli Segar', 'Sayuran', 250000.00, 'gram'),
('BHN-06', 'Udang', 'Protein Hewani', 180000.00, 'gram'),
('BHN-07', 'Kacang Tanah', 'Kacang-kacangan', 150000.00, 'gram'),
('BHN-08', 'Daging Sapi Giling', 'Protein Hewani', 320000.00, 'gram'),
('BHN-09', 'Wortel Segar', 'Sayuran', 280000.00, 'gram'),
('BHN-10', 'Susu UHT Full Cream', 'Susu & Olahan', 400000.00, 'ml');

-- --------------------------------------------------------

--
-- Table structure for table `dapur_sppg`
--

CREATE TABLE `dapur_sppg` (
  `id_dapur` varchar(15) NOT NULL,
  `nama_dapur` varchar(100) NOT NULL,
  `alamat` text NOT NULL,
  `no_telp` varchar(25) NOT NULL,
  `penanggung_jawab` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `dapur_sppg`
--

INSERT INTO `dapur_sppg` (`id_dapur`, `nama_dapur`, `alamat`, `no_telp`, `penanggung_jawab`) VALUES
('DPR-01', 'SPPG Sukolilo 01', 'Jl. Keputih Tegal No. 12, Surabaya', '031-5993001', 'Hendra Wijaya'),
('DPR-02', 'SPPG Rungkut 02', 'Jl. Rungkut Industri III No. 8, Surabaya', '031-8438002', 'Sri Wahyuni'),
('DPR-03', 'SPPG Gubeng 03', 'Jl. Airlangga No. 45, Surabaya', '031-5023003', 'Bambang Sutrisno'),
('DPR-04', 'SPPG Wonokromo 04', 'Jl. Diponegoro No. 112, Surabaya', '031-5673004', 'Rina Kartika'),
('DPR-05', 'SPPG Gayungan 05', 'Jl. Ahmad Yani No. 204, Surabaya', '031-8283005', 'Agus Salim'),
('DPR-06', 'SPPG Tegalsari 06', 'Jl. Basuki Rahmat No. 78, Surabaya', '031-5313006', 'Dewi Lestari'),
('DPR-07', 'SPPG Sawahan 07', 'Jl. Arjuno No. 54, Surabaya', '031-5343007', 'Eko Prasetyo'),
('DPR-08', 'SPPG Genteng 08', 'Jl. Pemuda No. 33, Surabaya', '031-5453008', 'Nurul Hidayah'),
('DPR-09', 'SPPG Mulyorejo 09', 'Jl. Dharmahusada Indah No. 19, Surabaya', '031-5943009', 'Fajar Nugroho'),
('DPR-10', 'SPPG Tambaksari 10', 'Jl. Kapas Krampung No. 90, Surabaya', '031-3713010', 'Siti Fatimah'),
('DPR-11', 'SPPG Kenjeran 11', 'Jl. Pantai Lama No. 21, Surabaya', '031-3813011', 'Rudi Hartono'),
('DPR-12', 'SPPG Wiyung 12', 'Jl. Raya Menganti No. 67, Surabaya', '031-7523012', 'Yuni Astuti'),
('DPR-13', 'SPPG Lakarsantri 13', 'Jl. Citraraya Utama No. 14, Surabaya', '031-7413013', 'Dedi Kurniawan'),
('DPR-14', 'SPPG Tandes 14', 'Jl. Margomulyo No. 88, Surabaya', '031-7493014', 'Maya Anggraini'),
('DPR-15', 'SPPG Benowo 15', 'Jl. Raya Kandangan No. 31, Surabaya', '031-7403015', 'Hadi Saputra');

-- --------------------------------------------------------

--
-- Table structure for table `detail_menu_bahan`
--

CREATE TABLE `detail_menu_bahan` (
  `id_detail` int(11) NOT NULL,
  `id_paket` varchar(15) NOT NULL,
  `id_bahan` varchar(15) NOT NULL,
  `porsi_komposisi` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `detail_menu_bahan`
--

INSERT INTO `detail_menu_bahan` (`id_detail`, `id_paket`, `id_bahan`, `porsi_komposisi`) VALUES
(1, 'PKT-01', 'BHN-01', 150.00),
(2, 'PKT-01', 'BHN-02', 100.00),
(3, 'PKT-01', 'BHN-03', 50.00),
(4, 'PKT-02', 'BHN-01', 150.00),
(5, 'PKT-02', 'BHN-04', 110.00),
(6, 'PKT-02', 'BHN-05', 70.00),
(7, 'PKT-03', 'BHN-01', 160.00),
(8, 'PKT-03', 'BHN-08', 90.00),
(9, 'PKT-03', 'BHN-09', 75.00),
(10, 'PKT-04', 'BHN-01', 150.00),
(11, 'PKT-04', 'BHN-06', 85.00),
(12, 'PKT-04', 'BHN-05', 65.00),
(13, 'PKT-05', 'BHN-01', 150.00),
(14, 'PKT-05', 'BHN-02', 80.00),
(15, 'PKT-05', 'BHN-10', 200.00);

-- --------------------------------------------------------

--
-- Table structure for table `guru`
--

CREATE TABLE `guru` (
  `id_guru` varchar(15) NOT NULL,
  `id_sekolah` varchar(15) NOT NULL,
  `nip` varchar(25) DEFAULT NULL,
  `nama_guru` varchar(100) NOT NULL,
  `status_pic_mbg` enum('PIC','Non-PIC') NOT NULL DEFAULT 'Non-PIC'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `guru`
--

INSERT INTO `guru` (`id_guru`, `id_sekolah`, `nip`, `nama_guru`, `status_pic_mbg`) VALUES
('GRU-01', 'SKL-01', '198504122010012001', 'Siti Aminah, S.Pd', 'PIC'),
('GRU-02', 'SKL-02', '197911052008011002', 'Ahmad Fauzi, M.Pd', 'PIC'),
('GRU-03', 'SKL-03', '198803172014022003', 'Ratna Dewi, S.Pd', 'PIC'),
('GRU-04', 'SKL-04', '198207212009021004', 'Budi Santoso, S.Pd', 'PIC'),
('GRU-05', 'SKL-05', '199001152015032005', 'Lina Marlina, S.Pd', 'PIC'),
('GRU-06', 'SKL-06', '198409302011011006', 'Hendra Gunawan, S.Pd', 'PIC'),
('GRU-07', 'SKL-07', '198705192012122007', 'Fitriani, S.Pd', 'PIC'),
('GRU-08', 'SKL-08', '198112082006041008', 'Slamet Riyadi, M.Pd', 'PIC'),
('GRU-09', 'SKL-09', '199106242016022009', 'Nadia Putri, S.Pd', 'PIC'),
('GRU-10', 'SKL-10', '198302142009011010', 'Arif Budiman, S.Pd', 'PIC'),
('GRU-11', 'SKL-11', '198908112014032011', 'Wulan Sari, S.Pd', 'PIC'),
('GRU-12', 'SKL-12', '198610032011021012', 'Dian Permana, S.Pd', 'PIC'),
('GRU-13', 'SKL-13', '199204272017012013', 'Rizka Amalia, S.Pd', 'PIC'),
('GRU-14', 'SKL-14', '198003162007011014', 'Teguh Prasetyo, S.Pd', 'PIC'),
('GRU-15', 'SKL-15', '198811292013042015', 'Indah Permatasari, S.Pd', 'PIC');

-- --------------------------------------------------------

--
-- Table structure for table `paket_menu`
--

CREATE TABLE `paket_menu` (
  `id_paket` varchar(15) NOT NULL,
  `nama_paket` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `kandungan_gizi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `paket_menu`
--

INSERT INTO `paket_menu` (`id_paket`, `nama_paket`, `deskripsi`, `kandungan_gizi`) VALUES
('PKT-01', 'Paket Sehat Nusantara A', 'Nasi putih, dada ayam panggang, dan telur rebus', 'Tinggi protein hewani & karbohidrat'),
('PKT-02', 'Paket Gizi Seimbang B', 'Nasi putih, ikan dori fillet kukus, dan tumis brokoli', 'Kaya omega-3, serat, dan vitamin'),
('PKT-03', 'Paket Energi Prima C', 'Nasi putih, tumis daging sapi giling, dan sup wortel', 'Tinggi zat besi dan beta-karoten'),
('PKT-04', 'Paket Cerdas Laut D', 'Nasi putih, udang saus mentega, dan brokoli rebus', 'Protein laut tinggi & antioksidan'),
('PKT-05', 'Paket Tumbuh Kembang E', 'Nasi putih, ayam suwir bumbu kuning, telur dadar, dan susu UHT', 'Kalsium tinggi & protein lengkap');

-- --------------------------------------------------------

--
-- Table structure for table `pengiriman_harian`
--

CREATE TABLE `pengiriman_harian` (
  `id_pengiriman` varchar(20) NOT NULL,
  `id_dapur` varchar(15) NOT NULL,
  `id_sekolah` varchar(15) NOT NULL,
  `id_guru` varchar(15) NOT NULL,
  `id_paket` varchar(15) NOT NULL,
  `tgl_pengiriman` date NOT NULL,
  `porsi_terkirim` int(11) NOT NULL DEFAULT 0,
  `porsi_diterima` int(11) NOT NULL DEFAULT 0,
  `status` enum('Dijadwalkan','Dikirim','Diterima Lengkap','Diterima Sebagian','Belum Terkirim') NOT NULL DEFAULT 'Dijadwalkan',
  `catatan_penerimaan` varchar(255) DEFAULT NULL
) ;

--
-- Dumping data for table `pengiriman_harian`
--

INSERT INTO `pengiriman_harian` (`id_pengiriman`, `id_dapur`, `id_sekolah`, `id_guru`, `id_paket`, `tgl_pengiriman`, `porsi_terkirim`, `porsi_diterima`, `status`, `catatan_penerimaan`) VALUES
('KRM-20261205-01', 'DPR-01', 'SKL-01', 'GRU-01', 'PKT-01', '2026-12-05', 50, 50, 'Diterima Lengkap', NULL),
('KRM-20261205-02', 'DPR-02', 'SKL-02', 'GRU-02', 'PKT-02', '2026-12-05', 50, 50, 'Diterima Lengkap', NULL),
('KRM-20261205-03', 'DPR-03', 'SKL-03', 'GRU-03', 'PKT-03', '2026-12-05', 50, 50, 'Diterima Lengkap', NULL),
('KRM-20261205-04', 'DPR-04', 'SKL-04', 'GRU-04', 'PKT-04', '2026-12-05', 50, 49, 'Diterima Sebagian', NULL),
('KRM-20261205-05', 'DPR-05', 'SKL-05', 'GRU-05', 'PKT-05', '2026-12-05', 50, 50, 'Diterima Lengkap', NULL),
('KRM-20261205-06', 'DPR-06', 'SKL-06', 'GRU-06', 'PKT-01', '2026-12-05', 50, 50, 'Diterima Lengkap', NULL),
('KRM-20261205-07', 'DPR-07', 'SKL-07', 'GRU-07', 'PKT-02', '2026-12-05', 50, 50, 'Diterima Lengkap', NULL),
('KRM-20261205-08', 'DPR-08', 'SKL-08', 'GRU-08', 'PKT-03', '2026-12-05', 50, 50, 'Diterima Lengkap', NULL),
('KRM-20261205-09', 'DPR-09', 'SKL-09', 'GRU-09', 'PKT-04', '2026-12-05', 50, 48, 'Diterima Sebagian', NULL),
('KRM-20261205-10', 'DPR-10', 'SKL-10', 'GRU-10', 'PKT-05', '2026-12-05', 50, 50, 'Diterima Lengkap', NULL),
('KRM-20261205-11', 'DPR-11', 'SKL-11', 'GRU-11', 'PKT-01', '2026-12-05', 50, 50, 'Diterima Lengkap', NULL),
('KRM-20261205-12', 'DPR-12', 'SKL-12', 'GRU-12', 'PKT-02', '2026-12-05', 50, 50, 'Diterima Lengkap', NULL),
('KRM-20261205-13', 'DPR-13', 'SKL-13', 'GRU-13', 'PKT-03', '2026-12-05', 50, 50, 'Diterima Lengkap', NULL),
('KRM-20261205-14', 'DPR-14', 'SKL-14', 'GRU-14', 'PKT-04', '2026-12-05', 50, 50, 'Diterima Lengkap', 'Diterima tepat waktu'),
('KRM-20261205-15', 'DPR-15', 'SKL-15', 'GRU-15', 'PKT-05', '2026-12-05', 50, 0, 'Belum Terkirim', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sekolah_penerima`
--

CREATE TABLE `sekolah_penerima` (
  `id_sekolah` varchar(15) NOT NULL,
  `id_dapur` varchar(15) NOT NULL,
  `nama_sekolah` varchar(150) NOT NULL,
  `alamat_sekolah` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `sekolah_penerima`
--

INSERT INTO `sekolah_penerima` (`id_sekolah`, `id_dapur`, `nama_sekolah`, `alamat_sekolah`) VALUES
('SKL-01', 'DPR-01', 'SDN Keputih 245', 'Jl. Keputih Timur No. 5, Surabaya'),
('SKL-02', 'DPR-02', 'SDN Rungkut Kidul I', 'Jl. Rungkut Kidul No. 15, Surabaya'),
('SKL-03', 'DPR-03', 'SDN Airlangga I', 'Jl. Dharmawangsa No. 22, Surabaya'),
('SKL-04', 'DPR-04', 'SDN Wonokromo III', 'Jl. Jetis Kulon No. 18, Surabaya'),
('SKL-05', 'DPR-05', 'SDN Ketintang I', 'Jl. Ketintang Baru No. 9, Surabaya'),
('SKL-06', 'DPR-06', 'SDN Dr. Sutomo V', 'Jl. Kupang Segunting No. 14, Surabaya'),
('SKL-07', 'DPR-07', 'SDN Sawahan IV', 'Jl. Kedungdoro No. 81, Surabaya'),
('SKL-08', 'DPR-08', 'SDN Ketabang I', 'Jl. Wijaya Kusuma No. 48, Surabaya'),
('SKL-09', 'DPR-09', 'SDN Mulyorejo I', 'Jl. Raya Mulyosari No. 30, Surabaya'),
('SKL-10', 'DPR-10', 'SDN Pacarkeling V', 'Jl. Jolotundo No. 11, Surabaya'),
('SKL-11', 'DPR-11', 'SDN Tanah Kalikedinding II', 'Jl. Kedung Cowek No. 55, Surabaya'),
('SKL-12', 'DPR-12', 'SDN Wiyung I', 'Jl. Raya Wiyung No. 42, Surabaya'),
('SKL-13', 'DPR-13', 'SDN Lidah Wetan II', 'Jl. Raya Lidah Wetan No. 17, Surabaya'),
('SKL-14', 'DPR-14', 'SDN Manukan Kulon II', 'Jl. Manukan Tama No. 25, Surabaya'),
('SKL-15', 'DPR-15', 'SDN Kandangan I', 'Jl. Raya Kandangan No. 60, Surabaya');

-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `id_siswa` varchar(15) NOT NULL,
  `id_sekolah` varchar(15) NOT NULL,
  `id_bahan` varchar(15) DEFAULT NULL,
  `nisn` varchar(20) NOT NULL,
  `nama_siswa` varchar(100) NOT NULL,
  `kelas` varchar(20) NOT NULL,
  `riwayat_alergi` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `siswa`
--

INSERT INTO `siswa` (`id_siswa`, `id_sekolah`, `id_bahan`, `nisn`, `nama_siswa`, `kelas`, `riwayat_alergi`) VALUES
('SIS-001', 'SKL-01', 'BHN-06', '0145100001', 'Ahmad Pratama', '1A', 'Alergi udang'),
('SIS-002', 'SKL-01', 'BHN-03', '0145100002', 'Aisyah Permata', '2B', 'Alergi telur'),
('SIS-003', 'SKL-01', 'BHN-07', '0145100003', 'Aditya Mahardika', '3A', 'Alergi kacang tanah'),
('SIS-004', 'SKL-01', 'BHN-04', '0145100004', 'Anisa Firmansyah', '4B', 'Alergi ikan laut'),
('SIS-005', 'SKL-01', 'BHN-10', '0145100005', 'Bagas Saputra', '5A', 'Alergi susu sapi'),
('SIS-006', 'SKL-01', NULL, '0145100006', 'Budi Utami', '6B', 'Tidak ada'),
('SIS-007', 'SKL-01', NULL, '0145100007', 'Citra Kurniawan', '1A', 'Tidak ada'),
('SIS-008', 'SKL-01', NULL, '0145100008', 'Daffa Amalia', '2B', 'Tidak ada'),
('SIS-009', 'SKL-01', NULL, '0145100009', 'Dewi Kusuma', '3A', 'Tidak ada'),
('SIS-010', 'SKL-01', NULL, '0145100010', 'Dimas Laksana', '4B', 'Tidak ada'),
('SIS-011', 'SKL-01', NULL, '0145100011', 'Eka Purnama', '5A', 'Tidak ada'),
('SIS-012', 'SKL-01', NULL, '0145100012', 'Fajar Wijaya', '6B', 'Tidak ada'),
('SIS-013', 'SKL-01', NULL, '0145100013', 'Farah Sari', '1A', 'Tidak ada'),
('SIS-014', 'SKL-01', NULL, '0145100014', 'Galih Hakim', '2B', 'Tidak ada'),
('SIS-015', 'SKL-01', NULL, '0145100015', 'Gita Syahputra', '3A', 'Tidak ada'),
('SIS-016', 'SKL-01', NULL, '0145100016', 'Hafiz Hidayat', '4B', 'Tidak ada'),
('SIS-017', 'SKL-01', NULL, '0145100017', 'Indah Setiawan', '5A', 'Tidak ada'),
('SIS-018', 'SKL-01', NULL, '0145100018', 'Irfan Anggraini', '6B', 'Tidak ada'),
('SIS-019', 'SKL-01', NULL, '0145100019', 'Kartika Santoso', '1A', 'Tidak ada'),
('SIS-020', 'SKL-01', NULL, '0145100020', 'Kevin Nugroho', '2B', 'Tidak ada'),
('SIS-021', 'SKL-01', NULL, '0145100021', 'Lestari Fauzan', '3A', 'Tidak ada'),
('SIS-022', 'SKL-01', NULL, '0145100022', 'Maulana Oktaviani', '4B', 'Tidak ada'),
('SIS-023', 'SKL-01', NULL, '0145100023', 'Nabila Ramadhan', '5A', 'Tidak ada'),
('SIS-024', 'SKL-01', NULL, '0145100024', 'Nadia Wibowo', '6B', 'Tidak ada'),
('SIS-025', 'SKL-01', NULL, '0145100025', 'Putra Rahmawati', '1A', 'Tidak ada'),
('SIS-026', 'SKL-01', NULL, '0145100026', 'Putri Pratama', '2B', 'Tidak ada'),
('SIS-027', 'SKL-01', NULL, '0145100027', 'Raka Permata', '3A', 'Tidak ada'),
('SIS-028', 'SKL-01', NULL, '0145100028', 'Rina Mahardika', '4B', 'Tidak ada'),
('SIS-029', 'SKL-01', NULL, '0145100029', 'Rizky Firmansyah', '5A', 'Tidak ada'),
('SIS-030', 'SKL-01', NULL, '0145100030', 'Zahra Saputra', '6B', 'Tidak ada'),
('SIS-031', 'SKL-01', NULL, '0145100031', 'Ahmad Santoso', '1A', 'Tidak ada'),
('SIS-032', 'SKL-01', NULL, '0145100032', 'Aisyah Nugroho', '2B', 'Tidak ada'),
('SIS-033', 'SKL-01', NULL, '0145100033', 'Aditya Fauzan', '3A', 'Tidak ada'),
('SIS-034', 'SKL-01', NULL, '0145100034', 'Anisa Oktaviani', '4B', 'Tidak ada'),
('SIS-035', 'SKL-01', NULL, '0145100035', 'Bagas Ramadhan', '5A', 'Tidak ada'),
('SIS-036', 'SKL-01', NULL, '0145100036', 'Budi Wibowo', '6B', 'Tidak ada'),
('SIS-037', 'SKL-01', NULL, '0145100037', 'Citra Rahmawati', '1A', 'Tidak ada'),
('SIS-038', 'SKL-01', NULL, '0145100038', 'Daffa Pratama', '2B', 'Tidak ada'),
('SIS-039', 'SKL-01', NULL, '0145100039', 'Dewi Permata', '3A', 'Tidak ada'),
('SIS-040', 'SKL-01', NULL, '0145100040', 'Dimas Mahardika', '4B', 'Tidak ada'),
('SIS-041', 'SKL-01', NULL, '0145100041', 'Eka Firmansyah', '5A', 'Tidak ada'),
('SIS-042', 'SKL-01', NULL, '0145100042', 'Fajar Saputra', '6B', 'Tidak ada'),
('SIS-043', 'SKL-01', NULL, '0145100043', 'Farah Utami', '1A', 'Tidak ada'),
('SIS-044', 'SKL-01', NULL, '0145100044', 'Galih Kurniawan', '2B', 'Tidak ada'),
('SIS-045', 'SKL-01', NULL, '0145100045', 'Gita Amalia', '3A', 'Tidak ada'),
('SIS-046', 'SKL-01', NULL, '0145100046', 'Hafiz Kusuma', '4B', 'Tidak ada'),
('SIS-047', 'SKL-01', NULL, '0145100047', 'Indah Laksana', '5A', 'Tidak ada'),
('SIS-048', 'SKL-01', NULL, '0145100048', 'Irfan Purnama', '6B', 'Tidak ada'),
('SIS-049', 'SKL-01', NULL, '0145100049', 'Kartika Wijaya', '1A', 'Tidak ada'),
('SIS-050', 'SKL-01', NULL, '0145100050', 'Kevin Sari', '2B', 'Tidak ada'),
('SIS-051', 'SKL-02', 'BHN-06', '0145100051', 'Lestari Hakim', '3A', 'Alergi udang'),
('SIS-052', 'SKL-02', 'BHN-03', '0145100052', 'Maulana Syahputra', '4B', 'Alergi telur'),
('SIS-053', 'SKL-02', 'BHN-07', '0145100053', 'Nabila Hidayat', '5A', 'Alergi kacang tanah'),
('SIS-054', 'SKL-02', 'BHN-04', '0145100054', 'Nadia Setiawan', '6B', 'Alergi ikan laut'),
('SIS-055', 'SKL-02', 'BHN-10', '0145100055', 'Putra Anggraini', '1A', 'Alergi susu sapi'),
('SIS-056', 'SKL-02', NULL, '0145100056', 'Putri Santoso', '2B', 'Tidak ada'),
('SIS-057', 'SKL-02', NULL, '0145100057', 'Raka Nugroho', '3A', 'Tidak ada'),
('SIS-058', 'SKL-02', NULL, '0145100058', 'Rina Fauzan', '4B', 'Tidak ada'),
('SIS-059', 'SKL-02', NULL, '0145100059', 'Rizky Oktaviani', '5A', 'Tidak ada'),
('SIS-060', 'SKL-02', NULL, '0145100060', 'Zahra Ramadhan', '6B', 'Tidak ada'),
('SIS-061', 'SKL-02', NULL, '0145100061', 'Ahmad Wijaya', '1A', 'Tidak ada'),
('SIS-062', 'SKL-02', NULL, '0145100062', 'Aisyah Sari', '2B', 'Tidak ada'),
('SIS-063', 'SKL-02', NULL, '0145100063', 'Aditya Hakim', '3A', 'Tidak ada'),
('SIS-064', 'SKL-02', NULL, '0145100064', 'Anisa Syahputra', '4B', 'Tidak ada'),
('SIS-065', 'SKL-02', NULL, '0145100065', 'Bagas Hidayat', '5A', 'Tidak ada'),
('SIS-066', 'SKL-02', NULL, '0145100066', 'Budi Setiawan', '6B', 'Tidak ada'),
('SIS-067', 'SKL-02', NULL, '0145100067', 'Citra Anggraini', '1A', 'Tidak ada'),
('SIS-068', 'SKL-02', NULL, '0145100068', 'Daffa Santoso', '2B', 'Tidak ada'),
('SIS-069', 'SKL-02', NULL, '0145100069', 'Dewi Nugroho', '3A', 'Tidak ada'),
('SIS-070', 'SKL-02', NULL, '0145100070', 'Dimas Fauzan', '4B', 'Tidak ada'),
('SIS-071', 'SKL-02', NULL, '0145100071', 'Eka Oktaviani', '5A', 'Tidak ada'),
('SIS-072', 'SKL-02', NULL, '0145100072', 'Fajar Ramadhan', '6B', 'Tidak ada'),
('SIS-073', 'SKL-02', NULL, '0145100073', 'Farah Wibowo', '1A', 'Tidak ada'),
('SIS-074', 'SKL-02', NULL, '0145100074', 'Galih Rahmawati', '2B', 'Tidak ada'),
('SIS-075', 'SKL-02', NULL, '0145100075', 'Gita Pratama', '3A', 'Tidak ada'),
('SIS-076', 'SKL-02', NULL, '0145100076', 'Hafiz Permata', '4B', 'Tidak ada'),
('SIS-077', 'SKL-02', NULL, '0145100077', 'Indah Mahardika', '5A', 'Tidak ada'),
('SIS-078', 'SKL-02', NULL, '0145100078', 'Irfan Firmansyah', '6B', 'Tidak ada'),
('SIS-079', 'SKL-02', NULL, '0145100079', 'Kartika Saputra', '1A', 'Tidak ada'),
('SIS-080', 'SKL-02', NULL, '0145100080', 'Kevin Utami', '2B', 'Tidak ada'),
('SIS-081', 'SKL-02', NULL, '0145100081', 'Lestari Kurniawan', '3A', 'Tidak ada'),
('SIS-082', 'SKL-02', NULL, '0145100082', 'Maulana Amalia', '4B', 'Tidak ada'),
('SIS-083', 'SKL-02', NULL, '0145100083', 'Nabila Kusuma', '5A', 'Tidak ada'),
('SIS-084', 'SKL-02', NULL, '0145100084', 'Nadia Laksana', '6B', 'Tidak ada'),
('SIS-085', 'SKL-02', NULL, '0145100085', 'Putra Purnama', '1A', 'Tidak ada'),
('SIS-086', 'SKL-02', NULL, '0145100086', 'Putri Wijaya', '2B', 'Tidak ada'),
('SIS-087', 'SKL-02', NULL, '0145100087', 'Raka Sari', '3A', 'Tidak ada'),
('SIS-088', 'SKL-02', NULL, '0145100088', 'Rina Hakim', '4B', 'Tidak ada'),
('SIS-089', 'SKL-02', NULL, '0145100089', 'Rizky Syahputra', '5A', 'Tidak ada'),
('SIS-090', 'SKL-02', NULL, '0145100090', 'Zahra Hidayat', '6B', 'Tidak ada'),
('SIS-091', 'SKL-02', NULL, '0145100091', 'Ahmad Saputra', '1A', 'Tidak ada'),
('SIS-092', 'SKL-02', NULL, '0145100092', 'Aisyah Utami', '2B', 'Tidak ada'),
('SIS-093', 'SKL-02', NULL, '0145100093', 'Aditya Kurniawan', '3A', 'Tidak ada'),
('SIS-094', 'SKL-02', NULL, '0145100094', 'Anisa Amalia', '4B', 'Tidak ada'),
('SIS-095', 'SKL-02', NULL, '0145100095', 'Bagas Kusuma', '5A', 'Tidak ada'),
('SIS-096', 'SKL-02', NULL, '0145100096', 'Budi Laksana', '6B', 'Tidak ada'),
('SIS-097', 'SKL-02', NULL, '0145100097', 'Citra Purnama', '1A', 'Tidak ada'),
('SIS-098', 'SKL-02', NULL, '0145100098', 'Daffa Wijaya', '2B', 'Tidak ada'),
('SIS-099', 'SKL-02', NULL, '0145100099', 'Dewi Sari', '3A', 'Tidak ada'),
('SIS-100', 'SKL-02', NULL, '0145100100', 'Dimas Hakim', '4B', 'Tidak ada'),
('SIS-101', 'SKL-03', 'BHN-06', '0145100101', 'Eka Syahputra', '5A', 'Alergi udang'),
('SIS-102', 'SKL-03', 'BHN-03', '0145100102', 'Fajar Hidayat', '6B', 'Alergi telur'),
('SIS-103', 'SKL-03', 'BHN-07', '0145100103', 'Farah Setiawan', '1A', 'Alergi kacang tanah'),
('SIS-104', 'SKL-03', 'BHN-04', '0145100104', 'Galih Anggraini', '2B', 'Alergi ikan laut'),
('SIS-105', 'SKL-03', 'BHN-10', '0145100105', 'Gita Santoso', '3A', 'Alergi susu sapi'),
('SIS-106', 'SKL-03', NULL, '0145100106', 'Hafiz Nugroho', '4B', 'Tidak ada'),
('SIS-107', 'SKL-03', NULL, '0145100107', 'Indah Fauzan', '5A', 'Tidak ada'),
('SIS-108', 'SKL-03', NULL, '0145100108', 'Irfan Oktaviani', '6B', 'Tidak ada'),
('SIS-109', 'SKL-03', NULL, '0145100109', 'Kartika Ramadhan', '1A', 'Tidak ada'),
('SIS-110', 'SKL-03', NULL, '0145100110', 'Kevin Wibowo', '2B', 'Tidak ada'),
('SIS-111', 'SKL-03', NULL, '0145100111', 'Lestari Rahmawati', '3A', 'Tidak ada'),
('SIS-112', 'SKL-03', NULL, '0145100112', 'Maulana Pratama', '4B', 'Tidak ada'),
('SIS-113', 'SKL-03', NULL, '0145100113', 'Nabila Permata', '5A', 'Tidak ada'),
('SIS-114', 'SKL-03', NULL, '0145100114', 'Nadia Mahardika', '6B', 'Tidak ada'),
('SIS-115', 'SKL-03', NULL, '0145100115', 'Putra Firmansyah', '1A', 'Tidak ada'),
('SIS-116', 'SKL-03', NULL, '0145100116', 'Putri Saputra', '2B', 'Tidak ada'),
('SIS-117', 'SKL-03', NULL, '0145100117', 'Raka Utami', '3A', 'Tidak ada'),
('SIS-118', 'SKL-03', NULL, '0145100118', 'Rina Kurniawan', '4B', 'Tidak ada'),
('SIS-119', 'SKL-03', NULL, '0145100119', 'Rizky Amalia', '5A', 'Tidak ada'),
('SIS-120', 'SKL-03', NULL, '0145100120', 'Zahra Kusuma', '6B', 'Tidak ada'),
('SIS-121', 'SKL-03', NULL, '0145100121', 'Ahmad Ramadhan', '1A', 'Tidak ada'),
('SIS-122', 'SKL-03', NULL, '0145100122', 'Aisyah Wibowo', '2B', 'Tidak ada'),
('SIS-123', 'SKL-03', NULL, '0145100123', 'Aditya Rahmawati', '3A', 'Tidak ada'),
('SIS-124', 'SKL-03', NULL, '0145100124', 'Anisa Pratama', '4B', 'Tidak ada'),
('SIS-125', 'SKL-03', NULL, '0145100125', 'Bagas Permata', '5A', 'Tidak ada'),
('SIS-126', 'SKL-03', NULL, '0145100126', 'Budi Mahardika', '6B', 'Tidak ada'),
('SIS-127', 'SKL-03', NULL, '0145100127', 'Citra Firmansyah', '1A', 'Tidak ada'),
('SIS-128', 'SKL-03', NULL, '0145100128', 'Daffa Saputra', '2B', 'Tidak ada'),
('SIS-129', 'SKL-03', NULL, '0145100129', 'Dewi Utami', '3A', 'Tidak ada'),
('SIS-130', 'SKL-03', NULL, '0145100130', 'Dimas Kurniawan', '4B', 'Tidak ada'),
('SIS-131', 'SKL-03', NULL, '0145100131', 'Eka Amalia', '5A', 'Tidak ada'),
('SIS-132', 'SKL-03', NULL, '0145100132', 'Fajar Kusuma', '6B', 'Tidak ada'),
('SIS-133', 'SKL-03', NULL, '0145100133', 'Farah Laksana', '1A', 'Tidak ada'),
('SIS-134', 'SKL-03', NULL, '0145100134', 'Galih Purnama', '2B', 'Tidak ada'),
('SIS-135', 'SKL-03', NULL, '0145100135', 'Gita Wijaya', '3A', 'Tidak ada'),
('SIS-136', 'SKL-03', NULL, '0145100136', 'Hafiz Sari', '4B', 'Tidak ada'),
('SIS-137', 'SKL-03', NULL, '0145100137', 'Indah Hakim', '5A', 'Tidak ada'),
('SIS-138', 'SKL-03', NULL, '0145100138', 'Irfan Syahputra', '6B', 'Tidak ada'),
('SIS-139', 'SKL-03', NULL, '0145100139', 'Kartika Hidayat', '1A', 'Tidak ada'),
('SIS-140', 'SKL-03', NULL, '0145100140', 'Kevin Setiawan', '2B', 'Tidak ada'),
('SIS-141', 'SKL-03', NULL, '0145100141', 'Lestari Anggraini', '3A', 'Tidak ada'),
('SIS-142', 'SKL-03', NULL, '0145100142', 'Maulana Santoso', '4B', 'Tidak ada'),
('SIS-143', 'SKL-03', NULL, '0145100143', 'Nabila Nugroho', '5A', 'Tidak ada'),
('SIS-144', 'SKL-03', NULL, '0145100144', 'Nadia Fauzan', '6B', 'Tidak ada'),
('SIS-145', 'SKL-03', NULL, '0145100145', 'Putra Oktaviani', '1A', 'Tidak ada'),
('SIS-146', 'SKL-03', NULL, '0145100146', 'Putri Ramadhan', '2B', 'Tidak ada'),
('SIS-147', 'SKL-03', NULL, '0145100147', 'Raka Wibowo', '3A', 'Tidak ada'),
('SIS-148', 'SKL-03', NULL, '0145100148', 'Rina Rahmawati', '4B', 'Tidak ada'),
('SIS-149', 'SKL-03', NULL, '0145100149', 'Rizky Pratama', '5A', 'Tidak ada'),
('SIS-150', 'SKL-03', NULL, '0145100150', 'Zahra Permata', '6B', 'Tidak ada'),
('SIS-151', 'SKL-04', 'BHN-06', '0145100151', 'Ahmad Hidayat', '1A', 'Alergi udang'),
('SIS-152', 'SKL-04', 'BHN-03', '0145100152', 'Aisyah Setiawan', '2B', 'Alergi telur'),
('SIS-153', 'SKL-04', 'BHN-07', '0145100153', 'Aditya Anggraini', '3A', 'Alergi kacang tanah'),
('SIS-154', 'SKL-04', 'BHN-04', '0145100154', 'Anisa Santoso', '4B', 'Alergi ikan laut'),
('SIS-155', 'SKL-04', 'BHN-10', '0145100155', 'Bagas Nugroho', '5A', 'Alergi susu sapi'),
('SIS-156', 'SKL-04', NULL, '0145100156', 'Budi Fauzan', '6B', 'Tidak ada'),
('SIS-157', 'SKL-04', NULL, '0145100157', 'Citra Oktaviani', '1A', 'Tidak ada'),
('SIS-158', 'SKL-04', NULL, '0145100158', 'Daffa Ramadhan', '2B', 'Tidak ada'),
('SIS-159', 'SKL-04', NULL, '0145100159', 'Dewi Wibowo', '3A', 'Tidak ada'),
('SIS-160', 'SKL-04', NULL, '0145100160', 'Dimas Rahmawati', '4B', 'Tidak ada'),
('SIS-161', 'SKL-04', NULL, '0145100161', 'Eka Pratama', '5A', 'Tidak ada'),
('SIS-162', 'SKL-04', NULL, '0145100162', 'Fajar Permata', '6B', 'Tidak ada'),
('SIS-163', 'SKL-04', NULL, '0145100163', 'Farah Mahardika', '1A', 'Tidak ada'),
('SIS-164', 'SKL-04', NULL, '0145100164', 'Galih Firmansyah', '2B', 'Tidak ada'),
('SIS-165', 'SKL-04', NULL, '0145100165', 'Gita Saputra', '3A', 'Tidak ada'),
('SIS-166', 'SKL-04', NULL, '0145100166', 'Hafiz Utami', '4B', 'Tidak ada'),
('SIS-167', 'SKL-04', NULL, '0145100167', 'Indah Kurniawan', '5A', 'Tidak ada'),
('SIS-168', 'SKL-04', NULL, '0145100168', 'Irfan Amalia', '6B', 'Tidak ada'),
('SIS-169', 'SKL-04', NULL, '0145100169', 'Kartika Kusuma', '1A', 'Tidak ada'),
('SIS-170', 'SKL-04', NULL, '0145100170', 'Kevin Laksana', '2B', 'Tidak ada'),
('SIS-171', 'SKL-04', NULL, '0145100171', 'Lestari Purnama', '3A', 'Tidak ada'),
('SIS-172', 'SKL-04', NULL, '0145100172', 'Maulana Wijaya', '4B', 'Tidak ada'),
('SIS-173', 'SKL-04', NULL, '0145100173', 'Nabila Sari', '5A', 'Tidak ada'),
('SIS-174', 'SKL-04', NULL, '0145100174', 'Nadia Hakim', '6B', 'Tidak ada'),
('SIS-175', 'SKL-04', NULL, '0145100175', 'Putra Syahputra', '1A', 'Tidak ada'),
('SIS-176', 'SKL-04', NULL, '0145100176', 'Putri Hidayat', '2B', 'Tidak ada'),
('SIS-177', 'SKL-04', NULL, '0145100177', 'Raka Setiawan', '3A', 'Tidak ada'),
('SIS-178', 'SKL-04', NULL, '0145100178', 'Rina Anggraini', '4B', 'Tidak ada'),
('SIS-179', 'SKL-04', NULL, '0145100179', 'Rizky Santoso', '5A', 'Tidak ada'),
('SIS-180', 'SKL-04', NULL, '0145100180', 'Zahra Nugroho', '6B', 'Tidak ada'),
('SIS-181', 'SKL-04', NULL, '0145100181', 'Ahmad Kusuma', '1A', 'Tidak ada'),
('SIS-182', 'SKL-04', NULL, '0145100182', 'Aisyah Laksana', '2B', 'Tidak ada'),
('SIS-183', 'SKL-04', NULL, '0145100183', 'Aditya Purnama', '3A', 'Tidak ada'),
('SIS-184', 'SKL-04', NULL, '0145100184', 'Anisa Wijaya', '4B', 'Tidak ada'),
('SIS-185', 'SKL-04', NULL, '0145100185', 'Bagas Sari', '5A', 'Tidak ada'),
('SIS-186', 'SKL-04', NULL, '0145100186', 'Budi Hakim', '6B', 'Tidak ada'),
('SIS-187', 'SKL-04', NULL, '0145100187', 'Citra Syahputra', '1A', 'Tidak ada'),
('SIS-188', 'SKL-04', NULL, '0145100188', 'Daffa Hidayat', '2B', 'Tidak ada'),
('SIS-189', 'SKL-04', NULL, '0145100189', 'Dewi Setiawan', '3A', 'Tidak ada'),
('SIS-190', 'SKL-04', NULL, '0145100190', 'Dimas Anggraini', '4B', 'Tidak ada'),
('SIS-191', 'SKL-04', NULL, '0145100191', 'Eka Santoso', '5A', 'Tidak ada'),
('SIS-192', 'SKL-04', NULL, '0145100192', 'Fajar Nugroho', '6B', 'Tidak ada'),
('SIS-193', 'SKL-04', NULL, '0145100193', 'Farah Fauzan', '1A', 'Tidak ada'),
('SIS-194', 'SKL-04', NULL, '0145100194', 'Galih Oktaviani', '2B', 'Tidak ada'),
('SIS-195', 'SKL-04', NULL, '0145100195', 'Gita Ramadhan', '3A', 'Tidak ada'),
('SIS-196', 'SKL-04', NULL, '0145100196', 'Hafiz Wibowo', '4B', 'Tidak ada'),
('SIS-197', 'SKL-04', NULL, '0145100197', 'Indah Rahmawati', '5A', 'Tidak ada'),
('SIS-198', 'SKL-04', NULL, '0145100198', 'Irfan Pratama', '6B', 'Tidak ada'),
('SIS-199', 'SKL-04', NULL, '0145100199', 'Kartika Permata', '1A', 'Tidak ada'),
('SIS-200', 'SKL-04', NULL, '0145100200', 'Kevin Mahardika', '2B', 'Tidak ada'),
('SIS-201', 'SKL-05', 'BHN-06', '0145100201', 'Lestari Firmansyah', '3A', 'Alergi udang'),
('SIS-202', 'SKL-05', 'BHN-03', '0145100202', 'Maulana Saputra', '4B', 'Alergi telur'),
('SIS-203', 'SKL-05', 'BHN-07', '0145100203', 'Nabila Utami', '5A', 'Alergi kacang tanah'),
('SIS-204', 'SKL-05', 'BHN-04', '0145100204', 'Nadia Kurniawan', '6B', 'Alergi ikan laut'),
('SIS-205', 'SKL-05', 'BHN-10', '0145100205', 'Putra Amalia', '1A', 'Alergi susu sapi'),
('SIS-206', 'SKL-05', NULL, '0145100206', 'Putri Kusuma', '2B', 'Tidak ada'),
('SIS-207', 'SKL-05', NULL, '0145100207', 'Raka Laksana', '3A', 'Tidak ada'),
('SIS-208', 'SKL-05', NULL, '0145100208', 'Rina Purnama', '4B', 'Tidak ada'),
('SIS-209', 'SKL-05', NULL, '0145100209', 'Rizky Wijaya', '5A', 'Tidak ada'),
('SIS-210', 'SKL-05', NULL, '0145100210', 'Zahra Sari', '6B', 'Tidak ada'),
('SIS-211', 'SKL-05', NULL, '0145100211', 'Ahmad Permata', '1A', 'Tidak ada'),
('SIS-212', 'SKL-05', NULL, '0145100212', 'Aisyah Mahardika', '2B', 'Tidak ada'),
('SIS-213', 'SKL-05', NULL, '0145100213', 'Aditya Firmansyah', '3A', 'Tidak ada'),
('SIS-214', 'SKL-05', NULL, '0145100214', 'Anisa Saputra', '4B', 'Tidak ada'),
('SIS-215', 'SKL-05', NULL, '0145100215', 'Bagas Utami', '5A', 'Tidak ada'),
('SIS-216', 'SKL-05', NULL, '0145100216', 'Budi Kurniawan', '6B', 'Tidak ada'),
('SIS-217', 'SKL-05', NULL, '0145100217', 'Citra Amalia', '1A', 'Tidak ada'),
('SIS-218', 'SKL-05', NULL, '0145100218', 'Daffa Kusuma', '2B', 'Tidak ada'),
('SIS-219', 'SKL-05', NULL, '0145100219', 'Dewi Laksana', '3A', 'Tidak ada'),
('SIS-220', 'SKL-05', NULL, '0145100220', 'Dimas Purnama', '4B', 'Tidak ada'),
('SIS-221', 'SKL-05', NULL, '0145100221', 'Eka Wijaya', '5A', 'Tidak ada'),
('SIS-222', 'SKL-05', NULL, '0145100222', 'Fajar Sari', '6B', 'Tidak ada'),
('SIS-223', 'SKL-05', NULL, '0145100223', 'Farah Hakim', '1A', 'Tidak ada'),
('SIS-224', 'SKL-05', NULL, '0145100224', 'Galih Syahputra', '2B', 'Tidak ada'),
('SIS-225', 'SKL-05', NULL, '0145100225', 'Gita Hidayat', '3A', 'Tidak ada'),
('SIS-226', 'SKL-05', NULL, '0145100226', 'Hafiz Setiawan', '4B', 'Tidak ada'),
('SIS-227', 'SKL-05', NULL, '0145100227', 'Indah Anggraini', '5A', 'Tidak ada'),
('SIS-228', 'SKL-05', NULL, '0145100228', 'Irfan Santoso', '6B', 'Tidak ada'),
('SIS-229', 'SKL-05', NULL, '0145100229', 'Kartika Nugroho', '1A', 'Tidak ada'),
('SIS-230', 'SKL-05', NULL, '0145100230', 'Kevin Fauzan', '2B', 'Tidak ada'),
('SIS-231', 'SKL-05', NULL, '0145100231', 'Lestari Oktaviani', '3A', 'Tidak ada'),
('SIS-232', 'SKL-05', NULL, '0145100232', 'Maulana Ramadhan', '4B', 'Tidak ada'),
('SIS-233', 'SKL-05', NULL, '0145100233', 'Nabila Wibowo', '5A', 'Tidak ada'),
('SIS-234', 'SKL-05', NULL, '0145100234', 'Nadia Rahmawati', '6B', 'Tidak ada'),
('SIS-235', 'SKL-05', NULL, '0145100235', 'Putra Pratama', '1A', 'Tidak ada'),
('SIS-236', 'SKL-05', NULL, '0145100236', 'Putri Permata', '2B', 'Tidak ada'),
('SIS-237', 'SKL-05', NULL, '0145100237', 'Raka Mahardika', '3A', 'Tidak ada'),
('SIS-238', 'SKL-05', NULL, '0145100238', 'Rina Firmansyah', '4B', 'Tidak ada'),
('SIS-239', 'SKL-05', NULL, '0145100239', 'Rizky Saputra', '5A', 'Tidak ada'),
('SIS-240', 'SKL-05', NULL, '0145100240', 'Zahra Utami', '6B', 'Tidak ada'),
('SIS-241', 'SKL-05', NULL, '0145100241', 'Ahmad Nugroho', '1A', 'Tidak ada'),
('SIS-242', 'SKL-05', NULL, '0145100242', 'Aisyah Fauzan', '2B', 'Tidak ada'),
('SIS-243', 'SKL-05', NULL, '0145100243', 'Aditya Oktaviani', '3A', 'Tidak ada'),
('SIS-244', 'SKL-05', NULL, '0145100244', 'Anisa Ramadhan', '4B', 'Tidak ada'),
('SIS-245', 'SKL-05', NULL, '0145100245', 'Bagas Wibowo', '5A', 'Tidak ada'),
('SIS-246', 'SKL-05', NULL, '0145100246', 'Budi Rahmawati', '6B', 'Tidak ada'),
('SIS-247', 'SKL-05', NULL, '0145100247', 'Citra Pratama', '1A', 'Tidak ada'),
('SIS-248', 'SKL-05', NULL, '0145100248', 'Daffa Permata', '2B', 'Tidak ada'),
('SIS-249', 'SKL-05', NULL, '0145100249', 'Dewi Mahardika', '3A', 'Tidak ada'),
('SIS-250', 'SKL-05', NULL, '0145100250', 'Dimas Firmansyah', '4B', 'Tidak ada'),
('SIS-251', 'SKL-06', 'BHN-06', '0145100251', 'Eka Saputra', '5A', 'Alergi udang'),
('SIS-252', 'SKL-06', 'BHN-03', '0145100252', 'Fajar Utami', '6B', 'Alergi telur'),
('SIS-253', 'SKL-06', 'BHN-07', '0145100253', 'Farah Kurniawan', '1A', 'Alergi kacang tanah'),
('SIS-254', 'SKL-06', 'BHN-04', '0145100254', 'Galih Amalia', '2B', 'Alergi ikan laut'),
('SIS-255', 'SKL-06', 'BHN-10', '0145100255', 'Gita Kusuma', '3A', 'Alergi susu sapi'),
('SIS-256', 'SKL-06', NULL, '0145100256', 'Hafiz Laksana', '4B', 'Tidak ada'),
('SIS-257', 'SKL-06', NULL, '0145100257', 'Indah Purnama', '5A', 'Tidak ada'),
('SIS-258', 'SKL-06', NULL, '0145100258', 'Irfan Wijaya', '6B', 'Tidak ada'),
('SIS-259', 'SKL-06', NULL, '0145100259', 'Kartika Sari', '1A', 'Tidak ada'),
('SIS-260', 'SKL-06', NULL, '0145100260', 'Kevin Hakim', '2B', 'Tidak ada'),
('SIS-261', 'SKL-06', NULL, '0145100261', 'Lestari Syahputra', '3A', 'Tidak ada'),
('SIS-262', 'SKL-06', NULL, '0145100262', 'Maulana Hidayat', '4B', 'Tidak ada'),
('SIS-263', 'SKL-06', NULL, '0145100263', 'Nabila Setiawan', '5A', 'Tidak ada'),
('SIS-264', 'SKL-06', NULL, '0145100264', 'Nadia Anggraini', '6B', 'Tidak ada'),
('SIS-265', 'SKL-06', NULL, '0145100265', 'Putra Santoso', '1A', 'Tidak ada'),
('SIS-266', 'SKL-06', NULL, '0145100266', 'Putri Nugroho', '2B', 'Tidak ada'),
('SIS-267', 'SKL-06', NULL, '0145100267', 'Raka Fauzan', '3A', 'Tidak ada'),
('SIS-268', 'SKL-06', NULL, '0145100268', 'Rina Oktaviani', '4B', 'Tidak ada'),
('SIS-269', 'SKL-06', NULL, '0145100269', 'Rizky Ramadhan', '5A', 'Tidak ada'),
('SIS-270', 'SKL-06', NULL, '0145100270', 'Zahra Wibowo', '6B', 'Tidak ada'),
('SIS-271', 'SKL-06', NULL, '0145100271', 'Ahmad Sari', '1A', 'Tidak ada'),
('SIS-272', 'SKL-06', NULL, '0145100272', 'Aisyah Hakim', '2B', 'Tidak ada'),
('SIS-273', 'SKL-06', NULL, '0145100273', 'Aditya Syahputra', '3A', 'Tidak ada'),
('SIS-274', 'SKL-06', NULL, '0145100274', 'Anisa Hidayat', '4B', 'Tidak ada'),
('SIS-275', 'SKL-06', NULL, '0145100275', 'Bagas Setiawan', '5A', 'Tidak ada'),
('SIS-276', 'SKL-06', NULL, '0145100276', 'Budi Anggraini', '6B', 'Tidak ada'),
('SIS-277', 'SKL-06', NULL, '0145100277', 'Citra Santoso', '1A', 'Tidak ada'),
('SIS-278', 'SKL-06', NULL, '0145100278', 'Daffa Nugroho', '2B', 'Tidak ada'),
('SIS-279', 'SKL-06', NULL, '0145100279', 'Dewi Fauzan', '3A', 'Tidak ada'),
('SIS-280', 'SKL-06', NULL, '0145100280', 'Dimas Oktaviani', '4B', 'Tidak ada'),
('SIS-281', 'SKL-06', NULL, '0145100281', 'Eka Ramadhan', '5A', 'Tidak ada'),
('SIS-282', 'SKL-06', NULL, '0145100282', 'Fajar Wibowo', '6B', 'Tidak ada'),
('SIS-283', 'SKL-06', NULL, '0145100283', 'Farah Rahmawati', '1A', 'Tidak ada'),
('SIS-284', 'SKL-06', NULL, '0145100284', 'Galih Pratama', '2B', 'Tidak ada'),
('SIS-285', 'SKL-06', NULL, '0145100285', 'Gita Permata', '3A', 'Tidak ada'),
('SIS-286', 'SKL-06', NULL, '0145100286', 'Hafiz Mahardika', '4B', 'Tidak ada'),
('SIS-287', 'SKL-06', NULL, '0145100287', 'Indah Firmansyah', '5A', 'Tidak ada'),
('SIS-288', 'SKL-06', NULL, '0145100288', 'Irfan Saputra', '6B', 'Tidak ada'),
('SIS-289', 'SKL-06', NULL, '0145100289', 'Kartika Utami', '1A', 'Tidak ada'),
('SIS-290', 'SKL-06', NULL, '0145100290', 'Kevin Kurniawan', '2B', 'Tidak ada'),
('SIS-291', 'SKL-06', NULL, '0145100291', 'Lestari Amalia', '3A', 'Tidak ada'),
('SIS-292', 'SKL-06', NULL, '0145100292', 'Maulana Kusuma', '4B', 'Tidak ada'),
('SIS-293', 'SKL-06', NULL, '0145100293', 'Nabila Laksana', '5A', 'Tidak ada'),
('SIS-294', 'SKL-06', NULL, '0145100294', 'Nadia Purnama', '6B', 'Tidak ada'),
('SIS-295', 'SKL-06', NULL, '0145100295', 'Putra Wijaya', '1A', 'Tidak ada'),
('SIS-296', 'SKL-06', NULL, '0145100296', 'Putri Sari', '2B', 'Tidak ada'),
('SIS-297', 'SKL-06', NULL, '0145100297', 'Raka Hakim', '3A', 'Tidak ada'),
('SIS-298', 'SKL-06', NULL, '0145100298', 'Rina Syahputra', '4B', 'Tidak ada'),
('SIS-299', 'SKL-06', NULL, '0145100299', 'Rizky Hidayat', '5A', 'Tidak ada'),
('SIS-300', 'SKL-06', NULL, '0145100300', 'Zahra Setiawan', '6B', 'Tidak ada'),
('SIS-301', 'SKL-07', 'BHN-06', '0145100301', 'Ahmad Utami', '1A', 'Alergi udang'),
('SIS-302', 'SKL-07', 'BHN-03', '0145100302', 'Aisyah Kurniawan', '2B', 'Alergi telur'),
('SIS-303', 'SKL-07', 'BHN-07', '0145100303', 'Aditya Amalia', '3A', 'Alergi kacang tanah'),
('SIS-304', 'SKL-07', 'BHN-04', '0145100304', 'Anisa Kusuma', '4B', 'Alergi ikan laut'),
('SIS-305', 'SKL-07', 'BHN-10', '0145100305', 'Bagas Laksana', '5A', 'Alergi susu sapi'),
('SIS-306', 'SKL-07', NULL, '0145100306', 'Budi Purnama', '6B', 'Tidak ada'),
('SIS-307', 'SKL-07', NULL, '0145100307', 'Citra Wijaya', '1A', 'Tidak ada'),
('SIS-308', 'SKL-07', NULL, '0145100308', 'Daffa Sari', '2B', 'Tidak ada'),
('SIS-309', 'SKL-07', NULL, '0145100309', 'Dewi Hakim', '3A', 'Tidak ada'),
('SIS-310', 'SKL-07', NULL, '0145100310', 'Dimas Syahputra', '4B', 'Tidak ada'),
('SIS-311', 'SKL-07', NULL, '0145100311', 'Eka Hidayat', '5A', 'Tidak ada'),
('SIS-312', 'SKL-07', NULL, '0145100312', 'Fajar Setiawan', '6B', 'Tidak ada'),
('SIS-313', 'SKL-07', NULL, '0145100313', 'Farah Anggraini', '1A', 'Tidak ada'),
('SIS-314', 'SKL-07', NULL, '0145100314', 'Galih Santoso', '2B', 'Tidak ada'),
('SIS-315', 'SKL-07', NULL, '0145100315', 'Gita Nugroho', '3A', 'Tidak ada'),
('SIS-316', 'SKL-07', NULL, '0145100316', 'Hafiz Fauzan', '4B', 'Tidak ada'),
('SIS-317', 'SKL-07', NULL, '0145100317', 'Indah Oktaviani', '5A', 'Tidak ada'),
('SIS-318', 'SKL-07', NULL, '0145100318', 'Irfan Ramadhan', '6B', 'Tidak ada'),
('SIS-319', 'SKL-07', NULL, '0145100319', 'Kartika Wibowo', '1A', 'Tidak ada'),
('SIS-320', 'SKL-07', NULL, '0145100320', 'Kevin Rahmawati', '2B', 'Tidak ada'),
('SIS-321', 'SKL-07', NULL, '0145100321', 'Lestari Pratama', '3A', 'Tidak ada'),
('SIS-322', 'SKL-07', NULL, '0145100322', 'Maulana Permata', '4B', 'Tidak ada'),
('SIS-323', 'SKL-07', NULL, '0145100323', 'Nabila Mahardika', '5A', 'Tidak ada'),
('SIS-324', 'SKL-07', NULL, '0145100324', 'Nadia Firmansyah', '6B', 'Tidak ada'),
('SIS-325', 'SKL-07', NULL, '0145100325', 'Putra Saputra', '1A', 'Tidak ada'),
('SIS-326', 'SKL-07', NULL, '0145100326', 'Putri Utami', '2B', 'Tidak ada'),
('SIS-327', 'SKL-07', NULL, '0145100327', 'Raka Kurniawan', '3A', 'Tidak ada'),
('SIS-328', 'SKL-07', NULL, '0145100328', 'Rina Amalia', '4B', 'Tidak ada'),
('SIS-329', 'SKL-07', NULL, '0145100329', 'Rizky Kusuma', '5A', 'Tidak ada'),
('SIS-330', 'SKL-07', NULL, '0145100330', 'Zahra Laksana', '6B', 'Tidak ada'),
('SIS-331', 'SKL-07', NULL, '0145100331', 'Ahmad Wibowo', '1A', 'Tidak ada'),
('SIS-332', 'SKL-07', NULL, '0145100332', 'Aisyah Rahmawati', '2B', 'Tidak ada'),
('SIS-333', 'SKL-07', NULL, '0145100333', 'Aditya Pratama', '3A', 'Tidak ada'),
('SIS-334', 'SKL-07', NULL, '0145100334', 'Anisa Permata', '4B', 'Tidak ada'),
('SIS-335', 'SKL-07', NULL, '0145100335', 'Bagas Mahardika', '5A', 'Tidak ada'),
('SIS-336', 'SKL-07', NULL, '0145100336', 'Budi Firmansyah', '6B', 'Tidak ada'),
('SIS-337', 'SKL-07', NULL, '0145100337', 'Citra Saputra', '1A', 'Tidak ada'),
('SIS-338', 'SKL-07', NULL, '0145100338', 'Daffa Utami', '2B', 'Tidak ada'),
('SIS-339', 'SKL-07', NULL, '0145100339', 'Dewi Kurniawan', '3A', 'Tidak ada'),
('SIS-340', 'SKL-07', NULL, '0145100340', 'Dimas Amalia', '4B', 'Tidak ada'),
('SIS-341', 'SKL-07', NULL, '0145100341', 'Eka Kusuma', '5A', 'Tidak ada'),
('SIS-342', 'SKL-07', NULL, '0145100342', 'Fajar Laksana', '6B', 'Tidak ada'),
('SIS-343', 'SKL-07', NULL, '0145100343', 'Farah Purnama', '1A', 'Tidak ada'),
('SIS-344', 'SKL-07', NULL, '0145100344', 'Galih Wijaya', '2B', 'Tidak ada'),
('SIS-345', 'SKL-07', NULL, '0145100345', 'Gita Sari', '3A', 'Tidak ada'),
('SIS-346', 'SKL-07', NULL, '0145100346', 'Hafiz Hakim', '4B', 'Tidak ada'),
('SIS-347', 'SKL-07', NULL, '0145100347', 'Indah Syahputra', '5A', 'Tidak ada'),
('SIS-348', 'SKL-07', NULL, '0145100348', 'Irfan Hidayat', '6B', 'Tidak ada'),
('SIS-349', 'SKL-07', NULL, '0145100349', 'Kartika Setiawan', '1A', 'Tidak ada'),
('SIS-350', 'SKL-07', NULL, '0145100350', 'Kevin Anggraini', '2B', 'Tidak ada'),
('SIS-351', 'SKL-08', 'BHN-06', '0145100351', 'Lestari Santoso', '3A', 'Alergi udang'),
('SIS-352', 'SKL-08', 'BHN-03', '0145100352', 'Maulana Nugroho', '4B', 'Alergi telur'),
('SIS-353', 'SKL-08', 'BHN-07', '0145100353', 'Nabila Fauzan', '5A', 'Alergi kacang tanah'),
('SIS-354', 'SKL-08', 'BHN-04', '0145100354', 'Nadia Oktaviani', '6B', 'Alergi ikan laut'),
('SIS-355', 'SKL-08', 'BHN-10', '0145100355', 'Putra Ramadhan', '1A', 'Alergi susu sapi'),
('SIS-356', 'SKL-08', NULL, '0145100356', 'Putri Wibowo', '2B', 'Tidak ada'),
('SIS-357', 'SKL-08', NULL, '0145100357', 'Raka Rahmawati', '3A', 'Tidak ada'),
('SIS-358', 'SKL-08', NULL, '0145100358', 'Rina Pratama', '4B', 'Tidak ada'),
('SIS-359', 'SKL-08', NULL, '0145100359', 'Rizky Permata', '5A', 'Tidak ada'),
('SIS-360', 'SKL-08', NULL, '0145100360', 'Zahra Mahardika', '6B', 'Tidak ada'),
('SIS-361', 'SKL-08', NULL, '0145100361', 'Ahmad Setiawan', '1A', 'Tidak ada'),
('SIS-362', 'SKL-08', NULL, '0145100362', 'Aisyah Anggraini', '2B', 'Tidak ada'),
('SIS-363', 'SKL-08', NULL, '0145100363', 'Aditya Santoso', '3A', 'Tidak ada'),
('SIS-364', 'SKL-08', NULL, '0145100364', 'Anisa Nugroho', '4B', 'Tidak ada'),
('SIS-365', 'SKL-08', NULL, '0145100365', 'Bagas Fauzan', '5A', 'Tidak ada'),
('SIS-366', 'SKL-08', NULL, '0145100366', 'Budi Oktaviani', '6B', 'Tidak ada'),
('SIS-367', 'SKL-08', NULL, '0145100367', 'Citra Ramadhan', '1A', 'Tidak ada'),
('SIS-368', 'SKL-08', NULL, '0145100368', 'Daffa Wibowo', '2B', 'Tidak ada'),
('SIS-369', 'SKL-08', NULL, '0145100369', 'Dewi Rahmawati', '3A', 'Tidak ada'),
('SIS-370', 'SKL-08', NULL, '0145100370', 'Dimas Pratama', '4B', 'Tidak ada'),
('SIS-371', 'SKL-08', NULL, '0145100371', 'Eka Permata', '5A', 'Tidak ada'),
('SIS-372', 'SKL-08', NULL, '0145100372', 'Fajar Mahardika', '6B', 'Tidak ada'),
('SIS-373', 'SKL-08', NULL, '0145100373', 'Farah Firmansyah', '1A', 'Tidak ada'),
('SIS-374', 'SKL-08', NULL, '0145100374', 'Galih Saputra', '2B', 'Tidak ada'),
('SIS-375', 'SKL-08', NULL, '0145100375', 'Gita Utami', '3A', 'Tidak ada'),
('SIS-376', 'SKL-08', NULL, '0145100376', 'Hafiz Kurniawan', '4B', 'Tidak ada'),
('SIS-377', 'SKL-08', NULL, '0145100377', 'Indah Amalia', '5A', 'Tidak ada'),
('SIS-378', 'SKL-08', NULL, '0145100378', 'Irfan Kusuma', '6B', 'Tidak ada'),
('SIS-379', 'SKL-08', NULL, '0145100379', 'Kartika Laksana', '1A', 'Tidak ada'),
('SIS-380', 'SKL-08', NULL, '0145100380', 'Kevin Purnama', '2B', 'Tidak ada'),
('SIS-381', 'SKL-08', NULL, '0145100381', 'Lestari Wijaya', '3A', 'Tidak ada'),
('SIS-382', 'SKL-08', NULL, '0145100382', 'Maulana Sari', '4B', 'Tidak ada'),
('SIS-383', 'SKL-08', NULL, '0145100383', 'Nabila Hakim', '5A', 'Tidak ada'),
('SIS-384', 'SKL-08', NULL, '0145100384', 'Nadia Syahputra', '6B', 'Tidak ada'),
('SIS-385', 'SKL-08', NULL, '0145100385', 'Putra Hidayat', '1A', 'Tidak ada'),
('SIS-386', 'SKL-08', NULL, '0145100386', 'Putri Setiawan', '2B', 'Tidak ada'),
('SIS-387', 'SKL-08', NULL, '0145100387', 'Raka Anggraini', '3A', 'Tidak ada'),
('SIS-388', 'SKL-08', NULL, '0145100388', 'Rina Santoso', '4B', 'Tidak ada'),
('SIS-389', 'SKL-08', NULL, '0145100389', 'Rizky Nugroho', '5A', 'Tidak ada'),
('SIS-390', 'SKL-08', NULL, '0145100390', 'Zahra Fauzan', '6B', 'Tidak ada'),
('SIS-391', 'SKL-08', NULL, '0145100391', 'Ahmad Laksana', '1A', 'Tidak ada'),
('SIS-392', 'SKL-08', NULL, '0145100392', 'Aisyah Purnama', '2B', 'Tidak ada'),
('SIS-393', 'SKL-08', NULL, '0145100393', 'Aditya Wijaya', '3A', 'Tidak ada'),
('SIS-394', 'SKL-08', NULL, '0145100394', 'Anisa Sari', '4B', 'Tidak ada'),
('SIS-395', 'SKL-08', NULL, '0145100395', 'Bagas Hakim', '5A', 'Tidak ada'),
('SIS-396', 'SKL-08', NULL, '0145100396', 'Budi Syahputra', '6B', 'Tidak ada'),
('SIS-397', 'SKL-08', NULL, '0145100397', 'Citra Hidayat', '1A', 'Tidak ada'),
('SIS-398', 'SKL-08', NULL, '0145100398', 'Daffa Setiawan', '2B', 'Tidak ada'),
('SIS-399', 'SKL-08', NULL, '0145100399', 'Dewi Anggraini', '3A', 'Tidak ada'),
('SIS-400', 'SKL-08', NULL, '0145100400', 'Dimas Santoso', '4B', 'Tidak ada'),
('SIS-401', 'SKL-09', 'BHN-06', '0145100401', 'Eka Nugroho', '5A', 'Alergi udang'),
('SIS-402', 'SKL-09', 'BHN-03', '0145100402', 'Fajar Fauzan', '6B', 'Alergi telur'),
('SIS-403', 'SKL-09', 'BHN-07', '0145100403', 'Farah Oktaviani', '1A', 'Alergi kacang tanah'),
('SIS-404', 'SKL-09', 'BHN-04', '0145100404', 'Galih Ramadhan', '2B', 'Alergi ikan laut'),
('SIS-405', 'SKL-09', 'BHN-10', '0145100405', 'Gita Wibowo', '3A', 'Alergi susu sapi'),
('SIS-406', 'SKL-09', NULL, '0145100406', 'Hafiz Rahmawati', '4B', 'Tidak ada'),
('SIS-407', 'SKL-09', NULL, '0145100407', 'Indah Pratama', '5A', 'Tidak ada'),
('SIS-408', 'SKL-09', NULL, '0145100408', 'Irfan Permata', '6B', 'Tidak ada'),
('SIS-409', 'SKL-09', NULL, '0145100409', 'Kartika Mahardika', '1A', 'Tidak ada'),
('SIS-410', 'SKL-09', NULL, '0145100410', 'Kevin Firmansyah', '2B', 'Tidak ada'),
('SIS-411', 'SKL-09', NULL, '0145100411', 'Lestari Saputra', '3A', 'Tidak ada'),
('SIS-412', 'SKL-09', NULL, '0145100412', 'Maulana Utami', '4B', 'Tidak ada'),
('SIS-413', 'SKL-09', NULL, '0145100413', 'Nabila Kurniawan', '5A', 'Tidak ada'),
('SIS-414', 'SKL-09', NULL, '0145100414', 'Nadia Amalia', '6B', 'Tidak ada'),
('SIS-415', 'SKL-09', NULL, '0145100415', 'Putra Kusuma', '1A', 'Tidak ada'),
('SIS-416', 'SKL-09', NULL, '0145100416', 'Putri Laksana', '2B', 'Tidak ada'),
('SIS-417', 'SKL-09', NULL, '0145100417', 'Raka Purnama', '3A', 'Tidak ada'),
('SIS-418', 'SKL-09', NULL, '0145100418', 'Rina Wijaya', '4B', 'Tidak ada'),
('SIS-419', 'SKL-09', NULL, '0145100419', 'Rizky Sari', '5A', 'Tidak ada'),
('SIS-420', 'SKL-09', NULL, '0145100420', 'Zahra Hakim', '6B', 'Tidak ada'),
('SIS-421', 'SKL-09', NULL, '0145100421', 'Ahmad Mahardika', '1A', 'Tidak ada'),
('SIS-422', 'SKL-09', NULL, '0145100422', 'Aisyah Firmansyah', '2B', 'Tidak ada'),
('SIS-423', 'SKL-09', NULL, '0145100423', 'Aditya Saputra', '3A', 'Tidak ada'),
('SIS-424', 'SKL-09', NULL, '0145100424', 'Anisa Utami', '4B', 'Tidak ada'),
('SIS-425', 'SKL-09', NULL, '0145100425', 'Bagas Kurniawan', '5A', 'Tidak ada'),
('SIS-426', 'SKL-09', NULL, '0145100426', 'Budi Amalia', '6B', 'Tidak ada'),
('SIS-427', 'SKL-09', NULL, '0145100427', 'Citra Kusuma', '1A', 'Tidak ada'),
('SIS-428', 'SKL-09', NULL, '0145100428', 'Daffa Laksana', '2B', 'Tidak ada'),
('SIS-429', 'SKL-09', NULL, '0145100429', 'Dewi Purnama', '3A', 'Tidak ada'),
('SIS-430', 'SKL-09', NULL, '0145100430', 'Dimas Wijaya', '4B', 'Tidak ada'),
('SIS-431', 'SKL-09', NULL, '0145100431', 'Eka Sari', '5A', 'Tidak ada'),
('SIS-432', 'SKL-09', NULL, '0145100432', 'Fajar Hakim', '6B', 'Tidak ada'),
('SIS-433', 'SKL-09', NULL, '0145100433', 'Farah Syahputra', '1A', 'Tidak ada'),
('SIS-434', 'SKL-09', NULL, '0145100434', 'Galih Hidayat', '2B', 'Tidak ada'),
('SIS-435', 'SKL-09', NULL, '0145100435', 'Gita Setiawan', '3A', 'Tidak ada'),
('SIS-436', 'SKL-09', NULL, '0145100436', 'Hafiz Anggraini', '4B', 'Tidak ada'),
('SIS-437', 'SKL-09', NULL, '0145100437', 'Indah Santoso', '5A', 'Tidak ada'),
('SIS-438', 'SKL-09', NULL, '0145100438', 'Irfan Nugroho', '6B', 'Tidak ada'),
('SIS-439', 'SKL-09', NULL, '0145100439', 'Kartika Fauzan', '1A', 'Tidak ada'),
('SIS-440', 'SKL-09', NULL, '0145100440', 'Kevin Oktaviani', '2B', 'Tidak ada'),
('SIS-441', 'SKL-09', NULL, '0145100441', 'Lestari Ramadhan', '3A', 'Tidak ada'),
('SIS-442', 'SKL-09', NULL, '0145100442', 'Maulana Wibowo', '4B', 'Tidak ada'),
('SIS-443', 'SKL-09', NULL, '0145100443', 'Nabila Rahmawati', '5A', 'Tidak ada'),
('SIS-444', 'SKL-09', NULL, '0145100444', 'Nadia Pratama', '6B', 'Tidak ada'),
('SIS-445', 'SKL-09', NULL, '0145100445', 'Putra Permata', '1A', 'Tidak ada'),
('SIS-446', 'SKL-09', NULL, '0145100446', 'Putri Mahardika', '2B', 'Tidak ada'),
('SIS-447', 'SKL-09', NULL, '0145100447', 'Raka Firmansyah', '3A', 'Tidak ada'),
('SIS-448', 'SKL-09', NULL, '0145100448', 'Rina Saputra', '4B', 'Tidak ada'),
('SIS-449', 'SKL-09', NULL, '0145100449', 'Rizky Utami', '5A', 'Tidak ada'),
('SIS-450', 'SKL-09', NULL, '0145100450', 'Zahra Kurniawan', '6B', 'Tidak ada'),
('SIS-451', 'SKL-10', 'BHN-06', '0145100451', 'Ahmad Fauzan', '1A', 'Alergi udang'),
('SIS-452', 'SKL-10', 'BHN-03', '0145100452', 'Aisyah Oktaviani', '2B', 'Alergi telur'),
('SIS-453', 'SKL-10', 'BHN-07', '0145100453', 'Aditya Ramadhan', '3A', 'Alergi kacang tanah'),
('SIS-454', 'SKL-10', 'BHN-04', '0145100454', 'Anisa Wibowo', '4B', 'Alergi ikan laut'),
('SIS-455', 'SKL-10', 'BHN-10', '0145100455', 'Bagas Rahmawati', '5A', 'Alergi susu sapi'),
('SIS-456', 'SKL-10', NULL, '0145100456', 'Budi Pratama', '6B', 'Tidak ada'),
('SIS-457', 'SKL-10', NULL, '0145100457', 'Citra Permata', '1A', 'Tidak ada'),
('SIS-458', 'SKL-10', NULL, '0145100458', 'Daffa Mahardika', '2B', 'Tidak ada'),
('SIS-459', 'SKL-10', NULL, '0145100459', 'Dewi Firmansyah', '3A', 'Tidak ada'),
('SIS-460', 'SKL-10', NULL, '0145100460', 'Dimas Saputra', '4B', 'Tidak ada'),
('SIS-461', 'SKL-10', NULL, '0145100461', 'Eka Utami', '5A', 'Tidak ada'),
('SIS-462', 'SKL-10', NULL, '0145100462', 'Fajar Kurniawan', '6B', 'Tidak ada'),
('SIS-463', 'SKL-10', NULL, '0145100463', 'Farah Amalia', '1A', 'Tidak ada'),
('SIS-464', 'SKL-10', NULL, '0145100464', 'Galih Kusuma', '2B', 'Tidak ada'),
('SIS-465', 'SKL-10', NULL, '0145100465', 'Gita Laksana', '3A', 'Tidak ada'),
('SIS-466', 'SKL-10', NULL, '0145100466', 'Hafiz Purnama', '4B', 'Tidak ada'),
('SIS-467', 'SKL-10', NULL, '0145100467', 'Indah Wijaya', '5A', 'Tidak ada'),
('SIS-468', 'SKL-10', NULL, '0145100468', 'Irfan Sari', '6B', 'Tidak ada'),
('SIS-469', 'SKL-10', NULL, '0145100469', 'Kartika Hakim', '1A', 'Tidak ada'),
('SIS-470', 'SKL-10', NULL, '0145100470', 'Kevin Syahputra', '2B', 'Tidak ada'),
('SIS-471', 'SKL-10', NULL, '0145100471', 'Lestari Hidayat', '3A', 'Tidak ada'),
('SIS-472', 'SKL-10', NULL, '0145100472', 'Maulana Setiawan', '4B', 'Tidak ada'),
('SIS-473', 'SKL-10', NULL, '0145100473', 'Nabila Anggraini', '5A', 'Tidak ada'),
('SIS-474', 'SKL-10', NULL, '0145100474', 'Nadia Santoso', '6B', 'Tidak ada'),
('SIS-475', 'SKL-10', NULL, '0145100475', 'Putra Nugroho', '1A', 'Tidak ada'),
('SIS-476', 'SKL-10', NULL, '0145100476', 'Putri Fauzan', '2B', 'Tidak ada'),
('SIS-477', 'SKL-10', NULL, '0145100477', 'Raka Oktaviani', '3A', 'Tidak ada'),
('SIS-478', 'SKL-10', NULL, '0145100478', 'Rina Ramadhan', '4B', 'Tidak ada'),
('SIS-479', 'SKL-10', NULL, '0145100479', 'Rizky Wibowo', '5A', 'Tidak ada'),
('SIS-480', 'SKL-10', NULL, '0145100480', 'Zahra Rahmawati', '6B', 'Tidak ada'),
('SIS-481', 'SKL-10', NULL, '0145100481', 'Ahmad Hakim', '1A', 'Tidak ada'),
('SIS-482', 'SKL-10', NULL, '0145100482', 'Aisyah Syahputra', '2B', 'Tidak ada'),
('SIS-483', 'SKL-10', NULL, '0145100483', 'Aditya Hidayat', '3A', 'Tidak ada'),
('SIS-484', 'SKL-10', NULL, '0145100484', 'Anisa Setiawan', '4B', 'Tidak ada'),
('SIS-485', 'SKL-10', NULL, '0145100485', 'Bagas Anggraini', '5A', 'Tidak ada'),
('SIS-486', 'SKL-10', NULL, '0145100486', 'Budi Santoso', '6B', 'Tidak ada'),
('SIS-487', 'SKL-10', NULL, '0145100487', 'Citra Nugroho', '1A', 'Tidak ada'),
('SIS-488', 'SKL-10', NULL, '0145100488', 'Daffa Fauzan', '2B', 'Tidak ada'),
('SIS-489', 'SKL-10', NULL, '0145100489', 'Dewi Oktaviani', '3A', 'Tidak ada'),
('SIS-490', 'SKL-10', NULL, '0145100490', 'Dimas Ramadhan', '4B', 'Tidak ada'),
('SIS-491', 'SKL-10', NULL, '0145100491', 'Eka Wibowo', '5A', 'Tidak ada'),
('SIS-492', 'SKL-10', NULL, '0145100492', 'Fajar Rahmawati', '6B', 'Tidak ada'),
('SIS-493', 'SKL-10', NULL, '0145100493', 'Farah Pratama', '1A', 'Tidak ada'),
('SIS-494', 'SKL-10', NULL, '0145100494', 'Galih Permata', '2B', 'Tidak ada'),
('SIS-495', 'SKL-10', NULL, '0145100495', 'Gita Mahardika', '3A', 'Tidak ada'),
('SIS-496', 'SKL-10', NULL, '0145100496', 'Hafiz Firmansyah', '4B', 'Tidak ada'),
('SIS-497', 'SKL-10', NULL, '0145100497', 'Indah Saputra', '5A', 'Tidak ada'),
('SIS-498', 'SKL-10', NULL, '0145100498', 'Irfan Utami', '6B', 'Tidak ada'),
('SIS-499', 'SKL-10', NULL, '0145100499', 'Kartika Kurniawan', '1A', 'Tidak ada'),
('SIS-500', 'SKL-10', NULL, '0145100500', 'Kevin Amalia', '2B', 'Tidak ada'),
('SIS-501', 'SKL-11', 'BHN-06', '0145100501', 'Lestari Kusuma', '3A', 'Alergi udang'),
('SIS-502', 'SKL-11', 'BHN-03', '0145100502', 'Maulana Laksana', '4B', 'Alergi telur'),
('SIS-503', 'SKL-11', 'BHN-07', '0145100503', 'Nabila Purnama', '5A', 'Alergi kacang tanah'),
('SIS-504', 'SKL-11', 'BHN-04', '0145100504', 'Nadia Wijaya', '6B', 'Alergi ikan laut'),
('SIS-505', 'SKL-11', 'BHN-10', '0145100505', 'Putra Sari', '1A', 'Alergi susu sapi'),
('SIS-506', 'SKL-11', NULL, '0145100506', 'Putri Hakim', '2B', 'Tidak ada'),
('SIS-507', 'SKL-11', NULL, '0145100507', 'Raka Syahputra', '3A', 'Tidak ada'),
('SIS-508', 'SKL-11', NULL, '0145100508', 'Rina Hidayat', '4B', 'Tidak ada'),
('SIS-509', 'SKL-11', NULL, '0145100509', 'Rizky Setiawan', '5A', 'Tidak ada'),
('SIS-510', 'SKL-11', NULL, '0145100510', 'Zahra Anggraini', '6B', 'Tidak ada'),
('SIS-511', 'SKL-11', NULL, '0145100511', 'Ahmad Kurniawan', '1A', 'Tidak ada'),
('SIS-512', 'SKL-11', NULL, '0145100512', 'Aisyah Amalia', '2B', 'Tidak ada'),
('SIS-513', 'SKL-11', NULL, '0145100513', 'Aditya Kusuma', '3A', 'Tidak ada'),
('SIS-514', 'SKL-11', NULL, '0145100514', 'Anisa Laksana', '4B', 'Tidak ada'),
('SIS-515', 'SKL-11', NULL, '0145100515', 'Bagas Purnama', '5A', 'Tidak ada'),
('SIS-516', 'SKL-11', NULL, '0145100516', 'Budi Wijaya', '6B', 'Tidak ada'),
('SIS-517', 'SKL-11', NULL, '0145100517', 'Citra Sari', '1A', 'Tidak ada'),
('SIS-518', 'SKL-11', NULL, '0145100518', 'Daffa Hakim', '2B', 'Tidak ada'),
('SIS-519', 'SKL-11', NULL, '0145100519', 'Dewi Syahputra', '3A', 'Tidak ada'),
('SIS-520', 'SKL-11', NULL, '0145100520', 'Dimas Hidayat', '4B', 'Tidak ada'),
('SIS-521', 'SKL-11', NULL, '0145100521', 'Eka Setiawan', '5A', 'Tidak ada'),
('SIS-522', 'SKL-11', NULL, '0145100522', 'Fajar Anggraini', '6B', 'Tidak ada'),
('SIS-523', 'SKL-11', NULL, '0145100523', 'Farah Santoso', '1A', 'Tidak ada'),
('SIS-524', 'SKL-11', NULL, '0145100524', 'Galih Nugroho', '2B', 'Tidak ada'),
('SIS-525', 'SKL-11', NULL, '0145100525', 'Gita Fauzan', '3A', 'Tidak ada'),
('SIS-526', 'SKL-11', NULL, '0145100526', 'Hafiz Oktaviani', '4B', 'Tidak ada'),
('SIS-527', 'SKL-11', NULL, '0145100527', 'Indah Ramadhan', '5A', 'Tidak ada'),
('SIS-528', 'SKL-11', NULL, '0145100528', 'Irfan Wibowo', '6B', 'Tidak ada'),
('SIS-529', 'SKL-11', NULL, '0145100529', 'Kartika Rahmawati', '1A', 'Tidak ada'),
('SIS-530', 'SKL-11', NULL, '0145100530', 'Kevin Pratama', '2B', 'Tidak ada'),
('SIS-531', 'SKL-11', NULL, '0145100531', 'Lestari Permata', '3A', 'Tidak ada'),
('SIS-532', 'SKL-11', NULL, '0145100532', 'Maulana Mahardika', '4B', 'Tidak ada'),
('SIS-533', 'SKL-11', NULL, '0145100533', 'Nabila Firmansyah', '5A', 'Tidak ada'),
('SIS-534', 'SKL-11', NULL, '0145100534', 'Nadia Saputra', '6B', 'Tidak ada'),
('SIS-535', 'SKL-11', NULL, '0145100535', 'Putra Utami', '1A', 'Tidak ada'),
('SIS-536', 'SKL-11', NULL, '0145100536', 'Putri Kurniawan', '2B', 'Tidak ada'),
('SIS-537', 'SKL-11', NULL, '0145100537', 'Raka Amalia', '3A', 'Tidak ada'),
('SIS-538', 'SKL-11', NULL, '0145100538', 'Rina Kusuma', '4B', 'Tidak ada'),
('SIS-539', 'SKL-11', NULL, '0145100539', 'Rizky Laksana', '5A', 'Tidak ada'),
('SIS-540', 'SKL-11', NULL, '0145100540', 'Zahra Purnama', '6B', 'Tidak ada'),
('SIS-541', 'SKL-11', NULL, '0145100541', 'Ahmad Rahmawati', '1A', 'Tidak ada'),
('SIS-542', 'SKL-11', NULL, '0145100542', 'Aisyah Pratama', '2B', 'Tidak ada'),
('SIS-543', 'SKL-11', NULL, '0145100543', 'Aditya Permata', '3A', 'Tidak ada'),
('SIS-544', 'SKL-11', NULL, '0145100544', 'Anisa Mahardika', '4B', 'Tidak ada'),
('SIS-545', 'SKL-11', NULL, '0145100545', 'Bagas Firmansyah', '5A', 'Tidak ada'),
('SIS-546', 'SKL-11', NULL, '0145100546', 'Budi Saputra', '6B', 'Tidak ada'),
('SIS-547', 'SKL-11', NULL, '0145100547', 'Citra Utami', '1A', 'Tidak ada'),
('SIS-548', 'SKL-11', NULL, '0145100548', 'Daffa Kurniawan', '2B', 'Tidak ada'),
('SIS-549', 'SKL-11', NULL, '0145100549', 'Dewi Amalia', '3A', 'Tidak ada'),
('SIS-550', 'SKL-11', NULL, '0145100550', 'Dimas Kusuma', '4B', 'Tidak ada'),
('SIS-551', 'SKL-12', 'BHN-06', '0145100551', 'Eka Laksana', '5A', 'Alergi udang'),
('SIS-552', 'SKL-12', 'BHN-03', '0145100552', 'Fajar Purnama', '6B', 'Alergi telur'),
('SIS-553', 'SKL-12', 'BHN-07', '0145100553', 'Farah Wijaya', '1A', 'Alergi kacang tanah'),
('SIS-554', 'SKL-12', 'BHN-04', '0145100554', 'Galih Sari', '2B', 'Alergi ikan laut'),
('SIS-555', 'SKL-12', 'BHN-10', '0145100555', 'Gita Hakim', '3A', 'Alergi susu sapi'),
('SIS-556', 'SKL-12', NULL, '0145100556', 'Hafiz Syahputra', '4B', 'Tidak ada'),
('SIS-557', 'SKL-12', NULL, '0145100557', 'Indah Hidayat', '5A', 'Tidak ada'),
('SIS-558', 'SKL-12', NULL, '0145100558', 'Irfan Setiawan', '6B', 'Tidak ada'),
('SIS-559', 'SKL-12', NULL, '0145100559', 'Kartika Anggraini', '1A', 'Tidak ada'),
('SIS-560', 'SKL-12', NULL, '0145100560', 'Kevin Santoso', '2B', 'Tidak ada'),
('SIS-561', 'SKL-12', NULL, '0145100561', 'Lestari Nugroho', '3A', 'Tidak ada'),
('SIS-562', 'SKL-12', NULL, '0145100562', 'Maulana Fauzan', '4B', 'Tidak ada'),
('SIS-563', 'SKL-12', NULL, '0145100563', 'Nabila Oktaviani', '5A', 'Tidak ada'),
('SIS-564', 'SKL-12', NULL, '0145100564', 'Nadia Ramadhan', '6B', 'Tidak ada'),
('SIS-565', 'SKL-12', NULL, '0145100565', 'Putra Wibowo', '1A', 'Tidak ada'),
('SIS-566', 'SKL-12', NULL, '0145100566', 'Putri Rahmawati', '2B', 'Tidak ada'),
('SIS-567', 'SKL-12', NULL, '0145100567', 'Raka Pratama', '3A', 'Tidak ada'),
('SIS-568', 'SKL-12', NULL, '0145100568', 'Rina Permata', '4B', 'Tidak ada'),
('SIS-569', 'SKL-12', NULL, '0145100569', 'Rizky Mahardika', '5A', 'Tidak ada'),
('SIS-570', 'SKL-12', NULL, '0145100570', 'Zahra Firmansyah', '6B', 'Tidak ada'),
('SIS-571', 'SKL-12', NULL, '0145100571', 'Ahmad Anggraini', '1A', 'Tidak ada'),
('SIS-572', 'SKL-12', NULL, '0145100572', 'Aisyah Santoso', '2B', 'Tidak ada'),
('SIS-573', 'SKL-12', NULL, '0145100573', 'Aditya Nugroho', '3A', 'Tidak ada'),
('SIS-574', 'SKL-12', NULL, '0145100574', 'Anisa Fauzan', '4B', 'Tidak ada'),
('SIS-575', 'SKL-12', NULL, '0145100575', 'Bagas Oktaviani', '5A', 'Tidak ada'),
('SIS-576', 'SKL-12', NULL, '0145100576', 'Budi Ramadhan', '6B', 'Tidak ada'),
('SIS-577', 'SKL-12', NULL, '0145100577', 'Citra Wibowo', '1A', 'Tidak ada'),
('SIS-578', 'SKL-12', NULL, '0145100578', 'Daffa Rahmawati', '2B', 'Tidak ada'),
('SIS-579', 'SKL-12', NULL, '0145100579', 'Dewi Pratama', '3A', 'Tidak ada'),
('SIS-580', 'SKL-12', NULL, '0145100580', 'Dimas Permata', '4B', 'Tidak ada'),
('SIS-581', 'SKL-12', NULL, '0145100581', 'Eka Mahardika', '5A', 'Tidak ada'),
('SIS-582', 'SKL-12', NULL, '0145100582', 'Fajar Firmansyah', '6B', 'Tidak ada'),
('SIS-583', 'SKL-12', NULL, '0145100583', 'Farah Saputra', '1A', 'Tidak ada'),
('SIS-584', 'SKL-12', NULL, '0145100584', 'Galih Utami', '2B', 'Tidak ada'),
('SIS-585', 'SKL-12', NULL, '0145100585', 'Gita Kurniawan', '3A', 'Tidak ada'),
('SIS-586', 'SKL-12', NULL, '0145100586', 'Hafiz Amalia', '4B', 'Tidak ada'),
('SIS-587', 'SKL-12', NULL, '0145100587', 'Indah Kusuma', '5A', 'Tidak ada'),
('SIS-588', 'SKL-12', NULL, '0145100588', 'Irfan Laksana', '6B', 'Tidak ada'),
('SIS-589', 'SKL-12', NULL, '0145100589', 'Kartika Purnama', '1A', 'Tidak ada'),
('SIS-590', 'SKL-12', NULL, '0145100590', 'Kevin Wijaya', '2B', 'Tidak ada'),
('SIS-591', 'SKL-12', NULL, '0145100591', 'Lestari Sari', '3A', 'Tidak ada'),
('SIS-592', 'SKL-12', NULL, '0145100592', 'Maulana Hakim', '4B', 'Tidak ada'),
('SIS-593', 'SKL-12', NULL, '0145100593', 'Nabila Syahputra', '5A', 'Tidak ada'),
('SIS-594', 'SKL-12', NULL, '0145100594', 'Nadia Hidayat', '6B', 'Tidak ada'),
('SIS-595', 'SKL-12', NULL, '0145100595', 'Putra Setiawan', '1A', 'Tidak ada'),
('SIS-596', 'SKL-12', NULL, '0145100596', 'Putri Anggraini', '2B', 'Tidak ada'),
('SIS-597', 'SKL-12', NULL, '0145100597', 'Raka Santoso', '3A', 'Tidak ada'),
('SIS-598', 'SKL-12', NULL, '0145100598', 'Rina Nugroho', '4B', 'Tidak ada'),
('SIS-599', 'SKL-12', NULL, '0145100599', 'Rizky Fauzan', '5A', 'Tidak ada'),
('SIS-600', 'SKL-12', NULL, '0145100600', 'Zahra Oktaviani', '6B', 'Tidak ada'),
('SIS-601', 'SKL-13', 'BHN-06', '0145100601', 'Ahmad Purnama', '1A', 'Alergi udang'),
('SIS-602', 'SKL-13', 'BHN-03', '0145100602', 'Aisyah Wijaya', '2B', 'Alergi telur'),
('SIS-603', 'SKL-13', 'BHN-07', '0145100603', 'Aditya Sari', '3A', 'Alergi kacang tanah'),
('SIS-604', 'SKL-13', 'BHN-04', '0145100604', 'Anisa Hakim', '4B', 'Alergi ikan laut'),
('SIS-605', 'SKL-13', 'BHN-10', '0145100605', 'Bagas Syahputra', '5A', 'Alergi susu sapi'),
('SIS-606', 'SKL-13', NULL, '0145100606', 'Budi Hidayat', '6B', 'Tidak ada'),
('SIS-607', 'SKL-13', NULL, '0145100607', 'Citra Setiawan', '1A', 'Tidak ada'),
('SIS-608', 'SKL-13', NULL, '0145100608', 'Daffa Anggraini', '2B', 'Tidak ada'),
('SIS-609', 'SKL-13', NULL, '0145100609', 'Dewi Santoso', '3A', 'Tidak ada'),
('SIS-610', 'SKL-13', NULL, '0145100610', 'Dimas Nugroho', '4B', 'Tidak ada'),
('SIS-611', 'SKL-13', NULL, '0145100611', 'Eka Fauzan', '5A', 'Tidak ada'),
('SIS-612', 'SKL-13', NULL, '0145100612', 'Fajar Oktaviani', '6B', 'Tidak ada'),
('SIS-613', 'SKL-13', NULL, '0145100613', 'Farah Ramadhan', '1A', 'Tidak ada'),
('SIS-614', 'SKL-13', NULL, '0145100614', 'Galih Wibowo', '2B', 'Tidak ada'),
('SIS-615', 'SKL-13', NULL, '0145100615', 'Gita Rahmawati', '3A', 'Tidak ada'),
('SIS-616', 'SKL-13', NULL, '0145100616', 'Hafiz Pratama', '4B', 'Tidak ada'),
('SIS-617', 'SKL-13', NULL, '0145100617', 'Indah Permata', '5A', 'Tidak ada'),
('SIS-618', 'SKL-13', NULL, '0145100618', 'Irfan Mahardika', '6B', 'Tidak ada'),
('SIS-619', 'SKL-13', NULL, '0145100619', 'Kartika Firmansyah', '1A', 'Tidak ada'),
('SIS-620', 'SKL-13', NULL, '0145100620', 'Kevin Saputra', '2B', 'Tidak ada'),
('SIS-621', 'SKL-13', NULL, '0145100621', 'Lestari Utami', '3A', 'Tidak ada'),
('SIS-622', 'SKL-13', NULL, '0145100622', 'Maulana Kurniawan', '4B', 'Tidak ada'),
('SIS-623', 'SKL-13', NULL, '0145100623', 'Nabila Amalia', '5A', 'Tidak ada'),
('SIS-624', 'SKL-13', NULL, '0145100624', 'Nadia Kusuma', '6B', 'Tidak ada'),
('SIS-625', 'SKL-13', NULL, '0145100625', 'Putra Laksana', '1A', 'Tidak ada'),
('SIS-626', 'SKL-13', NULL, '0145100626', 'Putri Purnama', '2B', 'Tidak ada'),
('SIS-627', 'SKL-13', NULL, '0145100627', 'Raka Wijaya', '3A', 'Tidak ada'),
('SIS-628', 'SKL-13', NULL, '0145100628', 'Rina Sari', '4B', 'Tidak ada'),
('SIS-629', 'SKL-13', NULL, '0145100629', 'Rizky Hakim', '5A', 'Tidak ada'),
('SIS-630', 'SKL-13', NULL, '0145100630', 'Zahra Syahputra', '6B', 'Tidak ada'),
('SIS-631', 'SKL-13', NULL, '0145100631', 'Ahmad Firmansyah', '1A', 'Tidak ada'),
('SIS-632', 'SKL-13', NULL, '0145100632', 'Aisyah Saputra', '2B', 'Tidak ada'),
('SIS-633', 'SKL-13', NULL, '0145100633', 'Aditya Utami', '3A', 'Tidak ada'),
('SIS-634', 'SKL-13', NULL, '0145100634', 'Anisa Kurniawan', '4B', 'Tidak ada'),
('SIS-635', 'SKL-13', NULL, '0145100635', 'Bagas Amalia', '5A', 'Tidak ada'),
('SIS-636', 'SKL-13', NULL, '0145100636', 'Budi Kusuma', '6B', 'Tidak ada'),
('SIS-637', 'SKL-13', NULL, '0145100637', 'Citra Laksana', '1A', 'Tidak ada');
INSERT INTO `siswa` (`id_siswa`, `id_sekolah`, `id_bahan`, `nisn`, `nama_siswa`, `kelas`, `riwayat_alergi`) VALUES
('SIS-638', 'SKL-13', NULL, '0145100638', 'Daffa Purnama', '2B', 'Tidak ada'),
('SIS-639', 'SKL-13', NULL, '0145100639', 'Dewi Wijaya', '3A', 'Tidak ada'),
('SIS-640', 'SKL-13', NULL, '0145100640', 'Dimas Sari', '4B', 'Tidak ada'),
('SIS-641', 'SKL-13', NULL, '0145100641', 'Eka Hakim', '5A', 'Tidak ada'),
('SIS-642', 'SKL-13', NULL, '0145100642', 'Fajar Syahputra', '6B', 'Tidak ada'),
('SIS-643', 'SKL-13', NULL, '0145100643', 'Farah Hidayat', '1A', 'Tidak ada'),
('SIS-644', 'SKL-13', NULL, '0145100644', 'Galih Setiawan', '2B', 'Tidak ada'),
('SIS-645', 'SKL-13', NULL, '0145100645', 'Gita Anggraini', '3A', 'Tidak ada'),
('SIS-646', 'SKL-13', NULL, '0145100646', 'Hafiz Santoso', '4B', 'Tidak ada'),
('SIS-647', 'SKL-13', NULL, '0145100647', 'Indah Nugroho', '5A', 'Tidak ada'),
('SIS-648', 'SKL-13', NULL, '0145100648', 'Irfan Fauzan', '6B', 'Tidak ada'),
('SIS-649', 'SKL-13', NULL, '0145100649', 'Kartika Oktaviani', '1A', 'Tidak ada'),
('SIS-650', 'SKL-13', NULL, '0145100650', 'Kevin Ramadhan', '2B', 'Tidak ada'),
('SIS-651', 'SKL-14', 'BHN-06', '0145100651', 'Lestari Wibowo', '3A', 'Alergi udang'),
('SIS-652', 'SKL-14', 'BHN-03', '0145100652', 'Maulana Rahmawati', '4B', 'Alergi telur'),
('SIS-653', 'SKL-14', 'BHN-07', '0145100653', 'Nabila Pratama', '5A', 'Alergi kacang tanah'),
('SIS-654', 'SKL-14', 'BHN-04', '0145100654', 'Nadia Permata', '6B', 'Alergi ikan laut'),
('SIS-655', 'SKL-14', 'BHN-10', '0145100655', 'Putra Mahardika', '1A', 'Alergi susu sapi'),
('SIS-656', 'SKL-14', NULL, '0145100656', 'Putri Firmansyah', '2B', 'Tidak ada'),
('SIS-657', 'SKL-14', NULL, '0145100657', 'Raka Saputra', '3A', 'Tidak ada'),
('SIS-658', 'SKL-14', NULL, '0145100658', 'Rina Utami', '4B', 'Tidak ada'),
('SIS-659', 'SKL-14', NULL, '0145100659', 'Rizky Kurniawan', '5A', 'Tidak ada'),
('SIS-660', 'SKL-14', NULL, '0145100660', 'Zahra Amalia', '6B', 'Tidak ada'),
('SIS-661', 'SKL-14', NULL, '0145100661', 'Ahmad Oktaviani', '1A', 'Tidak ada'),
('SIS-662', 'SKL-14', NULL, '0145100662', 'Aisyah Ramadhan', '2B', 'Tidak ada'),
('SIS-663', 'SKL-14', NULL, '0145100663', 'Aditya Wibowo', '3A', 'Tidak ada'),
('SIS-664', 'SKL-14', NULL, '0145100664', 'Anisa Rahmawati', '4B', 'Tidak ada'),
('SIS-665', 'SKL-14', NULL, '0145100665', 'Bagas Pratama', '5A', 'Tidak ada'),
('SIS-666', 'SKL-14', NULL, '0145100666', 'Budi Permata', '6B', 'Tidak ada'),
('SIS-667', 'SKL-14', NULL, '0145100667', 'Citra Mahardika', '1A', 'Tidak ada'),
('SIS-668', 'SKL-14', NULL, '0145100668', 'Daffa Firmansyah', '2B', 'Tidak ada'),
('SIS-669', 'SKL-14', NULL, '0145100669', 'Dewi Saputra', '3A', 'Tidak ada'),
('SIS-670', 'SKL-14', NULL, '0145100670', 'Dimas Utami', '4B', 'Tidak ada'),
('SIS-671', 'SKL-14', NULL, '0145100671', 'Eka Kurniawan', '5A', 'Tidak ada'),
('SIS-672', 'SKL-14', NULL, '0145100672', 'Fajar Amalia', '6B', 'Tidak ada'),
('SIS-673', 'SKL-14', NULL, '0145100673', 'Farah Kusuma', '1A', 'Tidak ada'),
('SIS-674', 'SKL-14', NULL, '0145100674', 'Galih Laksana', '2B', 'Tidak ada'),
('SIS-675', 'SKL-14', NULL, '0145100675', 'Gita Purnama', '3A', 'Tidak ada'),
('SIS-676', 'SKL-14', NULL, '0145100676', 'Hafiz Wijaya', '4B', 'Tidak ada'),
('SIS-677', 'SKL-14', NULL, '0145100677', 'Indah Sari', '5A', 'Tidak ada'),
('SIS-678', 'SKL-14', NULL, '0145100678', 'Irfan Hakim', '6B', 'Tidak ada'),
('SIS-679', 'SKL-14', NULL, '0145100679', 'Kartika Syahputra', '1A', 'Tidak ada'),
('SIS-680', 'SKL-14', NULL, '0145100680', 'Kevin Hidayat', '2B', 'Tidak ada'),
('SIS-681', 'SKL-14', NULL, '0145100681', 'Lestari Setiawan', '3A', 'Tidak ada'),
('SIS-682', 'SKL-14', NULL, '0145100682', 'Maulana Anggraini', '4B', 'Tidak ada'),
('SIS-683', 'SKL-14', NULL, '0145100683', 'Nabila Santoso', '5A', 'Tidak ada'),
('SIS-684', 'SKL-14', NULL, '0145100684', 'Nadia Nugroho', '6B', 'Tidak ada'),
('SIS-685', 'SKL-14', NULL, '0145100685', 'Putra Fauzan', '1A', 'Tidak ada'),
('SIS-686', 'SKL-14', NULL, '0145100686', 'Putri Oktaviani', '2B', 'Tidak ada'),
('SIS-687', 'SKL-14', NULL, '0145100687', 'Raka Ramadhan', '3A', 'Tidak ada'),
('SIS-688', 'SKL-14', NULL, '0145100688', 'Rina Wibowo', '4B', 'Tidak ada'),
('SIS-689', 'SKL-14', NULL, '0145100689', 'Rizky Rahmawati', '5A', 'Tidak ada'),
('SIS-690', 'SKL-14', NULL, '0145100690', 'Zahra Pratama', '6B', 'Tidak ada'),
('SIS-691', 'SKL-14', NULL, '0145100691', 'Ahmad Syahputra', '1A', 'Tidak ada'),
('SIS-692', 'SKL-14', NULL, '0145100692', 'Aisyah Hidayat', '2B', 'Tidak ada'),
('SIS-693', 'SKL-14', NULL, '0145100693', 'Aditya Setiawan', '3A', 'Tidak ada'),
('SIS-694', 'SKL-14', NULL, '0145100694', 'Anisa Anggraini', '4B', 'Tidak ada'),
('SIS-695', 'SKL-14', NULL, '0145100695', 'Bagas Santoso', '5A', 'Tidak ada'),
('SIS-696', 'SKL-14', NULL, '0145100696', 'Budi Nugroho', '6B', 'Tidak ada'),
('SIS-697', 'SKL-14', NULL, '0145100697', 'Citra Fauzan', '1A', 'Tidak ada'),
('SIS-698', 'SKL-14', NULL, '0145100698', 'Daffa Oktaviani', '2B', 'Tidak ada'),
('SIS-699', 'SKL-14', NULL, '0145100699', 'Dewi Ramadhan', '3A', 'Tidak ada'),
('SIS-700', 'SKL-14', NULL, '0145100700', 'Dimas Wibowo', '4B', 'Tidak ada'),
('SIS-701', 'SKL-15', 'BHN-06', '0145100701', 'Eka Rahmawati', '5A', 'Alergi udang'),
('SIS-702', 'SKL-15', 'BHN-03', '0145100702', 'Fajar Pratama', '6B', 'Alergi telur'),
('SIS-703', 'SKL-15', 'BHN-07', '0145100703', 'Farah Permata', '1A', 'Alergi kacang tanah'),
('SIS-704', 'SKL-15', 'BHN-04', '0145100704', 'Galih Mahardika', '2B', 'Alergi ikan laut'),
('SIS-705', 'SKL-15', 'BHN-10', '0145100705', 'Gita Firmansyah', '3A', 'Alergi susu sapi'),
('SIS-706', 'SKL-15', NULL, '0145100706', 'Hafiz Saputra', '4B', 'Tidak ada'),
('SIS-707', 'SKL-15', NULL, '0145100707', 'Indah Utami', '5A', 'Tidak ada'),
('SIS-708', 'SKL-15', NULL, '0145100708', 'Irfan Kurniawan', '6B', 'Tidak ada'),
('SIS-709', 'SKL-15', NULL, '0145100709', 'Kartika Amalia', '1A', 'Tidak ada'),
('SIS-710', 'SKL-15', NULL, '0145100710', 'Kevin Kusuma', '2B', 'Tidak ada'),
('SIS-711', 'SKL-15', NULL, '0145100711', 'Lestari Laksana', '3A', 'Tidak ada'),
('SIS-712', 'SKL-15', NULL, '0145100712', 'Maulana Purnama', '4B', 'Tidak ada'),
('SIS-713', 'SKL-15', NULL, '0145100713', 'Nabila Wijaya', '5A', 'Tidak ada'),
('SIS-714', 'SKL-15', NULL, '0145100714', 'Nadia Sari', '6B', 'Tidak ada'),
('SIS-715', 'SKL-15', NULL, '0145100715', 'Putra Hakim', '1A', 'Tidak ada'),
('SIS-716', 'SKL-15', NULL, '0145100716', 'Putri Syahputra', '2B', 'Tidak ada'),
('SIS-717', 'SKL-15', NULL, '0145100717', 'Raka Hidayat', '3A', 'Tidak ada'),
('SIS-718', 'SKL-15', NULL, '0145100718', 'Rina Setiawan', '4B', 'Tidak ada'),
('SIS-719', 'SKL-15', NULL, '0145100719', 'Rizky Anggraini', '5A', 'Tidak ada'),
('SIS-720', 'SKL-15', NULL, '0145100720', 'Zahra Santoso', '6B', 'Tidak ada'),
('SIS-721', 'SKL-15', NULL, '0145100721', 'Ahmad Amalia', '1A', 'Tidak ada'),
('SIS-722', 'SKL-15', NULL, '0145100722', 'Aisyah Kusuma', '2B', 'Tidak ada'),
('SIS-723', 'SKL-15', NULL, '0145100723', 'Aditya Laksana', '3A', 'Tidak ada'),
('SIS-724', 'SKL-15', NULL, '0145100724', 'Anisa Purnama', '4B', 'Tidak ada'),
('SIS-725', 'SKL-15', NULL, '0145100725', 'Bagas Wijaya', '5A', 'Tidak ada'),
('SIS-726', 'SKL-15', NULL, '0145100726', 'Budi Sari', '6B', 'Tidak ada'),
('SIS-727', 'SKL-15', NULL, '0145100727', 'Citra Hakim', '1A', 'Tidak ada'),
('SIS-728', 'SKL-15', NULL, '0145100728', 'Daffa Syahputra', '2B', 'Tidak ada'),
('SIS-729', 'SKL-15', NULL, '0145100729', 'Dewi Hidayat', '3A', 'Tidak ada'),
('SIS-730', 'SKL-15', NULL, '0145100730', 'Dimas Setiawan', '4B', 'Tidak ada'),
('SIS-731', 'SKL-15', NULL, '0145100731', 'Eka Anggraini', '5A', 'Tidak ada'),
('SIS-732', 'SKL-15', NULL, '0145100732', 'Fajar Santoso', '6B', 'Tidak ada'),
('SIS-733', 'SKL-15', NULL, '0145100733', 'Farah Nugroho', '1A', 'Tidak ada'),
('SIS-734', 'SKL-15', NULL, '0145100734', 'Galih Fauzan', '2B', 'Tidak ada'),
('SIS-735', 'SKL-15', NULL, '0145100735', 'Gita Oktaviani', '3A', 'Tidak ada'),
('SIS-736', 'SKL-15', NULL, '0145100736', 'Hafiz Ramadhan', '4B', 'Tidak ada'),
('SIS-737', 'SKL-15', NULL, '0145100737', 'Indah Wibowo', '5A', 'Tidak ada'),
('SIS-738', 'SKL-15', NULL, '0145100738', 'Irfan Rahmawati', '6B', 'Tidak ada'),
('SIS-739', 'SKL-15', NULL, '0145100739', 'Kartika Pratama', '1A', 'Tidak ada'),
('SIS-740', 'SKL-15', NULL, '0145100740', 'Kevin Permata', '2B', 'Tidak ada'),
('SIS-741', 'SKL-15', NULL, '0145100741', 'Lestari Mahardika', '3A', 'Tidak ada'),
('SIS-742', 'SKL-15', NULL, '0145100742', 'Maulana Firmansyah', '4B', 'Tidak ada'),
('SIS-743', 'SKL-15', NULL, '0145100743', 'Nabila Saputra', '5A', 'Tidak ada'),
('SIS-744', 'SKL-15', NULL, '0145100744', 'Nadia Utami', '6B', 'Tidak ada'),
('SIS-745', 'SKL-15', NULL, '0145100745', 'Putra Kurniawan', '1A', 'Tidak ada'),
('SIS-746', 'SKL-15', NULL, '0145100746', 'Putri Amalia', '2B', 'Tidak ada'),
('SIS-747', 'SKL-15', NULL, '0145100747', 'Raka Kusuma', '3A', 'Tidak ada'),
('SIS-748', 'SKL-15', NULL, '0145100748', 'Rina Laksana', '4B', 'Tidak ada'),
('SIS-749', 'SKL-15', NULL, '0145100749', 'Rizky Purnama', '5A', 'Tidak ada'),
('SIS-750', 'SKL-15', NULL, '0145100750', 'Zahra Wijaya', '6B', 'Tidak ada');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bahan_baku`
--
ALTER TABLE `bahan_baku`
  ADD PRIMARY KEY (`id_bahan`);

--
-- Indexes for table `dapur_sppg`
--
ALTER TABLE `dapur_sppg`
  ADD PRIMARY KEY (`id_dapur`);

--
-- Indexes for table `detail_menu_bahan`
--
ALTER TABLE `detail_menu_bahan`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `fk_detail_paket` (`id_paket`),
  ADD KEY `fk_detail_bahan` (`id_bahan`);

--
-- Indexes for table `guru`
--
ALTER TABLE `guru`
  ADD PRIMARY KEY (`id_guru`),
  ADD UNIQUE KEY `nip` (`nip`),
  ADD KEY `fk_guru_sekolah` (`id_sekolah`);

--
-- Indexes for table `paket_menu`
--
ALTER TABLE `paket_menu`
  ADD PRIMARY KEY (`id_paket`);

--
-- Indexes for table `pengiriman_harian`
--
ALTER TABLE `pengiriman_harian`
  ADD PRIMARY KEY (`id_pengiriman`),
  ADD KEY `fk_pengiriman_dapur` (`id_dapur`),
  ADD KEY `fk_pengiriman_sekolah` (`id_sekolah`),
  ADD KEY `fk_pengiriman_guru` (`id_guru`),
  ADD KEY `fk_pengiriman_paket` (`id_paket`);

--
-- Indexes for table `sekolah_penerima`
--
ALTER TABLE `sekolah_penerima`
  ADD PRIMARY KEY (`id_sekolah`),
  ADD KEY `fk_sekolah_dapur` (`id_dapur`);

--
-- Indexes for table `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id_siswa`),
  ADD UNIQUE KEY `nisn` (`nisn`),
  ADD KEY `fk_siswa_sekolah` (`id_sekolah`),
  ADD KEY `fk_siswa_bahan_alergi` (`id_bahan`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_menu_bahan`
--
ALTER TABLE `detail_menu_bahan`
  MODIFY `id_detail` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_menu_bahan`
--
ALTER TABLE `detail_menu_bahan`
  ADD CONSTRAINT `fk_detail_bahan` FOREIGN KEY (`id_bahan`) REFERENCES `bahan_baku` (`id_bahan`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_paket` FOREIGN KEY (`id_paket`) REFERENCES `paket_menu` (`id_paket`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `guru`
--
ALTER TABLE `guru`
  ADD CONSTRAINT `fk_guru_sekolah` FOREIGN KEY (`id_sekolah`) REFERENCES `sekolah_penerima` (`id_sekolah`) ON UPDATE CASCADE;

--
-- Constraints for table `pengiriman_harian`
--
ALTER TABLE `pengiriman_harian`
  ADD CONSTRAINT `fk_pengiriman_dapur` FOREIGN KEY (`id_dapur`) REFERENCES `dapur_sppg` (`id_dapur`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pengiriman_guru` FOREIGN KEY (`id_guru`) REFERENCES `guru` (`id_guru`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pengiriman_paket` FOREIGN KEY (`id_paket`) REFERENCES `paket_menu` (`id_paket`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pengiriman_sekolah` FOREIGN KEY (`id_sekolah`) REFERENCES `sekolah_penerima` (`id_sekolah`) ON UPDATE CASCADE;

--
-- Constraints for table `sekolah_penerima`
--
ALTER TABLE `sekolah_penerima`
  ADD CONSTRAINT `fk_sekolah_dapur` FOREIGN KEY (`id_dapur`) REFERENCES `dapur_sppg` (`id_dapur`) ON UPDATE CASCADE;

--
-- Constraints for table `siswa`
--
ALTER TABLE `siswa`
  ADD CONSTRAINT `fk_siswa_bahan_alergi` FOREIGN KEY (`id_bahan`) REFERENCES `bahan_baku` (`id_bahan`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_siswa_sekolah` FOREIGN KEY (`id_sekolah`) REFERENCES `sekolah_penerima` (`id_sekolah`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
