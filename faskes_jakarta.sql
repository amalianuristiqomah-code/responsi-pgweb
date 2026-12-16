-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 15 Des 2026 pada 19.29
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `responsi`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `faskes_jakarta`
--

CREATE TABLE `faskes_jakarta` (
  `ID` int(11) NOT NULL,
  `Wilayah` varchar(100) NOT NULL,
  `Faskes` varchar(200) NOT NULL,
  `Alamat` text NOT NULL,
  `Longitude` decimal(18,12) NOT NULL,
  `Latitude` decimal(18,12) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `faskes_jakarta`
--

INSERT INTO `faskes_jakarta` (`ID`, `Wilayah`, `Faskes`, `Alamat`, `Longitude`, `Latitude`) VALUES
(1, 'Jakarta Timur', 'RS EMC Pulomas', 'JL PULOMAS BARAT', 106.884085583712, -6.180018765245),
(2, 'Jakarta Timur', 'RS Jantung Bina Waluya', 'Jl. TB Simatupang No.71. Jakarta 13750', 106.870648095355, -6.308106416180),
(3, 'Jakarta Timur', 'RS Primaya', 'Jl. Sedayu boulevard Utara, Kav. Bigbox No. 05-06', 106.929353278159, -6.163775657607),
(4, 'Jakarta Timur', 'RS Umum Adhyaksa', 'Jl. Hankam Raya No.60. Ceger. Jakarta timur', 106.892878395355, -6.307514979822),
(5, 'Jakarta Timur', 'RS Umum Antam Medika', 'Jl. Pemuda No.1A. Jakarta 13210', 106.902692366518, -6.192555283541),
(6, 'Jakarta Timur', 'RS Jantung Jakarta', 'Jl. Matraman Raya No. 23', 106.855426153026, -6.199977872171),
(7, 'Jakarta Timur', 'RS Jiwa Islam Klender', 'Jl. Bunga Rampai X No.8. Jakarta 13460', 106.933125224190, -6.221864052844),
(8, 'Jakarta Timur', 'RS Ketergantungan Obat', 'Jl. Lap. Tembak No.75. Jakarta 13720', 106.872457380012, -6.346300068821),
(9, 'Jakarta Timur', 'RS Pusat Otak Nasional Prof DR. dr. Mahar Mardjono', 'JL. MT HARYONO CAWANG 13630 JAKARTA TIMUR', 106.870423480011, -6.246063933154),
(10, 'Jakarta Timur', 'RS Pusdikkes', 'Jl. Raya Bogor No.KM 24. Jakarta 13770', 106.868328230547, -6.275171563438),
(11, 'Jakarta Pusat', 'RSUPN Dr. Cipto Mangunkusumo', 'Jl. Diponegoro No.71, Jakarta Pusat', 106.847350000000, -6.194440000000),
(12, 'Jakarta Pusat', 'RSPAD Gatot Soebroto', 'Jl. Abdul Rahman Saleh Raya No.24, Jakarta Pusat', 106.836420000000, -6.178350000000),
(13, 'Jakarta Selatan', 'RSUP Fatmawati', 'Jl. RS Fatmawati Raya No.4, Jakarta Selatan', 106.796650000000, -6.294310000000),
(14, 'Jakarta Barat', 'RS Sumber Waras', 'Jl. Kyai Tapa No.1, Jakarta Barat', 106.798520000000, -6.172660000000),
(15, 'Jakarta Utara', 'RSUD Koja', 'Jl. Deli No.4, Jakarta Utara', 106.907410000000, -6.118240000000),
(16, 'Jakarta Pusat', 'RS Primaya PGI Cikini', 'Jl. Raden Saleh No. 40', 106.841906400000, -6.191400300000),
(17, 'Jakarta Barat', 'RS Ukrida', 'JL. Arjuna Utara No 06 RT. 004 RW.002', 106.780669900000, -6.185186600000),
(18, 'Jakarta Selatan', 'RS Yadika Kebayoran Lama', 'Jl. Ciputat Raya No.5. Jakarta 12240', 106.777728900000, -6.255073400000),
(19, 'Jakarta Utara', 'RSIA Family', 'Jl. Pluit Mas I blok A no 2a-5a', 106.790368100000, -6.133348200000),
(20, 'Jakarta Utara', 'RSIA Grand Family', 'Jl. Pantai Indah Selatan Komplek Elang Laut no 1 Penjaringan', 106.738922300000, -6.122914800000),
(21, 'Jakarta Timur', 'RSIA Resti Mulya', 'JL PAHLAWAN KOMARUDIN NO 5 PENGGILINGAN', 106.941931000000, -6.208816000000),
(22, 'Jakarta Timur', 'RSIA SamMarie Basra', 'Jln. Basuki Rachmat no.31. Duren sawit. Jakarta timur 13430', 106.897304900000, -6.229213000000),
(23, 'Jakarta Timur', 'RSIA Sayyidah', 'Jl. Taman malaka selatan No. 6 Pondok kelapa Jakarta Timur', 106.925353900000, -6.230283700000),
(24, 'Jakarta Pusat', 'RSIA Tambak', 'Jl. Tambak No. 18', 106.848352900000, -6.206391100000),
(25, 'Kab. Kep. Seribu', 'RSUD Kepulauan Seribu', 'Pulau Panggang Kep. Seribu', 106.613323700000, -5.744824900000),
(26, 'Jakarta Timur', 'RSUD Kramat Jati', 'Jl. Raya Inpres no.48', 106.862279700000, -6.286867900000),
(27, 'Jakarta Selatan', 'RSUD Mampang Prapatan', 'Jl. Kapten Tendean No.9. Jakarta 12710', 106.827004200000, -6.240505600000),
(28, 'Jakarta Timur', 'RSUD Matraman', 'Jl. Kebon Kelapa Raya No. 29 Jakarta Timur', 106.866016800000, -6.206243900000),
(29, 'Jakarta Utara', 'RSUD Pademangan', 'Jl. Budi Mulia No.2. Jakarta 14420', 106.840250700000, -6.132830800000),
(30, 'Jakarta Selatan', 'RSUD Pasar Minggu', 'JL. Raya Ragunan P7 Pasar Minggu', 106.820885300000, -6.293547900000),
(31, 'Jakarta Timur', 'RSUD Pasar Rebo', 'JL TB SIMATUPANG NO 30', 106.862196300000, -6.303646900000),
(32, 'Jakarta Selatan', 'RSUD Pesanggrahan', 'Jl. Cenek I No.1. Jakarta 12320', 106.756713200000, -6.258131600000),
(33, 'Jakarta Pusat', 'RSUD Sawah Besar', 'Jl. Dwiwarna Raya No.6-8. Jakarta 10740', 106.829821700000, -6.148902700000),
(34, 'Jakarta Barat', 'RSUD Taman Sari', 'Jl Madu No 10 Mangga Besar', 106.819198000000, -6.143789000000),
(35, 'Jakarta Pusat', 'RSUD Tanah Abang', 'Jl. KH. Mas Mansyur No. 30', 106.814454900000, -6.191055500000),
(36, 'Jakarta Utara', 'RSUD Tanjung Priok', 'Jl.Bugis No.3 Kebon Bawang - Tanjung Priok', 106.888825400000, -6.116082000000),
(37, 'Jakarta Pusat', 'RSUD Tarakan', 'Jl Kyai Caringin No 7 Jak-Pusat', 106.810336700000, -6.171575500000),
(38, 'Jakarta Selatan', 'RSUD Tebet', 'Jl. Prof. DR. Soepomo SH No.54. Jakarta 12810', 106.846680200000, -6.231637100000),
(39, 'Jakarta Utara', 'RSUD Tugu Koja', 'Jl. Walang Permai no 39 Tugu Utara Koja - Jakarta Utara', 106.906859000000, -6.127489600000),
(40, 'Jakarta Timur', 'RSUP Persahabatan', 'JL PERSAHABTAN RAYA', 106.884748400000, -6.202687800000),
(41, 'Jakarta Timur', 'Brawijaya Hospital Taman Mini', 'Jl. Taman Mini I, Pinang Ranti', 106.880217500000, -6.290091500000),
(42, 'Jakarta Selatan', 'Eka Hospital MT Haryono', 'Jl. Letjen M.T. Haryono Kav.1-3', 106.860058100000, -6.242422600000),
(43, 'Jakarta Timur', 'Mayapada Hospital Jakarta Timur', 'Jl. Jakarta Garden City Boulevard Lot A WU 1/1B', 106.958730500000, -6.172656000000),
(44, 'Jakarta Selatan', 'Mayapada Hospital Kuningan', 'Jl. H. R. Rasuna Said No.Kav C-17. Jakarta 12940', 106.831969900000, -6.218238700000),
(45, 'Jakarta Barat', 'RS Anak dan Bunda Harapan Kita', 'Jl Letjen S Parman Kav 87', 106.797911500000, -6.184846500000),
(46, 'Jakarta Timur', 'RS Angkatan Udara dr. Esnawan Antariksa', 'JL MERPATI NO 2', 106.891726400000, -6.256762000000),
(47, 'Jakarta Selatan', 'RS Bedah Siloam Asri', 'Jl. Duren Tiga No. 20. Jakarta 12760', 106.832339000000, -6.254130100000),
(48, 'Jakarta Selatan', 'RS Brawijaya Saharjo', 'Jl. dr. Saharjo No. 199', 106.847814000000, -6.224278200000),
(49, 'Jakarta Barat', 'RS Cinta Kasih Tzu Chi', 'Jl. Kamal Raya Outer Ring Road. Jakarta 11730', 106.737081600000, -6.131815000000),
(50, 'Jakarta Timur', 'RS Gigi Dan Mulut Angkatan Udara', 'Jl. Punto Dewo Jl. Halim Perdana Kusuma No.1. Jakarta 13610', 106.897618500000, -6.287355700000),
(51, 'Jakarta Pusat', 'RS Gigi dan Mulut FKG Univ. Indonesia', 'Jl.Salemba Raya No.4. Jakarta 10430', 106.848597400000, -6.194138300000),
(52, 'Jakarta Barat', 'RS Gigi dan Mulut FKG Universitas Trisakti', 'Jl. Kyai Tapa No.1. Jakarta 11440', 106.796882400000, -6.166599000000),
(53, 'Jakarta Selatan', 'RS Gigi dan Mulut Univ. Prof. Moestopo', 'Jl. Bintaro Permai No.3. Jakarta 12330', 106.765139600000, -6.259015800000),
(54, 'Jakarta Pusat', 'RS Gigi Dan Mulut YARSI', 'Jl. Letjen. Suprapto Kav 13. Jakarta 10410', 106.868837000000, -6.169757000000),
(55, 'Jakarta Pusat', 'RS Islam Jakarta Cempaka Putih', 'JL CEMPAKA PUTIH TENGAH I/1', 106.870826900000, -6.170436300000),
(56, 'Jakarta Timur', 'RS Islam Jakarta Pondok Kopi', 'JL RAYA PONDOK KOPI', 106.940065000000, -6.220067100000),
(57, 'Jakarta Barat', 'RS Jantung dan Pembuluh Darah Harapan Kita', 'Jl. Letjen S. Parman No.Kav.87. Jakarta 11420', 106.798100600000, -6.185476300000),
(58, 'Jakarta Selatan', 'RS Jantung dan Pembuluh Darah Heartology', 'Jl. Birah III No.4 Kebayoran Baru', 106.815230000000, -6.235434200000),
(59, 'Jakarta Selatan', 'RS Jiwa Dharmawangsa', 'Jl. Darmawangsa Raya No.13. Jakarta 12160', 106.802577300000, -6.254970200000),
(60, 'Jakarta Barat', 'RS Jiwa Dr. Soeharto Heerjan', 'Jl. Prof. DR. Latumeten No.1', 106.788786900000, -6.162827100000),
(61, 'Jakarta Barat', 'RS Kanker Dharmais', 'Jl. Letjen S. Parman No.84-86. Jakarta 11420', 106.797946100000, -6.186551400000),
(62, 'Jakarta Utara', 'RS Mata JEC Primasana Tanjung Priok', 'Jl. Kb. Bawang No.1. Jakarta 14320', 106.889766200000, -6.113881900000),
(63, 'Jakarta Pusat', 'RS Menteng Mitra Afia', 'Jl. Kalipasir No. 9 Jakarta Pusat', 106.838334700000, -6.186763900000),
(64, 'Jakarta Selatan', 'RS Muhammadiyah Taman Puring', 'Jl. Gandaria 1 No.20. Jakarta 12130', 106.787479900000, -6.241643000000),
(65, 'Jakarta Selatan', 'RS Murni Teguh Pejaten Jakarta', 'Jl. Warung Jati Barat No.388A, Ragunan', 106.828157000000, -6.280226700000),
(66, 'Jakarta Selatan', 'RS Orthopedi Siaga Raya', 'Jl. Siaga Raya No.4-8. Jakarta 12510', 106.839160500000, -6.272575600000),
(67, 'Jakarta Utara', 'RS Pelabuhan Jakarta', 'Jl. Kramat Jaya Raya No.1. Jakarta Utara 14260', 106.917266500000, -6.124851000000),
(68, 'Jakarta Utara', 'RS Penyakit Infeksi Prof. Dr. Sulianti Saroso', 'Jl. Sunter Permai Raya Tjg Priok Jak-Utara', 106.861988700000, -6.130111300000),
(69, 'Jakarta Barat', 'RS Pondok Indah Puri Indah', 'Jl. Puri Indah Raya. Jakarta 11610', 106.735410900000, -6.185996700000),
(70, 'Jakarta Pusat', 'RS Siloam Agora', 'JL. LETJEND SUPRAPTO NO. 1', 106.875642400000, -6.167223800000),
(71, 'Jakarta Timur', 'RS Tk. II M. Ridwan Meuraksa', 'Jl. Taman Mini I No.4', 106.882637600000, -6.293960600000),
(72, 'Jakarta Timur', 'RS Tk. IV Cijantung', 'Jl. Mahoni II Cijantung Jak-Timur', 106.859176800000, -6.307192900000),
(73, 'Jakarta Utara', 'RS Tzu Chi Hospital', 'Jl. Pantai Indah Kapuk Boulevard', 106.738474600000, -6.104832500000),
(74, 'Jakarta Timur', 'RS UIN Syarif Hidayatullah Jakarta', 'Jl. Raya Pondok Gede No. 4', 106.891017600000, -6.277025100000),
(75, 'Jakarta Timur', 'RS UKI', 'Jl. Mayjend Soetoyo', 106.872066800000, -6.250615000000),
(76, 'Jakarta Timur', 'RS Umum Dr. EUIS', 'Jl. H. Naman No.3. Jakarta 13450', 106.942991700000, -6.245250800000),
(77, 'Jakarta Barat', 'RS Umum Royal Taruma', 'Jl. Daan Mogot No.34. Jakarta 11470', 106.785281100000, -6.166271000000),
(78, 'Jakarta Utara', 'RS Umum Satya Negara', 'AGUNG UTARA RAYA BLOK A NO.8', 106.861341800000, -6.138614700000),
(79, 'Jakarta Pusat', 'RS Umum Abdi Waluyo', 'JL H.O.S COKROAMINOTO 31-33', 106.828972700000, -6.189585000000),
(80, 'Jakarta Selatan', 'RS Umum Agung', 'Jl Sultan Agung No 67', 106.846463800000, -6.208931200000),
(82, 'Jakarta Selatan', 'RS Umum AL Cilandak', 'Jl Raya Cilandak KKO Jak-Sel', 106.810636300000, -6.304648400000),
(83, 'Jakarta Pusat', 'RS Umum AL Dr Mintoharjo', 'JL BENDUNGAN HILIR NO 17', 106.812042200000, -6.210664000000),
(84, 'Jakarta Selatan', 'RS Umum Ali Sibroh Malisi', 'Jl. WR Silah rt 08 rw 05 no 1 cipedak. Jagakarsa', 106.813865400000, -6.344673700000),
(85, 'Jakarta Timur', 'RS Umum Alia Hospital', 'Jl. Pahlawan Revolusi No.100. Jakarta 13430', 106.897927600000, -6.224746000000),
(86, 'Jakarta Selatan', 'RS Umum Andhika', 'jl warung sila no 8 gudang baru ciganjur', 106.814271700000, -6.343984800000),
(87, 'Jakarta Barat', 'RS Umum Anggrek Mas', 'Jl. Anggrek no 2b RT 008 RW 002', 106.772532400000, -6.202762600000),
(88, 'Jakarta Selatan', 'RS Umum Aulia', 'Jl. Jeruk Raya No.15. Jakarta 12620', 106.827179400000, -6.334217000000),
(89, 'Jakarta Barat', 'RS Umum Bhakti Mulia', 'JL AIPDA KS TUBUN NO 79 SLIPI JAKARTA BARAT', 106.800497300000, -6.199387300000),
(90, 'Jakarta Selatan', 'RS Umum Bhayangkara Lemdiklat Polri', 'Ciputat Raya 40', 106.770982300000, -6.286391800000),
(91, 'Jakarta Timur', 'RS Umum Bhayangkara Tk. I R.Said Sukanto', 'JL Raya Bogor Kramat Jati', 106.870846500000, -6.268879700000),
(92, 'Jakarta Pusat', 'RS Umum Budi Kemuliaan', 'Jl. Budi Kemuliaan No.25. Jakarta 10110', 106.818708600000, -6.179859700000),
(93, 'Jakarta Pusat', 'RS Umum Bunda Jakarta', 'Jl Teuku Cik Ditiro no 21', 106.837145800000, -6.195766300000),
(94, 'Jakarta Barat', 'RS Umum Ciputra Hospital Citragarden City', 'Citra Garden City Jakarta Jl. Boulevard G1 no 1 Citra 5 Jakarta Barat  11830', 106.704967200000, -6.123107500000),
(95, 'Jakarta Timur', 'RS Umum Dharma Nugraha', 'JL BALAI PUSTAKA BARU NO 19', 106.886327100000, -6.195768900000),
(96, 'Jakarta Barat', 'RS Umum dr Abdul Radjak Cengkareng', 'Jl. Daan Mogot KM 17', 106.696387300000, -6.158619900000),
(97, 'Jakarta Pusat', 'RS Umum dr. Abdul Radjak Salemba', 'JL SALEMBA TENGAH NO 26 - 28', 106.852126600000, -6.193470600000),
(98, 'Jakarta Selatan', 'RS Umum Dr. Suyoto Pusrehab Kemhan', 'Jl. RC. Veteran Raya. Jakarta 12330', 106.766317300000, -6.267271100000),
(99, 'Jakarta Utara', 'RS Umum Duta Indah', 'Jl. Teluk gong raya no. 12. Jakarta Utara 14450', 106.783757800000, -6.138351100000),
(100, 'Jakarta Utara', 'RS Umum Firdaus', 'Jl. Siak J5 No: 14. Komp beacukai Sukapura', 106.923206700000, -6.155755400000),
(101, 'Jakarta Utara', 'RS Umum Gading Pluit', 'Jl. Boulevard Timur. Jakarta 14250', 106.915919200000, -6.165849200000),
(102, 'Jakarta Barat', 'RS Umum Grha Kedoya', 'Jl. Panjang No.26. Jakarta 11520', 106.765081000000, -6.168182400000),
(103, 'Jakarta Timur', 'RS Umum Harapan Bunda', 'JL RAYA BOGOR KM22 NO 44', 106.867966000000, -6.302540800000),
(104, 'Jakarta Timur', 'RS Umum Harapan Jayakarta', 'JL BEKASI TIMUR RAYA KM 18 NO 6 PULOGADUNG', 106.905974300000, -6.194714500000),
(105, 'Jakarta Timur', 'RS Umum Harum', 'JL TARUM BARAT KALIMALANG', 106.909485200000, -6.248040200000),
(106, 'Jakarta Barat', 'RS Umum Hermina Daan Mogot', 'Jl. Kintamani Raya No.2. Jakarta 11840', 106.712214300000, -6.152745100000),
(107, 'Jakarta Timur', 'RS Umum Hermina Jatinegara', 'Jl. Jatinegara Barat. Jakarta 13320', 106.864729300000, -6.220752600000),
(108, 'Jakarta Pusat', 'RS Umum Hermina Kemayoran', 'Jl. Selangit blok B 10 Kav 4', 106.845816400000, -6.154356800000),
(109, 'Jakarta Utara', 'RS Umum Hermina Podomoro', 'Jl. DANAU AGUNG 2 No. 28-30 Jakarta Utara', 106.861535900000, -6.145300300000),
(110, 'Jakarta Pusat', 'RS Umum Husada', 'Jl Mangga Besar No 137-139 Jakarta', 106.829478000000, -6.146947500000),
(111, 'Jakarta Utara', 'RS Umum Islam Jakarta Utara', 'Jl Tipar Cakung No 5', 106.920826300000, -6.139614500000),
(112, 'Jakarta Selatan', 'RS Umum Jakarta', 'Sudirman Kav 49 Jakarta Selatan', 106.816254600000, -6.216413400000),
(113, 'Jakarta Selatan', 'RS Umum Jakarta Medical Center (JMC)', 'Jl. Buncit Raya No.15. Jakarta 12740', 106.830301200000, -6.271016600000),
(114, 'Jakarta Selatan', 'RS Umum Kartini', 'Jl.Ciledug Raya no.94-96 Cipulir', 106.770517800000, -6.234893600000),
(115, 'Jakarta Pusat', 'RS Umum Kramat 128', 'KRAMAT RAYA NO 128 Jak-Pusat', 106.844087900000, -6.185316200000),
(116, 'Jakarta Selatan', 'RS Umum Mayapada', 'Jl. Lebak Bulus I Kav. 29. Jakarta 12440', 106.783474900000, -6.264118800000),
(117, 'Jakarta Barat', 'RS Umum Medika Permata Hijau', 'JL RAYA KEBAYORAN LAMA 64 Jak-Barat', 106.777944500000, -6.217889700000),
(118, 'Jakarta Selatan', 'RS Umum Medistra', 'Jl Jend Gatot Subroto Kav 59', 106.833957400000, -6.239579800000),
(119, 'Jakarta Barat', 'RS Umum Mitra Keluarga Kalideres', 'Jln.  Peta Selatan no 1', 106.702590900000, -6.149488400000),
(120, 'Jakarta Utara', 'RS Umum Mitra Keluarga Kelapa Gading', 'Jl. Raya Gading Kirana No.2. Jakarta 14240', 106.897010700000, -6.151715500000),
(121, 'Jakarta Pusat', 'RS Umum Mitra Keluarga Kemayoran', 'JL LANDAS PACU TIMUR KEMAYORAN', 106.858675800000, -6.151749500000),
(122, 'Jakarta Selatan', 'RS Umum MMC', 'HR.Rasuna Said  Kav.C- 21', 106.832388000000, -6.219629000000),
(123, 'Jakarta Utara', 'RS Umum Mulyasari', 'Jl. Plumpang Semper No.19. Jakarta 14260', 106.906777100000, -6.129158000000),
(124, 'Jakarta Pusat', 'RS Umum Murni Teguh Sudirman Jakarta', 'Jl. Jenderal Sudirman No.86 Jakarta Pusat 10220', 106.819384600000, -6.209283800000),
(125, 'Jakarta Timur', 'RS Umum Olahraga Nasional', 'Jl. Jambore no 1 Cibubur. Jakarta Timur', 106.891140200000, -6.368215700000),
(126, 'Jakarta Pusat', 'RS Umum PAD Gatot Soebroto', 'JL ABDUL RAHMAN SALEH 24', 106.838087600000, -6.176625600000),
(127, 'Jakarta Utara', 'RS Umum Pantai Indah Kapuk', 'Jl. Pantai Indah Utara 3. Jakarta 14460', 106.753211600000, -6.111368200000),
(128, 'Jakarta Barat', 'RS Umum Patria IKKT', 'JL CENDRAWASIH NO 1 KOMP HANKAM', 106.792516800000, -6.197017400000),
(129, 'Jakarta Utara', 'RS Umum Pekerja', 'jl. Raya Cakung Cilincing Tanjung Priok Jakarta 14140', 106.923127000000, -6.145029000000),
(130, 'Jakarta Barat', 'RS Umum Pelni Petamburan', 'JL AIP II KS. TUBUN NO 92/94', 106.803172700000, -6.192905300000),
(131, 'Jakarta Timur', 'RS Umum Pengayoman Cipinang', 'Jl. Raya Bekasi Timur No. 170 B. Jakarta 13450', 106.883753500000, -6.215259000000),
(132, 'Jakarta Pusat', 'RS Umum Pertamina Jaya', 'Jl. Jend. A. Yani', 106.876218700000, -6.172982700000),
(133, 'Jakarta Selatan', 'RS Umum Petukangan', 'Jl. Ciledug Raya no 8 A', 106.751736000000, -6.236478400000),
(134, 'Jakarta Utara', 'RS Umum Pluit', 'RAYA BERLIAN PLUIT SELATAN NO.2', 106.799588300000, -6.125492400000),
(135, 'Jakarta Selatan', 'RS Umum Pondok Indah', 'Jl. Metro Duta Kav. UE', 106.781544600000, -6.280970400000),
(136, 'Jakarta Utara', 'RS Umum Port Medical Center', 'Jl. Enggano no.10 Tjg Priok Jak-Utara', 106.889411400000, -6.110141300000),
(137, 'Jakarta Timur', 'RS Umum Premier Jatinegara', 'Jl Raya Jatinegara Timur No 85-87', 106.868675000000, -6.221475200000),
(138, 'Jakarta Selatan', 'RS Umum Prikasih', 'Jl RS Fatmawati No 74 Pondok Labu Jak-Sel', 106.793745900000, -6.314415500000),
(139, 'Jakarta Pusat', 'RS Umum Primaya Evasari Hospital', 'jl. Rawamangun rawasari', 106.859517200000, -6.193405800000),
(140, 'Jakarta Utara', 'RS Umum Puri Medika', 'Jl. Sungai Bambu No.5. Jakarta 14330', 106.890162900000, -6.128643300000),
(141, 'Jakarta Selatan', 'RS Umum Pusat Pertamina', 'Jl Kiai Maja No 43', 106.793301600000, -6.239751500000),
(142, 'Jakarta Timur', 'RS Umum Restu Kasih', 'Jl. Raya Bogor No.3A KM.19. Jakarta 13510', 106.866478600000, -6.265339000000),
(143, 'Jakarta Utara', 'RS Umum Royal Progress', 'Danau Sunter Utara Raya No 1', 106.865521200000, -6.139062000000),
(144, 'Jakarta Selatan', 'RS Umum Setia Mitra', 'Jl RS Fatmawati No 80-82', 106.795932700000, -6.281065700000),
(145, 'Jakarta Barat', 'RS Umum Siloam Hospitals Kebon Jeruk', 'JL RAYA PEJUANGAN', 106.763721800000, -6.190612100000),
(146, 'Jakarta Selatan', 'RS Umum Siloam Mampang', 'Jl. Mampang Prpt. Raya No.16', 106.826666000000, -6.253316200000),
(147, 'Jakarta Selatan', 'RS Umum Siloam TB Simatupang', 'Jl. RA Kartini 8 Cilandak', 106.784258000000, -6.292477500000),
(148, 'Jakarta Pusat', 'RS Umum Sint Carolus', 'JL SALEMBA RAYA 41', 106.851072400000, -6.192740600000),
(149, 'Jakarta Pusat', 'RSK Bedah Bina Estetika', 'Jl. Teuku Cik Ditiro No.41. Jakarta 10310', 106.837500700000, -6.199375200000),
(150, 'Jakarta Timur', 'RSK Bedah Columbia Asia Pulomas', 'Jalan Kayu Putih Raya No. 1. Jakarta Timur 13210', 106.891259900000, -6.181815600000),
(151, 'Jakarta Selatan', 'RSK Bedah Halimun', 'Jl. Halimun Raya No.9. Jakarta 12980', 106.833958800000, -6.206042500000);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `faskes_jakarta`
--
ALTER TABLE `faskes_jakarta`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `faskes_jakarta`
--
ALTER TABLE `faskes_jakarta`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=152;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
