import 'exceptions.dart';

abstract class Produk {
  final String kode;

  String nama;
  String kategori;

  String? catatan;
  DateTime? waktuRestockTerakhir;

  double _harga;
  int _stok;

  bool get tersedia => _stok > 0;

  Produk(
      this.kode,
      this.nama,
      this.kategori,
      double hargaAwal,
      int stokAwal,
      )   : _harga = hargaAwal,
        _stok = stokAwal {
    if (hargaAwal < 0) {
      throw ArgumentError('Harga tidak boleh negatif');
    }

    if (stokAwal < 0) {
      throw ArgumentError('Stok tidak boleh negatif');
    }
  }

  Produk.baru(String kode, String nama, String kategori, double harga)
      : this(kode, nama, kategori, harga, 0);

  Produk.restok(
      String kode, String nama, String kategori, double harga, int stokAwal)
      : this(kode, nama, kategori, harga, stokAwal);
  // ubah di branch fitur-diskon
  double get harga => _harga;

  int get stok => _stok;

  set harga(double nilai) {
    if (nilai < 0) {
      throw ArgumentError('Harga tidak boleh negatif');
    }

    _harga = nilai;
  }

  double hitungPajak();

  String tampilkanInfo(String prefix) =>
      '$prefix$nama - Rp${_harga.toStringAsFixed(0)}';

  void tambahStok(int jumlah, [String? catatan]) {
    if (jumlah <= 0) {
      throw ArgumentError('Jumlah stok harus positif');
    }

    _stok += jumlah;
    waktuRestockTerakhir = DateTime.now();
    if (catatan != null) this.catatan = catatan;
  }

  void kurangiStok(int jumlah) {
    if (jumlah <= 0) {
      throw ArgumentError('Jumlah harus positif');
    }

    if (jumlah > _stok) {
      throw StokTidakCukupException(
        'Stok $nama tidak cukup (tersedia: $_stok, diminta: $jumlah)',
      );
    }

    _stok -= jumlah;
  }

  void aturDiskon(double persen) {
    if (persen < 0 || persen > 100) {
      throw ArgumentError(
        'Diskon harus antara 0 sampai 100 persen',
      );
    }

    _harga = _harga * (1 - persen / 100);
  }
}