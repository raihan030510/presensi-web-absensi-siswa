<?php
require '../config/koneksi.php';
cek_role('admin');

// Proses Tambah User
if (isset($_POST['tambah_user'])) {
    $nama = mysqli_real_escape_string($conn, $_POST['nama_lengkap']);
    $user = mysqli_real_escape_string($conn, $_POST['username']);
    $pass = password_hash($_POST['password'], PASSWORD_DEFAULT);
    $role = $_POST['role'];
    $kls  = !empty($_POST['id_kelas']) ? (int)$_POST['id_kelas'] : "NULL";

    mysqli_query($conn, "INSERT INTO users (nama_lengkap, username, password, role, id_kelas) VALUES ('$nama', '$user', '$pass', '$role', $kls)");
    header("Location: admin_dashboard.php");
    exit;
}

// Proses Hapus User
if (isset($_GET['hapus'])) {
    $id = (int)$_GET['hapus'];
    mysqli_query($conn, "DELETE FROM users WHERE id_user=$id");
    header("Location: admin_dashboard.php");
    exit;
}
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Admin Kurikulum</title>
    <link rel="stylesheet" href="../assets/style.css">
</head>
<body>
<div class="navbar">
    <span>Halo, <?= $_SESSION['nama_lengkap']; ?> (Admin Kurikulum)</span>
    <div>
        <a href="cetak_laporan.php" style="color: #bbf7d0; margin-right: 15px;">Laporan Sekolah</a>
        <a href="../actions/logout.php">Logout</a>
    </div>
</div>

<div class="container">
    <h3>Tambah Master Data User</h3>
    <form method="POST" style="display: grid; grid-template-columns: 1fr 1fr; gap: 10px;">
        <input type="text" name="nama_lengkap" placeholder="Nama Lengkap" required>
        <input type="text" name="username" placeholder="Username" required>
        <input type="password" name="password" placeholder="Password" required>
        <select name="role">
            <option value="siswa">Siswa</option>
            <option value="guru">Wali Kelas / Guru</option>
            <option value="admin">Admin</option>
        </select>
        <select name="id_kelas">
            <option value="">-- Pilih Kelas (Kosongkan jika Admin) --</option>
            <?php
            $kls = mysqli_query($conn, "SELECT * FROM kelas");
            while ($k = mysqli_fetch_assoc($kls)) {
                echo "<option value='{$k['id_kelas']}'>{$k['nama_kelas']}</option>";
            }
            ?>
        </select>
        <button type="submit" name="tambah_user">Simpan User</button>
    </form>

    <hr style="margin: 25px 0;">
    <h3>Daftar Pengguna</h3>
    <input type="text" id="cariUser" onkeyup="filterTabel()" placeholder="Ketik nama untuk mencari (Live Search)..." style="margin-bottom: 10px;">

    <table id="tabelUser">
        <tr>
            <th>Nama Lengkap</th>
            <th>Username</th>
            <th>Role</th>
            <th>Kelas</th>
            <th>Aksi</th>
        </tr>
        <?php
        $users = mysqli_query($conn, "SELECT users.*, kelas.nama_kelas FROM users LEFT JOIN kelas ON users.id_kelas = kelas.id_kelas");
        while ($u = mysqli_fetch_assoc($users)):
        ?>
        <tr>
            <td><?= $u['nama_lengkap']; ?></td>
            <td><?= $u['username']; ?></td>
            <td><?= strtoupper($u['role']); ?></td>
            <td><?= $u['nama_kelas'] ?? '-'; ?></td>
            <td>
                <?php if ($u['id_user'] != $_SESSION['id_user']): ?>
                    <a href="?hapus=<?= $u['id_user']; ?>" class="btn btn-danger" onclick="return confirm('Hapus user ini?')">Hapus</a>
                <?php endif; ?>
            </td>
        </tr>
        <?php endwhile; ?>
    </table>
</div>

<script>
// Fitur Interaktif Live Search JS Native
function filterTabel() {
    let input = document.getElementById("cariUser").value.toLowerCase();
    let rows = document.querySelectorAll("#tabelUser tr:not(:first-child)");
    rows.forEach(row => {
        let nama = row.cells[0].textContent.toLowerCase();
        row.style.display = nama.includes(input) ? "" : "none";
    });
}
</script>
</body>
</html>