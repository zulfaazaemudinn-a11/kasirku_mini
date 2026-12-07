import 'exceptions.dart';
import 'keranjang.dart';
import 'transaksi.dart';

class Kasir {
  Transaksi layani(Keranjang keranjang) {
    if (keranjang.isi.isEmpty) {
      throw KeranjangKosongException(
        'Keranjang masih kosong, tidak bisa checkout',
      );
    }

    for (final item in keranjang.isi) {
      if (item.jumlah > item.produk.stok) {
        throw StokTidakCukupException(
          'Stok ${item.produk.nama} tidak mencukupi',
        );
      }
    }

    for (final item in keranjang.isi) {
      item.produk.kurangiStok(item.jumlah);
    }

    final transaksi = Transaksi(keranjang.isi);

    keranjang.kosongkan();

    return transaksi;
  }
}