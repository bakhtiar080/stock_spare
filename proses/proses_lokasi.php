<?php
session_start();
require '../config/koneksi.php';

$act = isset($_GET['act']) ? $_GET['act'] : '';

// ==========================================================
// 1. TAMBAH LOKASI (DENGAN CEK DUPLIKAT)
// ==========================================================
if ($act == 'tambah') {
    $nama = mysqli_real_escape_string($conn, $_POST['nama_lokasi']);

    if (!empty($nama)) {
        // --- CEK DUPLIKAT DI SINI ---
        // Cari apakah nama lokasi yang diinput sudah ada di database?
        $cek_duplikat = $conn->query("SELECT * FROM tbl_lokasi WHERE nama_lokasi = '$nama'");

        if ($cek_duplikat->num_rows > 0) {
            // JIKA ADA: Beri pesan error dan jangan simpan
            $_SESSION['error'] = "Gagal! Nama lokasi '<b>$nama</b>' sudah ada. Silakan gunakan nama lain.";
        } else {
            // JIKA TIDAK ADA: Baru simpan ke database
            $query = "INSERT INTO tbl_lokasi (nama_lokasi) VALUES ('$nama')";
            
            if ($conn->query($query)) {
                $_SESSION['info'] = "Lokasi baru berhasil ditambahkan.";
            } else {
                $_SESSION['error'] = "Gagal menambah data: " . $conn->error;
            }
        }
    } else {
        $_SESSION['error'] = "Nama lokasi tidak boleh kosong!";
    }

    header("Location: ../pages/master/kelola_lokasi.php");
}

// ==========================================================
// 2. EDIT LOKASI (DENGAN CEK DUPLIKAT JUGA)
// ==========================================================
elseif ($act == 'edit') {
    $id   = $_POST['id_lokasi'];
    $nama = mysqli_real_escape_string($conn, $_POST['nama_lokasi']);

    if (!empty($nama)) {
        // Cek apakah nama baru ini sudah dipakai oleh ID LAIN?
        // (Kita kecualikan ID sendiri, karena kalau nama tidak berubah, itu bukan duplikat)
        $cek_duplikat = $conn->query("SELECT * FROM tbl_lokasi WHERE nama_lokasi = '$nama' AND id_lokasi != '$id'");

        if ($cek_duplikat->num_rows > 0) {
            $_SESSION['error'] = "Gagal! Nama lokasi '<b>$nama</b>' sudah digunakan.";
        } else {
            $query = "UPDATE tbl_lokasi SET nama_lokasi = '$nama' WHERE id_lokasi = '$id'";
            
            if ($conn->query($query)) {
                $_SESSION['info'] = "Nama lokasi berhasil diperbarui.";
            } else {
                $_SESSION['error'] = "Gagal update: " . $conn->error;
            }
        }
    } else {
        $_SESSION['error'] = "Nama lokasi tidak boleh kosong!";
    }

    header("Location: ../pages/master/kelola_lokasi.php");
}

// ==========================================================
// 3. HAPUS LOKASI
// ==========================================================
elseif ($act == 'hapus') {
    $id = $_GET['id'];
    
    // Cek apakah lokasi ini sedang dipakai barang?
    $cek_barang = $conn->query("SELECT * FROM tbl_barang WHERE id_lokasi = '$id'");
    
    if ($cek_barang->num_rows > 0) {
        $_SESSION['error'] = "GAGAL HAPUS! Masih ada barang yang tersimpan di lokasi ini.";
    } else {
        $query = "DELETE FROM tbl_lokasi WHERE id_lokasi = '$id'";
        if ($conn->query($query)) {
            $_SESSION['info'] = "Lokasi berhasil dihapus.";
        } else {
            $_SESSION['error'] = "Gagal menghapus: " . $conn->error;
        }
    }
    header("Location: ../pages/master/kelola_lokasi.php");
}
?>