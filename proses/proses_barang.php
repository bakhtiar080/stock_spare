<?php
session_start();
require '../config/koneksi.php';

// Ambil parameter 'act' dari URL. Jika tidak ada, default kosong.
$act = isset($_GET['act']) ? $_GET['act'] : '';

switch ($act) {

    // ======================================================
    // 1. TAMBAH BARANG BARU
    // ======================================================
    case 'tambah':
        // Ambil data dari form
        $kode_barang = mysqli_real_escape_string($conn, $_POST['kode_barang']);
        $nama_barang = mysqli_real_escape_string($conn, $_POST['nama_barang']);
        $id_jenis    = $_POST['id_jenis'];
        $id_lokasi   = $_POST['id_lokasi'];
        // $stok        = $_POST['stok']; // Pastikan ini angka
        
        // (Opsional) Cek apakah Kode Barang sudah ada?
        $cek = $conn->query("SELECT * FROM tbl_barang WHERE kode_barang = '$kode_barang'");
        if ($cek->num_rows > 0) {
            $_SESSION['error'] = "Kode Barang sudah terdaftar!";
            header("location: ../pages/barang/data_barang.php"); // Atau kembali ke form
            exit;
        }

        // Query Insert
        $query = "INSERT INTO tbl_barang (kode_barang, nama_barang, id_jenis, id_lokasi) 
                  VALUES ('$kode_barang', '$nama_barang', '$id_jenis', '$id_lokasi')";

        if ($conn->query($query)) {
            $_SESSION['info'] = "Barang berhasil ditambahkan!";
        } else {
            $_SESSION['error'] = "Gagal menambah barang: " . $conn->error;
        }
        
        header("location: ../pages/barang/data_barang.php");
        break;


    // ======================================================
    // 2. EDIT / UPDATE BARANG
    // ======================================================
    case 'edit':
        // Ambil ID Barang (Hidden input)
        $id_barang   = $_POST['id_barang'];
        
        // Ambil data yang diedit
        $nama_barang = mysqli_real_escape_string($conn, $_POST['nama_barang']);
        $spesifikasi = $_POST['spesifikasi'];
        $id_jenis    = $_POST['id_jenis'];
        $id_status   = $_POST['id_status']; 
        $id_lokasi   = $_POST['id_lokasi'];
        $keterangan  = $_POST['keterangan'];
        

        // Query Update
        $query = "UPDATE tbl_barang SET 
                    nama_barang = '$nama_barang',
                    spesifikasi = '$spesifikasi',
                    id_jenis    = '$id_jenis',
                    id_status   = '$id_status',
                    id_lokasi   = '$id_lokasi',
                    keterangan  = '$keterangan'
                  WHERE id_barang = '$id_barang'";

        if ($conn->query($query)) {
            $_SESSION['info'] = "Data barang berhasil diperbarui!";
        } else {
            $_SESSION['error'] = "Gagal update barang: " . $conn->error;
        }

        header("location: ../pages/barang/data_barang.php");
        break;


    // ======================================================
    // 3. HAPUS BARANG
    // ======================================================
    case 'hapus':
        if (isset($_GET['id'])) {
            $id_barang = $_GET['id'];
            
            // Query Delete
            $query = "DELETE FROM tbl_barang WHERE id_barang = '$id_barang'";
            
            if ($conn->query($query)) {
                $_SESSION['info'] = "Barang berhasil dihapus!";
            } else {
                $_SESSION['error'] = "Gagal menghapus barang: " . $conn->error;
            }
        }
        header("location: ../pages/barang/data_barang.php");
        break;

    // ======================================================
    // DEFAULT (Jika akses langsung)
    // ======================================================
    default:
        header("location: ../pages/barang/data_barang.php");
        break;
}
?>