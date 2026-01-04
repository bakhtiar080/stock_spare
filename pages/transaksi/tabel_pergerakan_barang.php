<?php
require '../../includes/header.php';

// --- PROSES PEMBATALAN / HAPUS RIWAYAT ---
if (isset($_GET['hapus_id'])) {
    $id_transaksi = $_GET['hapus_id'];
    
    // Hapus data transaksi. 
    // Trigger 'trg_batal_keluar_otomatis' di database akan otomatis mengubah
    // status barang kembali menjadi 'ada' di table.php
    $hapus = $conn->query("DELETE FROM tbl_transaksi_keluar WHERE id_transaksi = '$id_transaksi'");
    
    if ($hapus) {
        echo "<script>
            Swal.fire({
                title: 'Berhasil!',
                text: 'Transaksi dibatalkan. Barang telah dikembalikan ke stok aktif.',
                icon: 'success',
                confirmButtonColor: '#3085d6',
                confirmButtonText: 'OK'
            }).then((result) => {
                if (result.isConfirmed) {
                    window.location.href = 'tabel_pergerakan_barang.php';
                }
            });
        </script>";
    } else {
        echo "<script>
            Swal.fire({
                title: 'Gagal!',
                text: 'Gagal menghapus data.',
                icon: 'error',
                confirmButtonText: 'OK'
            }).then((result) => {
                // Opsional: Kembali ke halaman sebelumnya jika gagal
                window.history.back(); 
            });
        </script>";
    }
}
?>

<div class="container-fluid">

    <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mb-0 text-gray-800">Tabel Pergerakan Barang</h1>

        <div>
        <a href="../../proses/report_excel2.php" class="btn btn-sm btn-success shadow-sm">
            <i class="fas fa-file-excel fa-sm text-white-50"></i> Export Laporan Pergerakan
        </a>
        <a href="../barang/data_barang.php" class="btn btn-sm btn-secondary shadow-sm">
            <i class="fas fa-arrow-left fa-sm text-white-50"></i> Kembali ke Stok Gudang
        </a>
        </div>
    </div>

    <div class="card shadow mb-4">
        <div class="card-header py-3 border-bottom-warning">
            <h6 class="m-0 font-weight-bold text-warning">Daftar Barang Keluar / Sedang Digunakan</h6>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-bordered table-striped" id="dataTable" width="100%" cellspacing="0">
                    <thead class="thead-dark">
                        <tr>
                            <th>No</th>
                            <th>KODE</th>
                            <th>JENIS BARANG</th>
                            <th>SPEK DAN TYPE</th>
                            <th>ASAL BARANG</th>
                            <th>DIGUNAKAN UNTUK</th> <th>TANGGAL BERGERAK</th>
                            <th>KETERANGAN</th>
                            <th>AKSI</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        // QUERY JOIN LENGKAP
                        // Mengambil data transaksi + data detail barang + data jenis + data lokasi
                        $sql = "SELECT t.*, b.kode_barang, b.spesifikasi, j.nama_jenis, l.nama_lokasi
                                FROM tbl_transaksi_keluar t
                                JOIN tbl_barang b ON t.id_barang = b.id_barang
                                LEFT JOIN tbl_jenis j ON b.id_jenis = j.id_jenis
                                LEFT JOIN tbl_lokasi l ON b.id_lokasi = l.id_lokasi
                                ORDER BY t.tgl_keluar DESC";
                        
                        $result = $conn->query($sql);
                        $no = 1;

                        if ($result->num_rows > 0) {
                            while ($row = $result->fetch_assoc()) :
                        ?>
                            <tr>
                                <td><?= $no++; ?></td>
                                <td><?= htmlspecialchars($row['kode_barang']); ?></td>
                                <td><?= htmlspecialchars($row['nama_jenis']); ?></td>
                                <td><?= htmlspecialchars($row['spesifikasi']); ?></td>
                                <td><?= htmlspecialchars($row['nama_lokasi']); ?></td>
                                
                                <td class="font-weight-bold text-primary"><?= htmlspecialchars($row['penerima']); ?></td>
                                <td><?= date('d-M-Y', strtotime($row['tgl_keluar'])); ?></td>
                                <td><?= htmlspecialchars($row['keterangan']); ?></td>
                                
                                <td class="text-center">
                                    <a href="tabel_pergerakan_barang.php?hapus_id=<?= $row['id_transaksi']; ?>" 
                                       class="btn btn-warning btn-sm btn-batal">
                                        <i class="fas fa-undo"></i> Batal / Kembali
                                    </a>
                                </td>
                            </tr>
                        <?php 
                            endwhile; 
                        } else {
                            echo "<tr><td colspan='9' class='text-center'>Tidak ada data pergerakan barang (Semua barang ada di gudang).</td></tr>";
                        }
                        ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<?php require '../../includes/footer.php'; ?>

<script>
    // SweetAlert Hapus
        $('.btn-batal').on('click', function(e) {
            e.preventDefault();
            var href = $(this).attr('href');
            var nama = $(this).data('nama');
            Swal.fire({
                title: 'Hapus Trasnsaksi Keluar?',
                text: "Barang akan dihapus dari transaksi keluar.",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#d33',
                confirmButtonText: 'Ya, Hapus!'
            }).then((result) => {
                if (result.isConfirmed) document.location.href = href;
            })
        });
</script>