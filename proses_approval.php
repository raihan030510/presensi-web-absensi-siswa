<?php
require '../config/koneksi.php';
cek_role('guru');

$id_izin = (int)$_GET['id'];
$aksi    = $_GET['aksi']; // 'Disetujui' atau 'Ditolak'

mysqli_query($conn, "UPDATE pengajuan_izin SET status_approval='$aksi' WHERE id_izin=$id_izin");

// Integritas Transaksi: Jika disetujui, otomatis catat ke tabel presensi
if ($aksi === 'Disetujui') {
    $data_izin = mysqli_fetch_assoc(mysqli_query($conn, "SELECT * FROM pengajuan_izin WHERE id_izin=$id_izin"));
    $q_ta = mysqli_fetch_assoc(mysqli_query($conn, "SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1"));
    
    $id_siswa = $data_izin['id_siswa'];
    $tgl      = $data_izin['tanggal_izin'];
    $jenis    = $data_izin['jenis'];
    $id_ta    = $q_ta['id_ta'];

    mysqli_query($conn, "INSERT INTO presensi (id_siswa, id_ta, tanggal, status) VALUES ($id_siswa, $id_ta, '$tgl', '$jenis')");
}

header("Location: ../views/guru_dashboard.php?sukses=approval");
?>