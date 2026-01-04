<?php
require '../../includes/header.php';

// Ambil data status
$sql = "SELECT * FROM tbl_status ORDER BY id_status DESC";
$result = $conn->query($sql);
?>

<div class="container-fluid">

    <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mb-0 text-gray-800">Kelola Data Status Barang</h1>
        <button class="btn btn-sm btn-primary shadow-sm" data-toggle="modal" data-target="#modalTambah">
            <i class="fas fa-plus fa-sm text-white-50"></i> Tambah Status
        </button>
    </div>

    <?php if (isset($_SESSION['info'])): ?>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <?= $_SESSION['info']; ?>
            <button type="button" class="close" data-dismiss="alert"><span aria-hidden="true">&times;</span></button>
        </div>
        <?php unset($_SESSION['info']); ?>
    <?php endif; ?>

    <div class="card shadow mb-4">
        <div class="card-header py-3">
            <h6 class="m-0 font-weight-bold text-primary">Daftar Status / Kondisi</h6>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-bordered" id="dataTable" width="100%" cellspacing="0">
                    <thead class="bg-light">
                        <tr>
                            <th width="5%">No</th>
                            <th>Nama Status</th>
                            <th width="15%" class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php 
                        $no = 1;
                        while ($row = $result->fetch_assoc()) : 
                        ?>
                            <tr>
                                <td><?= $no++; ?></td>
                                <td><?= htmlspecialchars($row['nama_status']); ?></td>
                                <td class="text-center">
                                    <button class="btn btn-info btn-sm btn-edit" 
                                            data-id="<?= $row['id_status']; ?>" 
                                            data-nama="<?= $row['nama_status']; ?>"
                                            data-toggle="modal" data-target="#modalEdit">
                                        <i class="fas fa-edit"></i>
                                    </button>

                                    <a href="../../proses/proses_status.php?act=hapus&id=<?= $row['id_status']; ?>" 
                                       class="btn btn-danger btn-sm btn-hapus"
                                       data-nama="<?= $row['nama_status']; ?>">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </td>
                            </tr>
                        <?php endwhile; ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="modalTambah" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Tambah Status Baru</h5>
                <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
            </div>
            <form action="../../proses/proses_status.php?act=tambah" method="POST">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Nama Status</label>
                        <input type="text" name="nama_status" class="form-control" placeholder="Contoh: Rusak Ringan" required>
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

<div class="modal fade" id="modalEdit" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Edit Status</h5>
                <button type="button" class="close" data-dismiss="modal"><span>&times;</span></button>
            </div>
            <form action="../../proses/proses_status.php?act=edit" method="POST">
                <div class="modal-body">
                    <input type="hidden" name="id_status" id="edit_id">
                    <div class="form-group">
                        <label>Nama Status</label>
                        <input type="text" name="nama_status" id="edit_nama" class="form-control" required>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-success">Update</button>
                </div>
            </form>
        </div>
    </div>
</div>

<?php require '../../includes/footer.php'; ?>

<script>
$(document).ready(function() {
    // Script untuk mengisi Modal Edit secara otomatis
    $('.btn-edit').on('click', function() {
        var id = $(this).data('id');
        var nama = $(this).data('nama');
        
        $('#edit_id').val(id);
        $('#edit_nama').val(nama);
    });

    // Script SweetAlert untuk Hapus (Sama seperti table.php)
    $('.btn-hapus').on('click', function(e) {
        e.preventDefault();
        var href = $(this).attr('href');
        var nama = $(this).data('nama');

        Swal.fire({
            title: 'Hapus Status?',
            text: "Status '" + nama + "' akan dihapus. Barang dengan status ini mungkin akan kehilangan label statusnya.",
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