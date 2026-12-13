<?php
require '../config/koneksi.php';
if (!isset($_SESSION['role']) || ($_SESSION['role'] !== 'guru' && $_SESSION['role'] !== 'admin')) {
    header("Location: ../index.php");
    exit;
}

$tgl_awal  = $_GET['tgl_awal'] ?? date('Y-m-01');
$tgl_akhir = $_GET['tgl_akhir'] ?? date('Y-m-d');
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Laporan Rekapitulasi Presensi</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>
<body>
<div class="container">
    <div class="no-print" style="margin-bottom: 20px;">
        <a href="<?= $_SESSION['role']; ?>_dashboard.php" class="btn">← Kembali</a>
        <button onclick="window.print()" class="btn-success">Cetak / Simpan PDF</button>
        
        <form method="GET" style="margin-top: 15px; display: flex; gap: 10px; align-items: end;">
            <div>
                <label>Dari Tanggal</label>
                <input type="date" name="tgl_awal" value="<?= $tgl_awal; ?>">
            </div>
            <div>
                <label>Sampai Tanggal</label>
                <input type="date" name="tgl_akhir" value="<?= $tgl_akhir; ?>">
            </div>
            <button type="submit">Filter</button>
        </form>
    </div>

    <h2>Laporan Rekapitulasi Kehadiran Siswa</h2>
    <p>Periode: <strong><?= $tgl_awal; ?></strong> s/d <strong><?= $tgl_akhir; ?></strong></p>

    <table>
        <tr>
            <th>Nama Siswa</th>
            <th>Kelas</th>
            <th>Hadir</th>
            <th>Izin</th>
            <th>Sakit</th>
            <th>Alpa</th>
            <th>Persentase Hadir</th>
        </tr>
        <?php
        // Query SQL Advanced: INNER JOIN + GROUP BY + WHERE
        $sql = "SELECT u.nama_lengkap, k.nama_kelas,
                SUM(CASE WHEN p.status = 'Hadir' THEN 1 ELSE 0 END) AS total_hadir,
                SUM(CASE WHEN p.status = 'Izin' THEN 1 ELSE 0 END) AS total_izin,
                SUM(CASE WHEN p.status = 'Sakit' THEN 1 ELSE 0 END) AS total_sakit,
                SUM(CASE WHEN p.status = 'Alpa' THEN 1 ELSE 0 END) AS total_alpa,
                COUNT(p.id_presensi) AS total_hari
                FROM users u
                INNER JOIN kelas k ON u.id_kelas = k.id_kelas
                LEFT JOIN presensi p ON u.id_user = p.id_siswa AND p.tanggal BETWEEN '$tgl_awal' AND '$tgl_akhir'
                WHERE u.role = 'siswa'
                GROUP BY u.id_user, u.nama_lengkap, k.nama_kelas";
        
        $res = mysqli_query($conn, $sql);
        while ($r = mysqli_fetch_assoc($res)):
            $persen = ($r['total_hari'] > 0) ? round(($r['total_hadir'] / $r['total_hari']) * 100, 1) : 0;
        ?>
        <tr>
            <td><?= $r['nama_lengkap']; ?></td>
            <td><?= $r['nama_kelas']; ?></td>
            <td><?= $r['total_hadir']; ?></td>
            <td><?= $r['total_izin']; ?></td>
            <td><?= $r['total_sakit']; ?></td>
            <td><?= $r['total_alpa']; ?></td>
            <td><strong><?= $persen; ?>%</strong></td>
        </tr>
        <?php endwhile; ?>
    </table>
</div>
</body>
</html>