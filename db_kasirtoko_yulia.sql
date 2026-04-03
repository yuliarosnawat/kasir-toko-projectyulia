-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 03 Apr 2026 pada 04.03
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
-- Database: `db_kasirtoko_yulia`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `detil_penjualans`
--

CREATE TABLE `detil_penjualans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `penjualan_id` bigint(20) UNSIGNED NOT NULL,
  `produk_id` bigint(20) UNSIGNED NOT NULL,
  `jumlah` int(10) UNSIGNED NOT NULL,
  `harga_produk` int(10) UNSIGNED NOT NULL,
  `subtotal` int(10) UNSIGNED NOT NULL,
  `diskon` int(100) DEFAULT NULL,
  `harga` int(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `detil_penjualans`
--

INSERT INTO `detil_penjualans` (`id`, `penjualan_id`, `produk_id`, `jumlah`, `harga_produk`, `subtotal`, `diskon`, `harga`) VALUES
(1, 1, 1, 1, 5000, 5000, NULL, NULL),
(2, 1, 2, 1, 3500, 3500, NULL, NULL),
(3, 2, 1, 1, 5000, 10000, NULL, NULL),
(4, 2, 2, 1, 3500, 3500, NULL, NULL),
(5, 4, 4, 1, 80000, 72000, 10, 72000),
(6, 4, 6, 1, 70000, 66500, 5, 66500),
(7, 5, 9, 1, 50000, 50000, 0, 50000),
(8, 5, 10, 1, 150000, 127500, 15, 127500),
(9, 5, 11, 1, 30000, 28500, 5, 28500),
(10, 6, 14, 1, 9900000, 6435000, 35, 6435000),
(11, 6, 15, 1, 1389000, 1180650, 15, 1180650),
(12, 7, 17, 1, 899000, 899000, 0, 899000),
(13, 7, 14, 1, 9900000, 6435000, 35, 6435000),
(14, 8, 8, 1, 250000, 187500, 25, 187500),
(15, 9, 2, 3, 3500, 10500, 0, 3500),
(16, 10, 18, 1, 120000, 102000, 15, 102000),
(17, 10, 8, 1, 250000, 187500, 25, 187500),
(18, 11, 1, 1, 5000, 5000, 0, 5000),
(19, 12, 1, 1, 5000, 5000, 0, 5000),
(20, 13, 2, 6, 3500, 21000, 0, 3500),
(21, 14, 1, 1, 5000, 5000, 0, 5000),
(22, 15, 8, 1, 250000, 187500, 25, 187500),
(23, 15, 10, 1, 150000, 127500, 15, 127500),
(24, 15, 13, 1, 2665000, 2132000, 20, 2132000),
(25, 16, 8, 1, 250000, 187500, 25, 187500),
(26, 17, 8, 1, 250000, 187500, 25, 187500),
(27, 18, 8, 1, 250000, 187500, 25, 187500);

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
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
-- Struktur dari tabel `kategoris`
--

CREATE TABLE `kategoris` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_kategori` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kategoris`
--

INSERT INTO `kategoris` (`id`, `nama_kategori`) VALUES
(1, 'Makanan'),
(2, 'Minuman'),
(3, 'Kesehatan'),
(4, 'Kecantikan'),
(5, 'Elektronik'),
(6, 'Baju');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_07_28_075943_create_pelanggans_table', 1),
(6, '2025_07_28_103719_create_kategoris_table', 1),
(7, '2025_08_04_074238_create_produks_table', 1),
(8, '2025_08_04_102140_create_stoks_table', 1),
(9, '2025_08_05_075701_create_penjualans_table', 1),
(10, '2025_08_05_075834_create_detil_penjualans_table', 1),
(11, '2025_09_09_101606_add_alasan_batal_to_penjualans_table', 2),
(12, '2025_09_10_080658_make_pelanggan_id_nullable_in_penjualans_table', 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pelanggans`
--

CREATE TABLE `pelanggans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `alamat` tinytext DEFAULT NULL,
  `nomor_tlp` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pelanggans`
--

INSERT INTO `pelanggans` (`id`, `nama`, `alamat`, `nomor_tlp`) VALUES
(1, 'Dodo Sidodo', 'Padaherang', '082288877766'),
(2, 'Raizya Diandra', 'Kalipucang', '085322815458'),
(3, 'Ade Roni', 'Padaherang', '081562815253'),
(4, 'Yeni Rahmawati', 'Karangsari', '085617251646'),
(5, 'Aldhi Ekananda', 'Tunggilis', '085615428655'),
(6, 'Iip Abdurohim', 'Padaherang', '085271532578'),
(7, 'Dede Sutanto', 'Pangandaran', '085627541825'),
(11, 'Umum', '', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `penjualans`
--

CREATE TABLE `penjualans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `pelanggan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nomor_transaksi` varchar(255) NOT NULL,
  `tanggal` datetime NOT NULL,
  `subtotal` int(10) UNSIGNED NOT NULL,
  `pajak` int(10) UNSIGNED NOT NULL,
  `total` int(10) UNSIGNED NOT NULL,
  `tunai` int(10) UNSIGNED NOT NULL,
  `kembalian` int(10) UNSIGNED NOT NULL,
  `status` enum('selesai','batal') NOT NULL DEFAULT 'selesai',
  `alasan_batal` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `penjualans`
--

INSERT INTO `penjualans` (`id`, `user_id`, `pelanggan_id`, `nomor_transaksi`, `tanggal`, `subtotal`, `pajak`, `total`, `tunai`, `kembalian`, `status`, `alasan_batal`) VALUES
(1, 1, 1, '202509080001', '2025-09-08 08:02:20', 8500, 850, 9350, 10000, 650, 'selesai', NULL),
(2, 2, 2, '202509080002', '2025-09-08 08:02:20', 13500, 1350, 14850, 20000, 5150, 'selesai', NULL),
(3, 1, 4, '202509080003', '2025-09-08 08:49:35', 138500, 13850, 152350, 160000, 7650, 'batal', NULL),
(4, 1, 4, '202509080004', '2025-09-08 08:56:40', 138500, 13850, 152350, 160000, 7650, 'selesai', NULL),
(5, 1, 3, '202509080005', '2025-09-08 09:04:40', 206000, 20600, 226600, 226600, 0, 'selesai', NULL),
(6, 1, 6, '202509080006', '2025-09-08 09:05:33', 7615650, 761565, 8377215, 8400000, 22785, 'selesai', NULL),
(7, 1, 5, '202509080007', '2025-09-08 09:09:29', 7334000, 733400, 8067400, 8070000, 2600, 'selesai', NULL),
(8, 1, 3, '202509080008', '2025-09-08 10:06:50', 187500, 18750, 206250, 207000, 750, 'batal', NULL),
(9, 1, 3, '202509080009', '2025-09-08 11:35:33', 10500, 1050, 11550, 12000, 450, 'batal', 'salah'),
(10, 1, 4, '202509090001', '2025-09-09 09:34:50', 289500, 28950, 318450, 320000, 1550, 'selesai', NULL),
(11, 1, 2, '202509100001', '2025-09-10 07:55:11', 5000, 500, 5500, 6000, 500, 'batal', 'gajadi'),
(12, 1, NULL, '202509100012', '2025-09-10 08:16:31', 5000, 500, 5500, 6000, 500, 'selesai', NULL),
(13, 1, 2, '202509100013', '2025-09-10 08:19:31', 21000, 2100, 23100, 25000, 1900, 'batal', 'gjd'),
(14, 1, NULL, '202509100014', '2025-09-10 08:31:55', 5000, 500, 5500, 6000, 500, 'selesai', NULL),
(15, 1, NULL, '202509100015', '2025-09-10 10:47:05', 2447000, 244700, 2691700, 2700000, 8300, 'selesai', NULL),
(16, 1, NULL, '202509100016', '2025-09-10 10:50:30', 187500, 18750, 206250, 207000, 750, 'selesai', NULL),
(17, 1, 11, '202509100017', '2025-09-10 10:59:51', 187500, 18750, 206250, 207000, 750, 'selesai', NULL),
(18, 1, 11, '202509100018', '2025-09-10 13:22:28', 187500, 18750, 206250, 207000, 750, 'selesai', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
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
-- Struktur dari tabel `produks`
--

CREATE TABLE `produks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `kode_produk` varchar(255) NOT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `harga_produk` int(10) UNSIGNED NOT NULL,
  `diskon` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `harga` int(10) UNSIGNED NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `kategori` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `produks`
--

INSERT INTO `produks` (`id`, `kategori_id`, `kode_produk`, `nama_produk`, `harga_produk`, `diskon`, `harga`, `stok`, `kategori`) VALUES
(1, 1, '1001', 'Chiki Taro', 5000, 0, 5000, 247, NULL),
(2, 2, '1002', 'Le Mineral', 3500, 0, 3500, 91, NULL),
(3, 3, '1003', 'Blackmores Vitamin C 500 mg', 200000, 20, 160000, 60, NULL),
(4, 3, '1004', 'Lifree Popok Dewasa', 80000, 10, 72000, 68, NULL),
(5, 3, '1005', 'Zymuno Problotik', 150000, 0, 150000, 80, NULL),
(6, 3, '1006', 'Natur-E Vitamin E 100 IU', 70000, 5, 66500, 89, NULL),
(7, 3, '1007', 'Emergency Medical Kit Basic', 250000, 15, 212500, 100, NULL),
(8, 4, '1008', 'Skintific Skin Barrier Combo', 250000, 25, 187500, 145, NULL),
(9, 4, '1009', 'Wardah Lightening Face Mask', 50000, 0, 50000, 159, NULL),
(10, 4, '1010', 'Glad2Glow 7-in-1 Skincare Set', 150000, 15, 127500, 118, NULL),
(11, 4, '1011', 'Hanasui Moisturizer', 30000, 5, 28500, 69, NULL),
(12, 4, '1012', 'ERHA Age Corrector Serum', 230000, 30, 161000, 130, NULL),
(13, 5, '1013', 'Shrap SWD-80EHL-B Dispenser', 2665000, 20, 2132000, 99, NULL),
(14, 5, '1014', 'Lenovo IdeaPad Slim 3 (i5-12450H, 16 GB/512 GB SSD', 9900000, 35, 6435000, 88, NULL),
(15, 5, '1015', 'Microwave Oven', 1389000, 15, 1180650, 199, NULL),
(16, 5, '1016', 'Kulkas 1 Pintu', 1649000, 20, 1319200, 125, NULL),
(17, 5, '1017', 'Panasonic FD-S03S1 Hair Dryer', 899000, 0, 899000, 284, NULL),
(18, 6, '1018', 'Kemeja Pria Lengan Panjang', 120000, 15, 102000, 89, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `stoks`
--

CREATE TABLE `stoks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `produk_id` bigint(20) UNSIGNED NOT NULL,
  `nama_suplier` varchar(255) NOT NULL,
  `jumlah` int(10) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `stoks`
--

INSERT INTO `stoks` (`id`, `produk_id`, `nama_suplier`, `jumlah`, `tanggal`) VALUES
(1, 1, 'Toko Haji Usman', 250, '2025-09-01'),
(2, 2, 'Agen Le Mineral', 100, '2025-09-01'),
(3, 3, 'Official Store Blackmores', 60, '2025-09-08'),
(4, 4, 'Official Store Lifree', 70, '2025-09-08'),
(5, 5, 'Official Store Zymuno', 80, '2025-09-08'),
(6, 6, 'Official Store Natur-E', 90, '2025-09-08'),
(7, 7, 'Bhinneka', 100, '2025-09-08'),
(8, 8, 'Official Store Skintific', 150, '2025-09-08'),
(9, 9, 'Official Store Wardah', 160, '2025-09-08'),
(10, 10, 'Glad2glow IDN', 120, '2025-09-08'),
(11, 11, 'Hanasui IDN', 70, '2025-09-08'),
(12, 12, 'Erha OFFICIAL', 130, '2025-09-08'),
(13, 13, 'PT Mitra Elektronik Nusantara', 100, '2025-09-08'),
(14, 17, 'PT Sinar Mandiri Elektronik', 125, '2025-09-08'),
(15, 14, 'Lenovo Official Store', 90, '2025-09-08'),
(16, 15, 'Mega Jaya Elektrik', 200, '2025-09-08'),
(17, 16, 'Berkah Abadi Elektronik', 125, '2025-09-08'),
(18, 17, 'Citra Elektronik Sejahtera', 160, '2025-09-08'),
(19, 18, 'toko berkah', 90, '2025-09-09');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','petugas') NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nama`, `username`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'admin', '$2y$12$o44X3UrXj1j13ZzagP6Np.S6xXUDlj4czXcGlYpX8DgxNFHGsvole', 'admin', NULL, '2025-09-08 01:02:20', '2025-09-08 01:02:20'),
(2, 'Petugas', 'petugas', '$2y$12$QDnyA32CHFtQBBUIRe5fjOqM3EDXmW17TiHMpYdZZjPmRhgF/lMgW', 'petugas', NULL, '2025-09-08 01:02:20', '2025-09-08 01:02:20'),
(3, 'Khoerul Rauf', 'Khoerul', '$2y$12$6ddnl39v3o3S0i0tQ9CqueCS.hSNzp3.C5SxJL3n4WaG1Z6/X7VxS', 'admin', NULL, '2025-09-08 01:06:44', '2025-09-08 01:06:44'),
(4, 'Sandi Okiana', 'Sandi Okiana', '$2y$12$LL2B8FJORh.lOZFS6Zs1v.hNOsiK9OfP4X70pP4bKJWNXhDyN4GlW', 'petugas', NULL, '2025-09-08 01:07:14', '2025-09-08 01:07:14'),
(5, 'Dafa Julian Syahputra', 'Dafa', '$2y$12$GcDByE1.b63d9Z3u2C1ozOfgEbmURu1i5ygPPxoFVevsaALeUvmgC', 'admin', NULL, '2025-09-08 01:07:41', '2025-09-08 01:07:41'),
(6, 'Amelia Melistianingsih', 'amelia melistianingsih', '$2y$12$EmNdo21ZkPFHw1dfnEG3yOlrU7ssB4FDMP.hTGdhbX41biKN2yF7y', 'petugas', NULL, '2025-09-08 01:08:05', '2025-09-08 01:08:05'),
(7, 'Anita Puspitasari', 'anita', '$2y$12$ZedQ2vpXVx9cUejuZJJg8emnOnUdRe98SKHQF8jZDAa85y5cTlSx6', 'admin', NULL, '2025-09-08 01:08:32', '2025-09-08 01:09:03');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `detil_penjualans`
--
ALTER TABLE `detil_penjualans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `detil_penjualans_penjualan_id_foreign` (`penjualan_id`),
  ADD KEY `detil_penjualans_produk_id_foreign` (`produk_id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `kategoris`
--
ALTER TABLE `kategoris`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `pelanggans`
--
ALTER TABLE `pelanggans`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `penjualans`
--
ALTER TABLE `penjualans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `penjualans_nomor_transaksi_unique` (`nomor_transaksi`),
  ADD KEY `penjualans_user_id_foreign` (`user_id`),
  ADD KEY `penjualans_pelanggan_id_foreign` (`pelanggan_id`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indeks untuk tabel `produks`
--
ALTER TABLE `produks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `produks_kode_produk_unique` (`kode_produk`),
  ADD KEY `produks_kategori_id_foreign` (`kategori_id`);

--
-- Indeks untuk tabel `stoks`
--
ALTER TABLE `stoks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stoks_produk_id_foreign` (`produk_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `detil_penjualans`
--
ALTER TABLE `detil_penjualans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kategoris`
--
ALTER TABLE `kategoris`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `pelanggans`
--
ALTER TABLE `pelanggans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `penjualans`
--
ALTER TABLE `penjualans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `produks`
--
ALTER TABLE `produks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `stoks`
--
ALTER TABLE `stoks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `detil_penjualans`
--
ALTER TABLE `detil_penjualans`
  ADD CONSTRAINT `detil_penjualans_penjualan_id_foreign` FOREIGN KEY (`penjualan_id`) REFERENCES `penjualans` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `detil_penjualans_produk_id_foreign` FOREIGN KEY (`produk_id`) REFERENCES `produks` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Ketidakleluasaan untuk tabel `penjualans`
--
ALTER TABLE `penjualans`
  ADD CONSTRAINT `penjualans_pelanggan_id_foreign` FOREIGN KEY (`pelanggan_id`) REFERENCES `pelanggans` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `penjualans_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Ketidakleluasaan untuk tabel `produks`
--
ALTER TABLE `produks`
  ADD CONSTRAINT `produks_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategoris` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

--
-- Ketidakleluasaan untuk tabel `stoks`
--
ALTER TABLE `stoks`
  ADD CONSTRAINT `stoks_produk_id_foreign` FOREIGN KEY (`produk_id`) REFERENCES `produks` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
