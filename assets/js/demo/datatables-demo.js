// // Call the dataTables jQuery plugin
// $(document).ready(function() {
//   $('#dataTable').DataTable();
// });

$(document).ready(function() {
  // Inisialisasi DataTables pada tabel dengan id="dataTable"
  $('#dataTable').DataTable({
    // Menambahkan layout untuk tombol (B) di atas tabel
    dom: 'Bfrtip',
    
    // Menentukan tombol-tombol yang ingin ditampilkan
    buttons: [
        'copy', 'csv', 'print'
    ]
  });
});