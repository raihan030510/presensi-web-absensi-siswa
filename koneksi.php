<?php
session_start();
$host = "localhost";
$user = "root";
$pass = "";
$db   = "db_presensi_c";

$conn = mysqli_connect($host, $user, $pass, $db);
if (!$conn) {
    die("Koneksi database gagal: " . mysqli_connect_error());
}

function cek_role($role_diizinkan) {
    if (!isset($_SESSION['id_user']) || $_SESSION['role'] !== $role_diizinkan) {
        header("Location: /presensi_web/index.php?pesan=akses_ditolak");
        exit;
    }
}