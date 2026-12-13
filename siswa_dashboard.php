<?php
require '../config/koneksi.php';
cek_role('siswa');
$id_siswa = $_SESSION['id_user'];
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Siswa</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>
<body>
<div class="navbar">
    <span>Halo, <?= $_SESSION['nama_lengkap']; ?> (Siswa)</span>
    <a href="../actions/logout.php">Logout</a>
</div>

<div class="container">
    <h3>Ajukan Izin / Sakit</h3>
    <form action="../actions/proses_izin.php" method="POST" enctype="multipart/form-data">
        <div class="form-group">
            <label>Tanggal Tidak Masuk</label>
            <input type="date" name="tanggal_izin" required>
        </div>
        <div class="form-group">
            <label>Jenis Pengajuan</label>
            <select name="jenis">
                <option value="Sakit">Sakit</option>
                <option value="Izin">Izin</option>
            </select>
        </div>
        <div class="form-group">
            <label>Keterangan / Alasan</label>
            <textarea name="keterangan" rows="2" required></textarea>
        </div>
        <div class="form-group">
            <label>Upload Foto Surat Dokter / Izin Orang Tua (JPG/PNG)</label>
            <input type="file" name="bukti_foto" accept="image/*" required>
        </div>
        <button type="submit">Kirim Pengajuan</button>
    </form>

    <hr style="margin: 25px 0;">
    <h3>Riwayat Pengajuan Izin Saya</h3>
    <table>
        <tr>
            <th>Tanggal</th>
            <th>Jenis</th>
            <th>Keterangan</th>
            <th>Bukti</th>
            <th>Status</th>
        </tr>
        <?php
        $q = mysqli_query($conn, "SELECT * FROM pengajuan_izin WHERE id_siswa=$id_siswa ORDER BY id_izin DESC");
        while ($row = mysqli_fetch_assoc($q)):
        ?>
        <tr>
            <td><?= $row['tanggal_izin']; ?></td>
            <td><?= $row['jenis']; ?></td>
            <td><?= htmlspecialchars($row['keterangan']); ?></td>
            <td><a href="../assets/uploads/<?= $row['bukti_foto']; ?>" target="_blank">Lihat Foto</a></td>
            <td><span class="badge <?= $row['status_approval']; ?>"><?= $row['status_approval']; ?></span></td>
        </tr>
        <?php endwhile; ?>
    </table>
</div>
</body>
</html>