<?php
require '../config/koneksi.php';
cek_role('guru');

$tanggal = $_POST['tanggal'];
$status_array = $_POST['status']; // Array [id_siswa => status]

// Ambil tahun ajaran aktif
$q_ta = mysqli_query($conn, "SELECT id_ta FROM tahun_ajaran WHERE status='Aktif' LIMIT 1");
$ta = mysqli_fetch_assoc($q_ta);
$id_ta = $ta['id_ta'];

foreach ($status_array as $id_siswa => $status) {
    $id_siswa = (int)$id_siswa;
    $status = mysqli_real_escape_string($conn, $status);
    
    // Cek jika sudah diabsen di tanggal tersebut, update; jika belum, insert
    $cek = mysqli_query($conn, "SELECT id_presensi FROM presensi WHERE id_siswa=$id_siswa AND tanggal='$tanggal'");
    if (mysqli_num_rows($cek) > 0) {
        mysqli_query($conn, "UPDATE presensi SET status='$status' WHERE id_siswa=$id_siswa AND tanggal='$tanggal'");
    } else {
        mysqli_query($conn, "INSERT INTO presensi (id_siswa, id_ta, tanggal, status) VALUES ($id_siswa, $id_ta, '$tanggal', '$status')");
    }
}
header("Location: ../views/guru_dashboard.php?sukses=presensi");
?>