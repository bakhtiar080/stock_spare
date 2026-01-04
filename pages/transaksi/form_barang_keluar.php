<?php
require '../../includes/header.php';

// --- PROSES SIMPAN DATA ---
if (isset($_POST['simpan_manual'])) {
    $id_barang  = mysqli_real_escape_string($conn, $_POST['id_barang']);
    $tgl        = mysqli_real_escape_string($conn, $_POST['tgl_keluar']); // TANGGAL BERGERAK
    $penerima   = mysqli_real_escape_string($conn, $_POST['penerima']);   // DIGUNAKAN UNTUK
    $ket        = mysqli_real_escape_string($conn, $_POST['keterangan']); // KETERANGAN

    if (empty($id_barang) || empty($penerima)) {
        $error_msg = "Mohon pilih barang dan isi kolom 'Digunakan Untuk'!";
    } else {
        // Insert ke tabel transaksi
        // Trigger di database akan otomatis mengubah status barang jadi 'keluar'
        $sql_insert = "INSERT INTO tbl_transaksi_keluar (id_barang, tgl_keluar, penerima, keterangan) 
                       VALUES ('$id_barang', '$tgl', '$penerima', '$ket')";

        if ($conn->query($sql_insert) === TRUE) {
            $_SESSION['info'] = "Sukses! Pergerakan barang berhasil dicatat.";
            echo "<script>window.location='tabel_pergerakan_barang.php';</script>";
            exit;
        } else {
            $error_msg = "Gagal menyimpan: " . $conn->error;
        }
    }
}
?>

<div class="container-fluid mb-5">
    <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mb-0 text-gray-800">Form Input Manual Barang Keluar</h1>
    </div>

    <?php if (isset($error_msg)) : ?>
        <div class="alert alert-danger"><?= $error_msg; ?></div>
    <?php endif; ?>

    <div class="card shadow mb-4">
        <div class="card-header py-3 bg-primary text-white">
            <h6 class="m-0 font-weight-bold">Isi Data Sesuai Format Pergerakan</h6>
        </div>
        <div class="card-body">
            <form action="" method="POST">

                <div class="form-group bg-light p-3 rounded border mb-4">
                    <label class="font-weight-bold text-primary">CARI BARANG (Status: Ada) <span class="text-danger">*</span></label>
                    <select name="id_barang" id="pilih_barang" class="form-control select2" required onchange="isiOtomatis()">
                        <option value="">-- Ketik Nama / Kode Barang --</option>
                        <?php
                        // Ambil data barang lengkap dengan JOIN untuk mengisi kolom otomatis
                        $sql_barang = "SELECT b.*, j.nama_jenis, l.nama_lokasi 
                                       FROM tbl_barang b
                                       LEFT JOIN tbl_jenis j ON b.id_jenis = j.id_jenis
                                       LEFT JOIN tbl_lokasi l ON b.id_lokasi = l.id_lokasi
                                       WHERE b.status_stok = 'ada'
                                       ORDER BY b.nama_barang ASC";
                        
                        $q_brg = $conn->query($sql_barang);
                        while ($row = $q_brg->fetch_assoc()) {
                            // Kita simpan data detail di dalam atribut 'data-' agar bisa diambil JS
                            echo "<option value='" . $row['id_barang'] . "' 
                                    data-kode='" . $row['kode_barang'] . "'
                                    data-jenis='" . $row['nama_jenis'] . "'
                                    data-spek='" . $row['spesifikasi'] . "'
                                    data-asal='" . $row['nama_lokasi'] . "'>";
                            echo $row['kode_barang'] . " - " . $row['nama_barang'];
                            echo "</option>";
                        }
                        ?>
                    </select>
                    <small class="text-muted">Hanya barang yang tersedia di stok yang muncul di sini.</small>
                </div>

                <hr>
                
                <h6 class="font-weight-bold text-secondary mb-3">Detail Barang (Terisi Otomatis)</h6>
                <div class="form-row">
                    <div class="form-group col-md-3">
                        <label class="font-weight-bold small">KODE</label>
                        <input type="text" id="kode" class="form-control bg-light" readonly>
                    </div>
                    <div class="form-group col-md-3">
                        <label class="font-weight-bold small">JENIS BARANG</label>
                        <input type="text" id="jenis" class="form-control bg-light" readonly>
                    </div>
                    <div class="form-group col-md-3">
                        <label class="font-weight-bold small">SPEK DAN TYPE</label>
                        <input type="text" id="spek" class="form-control bg-light" readonly>
                    </div>
                    <div class="form-group col-md-3">
                        <label class="font-weight-bold small">ASAL BARANG</label>
                        <input type="text" id="asal" class="form-control bg-light" readonly>
                    </div>
                </div>

                <hr>

                <h6 class="font-weight-bold text-danger mb-3">Data Pergerakan (Wajib Diisi)</h6>
                <div class="form-row">
                    <div class="form-group col-md-4">
                        <label class="font-weight-bold">DIGUNAKAN UNTUK <span class="text-danger">*</span></label>
                        <input type="text" name="penerima" class="form-control border-left-danger" placeholder="Contoh: Finance Ce Erni" required>
                    </div>
                    <div class="form-group col-md-4">
                        <label class="font-weight-bold">TANGGAL BERGERAK <span class="text-danger">*</span></label>
                        <input type="date" name="tgl_keluar" class="form-control border-left-danger" value="<?= date('Y-m-d'); ?>" required>
                    </div>
                    <div class="form-group col-md-4">
                        <label class="font-weight-bold">KETERANGAN</label>
                        <input type="text" name="keterangan" class="form-control" placeholder="Catatan tambahan...">
                    </div>
                </div>

                <div class="text-right mt-4">
                    <button type="submit" name="simpan_manual" class="btn btn-primary btn-lg px-5">
                        <i class="fas fa-save"></i> SIMPAN DATA
                    </button>
                </div>

            </form>
        </div>
    </div>
</div>

<?php require '../../includes/footer.php'; ?>

<link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />
<script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

<style>
    /* Fix tampilan Select2 agar rapi */
    .select2-container .select2-selection--single { height: 40px !important; padding: 5px; }
    .select2-container--default .select2-selection--single .select2-selection__arrow { height: 40px !important; }
</style>

<script>
$(document).ready(function() {
    // Aktifkan Select2
    $('.select2').select2({
        theme: "bootstrap",
        placeholder: "-- Cari Kode atau Nama Barang --",
        width: '100%'
    });
});

// Fungsi Javascript untuk mengambil data dari opsi terpilih
function isiOtomatis() {
    // Ambil elemen dropdown
    var select = document.getElementById("pilih_barang");
    
    // Ambil opsi yang sedang dipilih
    var selectedOption = select.options[select.selectedIndex];

    // Ambil data dari atribut 'data-...'
    var kode  = selectedOption.getAttribute('data-kode');
    var jenis = selectedOption.getAttribute('data-jenis');
    var spek  = selectedOption.getAttribute('data-spek');
    var asal  = selectedOption.getAttribute('data-asal');

    // Masukkan ke dalam kolom input read-only
    document.getElementById("kode").value  = kode;
    document.getElementById("jenis").value = jenis;
    document.getElementById("spek").value  = spek;
    document.getElementById("asal").value  = asal;
}
</script>