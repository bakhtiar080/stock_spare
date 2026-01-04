<?php
// 1. Panggil Header (Ini otomatis Connect DB, Cek Session, dan Tampil Navbar)
require '../../includes/header.php';

// 2. LOGIKA KHUSUS HALAMAN INI
// Cek apakah ID barang ada di URL
if (!isset($_GET['id']) || empty($_GET['id'])) {
    echo "<div class='container-fluid mt-4'><div class='alert alert-danger'>Error: ID Barang tidak ditemukan.</div></div>";
    require 'includes/footer.php';
    exit;
}

$id_barang = $_GET['id'];

// Ambil data barang yang akan diedit
$stmt = $conn->prepare("SELECT * FROM tbl_barang WHERE id_barang = ?");
$stmt->bind_param("i", $id_barang);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows === 0) {
    echo "<div class='container-fluid mt-4'><div class='alert alert-danger'>Error: Data barang tidak ditemukan.</div></div>";
    require 'includes/footer.php';
    exit;
}

$barang = $result->fetch_assoc();
$stmt->close();

// Ambil semua opsi untuk dropdown
$jenis_result = $conn->query("SELECT * FROM tbl_jenis ORDER BY nama_jenis ASC");
$status_result = $conn->query("SELECT * FROM tbl_status ORDER BY nama_status ASC");
$lokasi_result = $conn->query("SELECT * FROM tbl_lokasi ORDER BY nama_lokasi ASC");
?>

<div class="container-fluid">

    <h1 class="h3 mb-2 text-gray-800">Edit Barang</h1>

    <div class="card shadow mb-4">
        <div class="card-header py-3">
            <h6 class="m-0 font-weight-bold text-primary">Form Edit Stock Spare IT</h6>
        </div>
        <div class="card-body">
            
            <form action="../../proses/proses_barang.php?act=edit" method="POST">

                <input type="hidden" name="id_barang" value="<?php echo $barang['id_barang']; ?>">

                <div class="mb-2 row">
                    <label for="kode_barang" class="col-sm-2 col-form-label">Kode Barang</label>
                    <div class="col-sm-10">
                        <input type="text" class="form-control" id="kode_barang" name="kode_barang" value="<?php echo htmlspecialchars($barang['kode_barang']); ?>" readonly>
                    </div>
                </div>  

                <div class="mb-2 row">
                    <label for="nama_barang" class="col-sm-2 col-form-label">Nama Barang</label>
                    <div class="col-sm-10">
                        <input type="text" class="form-control" id="nama_barang" name="nama_barang" value="<?php echo htmlspecialchars($barang['nama_barang']); ?>" required>
                    </div>
                </div>

                <div class="mb-2 row">
                    <label for="spesifikasi" class="col-sm-2 col-form-label">Spesifikasi</label>
                    <div class="col-sm-10">
                        <textarea id="spesifikasi" class="form-control" name="spesifikasi" rows="3"><?php echo htmlspecialchars($barang['spesifikasi']); ?></textarea>
                    </div>
                </div> 
                
                <div class="mb-2 row">
                    <label for="jenisbarang" class="col-sm-2 col-form-label">Jenis Barang</label>
                    <div class="col-sm-10">
                        <select id="id_jenis" class="form-control" name="id_jenis" required>
                            <?php while($jenis = $jenis_result->fetch_assoc()): ?>
                                <option value="<?php echo $jenis['id_jenis']; ?>" <?php if($jenis['id_jenis'] == $barang['id_jenis']) echo 'selected'; ?>>
                                    <?php echo htmlspecialchars($jenis['nama_jenis']); ?>
                                </option>
                            <?php endwhile; ?>
                        </select>
                    </div>
                </div> 
            
                <div class="mb-2 row">
                    <label for="status" class="col-sm-2 col-form-label">Status Barang</label>
                    <div class="col-sm-10">
                        <select id="id_status" class="form-control" name="id_status" required>
                            <?php while($status = $status_result->fetch_assoc()): ?>
                                <option value="<?php echo $status['id_status']; ?>" <?php if($status['id_status'] == $barang['id_status']) echo 'selected'; ?>>
                                    <?php echo htmlspecialchars($status['nama_status']); ?>
                                </option>
                            <?php endwhile; ?>
                        </select>
                    </div>
                </div> 

                <div class="mb-2 row">
                    <label for="id_lokasi" class="col-sm-2 col-form-label">Lokasi Barang</label>
                    <div class="col-sm-10">
                        <div class="input-group">
                            <select id="id_lokasi" class="form-control" name="id_lokasi" required>
                                <?php while($lokasi = $lokasi_result->fetch_assoc()): ?>
                                    <option value="<?php echo $lokasi['id_lokasi']; ?>" <?php if($lokasi['id_lokasi'] == $barang['id_lokasi']) echo 'selected'; ?>>
                                        <?php echo htmlspecialchars($lokasi['nama_lokasi']); ?>
                                    </option>
                                <?php endwhile; ?>
                            </select>
                            <button type="button" class="btn btn-success" data-toggle="modal" data-target="#modalTambahLokasi">
                                +
                            </button>
                        </div>
                    </div>
                </div>

                <div class="mb-2 row">
                    <label for="keterangan" class="col-sm-2 col-form-label">Keterangan</label>
                    <div class="col-sm-10">
                        <textarea id="keterangan" class="form-control" name="keterangan" rows="3"><?php echo htmlspecialchars($barang['keterangan']); ?></textarea>
                    </div>
                </div> 
            
                <br>
                <button type="submit" class="btn btn-primary btn-icon-split">
                    <span class="icon text-white-50">
                        <i class="fas fa-save"></i>
                    </span>
                    <span class="text">Simpan Perubahan</span>
                </button>
                <a href="table.php" class="btn btn-secondary">Batal</a>
            </form>

        </div>
    </div>
</div>

<div class="modal fade" id="modalTambahLokasi" tabindex="-1">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Tambah Lokasi Baru</h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
        <label for="nama_lokasi_baru" class="form-label">Nama Lokasi Baru:</label>
        <input type="text" class="form-control" id="nama_lokasi_baru" placeholder="Contoh: Lemari Servis C-1">
        <div id="modal-error" class="text-danger mt-2" style="display:none;"></div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-dismiss="modal">Batal</button>
        <button type="button" class="btn btn-primary" id="btnSimpanLokasiBaru">Simpan</button>
      </div>
    </div>
  </div>
</div>

<?php require '../../includes/footer.php'; ?>


<script>
$(document).ready(function() {
    // 1. Saat tombol 'Simpan' di dalam modal diklik
    $("#btnSimpanLokasiBaru").on("click", function() {
        var namaLokasiBaru = $("#nama_lokasi_baru").val();
        
        // 2. Validasi sederhana
        if (namaLokasiBaru === "") {
            $("#modal-error").text("Nama lokasi tidak boleh kosong.").show();
            return;
        }

        // 3. Kirim data ke server via AJAX
        $.ajax({
            url: 'proses/simpan_lokasi_ajax.php', // Pastikan path file ini benar
            type: 'POST',
            data: { nama_lokasi: namaLokasiBaru },
            dataType: 'json',
            success: function(response) {
                if (response.success) {
                    // 4. Jika sukses, tambahkan opsi baru ke dropdown
                    var newOption = new Option(response.nama, response.id);
                    $("#id_lokasi").append(newOption);
                    
                    // 5. Langsung pilih opsi yang baru dibuat
                    $("#id_lokasi").val(response.id);
                    
                    // 6. Tutup modal dan bersihkan form modal
                    $("#modalTambahLokasi").modal('hide');
                    $("#nama_lokasi_baru").val("");
                    $("#modal-error").hide();
                } else {
                    // Tampilkan pesan error dari server
                    $("#modal-error").text(response.message).show();
                }
            },
            error: function() {
                $("#modal-error").text("Terjadi kesalahan koneksi. Coba lagi.").show();
            }
        });
    });
});
</script>