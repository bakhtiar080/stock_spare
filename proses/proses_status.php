<?php
session_start();
require '../config/koneksi.php';

$act = isset($_GET['act']) ? $_GET['act'] : '';

// 1. TAMBAH
if ($act == 'tambah') {
    $nama = mysqli_real_escape_string($conn, $_POST['nama_status']);

    if (!empty($nama)) {
        // Cek Duplikat
        $cek = $conn->query("SELECT * FROM tbl_status WHERE nama_status = '$nama'");
        if ($cek->num_rows > 0) {
             $_SESSION['error'] = "Status '$nama' sudah ada!";
        } else {
            $query = "INSERT INTO tbl_status (nama_status) VALUES ('$nama')";
            if ($conn->query($query)) {
                $_SESSION['info'] = "Status baru berhasil ditambahkan.";
            } else {
                $_SESSION['error'] = "Gagal menambah: " . $conn->error;
            }
        }
    }
    header("Location: ../pages/master/status.php");
}

// 2. EDIT
elseif ($act == 'edit') {
    $id   = $_POST['id_status'];
    $nama = mysqli_real_escape_string($conn, $_POST['nama_status']);

    if (!empty($nama)) {
        // Cek Duplikat (kecuali punya sendiri)
        $cek = $conn->query("SELECT * FROM tbl_status WHERE nama_status = '$nama' AND id_status != '$id'");
        if ($cek->num_rows > 0) {
             $_SESSION['error'] = "Nama status '$nama' sudah digunakan!";
        } else {
            $query = "UPDATE tbl_status SET nama_status = '$nama' WHERE id_status = '$id'";
            if ($conn->query($query)) {
                $_SESSION['info'] = "Data status berhasil diperbarui.";
            } else {
                $_SESSION['error'] = "Gagal update: " . $conn->error;
            }
        }
    }
    header("Location: ../pages/master/status.php");
}

// 3. HAPUS
elseif ($act == 'hapus') {
    $id = $_GET['id'];
    
    // Cek Pemakaian
    $cek = $conn->query("SELECT * FROM tbl_barang WHERE id_status = '$id'");
    
    if ($cek->num_rows > 0) {
        $_SESSION['error'] = "GAGAL HAPUS! Status ini sedang digunakan oleh barang.";
    } else {
        $query = "DELETE FROM tbl_status WHERE id_status = '$id'";
        if ($conn->query($query)) {
            $_SESSION['info'] = "Status berhasil dihapus.";
        } else {
            $_SESSION['error'] = "Gagal menghapus: " . $conn->error;
        }
    }
    header("Location: ../pages/master/status.php");
}
?>