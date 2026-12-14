-- =====================================================
-- database.sql  |  Aplikasi Presensi Absensi Siswa
-- Nama database : db_presensi_c  (sesuai config/koneksi.php)
-- Cara pakai    : phpMyAdmin > tab Import > pilih file ini > Go
-- =====================================================

CREATE DATABASE IF NOT EXISTS `db_presensi_c` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db_presensi_c`;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `pengajuan_izin`;
DROP TABLE IF EXISTS `presensi`;
DROP TABLE IF EXISTS `users`;
DROP TABLE IF EXISTS `tahun_ajaran`;
DROP TABLE IF EXISTS `kelas`;
SET FOREIGN_KEY_CHECKS = 1;

-- ---------- Tabel kelas ----------
CREATE TABLE `kelas` (
  `id_kelas`   INT(11) NOT NULL AUTO_INCREMENT,
  `nama_kelas` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_kelas`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- Tabel tahun_ajaran ----------
CREATE TABLE `tahun_ajaran` (
  `id_ta`      INT(11) NOT NULL AUTO_INCREMENT,
  `nama_tahun` VARCHAR(20) NOT NULL,
  `status`     ENUM('Aktif','Nonaktif') NOT NULL DEFAULT 'Nonaktif',
  PRIMARY KEY (`id_ta`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- Tabel users ----------
CREATE TABLE `users` (
  `id_user`      INT(11) NOT NULL AUTO_INCREMENT,
  `nama_lengkap` VARCHAR(100) NOT NULL,
  `username`     VARCHAR(50) NOT NULL,
  `password`     VARCHAR(255) NOT NULL,
  `role`         ENUM('admin','guru','siswa') NOT NULL,
  `id_kelas`     INT(11) DEFAULT NULL,
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `uk_username` (`username`),
  KEY `idx_users_kelas` (`id_kelas`),
  CONSTRAINT `fk_users_kelas` FOREIGN KEY (`id_kelas`) REFERENCES `kelas` (`id_kelas`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- Tabel presensi ----------
CREATE TABLE `presensi` (
  `id_presensi` INT(11) NOT NULL AUTO_INCREMENT,
  `id_siswa`    INT(11) NOT NULL,
  `id_ta`       INT(11) NOT NULL,
  `tanggal`     DATE NOT NULL,
  `status`      ENUM('Hadir','Sakit','Izin','Alpa') NOT NULL,
  PRIMARY KEY (`id_presensi`),
  KEY `idx_presensi_siswa` (`id_siswa`),
  KEY `idx_presensi_ta` (`id_ta`),
  CONSTRAINT `fk_presensi_siswa` FOREIGN KEY (`id_siswa`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_presensi_ta` FOREIGN KEY (`id_ta`) REFERENCES `tahun_ajaran` (`id_ta`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------- Tabel pengajuan_izin ----------
CREATE TABLE `pengajuan_izin` (
  `id_izin`         INT(11) NOT NULL AUTO_INCREMENT,
  `id_siswa`        INT(11) NOT NULL,
  `tanggal_izin`    DATE NOT NULL,
  `jenis`           ENUM('Sakit','Izin') NOT NULL,
  `keterangan`      TEXT NOT NULL,
  `bukti_foto`      VARCHAR(255) NOT NULL,
  `status_approval` ENUM('Pending','Disetujui','Ditolak') NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (`id_izin`),
  KEY `idx_izin_siswa` (`id_siswa`),
  CONSTRAINT `fk_izin_siswa` FOREIGN KEY (`id_siswa`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- =====================================================
-- DATA SAMPEL
-- Akun uji (username / password):
--   admin     / admin123      (Admin)
--   guru      / guru123       (Guru - XI PPLG 1)
--   walikelas / walikelas123  (Wali Kelas - XI PPLG 1)
--   siswa     / siswa123      (Siswa - XI PPLG 1)
--   raihan    / raihan123     (Siswa - XI PPLG 1)
--   rehan     / rehan123      (Siswa - XI PPLG 1)
-- Password di bawah disimpan dalam bentuk hash bcrypt (password_hash PHP).
-- =====================================================

INSERT INTO `kelas` (`id_kelas`, `nama_kelas`) VALUES
(1, 'XI PPLG 1'),
(2, 'XI PPLG 2');

INSERT INTO `tahun_ajaran` (`id_ta`, `nama_tahun`, `status`) VALUES
(1, '2026/2027', 'Aktif');

INSERT INTO `users` (`id_user`, `nama_lengkap`, `username`, `password`, `role`, `id_kelas`) VALUES
(1, 'Admin Kurikulum', 'admin', '$2y$10$l7x5k/xIRRtgk4MPbyTVV.BPChLrq8OktsGfrWdW3uy7LmD8OLXmW', 'admin', NULL),
(2, 'Budi Santoso, S.Kom', 'guru', '$2y$10$VNhJb6NtAif8Ol4wWST57.UnwFCqV3Spgt8LNQFJ2Sow/8pa.0et.', 'guru', 1),
(3, 'mam ari', 'walikelas', '$2y$10$UNFP1XqOp2.YSOZPOaWrYObHs9WE3QWgFYtTPuHfUSjVVJ2YOPS4a', 'guru', 1),
(4, 'Ahmad Siswa', 'siswa', '$2y$10$a8eDiXoPPzsJo7nK43p8Dubz47T4QLg1RrVB1/s6PtsWOvN5R8Plq', 'siswa', 1),
(5, 'rehan', 'rehan', '$2y$10$teXJ1yDQO4gXiYH/NX2N5e35h6KVFUqurbn9jeQwI/qz4laPcfpF6', 'siswa', 1),
(6, 'Muhammad Raihan Chalid', 'raihan', '$2y$10$nLVmmKbB/fP7ELxnIPlPFu0wr5xUYaW6kLkd.PIf3tzMYER6AGfhm', 'siswa', 1);

INSERT INTO `presensi` (`id_siswa`, `id_ta`, `tanggal`, `status`) VALUES
(4, 1, '2026-12-08', 'Hadir'),
(5, 1, '2026-12-08', 'Hadir'),
(6, 1, '2026-12-08', 'Hadir'),
(4, 1, '2026-12-09', 'Hadir'),
(5, 1, '2026-12-09', 'Sakit'),
(6, 1, '2026-12-09', 'Hadir'),
(4, 1, '2026-12-10', 'Hadir'),
(5, 1, '2026-12-10', 'Hadir'),
(6, 1, '2026-12-10', 'Alpa'),
(4, 1, '2026-12-11', 'Izin'),
(5, 1, '2026-12-11', 'Hadir'),
(6, 1, '2026-12-11', 'Hadir');

-- bukti_foto hanya nama contoh; tautan foto akan rusak kecuali berkas ada di assets/uploads/
INSERT INTO `pengajuan_izin` (`id_siswa`, `tanggal_izin`, `jenis`, `keterangan`, `bukti_foto`, `status_approval`) VALUES
(5, '2026-12-02', 'Izin', 'demam', 'contoh_bukti.jpg', 'Pending'),
(5, '2026-12-02', 'Sakit', 'demam', 'contoh_bukti.jpg', 'Pending'),
(6, '2026-12-14', 'Izin', 'push ml', 'contoh_bukti.jpg', 'Pending');
