
import 'exceptions.dart';
import 'produk.dart';
import 'item_transaksi.dart';

class Keranjang {
  final List<ItemTransaksi> _isi = [];

  List<ItemTransaksi> get isi =>
      List.unmodifiable(_isi);

  void tambah(
      Produk produk, {
        required int jumlah,
      }) {
    if (jumlah <= 0) {
      throw ArgumentError(
        'Jumlah pembelian harus lebih dari nol',
      );
    }

    if (jumlah > produk.stok) {
      throw StokTidakCukupException('Stok ${produk.nama} tidak mencukupi');(
        'Stok ${produk.nama} tidak mencukupi',
      );
    }

    _isi.add(
      ItemTransaksi(
        produk: produk,
        jumlah: jumlah,
      ),
    );
  }

  int get jumlahItem => _isi.length;

  double get totalHarga {
    double total = 0;

    for (final item in _isi) {
      total += item.subtotal;
    }

    return total;
  }

  void kosongkan() {
    _isi.clear();
  }
}
