<?php
require '../config/koneksi.php';
cek_role('guru');
$id_kelas = $_SESSION['id_kelas'];
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Wali Kelas</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>
<body>
<div class="navbar">
    <span>Halo, <?= $_SESSION['nama_lengkap']; ?> (Wali Kelas)</span>
    <div>
        <a href="cetak_laporan.php" style="color: #bbf7d0; margin-right: 15px;">Cetak Rekap Laporan</a>
        <a href="../actions/logout.php">Logout</a>
    </div>
</div>

<div class="container">
    <h3>1. Input Presensi Harian Kelas</h3>
    <form action="../actions/proses_presensi.php" method="POST">
        <div class="form-group" style="max-width: 250px;">
            <label>Tanggal Presensi</label>
            <input type="date" name="tanggal" value="<?= date('Y-m-d'); ?>" required>
        </div>
        <table>
            <tr>
                <th>Nama Siswa</th>
                <th>Status Kehadiran</th>
            </tr>
            <?php
            $siswa = mysqli_query($conn, "SELECT * FROM users WHERE role='siswa' AND id_kelas=$id_kelas");
            while ($s = mysqli_fetch_assoc($siswa)):
            ?>
            <tr>
                <td><?= $s['nama_lengkap']; ?></td>
                <td>
                    <select name="status[<?= $s['id_user']; ?>]">
                        <option value="Hadir">Hadir</option>
                        <option value="Sakit">Sakit</option>
                        <option value="Izin">Izin</option>
                        <option value="Alpa">Alpa</option>
                    </select>
                </td>
            </tr>
            <?php endwhile; ?>
        </table>
        <button type="submit" style="margin-top:15px;">Simpan Presensi</button>
    </form>

    <hr style="margin: 30px 0;">
    <h3>2. Daftar Pengajuan Izin/Sakit Siswa (Approval)</h3>
    <table>
        <tr>
            <th>Nama Siswa</th>
            <th>Tanggal</th>
            <th>Jenis</th>
            <th>Keterangan</th>
            <th>Bukti Surat</th>
            <th>Aksi / Status</th>
        </tr>
        <?php
        // Query JOIN sesuai spesifikasi teknis SQL Advanced
        $izin = mysqli_query($conn, "SELECT pengajuan_izin.*, users.nama_lengkap 
                                     FROM pengajuan_izin 
                                     INNER JOIN users ON pengajuan_izin.id_siswa = users.id_user 
                                     WHERE users.id_kelas = $id_kelas ORDER BY id_izin DESC");
        while ($iz = mysqli_fetch_assoc($izin)):
        ?>
        <tr>
            <td><?= $iz['nama_lengkap']; ?></td>
            <td><?= $iz['tanggal_izin']; ?></td>
            <td><?= $iz['jenis']; ?></td>
            <td><?= htmlspecialchars($iz['keterangan']); ?></td>
            <td><a href="../assets/uploads/<?= $iz['bukti_foto']; ?>" target="_blank">Cek Foto</a></td>
            <td>
                <?php if ($iz['status_approval'] == 'Pending'): ?>
                    <a href="../actions/proses_approval.php?id=<?= $iz['id_izin']; ?>&aksi=Disetujui" class="btn btn-success">Setujui</a>
                    <a href="../actions/proses_approval.php?id=<?= $iz['id_izin']; ?>&aksi=Ditolak" class="btn btn-danger">Tolak</a>
                <?php else: ?>
                    <span class="badge <?= $iz['status_approval']; ?>"><?= $iz['status_approval']; ?></span>
                <?php endif; ?>
            </td>
        </tr>
        <?php endwhile; ?>
    </table>
</div>
</body>
</html>