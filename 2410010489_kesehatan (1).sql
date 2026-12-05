-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 03 Des 2026 pada 05.08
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
-- Database: `2410010489_kesehatan`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_anak`
--

CREATE TABLE `tbl_anak` (
  `id_anak` int(11) NOT NULL,
  `nik_anak` varchar(20) DEFAULT NULL,
  `nm_anak` varchar(100) NOT NULL,
  `id_jk` int(11) DEFAULT NULL,
  `tempat_lahir` varchar(50) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `bb_lahir` decimal(5,2) DEFAULT NULL,
  `panjang_lahir` decimal(5,2) DEFAULT NULL,
  `id_ortu` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_anak`
--

INSERT INTO `tbl_anak` (`id_anak`, `nik_anak`, `nm_anak`, `id_jk`, `tempat_lahir`, `tgl_lahir`, `bb_lahir`, `panjang_lahir`, `id_ortu`) VALUES
(1, '6371011203240001', 'Rafi Ahmad Pratama', 1, 'Banjarmasin', '2024-03-12', 3.10, 49.00, 1),
(2, '6371016205220002', 'Salsabila Nur', 2, 'Banjarmasin', '2022-05-09', 3.20, 49.00, 1),
(3, '6371012107240003', 'Nadia Putri Lestari', 2, 'Martapura', '2024-07-21', 2.90, 48.00, 2),
(4, '6371010511230004', 'Kevin Saputra', 1, 'Banjarbaru', '2023-11-05', 3.40, 50.00, 3),
(5, '6371015801250005', 'Alya Zahra', 2, 'Barabai', '2025-01-18', 3.00, 48.50, 4),
(6, '6371013009240006', 'Dimas Aditya', 1, 'Banjarmasin', '2024-09-30', 3.30, 50.00, 5);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_imunisasi`
--

CREATE TABLE `tbl_imunisasi` (
  `id_imunisasi` int(11) NOT NULL,
  `nm_imunisasi` varchar(100) NOT NULL,
  `bln_imunisasi` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_imunisasi`
--

INSERT INTO `tbl_imunisasi` (`id_imunisasi`, `nm_imunisasi`, `bln_imunisasi`) VALUES
(1, 'HB-0', '0 bulan'),
(2, 'BCG', '1 bulan'),
(3, 'Polio 1', '1 bulan'),
(4, 'DPT-HB-Hib 1', '2 bulan'),
(5, 'Polio 2', '2 bulan'),
(6, 'DPT-HB-Hib 2', '3 bulan'),
(7, 'Polio 3', '3 bulan'),
(8, 'DPT-HB-Hib 3', '4 bulan'),
(9, 'Campak / MR', '9 bulan'),
(10, 'DPT-HB-Hib Lanjutan', '18 bulan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_jeniskelamin`
--

CREATE TABLE `tbl_jeniskelamin` (
  `id_jk` int(11) NOT NULL,
  `nm_jk` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_jeniskelamin`
--

INSERT INTO `tbl_jeniskelamin` (`id_jk`, `nm_jk`) VALUES
(1, 'Laki-laki'),
(2, 'Perempuan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_ortu`
--

CREATE TABLE `tbl_ortu` (
  `id_ortu` int(11) NOT NULL,
  `nik_ibu` varchar(20) DEFAULT NULL,
  `nama_ibu` varchar(100) DEFAULT NULL,
  `nama_ayah` varchar(100) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `id_pekerjaan` int(11) DEFAULT NULL,
  `no_telepon` varchar(20) DEFAULT NULL,
  `tmp_lahir` varchar(50) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `tgl_daftar` date DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `id_pos` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_ortu`
--

INSERT INTO `tbl_ortu` (`id_ortu`, `nik_ibu`, `nama_ibu`, `nama_ayah`, `alamat`, `id_pekerjaan`, `no_telepon`, `tmp_lahir`, `tgl_lahir`, `tgl_daftar`, `username`, `password`, `id_pos`) VALUES
(1, '6371014501900001', 'Siti Aminah', 'Ahmad Fauzi', 'Jl. Melati No. 12, RT 01 RW 02', 1, '081311110001', 'Banjarmasin', '1990-05-05', '2024-03-15', 'sitiaminah', '6c7965183d28e64754302e7764f4f12a', 1),
(2, '6371015602920002', 'Rina Marlina', 'Budi Santoso', 'Jl. Mawar No. 7, RT 03 RW 01', 4, '081311110002', 'Martapura', '1992-02-16', '2024-07-25', 'rinamarlina', '6c7965183d28e64754302e7764f4f12a', 2),
(3, '6371016703880003', 'Dewi Lestari', 'Joko Prasetyo', 'Jl. Anggrek No. 3, RT 02 RW 04', 3, '081311110003', 'Banjarbaru', '1988-03-27', '2023-11-10', 'dewilestari', '6c7965183d28e64754302e7764f4f12a', 3),
(4, '6371017804950004', 'Nurul Hidayah', 'Rahmat Hidayat', 'Jl. Melati No. 20, RT 02 RW 02', 1, '081311110004', 'Barabai', '1995-04-08', '2025-01-20', 'nurulhidayah', '6c7965183d28e64754302e7764f4f12a', 1),
(5, '6371018905930005', 'Ayu Wulandari', 'Eko Nugroho', 'Jl. Mawar No. 15, RT 04 RW 01', 5, '081311110005', 'Banjarmasin', '1993-05-19', '2024-10-05', 'ayuwulandari', '6c7965183d28e64754302e7764f4f12a', 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_pekerjaan`
--

CREATE TABLE `tbl_pekerjaan` (
  `id_pekerjaan` int(11) NOT NULL,
  `nm_pekerjaan` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_pekerjaan`
--

INSERT INTO `tbl_pekerjaan` (`id_pekerjaan`, `nm_pekerjaan`) VALUES
(1, 'Ibu Rumah Tangga'),
(2, 'Petani'),
(3, 'Pedagang'),
(4, 'Guru'),
(5, 'Karyawan Swasta'),
(6, 'PNS');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_pengumuman`
--

CREATE TABLE `tbl_pengumuman` (
  `id_pengumuman` int(11) NOT NULL,
  `isi` text NOT NULL,
  `tgl_terbit` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_pengumuman`
--

INSERT INTO `tbl_pengumuman` (`id_pengumuman`, `isi`, `tgl_terbit`) VALUES
(1, 'Kegiatan posyandu bulan ini dilaksanakan setiap hari Rabu pukul 08.00 WITA di masing-masing posyandu.', '2025-09-01'),
(2, 'Imunisasi campak dan MR untuk balita usia 9 bulan tersedia gratis. Harap membawa buku KIA.', '2025-09-05'),
(3, 'Pemberian vitamin A untuk balita dilaksanakan pada bulan Agustus dan Februari.', '2025-09-10');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_pertumbuhan`
--

CREATE TABLE `tbl_pertumbuhan` (
  `id_tumbuh` int(11) NOT NULL,
  `id_anak` int(11) NOT NULL,
  `tgl_timbang` date DEFAULT NULL,
  `berat_badan` decimal(5,2) DEFAULT NULL,
  `tinggi_badan` decimal(5,2) DEFAULT NULL,
  `tgl_kembali` date DEFAULT NULL,
  `id_imunisasi` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_pertumbuhan`
--

INSERT INTO `tbl_pertumbuhan` (`id_tumbuh`, `id_anak`, `tgl_timbang`, `berat_badan`, `tinggi_badan`, `tgl_kembali`, `id_imunisasi`) VALUES
(1, 1, '2024-04-12', 4.20, 54.00, '2024-05-12', 2),
(2, 1, '2024-05-12', 5.10, 57.50, '2024-06-12', 4),
(3, 1, '2024-06-12', 5.90, 60.50, '2024-07-12', 6),
(4, 3, '2024-08-21', 3.80, 51.50, '2024-09-21', 2),
(5, 3, '2024-09-21', 4.60, 55.00, '2024-10-21', 4),
(6, 4, '2024-11-05', 9.10, 72.00, '2024-12-05', 9),
(7, 4, '2025-05-05', 10.20, 78.00, '2025-06-05', 10),
(8, 5, '2025-02-18', 3.90, 52.00, '2025-03-18', 2),
(9, 5, '2025-03-18', 4.70, 55.50, '2025-04-18', 4),
(10, 6, '2024-10-30', 4.10, 53.00, '2024-11-30', 2),
(11, 6, '2024-11-30', 5.00, 57.00, '2024-12-30', 4),
(12, 2, '2025-05-09', 13.50, 92.00, '2025-06-09', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_pesan`
--

CREATE TABLE `tbl_pesan` (
  `id_pesan` int(11) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `isi_pesan` text DEFAULT NULL,
  `waktu_kirim` datetime DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_pesan`
--

INSERT INTO `tbl_pesan` (`id_pesan`, `no_hp`, `isi_pesan`, `waktu_kirim`, `status`) VALUES
(1, '081311110001', 'Pengingat: jadwal imunisasi Rafi tanggal 12 Juli 2024 di Posyandu Melati.', '2024-07-10 08:00:00', 'Terkirim'),
(2, '081311110002', 'Pengingat: jadwal penimbangan Nadia tanggal 21 Oktober 2024 di Posyandu Mawar.', '2024-10-19 08:00:00', 'Terkirim'),
(3, '081311110003', 'Pengingat: jadwal imunisasi lanjutan Kevin tanggal 5 Juni 2025.', '2025-06-03 08:00:00', 'Terkirim'),
(4, '081311110004', 'Pengingat: jadwal penimbangan Alya bulan ini di Posyandu Melati.', '2025-04-16 08:00:00', 'Gagal');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_posyandu`
--

CREATE TABLE `tbl_posyandu` (
  `id_pos` int(11) NOT NULL,
  `nm_posyandu` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL,
  `foto_posyandu` varchar(255) DEFAULT NULL,
  `penanggungjawab` varchar(100) DEFAULT NULL,
  `no_telp` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_posyandu`
--

INSERT INTO `tbl_posyandu` (`id_pos`, `nm_posyandu`, `alamat`, `foto_posyandu`, `penanggungjawab`, `no_telp`) VALUES
(1, 'Posyandu Melati', 'Jl. Melati No. 10, RT 01 RW 02', 'melati.jpg', 'Ibu Sri Wahyuni', '081234567801'),
(2, 'Posyandu Mawar', 'Jl. Mawar No. 5, RT 03 RW 01', 'mawar.jpg', 'Ibu Fatimah', '081234567802'),
(3, 'Posyandu Anggrek', 'Jl. Anggrek No. 22, RT 02 RW 04', 'anggrek.jpg', 'Ibu Rahmawati', '081234567803');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tbl_user`
--

CREATE TABLE `tbl_user` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `level_user` int(11) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `nm_lengkap` varchar(100) DEFAULT NULL,
  `nip` varchar(30) DEFAULT NULL,
  `w_daftar` datetime DEFAULT NULL,
  `w_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tbl_user`
--

INSERT INTO `tbl_user` (`id_user`, `username`, `password`, `level_user`, `email`, `nm_lengkap`, `nip`, `w_daftar`, `w_login`) VALUES
(1, 'admin', '0192023a7bbd73250516f069df18b500', 1, 'admin@posyandu.test', 'Administrator Sistem', '198001012005011001', '2025-01-05 08:00:00', '2025-09-20 07:45:00'),
(2, 'kader1', '88f6a6ed7283ea5be22643709098edbe', 2, 'kader1@posyandu.test', 'Sri Wahyuni', '198505102010012002', '2025-01-06 09:00:00', '2025-09-19 08:10:00'),
(3, 'bidan1', '4f0220f0880bd0e7494bcbac0538fd27', 3, 'bidan1@posyandu.test', 'Dewi Kartika, Amd.Keb', '199003152014022003', '2025-01-06 09:30:00', '2025-09-18 09:00:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `no_lvl` int(11) NOT NULL,
  `n_lv` varchar(50) DEFAULT NULL,
  `level_user` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`no_lvl`, `n_lv`, `level_user`) VALUES
(1, 'ADM', 'Administrator'),
(2, 'KDR', 'Kader Posyandu'),
(3, 'BDN', 'Bidan'),
(4, 'ADM', 'Administrator');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tbl_anak`
--
ALTER TABLE `tbl_anak`
  ADD PRIMARY KEY (`id_anak`),
  ADD KEY `fk_anak_jk` (`id_jk`),
  ADD KEY `fk_anak_ortu` (`id_ortu`);

--
-- Indeks untuk tabel `tbl_imunisasi`
--
ALTER TABLE `tbl_imunisasi`
  ADD PRIMARY KEY (`id_imunisasi`);

--
-- Indeks untuk tabel `tbl_jeniskelamin`
--
ALTER TABLE `tbl_jeniskelamin`
  ADD PRIMARY KEY (`id_jk`);

--
-- Indeks untuk tabel `tbl_ortu`
--
ALTER TABLE `tbl_ortu`
  ADD PRIMARY KEY (`id_ortu`),
  ADD KEY `fk_ortu_pekerjaan` (`id_pekerjaan`),
  ADD KEY `fk_ortu_posyandu` (`id_pos`);

--
-- Indeks untuk tabel `tbl_pekerjaan`
--
ALTER TABLE `tbl_pekerjaan`
  ADD PRIMARY KEY (`id_pekerjaan`);

--
-- Indeks untuk tabel `tbl_pengumuman`
--
ALTER TABLE `tbl_pengumuman`
  ADD PRIMARY KEY (`id_pengumuman`);

--
-- Indeks untuk tabel `tbl_pertumbuhan`
--
ALTER TABLE `tbl_pertumbuhan`
  ADD PRIMARY KEY (`id_tumbuh`),
  ADD KEY `fk_tumbuh_anak` (`id_anak`),
  ADD KEY `fk_tumbuh_imunisasi` (`id_imunisasi`);

--
-- Indeks untuk tabel `tbl_pesan`
--
ALTER TABLE `tbl_pesan`
  ADD PRIMARY KEY (`id_pesan`);

--
-- Indeks untuk tabel `tbl_posyandu`
--
ALTER TABLE `tbl_posyandu`
  ADD PRIMARY KEY (`id_pos`);

--
-- Indeks untuk tabel `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD PRIMARY KEY (`id_user`),
  ADD KEY `fk_user_level` (`level_user`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`no_lvl`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tbl_anak`
--
ALTER TABLE `tbl_anak`
  MODIFY `id_anak` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `tbl_imunisasi`
--
ALTER TABLE `tbl_imunisasi`
  MODIFY `id_imunisasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `tbl_jeniskelamin`
--
ALTER TABLE `tbl_jeniskelamin`
  MODIFY `id_jk` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `tbl_ortu`
--
ALTER TABLE `tbl_ortu`
  MODIFY `id_ortu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `tbl_pekerjaan`
--
ALTER TABLE `tbl_pekerjaan`
  MODIFY `id_pekerjaan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `tbl_pengumuman`
--
ALTER TABLE `tbl_pengumuman`
  MODIFY `id_pengumuman` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `tbl_pertumbuhan`
--
ALTER TABLE `tbl_pertumbuhan`
  MODIFY `id_tumbuh` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `tbl_pesan`
--
ALTER TABLE `tbl_pesan`
  MODIFY `id_pesan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `tbl_posyandu`
--
ALTER TABLE `tbl_posyandu`
  MODIFY `id_pos` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `tbl_user`
--
ALTER TABLE `tbl_user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `user`
--
ALTER TABLE `user`
  MODIFY `no_lvl` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `tbl_anak`
--
ALTER TABLE `tbl_anak`
  ADD CONSTRAINT `fk_anak_jk` FOREIGN KEY (`id_jk`) REFERENCES `tbl_jeniskelamin` (`id_jk`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_anak_ortu` FOREIGN KEY (`id_ortu`) REFERENCES `tbl_ortu` (`id_ortu`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tbl_ortu`
--
ALTER TABLE `tbl_ortu`
  ADD CONSTRAINT `fk_ortu_pekerjaan` FOREIGN KEY (`id_pekerjaan`) REFERENCES `tbl_pekerjaan` (`id_pekerjaan`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_ortu_posyandu` FOREIGN KEY (`id_pos`) REFERENCES `tbl_posyandu` (`id_pos`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tbl_pertumbuhan`
--
ALTER TABLE `tbl_pertumbuhan`
  ADD CONSTRAINT `fk_tumbuh_anak` FOREIGN KEY (`id_anak`) REFERENCES `tbl_anak` (`id_anak`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tumbuh_imunisasi` FOREIGN KEY (`id_imunisasi`) REFERENCES `tbl_imunisasi` (`id_imunisasi`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Ketidakleluasaan untuk tabel `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD CONSTRAINT `fk_user_level` FOREIGN KEY (`level_user`) REFERENCES `user` (`no_lvl`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
