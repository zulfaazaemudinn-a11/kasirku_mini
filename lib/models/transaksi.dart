import 'item_transaksi.dart';
import 'bisa_dicetak.dart';

class Transaksi implements BisaDicetak {
  // ID dibuat otomatis saat objek Transaksi dibuat.
  final String idTransaksi =
      'TRX${DateTime.now().millisecondsSinceEpoch}';

  final List<ItemTransaksi> _items;

  Transaksi(List<ItemTransaksi> items)
      : _items = List.unmodifiable(items);

  List<ItemTransaksi> get items => List.unmodifiable(_items);

  double get totalHarga {
    double total = 0;

    for (final item in _items) {
      total += item.subtotal;
    }

    return total;
  }

  @override
  String cetakStruk() {
    final buffer = StringBuffer();

    buffer.writeln('=== STRUK: $idTransaksi ===');

    for (final item in _items) {
      buffer.writeln(
        '${item.produk.nama} x${item.jumlah} = Rp${item.subtotal.toStringAsFixed(0)}',
      );
    }

    buffer.writeln(
      'TOTAL: Rp${totalHarga.toStringAsFixed(0)}',
    );

    return buffer.toString();
  }
}