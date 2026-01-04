<?php
session_start();

// --- KONFIGURASI ROUTING SEDERHANA ---

// 1. Cek apakah user sudah login?
// Pastikan variabel sesi ini SAMA dengan yang Anda set di file 'proses_login.php'
if (isset($_SESSION['status']) && $_SESSION['status'] == "login") {
    
    // SKENARIO A: Jika User Sudah Login
    // Arahkan ke halaman utama dashboard atau tabel barang
    // Sesuaikan path ini dengan lokasi baru file utama Anda
    header("Location: pages/barang/data_barang.php"); 
    
} else {
    
    // SKENARIO B: Jika User Belum Login
    // Arahkan ke halaman login di folder auth
    header("Location: pages/auth/login.php");
    
}

exit; // Penting agar script berhenti di sini
?>