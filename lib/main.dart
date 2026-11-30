import 'models/produk_makanan.dart';
import 'models/keranjang.dart';
import 'models/kasir.dart';
import 'models/exceptions.dart';

void main() {
  final p1 = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);
  try {
    p1.tambahStok(-5);
  } on ArgumentError catch (e) {
    print('D1 ditolak: ${e.message}');
  }
  print('Stok: ${p1.stok}');          // 2 (tidak jadi -3)
  print('Tersedia: ${p1.tersedia}');  // true

  print('--- Checkout melebihi stok ---');
  prosesCheckout(jumlah: 5); // gagal
  print('--- Checkout wajar ---');
  prosesCheckout(jumlah: 1); // berhasil

  print('--- Null safety ---');
  final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);
  print(produk.catatan ?? 'Belum ada catatan'); // Belum ada catatan
  print(produk.waktuRestockTerakhir);           // null
  produk.tambahStok(5, 'dari supplier');
  print(produk.catatan);                        // dari supplier
  print(produk.waktuRestockTerakhir);           // berisi DateTime
}

void prosesCheckout({required int jumlah}) {
  final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);
  final keranjang = Keranjang();

  try {
    keranjang.tambah(produk, jumlah: jumlah);
    final transaksi = Kasir().layani(keranjang);
    print('Checkout berhasil, item: ${transaksi.items.length}');
  } on StokTidakCukupException catch (e) {
    print('Gagal: ${e.pesan}');
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.pesan}');
  } finally {
    print('Proses checkout selesai diproses.');
  }
}