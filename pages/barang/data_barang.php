<?php
require '../../includes/header.php';

// QUERY UTAMA:
// Hanya tampilkan barang yang status stok-nya 'ada'
// Mengambil semua data termasuk spesifikasi dan keterangan
$sql = "SELECT b.*, j.nama_jenis, l.nama_lokasi, s.nama_status 
        FROM tbl_barang b
        LEFT JOIN tbl_jenis j ON b.id_jenis = j.id_jenis
        LEFT JOIN tbl_lokasi l ON b.id_lokasi = l.id_lokasi
        LEFT JOIN tbl_status s ON b.id_status = s.id_status
        WHERE b.status_stok = 'ada' 
        ORDER BY b.id_barang DESC";

$result = $conn->query($sql);
?>

<div class="container-fluid">

    <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mb-0 text-gray-800">Dashboard Stok Gudang</h1>
        
        <div>
            <button class="btn btn-sm btn-primary shadow-sm mr-2" data-toggle="modal" data-target="#modalTambahBarang">
                <i class="fas fa-plus fa-sm text-white-50"></i> Tambah Barang
            </button>

            <a href="../transaksi/tabel_pergerakan_barang.php" class="btn btn-sm btn-warning shadow-sm">
                <i class="fas fa-history fa-sm text-white-50"></i> Lihat Riwayat / Barang Keluar
            </a>

            <a href="../../proses/report_excel.php" class="btn btn-sm btn-success shadow-sm">
                <i class="fas fa-file-excel fa-sm text-white-50"></i> Export Laporan Excel
            </a>
        </div>
    </div>

    <?php if (isset($_SESSION['info'])): ?>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <?= $_SESSION['info']; ?>
            <button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        </div>
        <?php unset($_SESSION['info']); ?>
    <?php endif; ?>

    <?php if (isset($_SESSION['error'])): ?>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <?= $_SESSION['error']; ?>
            <button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>
        </div>
        <?php unset($_SESSION['error']); ?>
    <?php endif; ?>

    <div class="card shadow mb-4">
        <div class="card-header py-3 border-bottom-primary">
            <h6 class="m-0 font-weight-bold text-primary">Daftar Barang Tersedia (Ready Stock)</h6>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-bordered table-hover" id="dataTable" width="100%" cellspacing="0">
                    <thead class="thead-light">
                        <tr>
                            <th>No</th>
                            <th>Kode</th>
                            <th>Nama Barang</th>
                            <th>Spesifikasi</th> <th>Jenis</th>
                            <th>Lokasi</th>
                            <th>Status Barang</th> 
                            <th>Keterangan</th> 
                            <th class="text-center" style="width: 150px;">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php 
                        $no = 1;
                        if ($result->num_rows > 0) {
                            while ($row = $result->fetch_assoc()) : 
                        ?>
                            <tr>
                                <td><?= $no++; ?></td>
                                <td><?= htmlspecialchars($row['kode_barang']); ?></td>
                                <td><?= htmlspecialchars($row['nama_barang']); ?></td>
                                
                                <td><?= htmlspecialchars($row['spesifikasi']); ?></td> 
                                
                                <td><?= htmlspecialchars($row['nama_jenis']); ?></td>
                                <td><?= htmlspecialchars($row['nama_lokasi']); ?></td>
                                
                                <td>
                                    <?php 
                                    $badge = 'secondary';
                                    $status_lower = strtolower($row['nama_status']);
                                    if(strpos($status_lower, 'normal') !== false) $badge = 'success';
                                    elseif(strpos($status_lower, 'rusak') !== false) $badge = 'danger';
                                    elseif(strpos($status_lower, 'servis') !== false) $badge = 'warning';
                                    ?>
                                    <span class="badge badge-<?= $badge; ?>"><?= htmlspecialchars($row['nama_status']); ?></span>
                                </td>

                                <td><?= htmlspecialchars($row['keterangan']); ?></td>

                                <td class="text-center">
                                    <a href="form_pergerakan_keluar.php?id=<?= $row['id_barang']; ?>" 
                                       class="btn btn-danger btn-sm mb-1" 
                                       title="Keluarkan Barang / Mutasi">
                                        <i class="fas fa-sign-out-alt"></i>
                                    </a>

                                    <a href="edit_barang.php?id=<?= $row['id_barang']; ?>" class="btn btn-info btn-sm mb-1" title="Edit Data">
                                        <i class="fas fa-edit"></i>
                                    </a>

                                    <a href="../../proses/proses_barang.php?act=hapus&id=<?= $row['id_barang']; ?>" 
                                       class="btn btn-secondary btn-sm mb-1 btn-hapus" 
                                       data-nama="<?= htmlspecialchars($row['nama_jenis']); ?>">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </td>
                            </tr>
                        <?php 
                            endwhile; 
                        } else {
                            echo "<tr><td colspan='9' class='text-center py-4'>Semua barang sedang keluar atau stok kosong.</td></tr>";
                        }
                        ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="modalTambahBarang" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Tambah Barang Baru</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            
            <form action="../../proses/proses_barang.php?act=tambah" method="POST">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Kode Barang</label>
                        <input type="text" name="kode_barang" class="form-control" required>
                    </div>
                    <div class="form-group">
                        <label>Nama Barang</label>
                        <input type="text" name="nama_barang" class="form-control" required>
                    </div>

                    <div class="form-group">
                        <label>Spesifikasi / Tipe</label>
                        <textarea name="spesifikasi" class="form-control" rows="2" placeholder="Contoh: RAM 8GB, Warna Hitam, Tahun 2023"></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label>Jenis</label>
                        <select name="id_jenis" class="form-control">
                            <?php 
                            $q_jenis = $conn->query("SELECT * FROM tbl_jenis");
                            while($j = $q_jenis->fetch_assoc()){
                                echo "<option value='".$j['id_jenis']."'>".$j['nama_jenis']."</option>";
                            }
                            ?>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Lokasi</label>
                        <select name="id_lokasi" class="form-control">
                            <?php 
                            $q_lok = $conn->query("SELECT * FROM tbl_lokasi");
                            while($l = $q_lok->fetch_assoc()){
                                echo "<option value='".$l['id_lokasi']."'>".$l['nama_lokasi']."</option>";
                            }
                            ?>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Status Barang (Kondisi Fisik)</label>
                        <select name="id_status" class="form-control">
                            <?php 
                            $q_stat = $conn->query("SELECT * FROM tbl_status");
                            while($s = $q_stat->fetch_assoc()){
                                echo "<option value='".$s['id_status']."'>".$s['nama_status']."</option>";
                            }
                            ?>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Keterangan</label>
                        <textarea name="keterangan" class="form-control" placeholder="Catatan tambahan..."></textarea>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-primary">Simpan</button>
                </div>
            </form>
        </div>
    </div>
</div>

<?php require '../../includes/footer.php'; ?>

<script>
    $(document).ready(function() {
        // Ketika tombol dengan class .btn-hapus diklik
        $('.btn-hapus').on('click', function(e) {
            e.preventDefault(); // Mencegah link langsung jalan
            
            var href = $(this).attr('href'); // Ambil link hapus
            var nama = $(this).data('nama'); // Ambil nama barang untuk pesan

            Swal.fire({
                title: 'Apakah Anda Yakin?',
                text: "Data barang '" + nama + "' akan dihapus permanen!",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#d33', // Warna merah untuk tombol hapus
                cancelButtonColor: '#3085d6', // Warna biru untuk tombol batal
                confirmButtonText: 'Ya, Hapus!',
                cancelButtonText: 'Batal'
            }).then((result) => {
                if (result.isConfirmed) {
                    // Jika user klik Ya, arahkan ke link penghapusan
                    document.location.href = href;
                }
            })
        });
    });
</script>