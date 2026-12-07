# KasirKu Mini

Dibuat oleh: Zulfa Zaemudin

Aplikasi kasir mobile sederhana untuk warung/kios kecil, dibangun dengan
Flutter sebagai proyek mata kuliah Pemrograman Berorientasi Objek (DTI3019).
Fokus proyek ini adalah penerapan konsep OOP pada kode Dart yang nyata.

## Fitur

- Katalog produk (makanan dan minuman)
- Detail produk beserta pajak per item
- Keranjang dan checkout dengan validasi stok
- Riwayat transaksi dan struk

## Cara Menjalankan

Prasyarat: Flutter SDK dan Android Studio (plugin Flutter dan Dart).

```bash
flutter pub get
flutter run
```

Pilih device (emulator Android atau HP fisik) sebelum menjalankan.

## Struktur Proyek

- `lib/models/` — model domain (abstraksi, inheritance, mixin, exception)
- `lib/services/` — logic penghubung model dengan data
- `lib/screens/` — layar utama (Katalog, Detail Produk, Keranjang, Riwayat)
- `lib/widgets/` — komponen UI yang dipakai berulang

## Pemetaan Konsep OOP

| Pertemuan | Konsep | File |
|---|---|---|
| 1 | Variabel dasar Dart | `lib/main.dart` (udah diganti) |
| 2 | Class, constructor, named constructor | `models/produk.dart` |
| 3 | Parameter positional, named, dan optional | `models/produk.dart` |
| 4 | Asosiasi, agregasi, komposisi, collections | `models/kasir.dart`, `models/keranjang.dart`, `models/transaksi.dart`, `models/item_transaksi.dart` |
| 5 | Abstraksi dan enkapsulasi | `models/produk.dart` |
| 6 | Inheritance dan mixin | `models/produk_makanan.dart`, `models/produk_minuman.dart`, `models/diskon_mixin.dart` |
| 7 | Polimorfisme dan implicit interface | `models/produk_makanan.dart`, `models/produk_minuman.dart`, `models/bisa_dicetak.dart` |
| 9 | Libraries (barrel file) | `models/models.dart` |
| 10 | Exception handling dan null safety | `models/exceptions.dart`, `models/produk.dart` |
| 11-12 | UI dan event handling | `screens/`, `widgets/`, `services/katalog_service.dart` |

## Jenis Relasi Antar Objek

- ## Jenis Relasi Antar Objek

- **Asosiasi**: `Kasir` memakai `Keranjang` lewat parameter method, tanpa menyimpannya sebagai field.
- **Agregasi**: `Keranjang` menyimpan daftar `ItemTransaksi` yang merujuk ke `Produk`; produk tetap ada di katalog walau keranjang dikosongkan.
- **Komposisi (terbatas)**: `Transaksi` menyimpan salinan daftar item yang tidak bisa diubah dari luar (`List.unmodifiable`)..
