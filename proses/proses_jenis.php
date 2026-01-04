<?php
session_start();
require '../config/koneksi.php';

$act = isset($_GET['act']) ? $_GET['act'] : '';

// ==========================================================
// 1. TAMBAH JENIS (DENGAN CEK DUPLIKAT)
// ==========================================================
if ($act == 'tambah') {
    $nama = mysqli_real_escape_string($conn, $_POST['nama_jenis']);

    if (!empty($nama)) {
        // --- CEK DUPLIKAT ---
        // Cari apakah nama jenis ini sudah ada?
        $cek = $conn->query("SELECT * FROM tbl_jenis WHERE nama_jenis = '$nama'");

        if ($cek->num_rows > 0) {
            // JIKA ADA: Beri pesan error rapi
            $_SESSION['error'] = "Gagal! Jenis barang '<b>$nama</b>' sudah ada.";
        } else {
            // JIKA BELUM ADA: Baru jalankan Insert
            $query = "INSERT INTO tbl_jenis (nama_jenis) VALUES ('$nama')";
            
            if ($conn->query($query)) {
                $_SESSION['info'] = "Jenis barang baru berhasil ditambahkan.";
            } else {
                $_SESSION['error'] = "Gagal menambah data: " . $conn->error;
            }
        }
    } else {
        $_SESSION['error'] = "Nama jenis tidak boleh kosong!";
    }

    header("Location: ../pages/master/kelola_jenis.php");
}

// ==========================================================
// 2. EDIT JENIS (DENGAN CEK DUPLIKAT)
// ==========================================================
elseif ($act == 'edit') {
    $id   = $_POST['id_jenis'];
    $nama = mysqli_real_escape_string($conn, $_POST['nama_jenis']);

    if (!empty($nama)) {
        // Cek apakah nama baru ini sudah dipakai oleh ID LAIN?
        // (Kita kecualikan ID sendiri, karena kalau nama tidak berubah, itu bukan duplikat)
        $cek = $conn->query("SELECT * FROM tbl_jenis WHERE nama_jenis = '$nama' AND id_jenis != '$id'");

        if ($cek->num_rows > 0) {
            $_SESSION['error'] = "Gagal! Nama jenis '<b>$nama</b>' sudah digunakan.";
        } else {
            $query = "UPDATE tbl_jenis SET nama_jenis = '$nama' WHERE id_jenis = '$id'";
            
            if ($conn->query($query)) {
                $_SESSION['info'] = "Data jenis berhasil diperbarui.";
            } else {
                $_SESSION['error'] = "Gagal update: " . $conn->error;
            }
        }
    } else {
        $_SESSION['error'] = "Nama jenis tidak boleh kosong!";
    }

    header("Location: ../pages/master/kelola_jenis.php");
}

// ==========================================================
// 3. HAPUS JENIS
// ==========================================================
elseif ($act == 'hapus') {
    $id = $_GET['id'];
    
    // Cek apakah jenis ini sedang dipakai barang?
    $cek_barang = $conn->query("SELECT * FROM tbl_barang WHERE id_jenis = '$id'");
    
    if ($cek_barang->num_rows > 0) {
        $_SESSION['error'] = "GAGAL HAPUS! Jenis ini sedang digunakan oleh data stok barang.";
    } else {
        $query = "DELETE FROM tbl_jenis WHERE id_jenis = '$id'";
        if ($conn->query($query)) {
            $_SESSION['info'] = "Jenis barang berhasil dihapus.";
        } else {
            $_SESSION['error'] = "Gagal menghapus: " . $conn->error;
        }
    }
    header("Location: ../pages/master/kelola_jenis.php");
}
?>