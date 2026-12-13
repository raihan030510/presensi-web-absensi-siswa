<?php
require '../config/koneksi.php';

$username = mysqli_real_escape_string($conn, $_POST['username'] ?? '');
$password = $_POST['password'] ?? '';

$query = mysqli_query($conn, "SELECT * FROM users WHERE username = '$username'");
$user  = mysqli_fetch_assoc($query);

if ($user && password_verify($password, $user['password'])) {
    $_SESSION['id_user']      = $user['id_user'];
    $_SESSION['nama_lengkap'] = $user['nama_lengkap'];
    $_SESSION['role']         = $user['role'];
    $_SESSION['id_kelas']     = $user['id_kelas'];

    header("Location: /presensi_web/views/" . $user['role'] . "_dashboard.php");
    exit;
} else {
    header("Location: /presensi_web/index.php?pesan=gagal");
    exit;
}