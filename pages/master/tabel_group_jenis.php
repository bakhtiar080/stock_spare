<?php
require 'includes/header.php';

// QUERY: Wajib urut berdasarkan Jenis agar logika reset nomor berfungsi
$sql = "SELECT b.*, j.nama_jenis, l.nama_lokasi, s.nama_status 
        FROM tbl_barang b
        LEFT JOIN tbl_jenis j ON b.id_jenis = j.id_jenis
        LEFT JOIN tbl_lokasi l ON b.id_lokasi = l.id_lokasi
        LEFT JOIN tbl_status s ON b.id_status = s.id_status
        ORDER BY j.nama_jenis ASC, b.nama_barang ASC";

$result = $conn->query($sql);
?>

<div class="container-fluid">

    <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mb-0 text-gray-800">Stok Barang (Grouped DataTables)</h1>
    </div>

    <div class="card shadow mb-4">
        <div class="card-header py-3">
            <h6 class="m-0 font-weight-bold text-primary">Data Stok per Kategori</h6>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-bordered table-hover" id="dataTableGroup" width="100%" cellspacing="0">
                    <thead class="thead-dark">
                        <tr>
                            <th width="5%">No</th>
                            <th>Kode</th>
                            <th>Nama Barang</th>
                            <th>Spesifikasi</th>
                            <th>Jenis Barang</th> <th>Lokasi</th>
                            <th>Status</th>
                            <th class="text-center">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php 
                        // Variabel Bantuan
                        $no = 1;
                        $current_jenis = ""; // Untuk melacak jenis baris sebelumnya

                        if ($result->num_rows > 0) {
                            while ($row = $result->fetch_assoc()) : 
                                
                                // Ambil nama jenis saat ini
                                $jenis_sekarang = !empty($row['nama_jenis']) ? $row['nama_jenis'] : 'Tanpa Kategori';

                                // --- LOGIKA RESET NOMOR ---
                                // Jika jenis baris ini BEDA dengan sebelumnya, reset nomor jadi 1
                                if ($jenis_sekarang != $current_jenis) {
                                    $no = 1; 
                                    $current_jenis = $jenis_sekarang; // Update pelacak
                                }
                        ?>
                            <tr>
                                <td><?= $no++; ?></td> <td><?= htmlspecialchars($row['kode_barang']); ?></td>
                                <td style="font-weight: 500;"><?= htmlspecialchars($row['nama_barang']); ?></td>
                                <td><?= htmlspecialchars($row['spesifikasi']); ?></td>
                                
                                <td><?= htmlspecialchars($jenis_sekarang); ?></td>
                                
                                <td><?= htmlspecialchars($row['nama_lokasi']); ?></td>
                                <td><?= htmlspecialchars($row['nama_status']); ?></td>

                                <td class="text-center">
                                    <a href="edit_form.php?id=<?= $row['id_barang']; ?>" class="btn btn-info btn-circle btn-sm">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    
                                    <a href="form_pergerakan_keluar.php?id=<?= $row['id_barang']; ?>" 
                                       class="btn btn-danger btn-sm mb-1" 
                                       title="Keluarkan Barang / Mutasi">
                                        <i class="fas fa-sign-out-alt"></i>
                                    </a>

                                    <a href="proses/proses_barang.php?act=hapus&id=<?= $row['id_barang']; ?>" 
                                       class="btn btn-danger btn-circle btn-sm btn-hapus"
                                       data-nama="<?= htmlspecialchars($row['nama_barang']); ?>">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </td>
                            </tr>
                        <?php 
                            endwhile;
                        } 
                        ?>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</div>

<?php require 'includes/footer.php'; ?>

<style>
    tr.group,
    tr.group:hover {
        background-color: #eaecf4 !important; /* Warna Abu Muda */
        color: #4e73df; /* Warna Biru Utama */
        font-weight: bold;
        font-size: 1.1em;
        cursor: pointer;
    }
</style>

<script>
    $(document).ready(function() {
        
        // Inisialisasi DataTable dengan Grouping
        var table = $('#dataTableGroup').DataTable({
            "columnDefs": [
                { "visible": false, "targets": 4 } // Sembunyikan Kolom Jenis (Index 4)
            ],
            "order": [[ 4, 'asc' ]], // Urutkan berdasarkan Jenis (Index 4)
            "displayLength": 50,     // Menampilkan 50 data agar grup terlihat jelas
            "drawCallback": function ( settings ) {
                var api = this.api();
                var rows = api.rows( {page:'current'} ).nodes();
                var last = null;
    
                // Loop data kolom ke-4 (Jenis) untuk menyisipkan baris grup
                api.column(4, {page:'current'} ).data().each( function ( group, i ) {
                    if ( last !== group ) {
                        $(rows).eq( i ).before(
                            '<tr class="group"><td colspan="8"><i class="fas fa-tag mr-2"></i>Kategori: ' + group + '</td></tr>'
                        );
                        last = group;
                    }
                } );
            }
        });
    
        // Fitur: Klik header grup untuk ubah urutan (Ascending/Descending)
        $('#dataTableGroup tbody').on( 'click', 'tr.group', function () {
            var currentOrder = table.order()[0];
            if ( currentOrder[0] === 4 && currentOrder[1] === 'asc' ) {
                table.order( [ 4, 'desc' ] ).draw();
            } else {
                table.order( [ 4, 'asc' ] ).draw();
            }
        });

        // SweetAlert Hapus
        $('.btn-hapus').on('click', function(e) {
            e.preventDefault();
            var href = $(this).attr('href');
            var nama = $(this).data('nama');
            Swal.fire({
                title: 'Hapus Barang?',
                text: "Barang '" + nama + "' akan dihapus.",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#d33',
                confirmButtonText: 'Ya, Hapus!'
            }).then((result) => {
                if (result.isConfirmed) document.location.href = href;
            })
        });

    });
</script>