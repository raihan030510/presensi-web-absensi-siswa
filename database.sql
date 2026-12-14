CREATE DATABASE IF NOT EXISTS `db_presensi_c` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db_presensi_c`;

CREATE TABLE IF NOT EXISTS `kelas` (
  `id_kelas`   INT(11) NOT NULL AUTO_INCREMENT,
  `nama_kelas` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`id_kelas`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tahun_ajaran` (
  `id_ta`      INT(11) NOT NULL AUTO_INCREMENT,
  `nama_tahun` VARCHAR(20) DEFAULT NULL,
  `status`     VARCHAR(20) NOT NULL DEFAULT 'Nonaktif',
  PRIMARY KEY (`id_ta`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `users` (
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

CREATE TABLE IF NOT EXISTS `presensi` (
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

CREATE TABLE IF NOT EXISTS `pengajuan_izin` (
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

-- ---------- DATA SAMPEL (hanya ditambahkan jika belum ada) ----------
-- Akun uji (username / password) yang akan dibuat jika belum ada:
--   admin / admin123, guru / guru123, walikelas / walikelas123,
--   siswa / siswa123, rehan / rehan123, raihan / raihan123

INSERT INTO `kelas` (`nama_kelas`)
SELECT 'XI PPLG 1' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `kelas` WHERE `nama_kelas`='XI PPLG 1');
INSERT INTO `kelas` (`nama_kelas`)
SELECT 'XI PPLG 2' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `kelas` WHERE `nama_kelas`='XI PPLG 2');

INSERT INTO `tahun_ajaran` (`status`)
SELECT 'Aktif' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `tahun_ajaran` WHERE `status`='Aktif');

INSERT INTO `users` (`nama_lengkap`,`username`,`password`,`role`,`id_kelas`)
SELECT 'Admin Kurikulum','admin','$2y$10$l7x5k/xIRRtgk4MPbyTVV.BPChLrq8OktsGfrWdW3uy7LmD8OLXmW','admin',NULL FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `users` WHERE `username`='admin');

INSERT INTO `users` (`nama_lengkap`,`username`,`password`,`role`,`id_kelas`)
SELECT 'Budi Santoso, S.Kom','guru','$2y$10$VNhJb6NtAif8Ol4wWST57.UnwFCqV3Spgt8LNQFJ2Sow/8pa.0et.','guru',(SELECT id_kelas FROM kelas WHERE nama_kelas='XI PPLG 1' LIMIT 1) FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `users` WHERE `username`='guru');

INSERT INTO `users` (`nama_lengkap`,`username`,`password`,`role`,`id_kelas`)
SELECT 'mam ari','walikelas','$2y$10$UNFP1XqOp2.YSOZPOaWrYObHs9WE3QWgFYtTPuHfUSjVVJ2YOPS4a','guru',(SELECT id_kelas FROM kelas WHERE nama_kelas='XI PPLG 1' LIMIT 1) FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `users` WHERE `username`='walikelas');

INSERT INTO `users` (`nama_lengkap`,`username`,`password`,`role`,`id_kelas`)
SELECT 'Ahmad Siswa','siswa','$2y$10$a8eDiXoPPzsJo7nK43p8Dubz47T4QLg1RrVB1/s6PtsWOvN5R8Plq','siswa',(SELECT id_kelas FROM kelas WHERE nama_kelas='XI PPLG 1' LIMIT 1) FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `users` WHERE `username`='siswa');

INSERT INTO `users` (`nama_lengkap`,`username`,`password`,`role`,`id_kelas`)
SELECT 'rehan','rehan','$2y$10$teXJ1yDQO4gXiYH/NX2N5e35h6KVFUqurbn9jeQwI/qz4laPcfpF6','siswa',(SELECT id_kelas FROM kelas WHERE nama_kelas='XI PPLG 1' LIMIT 1) FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `users` WHERE `username`='rehan');

INSERT INTO `users` (`nama_lengkap`,`username`,`password`,`role`,`id_kelas`)
SELECT 'Muhammad Raihan Chalid','raihan','$2y$10$nLVmmKbB/fP7ELxnIPlPFu0wr5xUYaW6kLkd.PIf3tzMYER6AGfhm','siswa',(SELECT id_kelas FROM kelas WHERE nama_kelas='XI PPLG 1' LIMIT 1) FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `users` WHERE `username`='raihan');

INSERT INTO `presensi` (`id_siswa`,`id_ta`,`tanggal`,`status`)
SELECT us.id_user,(SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1),'2026-12-08','Hadir' FROM `users` us
WHERE us.username='siswa' AND NOT EXISTS (SELECT 1 FROM `presensi` p WHERE p.id_siswa=us.id_user AND p.tanggal='2026-12-08');

INSERT INTO `presensi` (`id_siswa`,`id_ta`,`tanggal`,`status`)
SELECT us.id_user,(SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1),'2026-12-08','Hadir' FROM `users` us
WHERE us.username='rehan' AND NOT EXISTS (SELECT 1 FROM `presensi` p WHERE p.id_siswa=us.id_user AND p.tanggal='2026-12-08');

INSERT INTO `presensi` (`id_siswa`,`id_ta`,`tanggal`,`status`)
SELECT us.id_user,(SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1),'2026-12-08','Hadir' FROM `users` us
WHERE us.username='raihan' AND NOT EXISTS (SELECT 1 FROM `presensi` p WHERE p.id_siswa=us.id_user AND p.tanggal='2026-12-08');

INSERT INTO `presensi` (`id_siswa`,`id_ta`,`tanggal`,`status`)
SELECT us.id_user,(SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1),'2026-12-09','Hadir' FROM `users` us
WHERE us.username='siswa' AND NOT EXISTS (SELECT 1 FROM `presensi` p WHERE p.id_siswa=us.id_user AND p.tanggal='2026-12-09');

INSERT INTO `presensi` (`id_siswa`,`id_ta`,`tanggal`,`status`)
SELECT us.id_user,(SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1),'2026-12-09','Sakit' FROM `users` us
WHERE us.username='rehan' AND NOT EXISTS (SELECT 1 FROM `presensi` p WHERE p.id_siswa=us.id_user AND p.tanggal='2026-12-09');

INSERT INTO `presensi` (`id_siswa`,`id_ta`,`tanggal`,`status`)
SELECT us.id_user,(SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1),'2026-12-09','Hadir' FROM `users` us
WHERE us.username='raihan' AND NOT EXISTS (SELECT 1 FROM `presensi` p WHERE p.id_siswa=us.id_user AND p.tanggal='2026-12-09');

INSERT INTO `presensi` (`id_siswa`,`id_ta`,`tanggal`,`status`)
SELECT us.id_user,(SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1),'2026-12-10','Hadir' FROM `users` us
WHERE us.username='siswa' AND NOT EXISTS (SELECT 1 FROM `presensi` p WHERE p.id_siswa=us.id_user AND p.tanggal='2026-12-10');

INSERT INTO `presensi` (`id_siswa`,`id_ta`,`tanggal`,`status`)
SELECT us.id_user,(SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1),'2026-12-10','Hadir' FROM `users` us
WHERE us.username='rehan' AND NOT EXISTS (SELECT 1 FROM `presensi` p WHERE p.id_siswa=us.id_user AND p.tanggal='2026-12-10');

INSERT INTO `presensi` (`id_siswa`,`id_ta`,`tanggal`,`status`)
SELECT us.id_user,(SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1),'2026-12-10','Alpa' FROM `users` us
WHERE us.username='raihan' AND NOT EXISTS (SELECT 1 FROM `presensi` p WHERE p.id_siswa=us.id_user AND p.tanggal='2026-12-10');

INSERT INTO `presensi` (`id_siswa`,`id_ta`,`tanggal`,`status`)
SELECT us.id_user,(SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1),'2026-12-11','Izin' FROM `users` us
WHERE us.username='siswa' AND NOT EXISTS (SELECT 1 FROM `presensi` p WHERE p.id_siswa=us.id_user AND p.tanggal='2026-12-11');

INSERT INTO `presensi` (`id_siswa`,`id_ta`,`tanggal`,`status`)
SELECT us.id_user,(SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1),'2026-12-11','Hadir' FROM `users` us
WHERE us.username='rehan' AND NOT EXISTS (SELECT 1 FROM `presensi` p WHERE p.id_siswa=us.id_user AND p.tanggal='2026-12-11');

INSERT INTO `presensi` (`id_siswa`,`id_ta`,`tanggal`,`status`)
SELECT us.id_user,(SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1),'2026-12-11','Hadir' FROM `users` us
WHERE us.username='raihan' AND NOT EXISTS (SELECT 1 FROM `presensi` p WHERE p.id_siswa=us.id_user AND p.tanggal='2026-12-11');
