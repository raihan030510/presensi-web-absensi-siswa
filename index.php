<?php
session_start();
if (isset($_SESSION['role'])) {
    header("Location: /presensi_web/views/" . $_SESSION['role'] . "_dashboard.php");
    exit;
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Sistem Presensi Siswa</title>
    <link rel="stylesheet" href="/presensi_web/assets/style.css">
</head>
<body>
<div class="container login-box">
    <h2>Login Presensi Siswa</h2>
    <?php if (isset($_GET['pesan'])): ?>
        <div class="alert">Login gagal atau akses ditolak! Periksa kembali akun Anda.</div>
    <?php endif; ?>

    <form action="/presensi_web/actions/proses_login.php" method="POST" onsubmit="return validasiLogin()">
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" name="username" id="username" placeholder="admin / guru / siswa">
        </div>
        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" name="password" id="password" placeholder="Masukkan password">
        </div>
        <button type="submit" id="btnMasuk" style="width:100%;">Masuk</button>
    </form>
</div>

<script>
function validasiLogin() {
    const user = document.getElementById("username").value.trim();
    const pass = document.getElementById("password").value.trim();

    if (user === "" || pass === "") {
        alert("Username dan Password wajib diisi!");
        return false;
    }
    return true;
}
</script>
</body>
</html>