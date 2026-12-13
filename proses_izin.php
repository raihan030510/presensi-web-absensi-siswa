<?php
require '../config/koneksi.php';
cek_role('siswa');

$id_siswa = $_SESSION['id_user'];
$tanggal  = $_POST['tanggal_izin'];
$jenis    = mysqli_real_escape_string($conn, $_POST['jenis']);
$ket      = mysqli_real_escape_string($conn, $_POST['keterangan']);

// Upload Foto Bukti
$nama_file = time() . "_" . basename($_FILES['bukti_foto']['name']);
$target    = "../assets/uploads/" . $nama_file;

if (move_uploaded_file($_FILES['bukti_foto']['tmp_name'], $target)) {
    mysqli_query($conn, "INSERT INTO pengajuan_izin (id_siswa, tanggal_izin, jenis, keterangan, bukti_foto) 
                         VALUES ($id_siswa, '$tanggal', '$jenis', '$ket', '$nama_file')");
    header("Location: ../views/siswa_dashboard.php?sukses=izin");
} else {
    echo "Gagal mengunggah foto bukti surat.";
}
?>