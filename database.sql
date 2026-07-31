-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 31 Jul 2026 pada 04.37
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
-- Database: `taskora`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `enrollment`
--

CREATE TABLE `enrollment` (
  `id_enrollment` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_matkul` int(11) NOT NULL,
  `semester` int(11) NOT NULL,
  `tahun_akademik` varchar(9) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `enrollment`
--

INSERT INTO `enrollment` (`id_enrollment`, `id_user`, `id_matkul`, `semester`, `tahun_akademik`) VALUES
(13, 1, 1, 2, '2025/2026'),
(4, 1, 2, 2, '2025/2026'),
(16, 1, 3, 2, '2025/2026'),
(11, 1, 4, 2, '2025/2026'),
(14, 1, 5, 2, '2025/2026'),
(12, 1, 6, 2, '2025/2026'),
(15, 1, 7, 2, '2025/2026'),
(17, 17, 1, 2, '2025/2026'),
(18, 17, 2, 2, '2025/2026'),
(19, 17, 3, 2, '2025/2026'),
(20, 17, 4, 2, '2025/2026'),
(21, 17, 5, 2, '2025/2026'),
(22, 17, 6, 2, '2025/2026'),
(23, 17, 7, 2, '2025/2026'),
(24, 18, 1, 2, '2025/2026'),
(25, 18, 2, 2, '2025/2026'),
(26, 18, 3, 2, '2025/2026'),
(27, 18, 4, 2, '2025/2026'),
(28, 18, 5, 2, '2025/2026'),
(29, 18, 6, 2, '2025/2026'),
(30, 18, 7, 2, '2025/2026');

-- --------------------------------------------------------

--
-- Struktur dari tabel `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `id_matkul` int(11) NOT NULL,
  `kode_matkul` varchar(10) NOT NULL,
  `nama_matkul` varchar(150) NOT NULL,
  `sks` int(11) NOT NULL,
  `semester` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `mata_kuliah`
--

INSERT INTO `mata_kuliah` (`id_matkul`, `kode_matkul`, `nama_matkul`, `sks`, `semester`) VALUES
(1, 'IF101', 'Algoritma Dan Struktur Data', 3, 2),
(2, 'IF102', 'Matematika Diskret', 3, 2),
(3, 'IF103', 'Logika Matematika', 3, 2),
(4, 'IF104', 'Analisis Perancangan Sistem', 3, 2),
(5, 'IF105', 'Aljabar Linear Elementer', 3, 2),
(6, 'IF106', 'KEWARGANEGARAAN', 2, 2),
(7, 'IF107', 'Teknologi informasi dan Kewirausahaan', 2, 2),
(13, 'IF108', 'KEMALIKUSALLEHAN', 1, 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `notifikasi`
--

CREATE TABLE `notifikasi` (
  `id_notif` int(11) NOT NULL,
  `id_tugas` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `tipe` enum('info','peringatan','kritis') NOT NULL,
  `pesan` text NOT NULL,
  `waktu_kirim` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(4) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `notifikasi`
--

INSERT INTO `notifikasi` (`id_notif`, `id_tugas`, `id_user`, `tipe`, `pesan`, `waktu_kirim`, `is_read`) VALUES
(1, 1, 1, 'kritis', 'Tugas demo deadline besok!', '2026-05-25 10:22:15', 1),
(64, 6, 1, 'peringatan', 'Tugas \'APSI\' deadline 3 hari lagi.', '2026-05-31 11:10:49', 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengampu`
--

CREATE TABLE `pengampu` (
  `id_pengampu` int(11) NOT NULL,
  `id_dosen` int(11) NOT NULL,
  `id_matkul` int(11) NOT NULL,
  `tahun_akademik` varchar(9) DEFAULT '2025/2026',
  `semester` enum('ganjil','genap') DEFAULT 'genap'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `pengampu`
--

INSERT INTO `pengampu` (`id_pengampu`, `id_dosen`, `id_matkul`, `tahun_akademik`, `semester`) VALUES
(4, 11, 1, '2025/2026', 'genap'),
(6, 15, 2, '2025/2026', 'genap'),
(7, 19, 4, '2025/2026', 'genap');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tugas`
--

CREATE TABLE `tugas` (
  `id_tugas` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_matkul` int(11) NOT NULL,
  `nama_tugas` varchar(200) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `deadline` datetime NOT NULL,
  `prioritas` enum('rendah','sedang','tinggi') DEFAULT 'sedang',
  `status` enum('belum_selesai','selesai') DEFAULT 'belum_selesai',
  `tanggal_selesai` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tugas`
--

INSERT INTO `tugas` (`id_tugas`, `id_user`, `id_matkul`, `nama_tugas`, `deskripsi`, `deadline`, `prioritas`, `status`, `tanggal_selesai`, `created_at`) VALUES
(1, 1, 4, 'APSI', 'TUGAS LAPORAN', '2026-06-03 05:00:00', 'tinggi', '', NULL, '2026-05-25 09:10:16'),
(2, 1, 4, 'membuat web', 'MEMBUAT WEB', '2026-06-03 05:00:00', 'tinggi', 'selesai', NULL, '2026-05-25 09:10:31'),
(3, 1, 1, 'Tugas 1', '', '2026-06-10 23:59:00', 'sedang', '', NULL, '2026-05-29 11:48:30'),
(5, 1, 1, 'laporan apsi', 'jangan lupa laporan nya selesaikan', '2026-06-03 08:00:00', 'tinggi', 'selesai', NULL, '2026-05-31 09:29:08'),
(6, 1, 1, 'APSI', '', '2026-06-03 16:42:00', 'sedang', 'selesai', NULL, '2026-05-31 09:42:54'),
(18, 14, 1, 'UTS ALGORITMA', 'belajar uts', '2026-06-02 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-05-31 12:12:08'),
(19, 14, 3, 'Tugas latihan', '', '2026-05-28 19:17:00', 'sedang', 'selesai', NULL, '2026-05-31 12:18:02'),
(20, 14, 5, 'uts kemarin', 'uts kemarin yang belum selesai', '2026-06-02 10:30:00', 'sedang', 'belum_selesai', NULL, '2026-05-31 12:19:27'),
(21, 14, 4, 'membuat web', '', '2026-06-03 08:00:00', 'sedang', 'belum_selesai', NULL, '2026-05-31 12:20:15'),
(22, 14, 2, 'tugas yang blm dikirim', '2 kali pertemuan', '2026-06-04 10:30:00', 'sedang', 'belum_selesai', NULL, '2026-05-31 12:21:04'),
(23, 1, 1, 'laporan bab 1-5', '', '2026-07-01 08:00:00', 'tinggi', 'belum_selesai', NULL, '2026-06-05 00:55:35'),
(24, 14, 1, 'laporan bab 1-5', '', '2026-07-01 08:00:00', 'tinggi', 'belum_selesai', NULL, '2026-06-05 00:55:35'),
(25, 1, 4, 'presentasi', 'presentasikan hasil tugas yang telah dikerjakan selama ini', '2026-07-01 18:00:00', 'tinggi', 'belum_selesai', NULL, '2026-06-26 11:00:37'),
(26, 14, 4, 'presentasi', 'presentasikan hasil tugas yang telah dikerjakan selama ini', '2026-07-01 18:00:00', 'tinggi', 'belum_selesai', NULL, '2026-06-26 11:00:37'),
(27, 1, 5, 'ppt tugas vektor', 'membuat ppt bertema vektor', '2026-07-01 23:59:00', 'sedang', 'belum_selesai', NULL, '2026-06-26 11:43:05'),
(28, 1, 3, 'jurnal DNF', 'membuat jurnal', '2026-06-12 23:59:00', 'tinggi', 'selesai', NULL, '2026-06-26 11:46:21'),
(29, 14, 2, 'tugas membuat video pembelajar', 'Project UTS : \nBuatlah Video Presentasi Pembelajaran dengan ketentuan : \n1. Tugas dikerjakan perkelompok (maksimal 3 orang perkelompok) \n2. Materi yang di sampaikan adalah materi yang telah di ajarkan ditambah materi reduksi dan induksi matematika \n3. Pilih salah satu materi saja \n4. Project Wajib di Upload ke medsos, pilih salah satu, boleh YouTube, tik tok, atau lainnya, \n5. Tidak ada durasi maksimal untuk videonya, \n6. Video maksimal diupload tanggal 23 Juni 2026, tidak ada pengumpulan tugas, hanya di upload, \n7. Boleh di buat menggunakan aplikasi apa saja,\n8. Tidak boleh ada materi yang sama antar kelompok, tapi boleh temanya sama, \n9. Setiap kelas wajib me listkan kelompok dan anggota nya, juga materi yang akan di buat, kemudian akan di setujui oleh dosen,\n\nPenilaian :\n1. Jumlah Views\n2. Konten materi, seberapa jelas dan bagus videonya', '2026-06-23 11:59:00', 'sedang', 'belum_selesai', NULL, '2026-06-28 04:50:14'),
(30, 14, 2, 'tugas membuat video pembelajar', 'Project UTS : \nBuatlah Video Presentasi Pembelajaran dengan ketentuan : \n1. Tugas dikerjakan perkelompok (maksimal 3 orang perkelompok) \n2. Materi yang di sampaikan adalah materi yang telah di ajarkan ditambah materi reduksi dan induksi matematika \n3. Pilih salah satu materi saja \n4. Project Wajib di Upload ke medsos, pilih salah satu, boleh YouTube, tik tok, atau lainnya, \n5. Tidak ada durasi maksimal untuk videonya, \n6. Video maksimal diupload tanggal 23 Juni 2026, tidak ada pengumpulan tugas, hanya di upload, \n7. Boleh di buat menggunakan aplikasi apa saja,\n8. Tidak boleh ada materi yang sama antar kelompok, tapi boleh temanya sama, \n9. Setiap kelas wajib me listkan kelompok dan anggota nya, juga materi yang akan di buat, kemudian akan di setujui oleh dosen,\n\nPenilaian :\n1. Jumlah Views\n2. Konten materi, seberapa jelas dan bagus videonya', '2026-06-23 11:59:00', 'sedang', 'belum_selesai', NULL, '2026-06-28 04:50:21'),
(32, 1, 1, 'Tugas harian', 'mengerjakan soal algoritma searcing', '2026-07-01 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 06:17:22'),
(33, 14, 1, 'Tugas harian', 'mengerjakan soal algoritma searcing', '2026-07-01 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 06:17:22'),
(34, 1, 1, 'Tugas harian', 'algoritma searcing', '2026-07-01 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 06:18:30'),
(35, 14, 1, 'Tugas harian', 'algoritma searcing', '2026-07-01 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 06:18:30'),
(36, 1, 1, 'Tugas harian', 'rugas algoritma searcing', '2026-07-01 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 06:51:24'),
(38, 1, 2, 'tugas matematika diskret harian', 'tugas harian', '2026-07-02 23:59:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 07:41:38'),
(39, 1, 2, 'Tugas harian', 'membuat tugas harian', '2026-07-08 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 08:12:10'),
(40, 17, 2, 'Tugas harian', 'membuat tugas harian', '2026-07-08 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 08:12:10'),
(41, 18, 2, 'Tugas harian', 'membuat tugas harian', '2026-07-08 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 08:12:10'),
(42, 1, 2, 'Tugas harian', 'membuat tugas harian', '2026-07-08 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 08:12:12'),
(43, 17, 2, 'Tugas harian', 'membuat tugas harian', '2026-07-08 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 08:12:12'),
(44, 18, 2, 'Tugas harian', 'membuat tugas harian', '2026-07-08 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 08:12:12'),
(45, 1, 2, 'Tugas harian', 'membuat tugas harian', '2026-07-08 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 08:12:14'),
(46, 17, 2, 'Tugas harian', 'membuat tugas harian', '2026-07-08 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 08:12:14'),
(47, 18, 2, 'Tugas harian', 'membuat tugas harian', '2026-07-08 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 08:12:14'),
(48, 1, 2, 'Tugas harian', 'membuat tugas harian', '2026-07-08 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 08:12:15'),
(49, 17, 2, 'Tugas harian', 'membuat tugas harian', '2026-07-08 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 08:12:15'),
(50, 18, 2, 'Tugas harian', 'membuat tugas harian', '2026-07-08 10:00:00', 'sedang', 'belum_selesai', NULL, '2026-06-30 08:12:15'),
(51, 1, 2, 'tugas ppt', 'membuat ppt vektor', '2026-07-08 23:59:00', 'tinggi', 'belum_selesai', NULL, '2026-07-01 02:57:41');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('mahasiswa','dosen','admin') DEFAULT 'mahasiswa',
  `nim_nip` varchar(20) DEFAULT NULL,
  `is_active` tinyint(4) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id_user`, `nama`, `email`, `password`, `role`, `nim_nip`, `is_active`, `created_at`) VALUES
(1, 'Farah idariani', 'mahasiswa@taskora.com', '$2y$10$.sdkDeDGWLbjGXuqy10r9.emIeUXDXQPBjc2qgo1Zswfxs/j1DGN2', 'mahasiswa', '250170158', 1, '2026-05-20 08:39:46'),
(11, 'Dosen Pengajar', 'dosen@taskora.com', '$2y$10$emDNrZLXnHAJVVaeBzgLsONwh5owRGtaSz1sS8pagvfdzTd3wJUt6', 'dosen', '98765', 1, '2026-05-26 01:31:17'),
(12, 'Admin Taskora', 'admin@taskora.com', '$2y$10$emDNrZLXnHAJVVaeBzgLsONwh5owRGtaSz1sS8pagvfdzTd3wJUt6', 'admin', '00000', 1, '2026-05-26 01:31:17'),
(13, 'Setya Lengkara', 'kara@taskora.com', '$2y$10$4QwmUUpLbOP/M/IN2cGuue2Nk/KumDfXvnVIX8BoKmQJ0at4Ni7NS', 'mahasiswa', '250110111', 1, '2026-05-29 11:46:33'),
(14, 'Andika Sastra Gutama', 'sastra@taskora.com', '$2y$10$4QwmUUpLbOP/M/IN2cGuue2Nk/KumDfXvnVIX8BoKmQJ0at4Ni7NS', 'mahasiswa', '250606000', 1, '2026-05-29 11:46:33'),
(15, 'Dr. Siti Aminah', 'siti@taskora.com', '$2y$10$4QwmUUpLbOP/M/IN2cGuue2Nk/KumDfXvnVIX8BoKmQJ0at4Ni7NS', 'dosen', '98766', 1, '2026-05-29 11:46:33'),
(16, 'Prof. Bambang', 'bambang@taskora.com', '$2y$10$4QwmUUpLbOP/M/IN2cGuue2Nk/KumDfXvnVIX8BoKmQJ0at4Ni7NS', 'dosen', '98767', 1, '2026-05-29 11:46:33'),
(17, 'Zahwa assarirah sitorus', 'zahwa@taskora.com', '$2y$10$mGO/pLlyRZhFbP0qIyCgcOivN5q/VlNIH3HGrd7Y7pGqzEqw8lnPO', 'mahasiswa', '250170160', 1, '2026-05-31 14:16:19'),
(18, 'Husna mailany', 'husna@taskora.com', '$2y$10$5ee2qO9I27L.1xebPcSit.twH6eevjKO/Y.lc4fypOoQ12ZDo03FS', 'mahasiswa', '250170178', 1, '2026-06-05 01:27:50'),
(19, 'Safwandi S.T M.KOM', 'Safwandi@taskora.com', '$2y$10$hA0u233FwWNmpbEk5rMY/uZDxONKgHghHhDaXMkVQ2gIQHa/v9daS', 'dosen', '98765000000', 1, '2026-06-26 10:54:55'),
(20, 'felsy amalia manik', 'felsy@taskora.com', '$2y$10$zrv8w.CBgv4YjNJrGUGhueyM7j0KBhG00utgJ9cS2.YhqRg.SZ6G6', 'mahasiswa', '250170173', 1, '2026-06-30 07:55:16');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `enrollment`
--
ALTER TABLE `enrollment`
  ADD PRIMARY KEY (`id_enrollment`),
  ADD UNIQUE KEY `unique_enrollment` (`id_user`,`id_matkul`,`semester`,`tahun_akademik`),
  ADD KEY `id_matkul` (`id_matkul`);

--
-- Indeks untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`id_matkul`),
  ADD UNIQUE KEY `kode_matkul` (`kode_matkul`);

--
-- Indeks untuk tabel `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD PRIMARY KEY (`id_notif`),
  ADD KEY `id_tugas` (`id_tugas`),
  ADD KEY `id_user` (`id_user`);

--
-- Indeks untuk tabel `pengampu`
--
ALTER TABLE `pengampu`
  ADD PRIMARY KEY (`id_pengampu`),
  ADD UNIQUE KEY `unik_dosen_matkul` (`id_dosen`,`id_matkul`,`tahun_akademik`,`semester`),
  ADD KEY `id_matkul` (`id_matkul`);

--
-- Indeks untuk tabel `tugas`
--
ALTER TABLE `tugas`
  ADD PRIMARY KEY (`id_tugas`),
  ADD KEY `id_user` (`id_user`),
  ADD KEY `id_matkul` (`id_matkul`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `enrollment`
--
ALTER TABLE `enrollment`
  MODIFY `id_enrollment` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT untuk tabel `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  MODIFY `id_matkul` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `notifikasi`
--
ALTER TABLE `notifikasi`
  MODIFY `id_notif` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

--
-- AUTO_INCREMENT untuk tabel `pengampu`
--
ALTER TABLE `pengampu`
  MODIFY `id_pengampu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `tugas`
--
ALTER TABLE `tugas`
  MODIFY `id_tugas` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `enrollment`
--
ALTER TABLE `enrollment`
  ADD CONSTRAINT `enrollment_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `enrollment_ibfk_2` FOREIGN KEY (`id_matkul`) REFERENCES `mata_kuliah` (`id_matkul`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD CONSTRAINT `notifikasi_ibfk_1` FOREIGN KEY (`id_tugas`) REFERENCES `tugas` (`id_tugas`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifikasi_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pengampu`
--
ALTER TABLE `pengampu`
  ADD CONSTRAINT `pengampu_ibfk_1` FOREIGN KEY (`id_dosen`) REFERENCES `users` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `pengampu_ibfk_2` FOREIGN KEY (`id_matkul`) REFERENCES `mata_kuliah` (`id_matkul`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tugas`
--
ALTER TABLE `tugas`
  ADD CONSTRAINT `tugas_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE,
  ADD CONSTRAINT `tugas_ibfk_2` FOREIGN KEY (`id_matkul`) REFERENCES `mata_kuliah` (`id_matkul`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
