<?php
// 1. Cek Session
if (session_status() == PHP_SESSION_NONE) {
    session_start();
}

// 2. Cek Login
if (!isset($_SESSION['status']) || $_SESSION['status'] != "login") {
    header("Location: /Stock_spare/pages/auth/login.php");
    exit;
}

// 3. Panggil Koneksi & Definisi BASE_URL
require_once dirname(__DIR__) . '/config/koneksi.php';

// Definisi BASE_URL jika belum ada (sesuaikan folder htdocs Anda)
if (!defined('BASE_URL')) {
    define('BASE_URL', 'http://localhost/stock_spare/'); 
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <meta name="description" content="Aplikasi Stock Spare IT">
    <title>Stock Spare IT</title>

    <link href="<?= BASE_URL ?>assets/vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Nunito:200,200i,300,300i,400,400i,600,600i,700,700i,800,800i,900,900i" rel="stylesheet">
    <link href="<?= BASE_URL ?>assets/css/sb-admin-2.min.css" rel="stylesheet">
    <link href="<?= BASE_URL ?>assets/vendor/datatables/dataTables.bootstrap4.min.css" rel="stylesheet">
</head>

<body id="page-top">

    <div id="wrapper">

        <ul class="navbar-nav bg-gradient-primary sidebar sidebar-dark accordion" id="accordionSidebar">

            <a class="sidebar-brand d-flex align-items-center justify-content-center" href="<?= BASE_URL ?>pages/barang/data_barang.php">
                <div class="sidebar-brand-icon rotate-n-15">
                    <i class="fas fa-microchip"></i>
                </div>
                <div class="sidebar-brand-text mx-3">Stock IT</div>
            </a>

            <hr class="sidebar-divider my-0">

            <li class="nav-item">
                <a class="nav-link" href="<?= BASE_URL ?>pages/barang/data_barang.php">
                    <i class="fas fa-fw fa-tachometer-alt"></i>
                    <span>Dashboard Barang</span></a>
            </li>

            <hr class="sidebar-divider">

            <div class="sidebar-heading">
                Transaksi
            </div>

            <li class="nav-item">
                <a class="nav-link" href="<?= BASE_URL ?>pages/transaksi/form_barang_keluar.php">
                    <i class="fas fa-fw fa-exchange-alt"></i>
                    <span>Catat Pergerakan</span></a>
            </li>

            <hr class="sidebar-divider">

            <div class="sidebar-heading">
                Master Data
            </div>

            <li class="nav-item">
                <a class="nav-link collapsed" href="#" data-toggle="collapse" data-target="#collapseMaster" aria-expanded="true" aria-controls="collapseMaster">
                    <i class="fas fa-fw fa-database"></i>
                    <span>Kelola Data</span>
                </a>
                <div id="collapseMaster" class="collapse" aria-labelledby="headingTwo" data-parent="#accordionSidebar">
                    <div class="bg-white py-2 collapse-inner rounded">
                        <h6 class="collapse-header">Komponen:</h6>
                        <a class="collapse-item" href="<?= BASE_URL ?>pages/master/kelola_jenis.php">Jenis Barang</a>
                        <a class="collapse-item" href="<?= BASE_URL ?>pages/master/kelola_lokasi.php">Lokasi Barang</a>
                        <a class="collapse-item" href="<?= BASE_URL ?>pages/master/status.php">Status Barang</a>
                    </div>
                </div>
            </li>

            <li class="nav-item">
                <a class="nav-link" href="<?= BASE_URL ?>tabel_pergerakan_barang.php">
                    <i class="fas fa-fw fa-history"></i>
                    <span>Riwayat & Laporan</span></a>
            </li>

            <hr class="sidebar-divider d-none d-md-block">

            <div class="text-center d-none d-md-inline">
                <button class="rounded-circle border-0" id="sidebarToggle"></button>
            </div>

        </ul>
        <div id="content-wrapper" class="d-flex flex-column">
            <div id="content">

                <nav class="navbar navbar-expand navbar-light bg-white topbar mb-4 static-top shadow">
                    <button id="sidebarToggleTop" class="btn btn-link d-md-none rounded-circle mr-3">
                        <i class="fa fa-bars"></i>
                    </button>

                    <ul class="navbar-nav ml-auto">
                        <div class="topbar-divider d-none d-sm-block"></div>

                        <li class="nav-item dropdown no-arrow">
                            <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button" data-toggle="dropdown">
                                <span class="mr-2 d-none d-lg-inline text-gray-600 small">
                                    Halo, <b><?= isset($_SESSION['username']) ? strtoupper($_SESSION['username']) : 'USER'; ?></b>
                                </span>
                                <img class="img-profile rounded-circle" src="<?= BASE_URL ?>assets/img/undraw_profile.svg">
                            </a>
                            <div class="dropdown-menu dropdown-menu-right shadow animated--grow-in">
                                <a class="dropdown-item" href="#" data-toggle="modal" data-target="#logoutModal">
                                    <i class="fas fa-sign-out-alt fa-sm fa-fw mr-2 text-gray-400"></i>
                                    Logout
                                </a>
                            </div>
                        </li>
                    </ul>
                </nav>

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
            