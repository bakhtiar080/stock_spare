<?php

require 'koneksi.php'; // Pastikan nama file koneksi Anda benar
require 'header.php';

// Cek jika user belum login
if (!isset($_SESSION['username'])) { // Cek menggunakan username
    header("Location: login.html");
    exit();
}

// Ambil data untuk dropdown barang (dari katalog tbl_barang)
$barang_result = $conn->query("SELECT id_barang, kode_barang, nama_barang FROM tbl_barang ORDER BY nama_barang ASC");

// Ambil data untuk dropdown LOKASI BARU
$lokasi_result = $conn->query("SELECT * FROM tbl_lokasi ORDER BY nama_lokasi ASC");
?>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Catat Pergerakan Barang</title>
    <link href="vendor/fontawesome-free/css/all.min.css" rel="stylesheet" type="text/css">
    <link href="css/sb-admin-2.min.css" rel="stylesheet">
</head>
<body id="page-top">
    <div id="wrapper">
        <div id="content-wrapper" class="d-flex flex-column">
            <div id="content">
                <div class="container-fluid" style="padding-top: 20px;">
                    <h1 class="h3 mb-4 text-gray-800">Catat Pergerakan Barang</h1>
                    <div class="card shadow mb-4">
                        <div class="card-header py-3">
                            <h6 class="m-0 font-weight-bold text-primary">Form Transaksi Barang</h6>
                        </div>
                        <div class="card-body">
                            
                            <form action="simpan_gerak.php" method="POST">
                                
                                <div class="mb-3 row">
                                    <label for="id_barang" class="col-sm-2 col-form-label">Nama Barang</label>
                                    <div class="col-sm-10">
                                        <select id="id_barang" class="form-control" name="id_barang" required>
                                            <option value="">-- Pilih Barang --</option>
                                            <?php while($barang = $barang_result->fetch_assoc()): ?>
                                                <option value="<?php echo $barang['id_barang']; ?>">
                                                    <?php echo htmlspecialchars($barang['kode_barang'] . ' - ' . $barang['nama_barang']); ?>
                                                </option>
                                            <?php endwhile; ?>
                                        </select>
                                    </div>
                                </div> 
                                
                                <div class="mb-3 row">
                                    <label for="jenis_gerak" class="col-sm-2 col-form-label">Jenis Pergerakan</label>
                                    <div class="col-sm-10">
                                        <select id="jenis_gerak" class="form-control" name="jenis_gerak" required>
                                            <option value="">-- Pilih Jenis Gerak --</option>
                                            <option value="stok_baru">Barang Masuk (Stok Baru)</option>
                                            <option value="keluar_ke_user">Diberikan ke User (Keluar)</option> 
                                            <option value="kembali_dari_user">Dikembalikan User (Masuk)</option> 
                                            <option value="lainnya">Lainnya (Jelaskan di Keterangan)</option> 
                                        </select>
                                    </div>
                                </div> 

                                <div class="mb-3 row">
                                    <label for="jumlah" class="col-sm-2 col-form-label">Jumlah</label>
                                    <div class="col-sm-10">
                                        <input type="number" class="form-control" id="jumlah" name="jumlah" value="1" min="1" required>
                                    </div>
                                </div> 
                                
                                <div class="mb-3 row" id="field_lokasi_baru" style="display:none;"> <label for="id_lokasi_baru" class="col-sm-2 col-form-label">Pindahkan ke Lokasi</label>
                                    <div class="col-sm-10">
                                        <select id="id_lokasi_baru" class="form-control" name="id_lokasi_baru">
                                            <option value="">-- Jangan pindah lokasi --</option>
                                            <?php while($lokasi = $lokasi_result->fetch_assoc()): ?>
                                                <option value="<?php echo $lokasi['id_lokasi']; ?>"><?php echo htmlspecialchars($lokasi['nama_lokasi']); ?></option>
                                            <?php endwhile; ?>
                                        </select>
                                        <small class="form-text text-muted">Hanya diisi jika barang pindah lokasi saat diberikan ke user.</small>
                                    </div>
                                </div> 

                                <div class="mb-3 row">
                                    <label for="keterangan" class="col-sm-2 col-form-label">Keterangan</label>
                                    <div class="col-sm-10">
                                        <textarea id="keterangan" class="form-control" name="keterangan" rows="3" placeholder="Contoh: Dipakai untuk servis PC-001"></textarea>
                                    </div>
                                </div> 

                                <button type="submit" class="btn btn-primary btn-icon-split">
                                    <span class="icon text-white-50"><i class="fas fa-save"></i></span>
                                    <span class="text">Simpan Transaksi</span>
                                </button>
                                <a href="table.php" class="btn btn-secondary">Batal</a>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="vendor/jquery/jquery.min.js"></script>
    <script src="vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
    <script src="js/sb-admin-2.min.js"></script>

    <script>
    $(document).ready(function() {
        // Saat dropdown 'Jenis Gerak' berubah
        $("#jenis_gerak").on("change", function() {
            // Jika nilainya 'keluar_ke_user'
            if ($(this).val() === 'keluar_ke_user') {
                // Tampilkan field lokasi baru
                $("#field_lokasi_baru").slideDown();
            } else {
                // Sembunyikan dan kosongkan nilainya
                $("#field_lokasi_baru").slideUp();
                $("#id_lokasi_baru").val(""); // Kosongkan pilihan
            }
        });
    });
    </script>
</body>
</html>