<?php
// Panggil file koneksi/header Anda
require 'includes/header.php';

// 1. Cek apakah ada ID barang yang dikirim dari halaman tabel utama
if (!isset($_GET['id']) || empty($_GET['id'])) {
    echo "<script>alert('Error: ID Barang tidak ditemukan.'); window.location='table.php';</script>";
    exit;
}

$id_barang = mysqli_real_escape_string($conn, $_GET['id']);

// 2. Proses Simpan Data (Jika tombol Simpan ditekan)
if (isset($_POST['simpan_pergerakan'])) {
    // Ambil dan amankan inputan user
    $tgl_bergerak   = mysqli_real_escape_string($conn, $_POST['tgl_keluar']);
    $digunakan_untuk = mysqli_real_escape_string($conn, $_POST['penerima']); // Mapping ke "DIGUNAKAN UNTUK"
    $keterangan     = mysqli_real_escape_string($conn, $_POST['keterangan']);
    $id_brg_post    = mysqli_real_escape_string($conn, $_POST['id_barang_hide']);

    // Validasi sederhana
    if (empty($tgl_bergerak) || empty($digunakan_untuk)) {
         $error_msg = "Tanggal Bergerak dan Kolom 'Digunakan Untuk' wajib diisi!";
    } else {
        // Query Insert ke tabel transaksi
        // PENTING: Trigger di database akan otomatis mengubah status_stok jadi 'keluar'
        $sql_insert = "INSERT INTO tbl_transaksi_keluar (id_barang, tgl_keluar, penerima, keterangan) 
                       VALUES ('$id_brg_post', '$tgl_bergerak', '$digunakan_untuk', '$keterangan')";

        if ($conn->query($sql_insert) === TRUE) {
            // Set session pesan sukses (sesuaikan dengan sistem notifikasi Anda)
            $_SESSION['info'] = "Pergerakan barang berhasil dicatat. Stok telah diperbarui.";
            echo "<script>window.location='table.php';</script>";
            exit;
        } else {
            $error_msg = "Gagal menyimpan data: " . $conn->error;
        }
    }
}

// 3. Ambil Data Detail Barang untuk Ditampilkan di Form (Read-Only)
// Kita gunakan JOIN agar mendapatkan Nama Jenis dan Nama Lokasi (Asal Barang)
$sql_detail = "SELECT b.*, j.nama_jenis, l.nama_lokasi 
               FROM tbl_barang b
               LEFT JOIN tbl_jenis j ON b.id_jenis = j.id_jenis
               LEFT JOIN tbl_lokasi l ON b.id_lokasi = l.id_lokasi
               WHERE b.id_barang = '$id_barang' AND b.status_stok = 'ada'";

$result_detail = $conn->query($sql_detail);
$data = $result_detail->fetch_assoc();

// Jika barang tidak ditemukan atau statusnya sudah keluar
if (!$data) {
    echo "<script>alert('Data tidak ditemukan atau barang sudah keluar sebelumnya.'); window.location='table.php';</script>";
    exit;
}
?>

<div class="container-fluid mb-5">
    <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mb-0 text-gray-800">Form Pergerakan Barang Keluar</h1>
        <a href="table.php" class="btn btn-sm btn-secondary shadow-sm">
            <i class="fas fa-arrow-left fa-sm text-white-50"></i> Kembali
        </a>
    </div>

    <?php if (isset($error_msg)) : ?>
        <div class="alert alert-danger"><?= $error_msg; ?></div>
    <?php endif; ?>

    <div class="card shadow mb-4">
        <div class="card-header py-3 bg-danger text-white">
            <h6 class="m-0 font-weight-bold">Input Data Sesuai Gambar Referensi</h6>
        </div>
        <div class="card-body">
            
            <form action="" method="POST">
                <input type="hidden" name="id_barang_hide" value="<?= $data['id_barang']; ?>">

                <div class="row">
                    <div class="col-lg-6 border-right">
                        <h5 class="text-primary mb-3">Detail Barang (Otomatis)</h5>
                        
                        <div class="form-group row">
                            <label class="col-sm-4 col-form-label font-weight-bold">KODE</label>
                            <div class="col-sm-8">
                                <input type="text" class="form-control-plaintext" value="<?= htmlspecialchars($data['kode_barang']); ?>" readonly>
                            </div>
                        </div>

                        <div class="form-group row">
                            <label class="col-sm-4 col-form-label font-weight-bold">JENIS BARANG</label>
                            <div class="col-sm-8">
                                <input type="text" class="form-control-plaintext" value="<?= htmlspecialchars($data['nama_jenis'] ?? '-'); ?>" readonly>
                            </div>
                        </div>

                        <div class="form-group row">
                            <label class="col-sm-4 col-form-label font-weight-bold">SPEK DAN TYPE</label>
                            <div class="col-sm-8">
                                <textarea class="form-control-plaintext" rows="3" readonly><?= htmlspecialchars($data['spesifikasi']); ?></textarea>
                            </div>
                        </div>

                        <div class="form-group row mb-4">
                            <label class="col-sm-4 col-form-label font-weight-bold">ASAL BARANG</label>
                            <div class="col-sm-8">
                                <input type="text" class="form-control-plaintext font-weight-bold text-primary" value="<?= htmlspecialchars($data['nama_lokasi'] ?? 'Gudang Utama'); ?>" readonly>
                            </div>
                        </div>
                    </div>

                    <div class="col-lg-6 pl-4">
                        <h5 class="text-danger mb-3">Input Pergerakan</h5>
                        
                        <div class="form-group">
                            <label class="font-weight-bold text-danger">DIGUNAKAN UNTUK <span class="text-danger">*</span></label>
                            <input type="text" name="penerima" class="form-control" placeholder="Contoh: Finance Ce Erni, atau Divisi Marketing" required>
                            <small class="form-text text-muted">Isi dengan nama pemakai atau divisi tujuan.</small>
                        </div>

                        <div class="form-group">
                            <label class="font-weight-bold text-danger">TANGGAL BERGERAK <span class="text-danger">*</span></label>
                            <input type="date" name="tgl_keluar" class="form-control" value="<?= date('Y-m-d'); ?>" required>
                        </div>

                        <div class="form-group">
                            <label class="font-weight-bold">KETERANGAN</label>
                            <textarea name="keterangan" class="form-control" rows="3" placeholder="Tambahkan catatan jika ada..."></textarea>
                        </div>

                    </div>
                </div> <hr>
                <div class="row">
                    <div class="col-12 text-center">
                        <div class="alert alert-warning mb-3">
                            <i class="fas fa-exclamation-triangle"></i> <b>Perhatian:</b> Menyimpan data ini akan mengubah status barang menjadi <b>'Keluar'</b> dan menghilangkannya dari daftar stok aktif.
                        </div>
                        <button type="submit" name="simpan_pergerakan" class="btn btn-danger btn-lg px-5">
                            <i class="fas fa-sign-out-alt"></i> SIMPAN PERGERAKAN KELUAR
                        </button>
                    </div>
                </div>

            </form>
        </div>
    </div>
</div>

<?php require 'includes/footer.php'; ?>