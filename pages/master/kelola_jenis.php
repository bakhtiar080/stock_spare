<?php
require '../../includes/header.php';

// Ambil data jenis (Hanya id dan nama)
$sql = "SELECT * FROM tbl_jenis ORDER BY id_jenis DESC";
$result = $conn->query($sql);
?>

<div class="container-fluid">

    <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mb-0 text-gray-800">Kelola Jenis Barang</h1>
        <button class="btn btn-sm btn-primary shadow-sm" data-toggle="modal" data-target="#modalTambahJenis">
            <i class="fas fa-plus fa-sm text-white-50"></i> Tambah Jenis Baru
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
            <h6 class="m-0 font-weight-bold text-primary">Daftar Jenis Barang</h6>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-bordered table-hover" id="dataTable" width="100%" cellspacing="0">
                    <thead class="thead-light">
                        <tr>
                            <th width="10%">No</th>
                            <th>Nama Jenis</th>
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
                                <td><?= htmlspecialchars($row['nama_jenis']); ?></td>
                                <td class="text-center">
                                    <button type="button" class="btn btn-info btn-sm btn-edit" 
                                            data-id="<?= $row['id_jenis']; ?>"
                                            data-nama="<?= htmlspecialchars($row['nama_jenis']); ?>"
                                            data-toggle="modal" data-target="#modalEditJenis">
                                        <i class="fas fa-edit"></i> Edit
                                    </button>

                                    <a href="../../proses/proses_jenis.php?act=hapus&id=<?= $row['id_jenis']; ?>" 
                                    class="btn btn-danger btn-sm btn-hapus"
                                    data-nama="<?= htmlspecialchars($row['nama_jenis']); ?>">
                                        <i class="fas fa-trash"></i> Hapus
                                    </a>
                                </td>
                            </tr>
                        <?php 
                            endwhile;
                        } else {
                            echo "<tr><td colspan='3' class='text-center'>Belum ada data jenis barang.</td></tr>";
                        } 
                        ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</div>

<div class="modal fade" id="modalTambahJenis" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header bg-primary text-white">
                <h5 class="modal-title">Tambah Jenis Baru</h5>
                <button type="button" class="close text-white" data-dismiss="modal">&times;</button>
            </div>
            <form action="../../proses/proses_jenis.php?act=tambah" method="POST">
                <div class="modal-body">
                    <div class="form-group">
                        <label>Nama Jenis <span class="text-danger">*</span></label>
                        <input type="text" name="nama_jenis" class="form-control" placeholder="Contoh: Elektronik" required>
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

<div class="modal fade" id="modalEditJenis" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header bg-info text-white">
                <h5 class="modal-title">Edit Jenis Barang</h5>
                <button type="button" class="close text-white" data-dismiss="modal">&times;</button>
            </div>
            <form action="../../proses/proses_jenis.php?act=edit" method="POST">
                <div class="modal-body">
                    <input type="hidden" name="id_jenis" id="edit_id">

                    <div class="form-group">
                        <label>Nama Jenis <span class="text-danger">*</span></label>
                        <input type="text" name="nama_jenis" id="edit_nama" class="form-control" required>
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
        $('.btn-edit').on('click', function() {
            var id = $(this).data('id');
            var nama = $(this).data('nama');
            
            $('#edit_id').val(id);
            $('#edit_nama').val(nama);
        });
    });

    $(document).ready(function() {
        // Ketika tombol dengan class .btn-hapus diklik
        $('.btn-hapus').on('click', function(e) {
            e.preventDefault(); // Mencegah link langsung jalan
            
            var href = $(this).attr('href'); // Ambil link hapus
            var nama = $(this).data('nama'); // Ambil nama barang untuk pesan

            Swal.fire({
                title: 'Apakah Anda Yakin?',
                text: "Data jenis '" + nama + "' akan dihapus permanen!",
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