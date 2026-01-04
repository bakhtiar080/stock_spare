<?php
// Pastikan path header benar
require '../../includes/header.php';

// Ambil data lokasi dari database
$sql = "SELECT * FROM tbl_lokasi ORDER BY id_lokasi DESC";
$result = $conn->query($sql);
?>

<div class="container-fluid">

    <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mb-0 text-gray-800">Kelola Lokasi Barang</h1>
        <button class="btn btn-sm btn-primary shadow-sm" data-toggle="modal" data-target="#modalTambahLokasi">
            <i class="fas fa-plus fa-sm text-white-50"></i> Tambah Lokasi Baru
        </button>
    </div>

    <?php if (isset($_SESSION['info'])): ?>
        <div class="alert alert-success alert-dismissible fade show">
            <?= $_SESSION['info']; ?>
            <button type="button" class="close" data-dismiss="alert">&times;</button>
        </div>
        <?php unset($_SESSION['info']); ?>
    <?php endif; ?>

    <?php if (isset($_SESSION['error'])): ?>
        <div class="alert alert-danger alert-dismissible fade show">
            <?= $_SESSION['error']; ?>
            <button type="button" class="close" data-dismiss="alert">&times;</button>
        </div>
        <?php unset($_SESSION['error']); ?>
    <?php endif; ?>

    <div class="card shadow mb-4">
        <div class="card-header py-3 border-bottom-primary">
            <h6 class="m-0 font-weight-bold text-primary">Daftar Lokasi Penyimpanan</h6>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-bordered table-hover" id="dataTable" width="100%" cellspacing="0">
                    <thead class="thead-light">
                        <tr>
                            <th width="10%">No</th>
                            <th>Nama Lokasi</th>
                            <th width="20%" class="text-center">Aksi</th>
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
                                <td><?= htmlspecialchars($row['nama_lokasi']); ?></td>
                                <td class="text-center">
                                    <button type="button" class="btn btn-info btn-sm btn-edit" 
                                            data-id="<?= $row['id_lokasi']; ?>"
                                            data-nama="<?= htmlspecialchars($row['nama_lokasi']); ?>"
                                            data-toggle="modal" data-target="#modalEditLokasi">
                                        <i class="fas fa-edit"></i> Edit
                                    </button>

                                    <a href="../../proses/proses_lokasi.php?act=hapus&id=<?= $row['id_lokasi']; ?>" 
                                       class="btn btn-danger btn-sm btn-hapus"
                                       data-nama="<?= htmlspecialchars($row['nama_lokasi']); ?>">
                                        <i class="fas fa-trash"></i> Hapus
                                    </a>
                                </td>
                            </tr>
                        <?php 
                            endwhile;
                        } else {
                            echo "<tr><td colspan='3' class='text-center'>Belum ada data lokasi.</td></tr>";
                        } 
                        ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</div>

<div class="modal fade" id="modalTambahLokasi" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title">Tambah Lokasi Baru</h5>
                <button type="button" class="close text-white" data-dismiss="modal">&times;</button>
            </div>
            <form action="../../proses/proses_lokasi.php?act=tambah" method="POST">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Nama Lokasi / Rak <span class="text-danger">*</span></label>
                        <input type="text" name="nama_lokasi" class="form-control" placeholder="Contoh: Rak A1, Gudang Utama" required>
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

<div class="modal fade" id="modalEditLokasi" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header bg-info text-white">
                <h5 class="modal-title">Edit Lokasi</h5>
                <button type="button" class="close text-white" data-dismiss="modal">&times;</button>
            </div>
            <form action="../../proses/proses_lokasi.php?act=edit" method="POST">
                <div class="modal-body">
                    <input type="hidden" name="id_lokasi" id="edit_id">
                    <div class="form-group">
                        <label>Nama Lokasi / Rak <span class="text-danger">*</span></label>
                        <input type="text" name="nama_lokasi" id="edit_nama" class="form-control" required>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-info">Update</button>
                </div>
            </form>
        </div>
    </div>
</div>

<?php require '../../includes/footer.php'; ?>

<script>
    $(document).ready(function() {
        // Logika Pindah Data ke Modal Edit
        $('.btn-edit').on('click', function() {
            var id = $(this).data('id');
            var nama = $(this).data('nama');
            $('#edit_id').val(id);
            $('#edit_nama').val(nama);
        });

        // Logika Hapus dengan SweetAlert
        $('.btn-hapus').on('click', function(e) {
            e.preventDefault();
            var href = $(this).attr('href');
            var nama = $(this).data('nama');

            Swal.fire({
                title: 'Hapus Lokasi?',
                text: "Lokasi '" + nama + "' akan dihapus permanen.",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#d33',
                cancelButtonColor: '#3085d6',
                confirmButtonText: 'Ya, Hapus!'
            }).then((result) => {
                if (result.isConfirmed) {
                    document.location.href = href;
                }
            })
        });
    });
</script>