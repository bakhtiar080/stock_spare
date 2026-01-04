<?php
// 1. Mulai Session
session_start();

// 2. Hubungkan Database
require '../config/koneksi.php';

// 3. Cek apakah file ini diakses lewat tombol Login?
// (Mencegah error "Undefined array key" jika dibuka langsung)
if (isset($_POST['username']) && isset($_POST['password'])) {

    // Ambil data
    $username = $_POST['username'];
    $password = $_POST['password'];

    // Bersihkan data (Security)
    $username = mysqli_real_escape_string($conn, $username);
    $password = mysqli_real_escape_string($conn, $password);

    // Cek Database
    $query = $conn->query("SELECT * FROM tbl_user WHERE username = '$username'");
    $row = $query->fetch_assoc();

    if ($query->num_rows > 0) {
        
        // Cek Password (Mode Teks Biasa/Plain)
        // Pastikan tidak ada spasi di database Anda!
        if ($password == $row['password']) {
            
            // --- SUKSES: BUAT SESSION ---
            $_SESSION['username'] = $username;
            $_SESSION['status'] = "login";

            // Redirect ke Dashboard
            header("Location: ../pages/barang/data_barang.php");
            exit;

        } else {
            // Password Salah
            $_SESSION['error'] = "Password Salah!";
            header("Location: ../pages/auth/login.php");
            exit;
        }

    } else {
        // Username Tidak Ada
        $_SESSION['error'] = "Username tidak ditemukan!";
        header("Location: ../pages/auth/login.php");
        exit;
    }

} else {
    // Jika orang mencoba buka file ini langsung tanpa lewat form
    $_SESSION['error'] = "Silakan login melalui form!";
    header("Location: pages/auth/login.php");
    exit;
}
?>