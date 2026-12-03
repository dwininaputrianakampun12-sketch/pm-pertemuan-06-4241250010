# katalog_oleh_oleh

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

---

## Praktikum 7 – Keranjang Belanja

### Perbandingan Provider dan Cubit

#### 1. Jumlah perubahan kode

| Aspek | Provider | Cubit |
|---|---:|---:|
| File berubah | 7 | 8 |
| Baris ditambahkan | 254 | 295 |
| Baris dihapus | 11 | 13 |

#### 2. Lokasi logika bisnis

Pada Provider, logika bisnis keranjang disimpan dalam `KeranjangModel` yang menggunakan `ChangeNotifier`. Sementara itu, pada Cubit, logika bisnis dikelola oleh `KeranjangCubit` dan perubahan data disampaikan melalui `KeranjangState`.

#### 3. Cara UI mengetahui perubahan

Provider menggunakan `context.watch` dan `context.select` untuk mengamati perubahan data. Cubit menggunakan `BlocBuilder` dan `context.select` untuk membaca perubahan state dan memperbarui tampilan.

#### 4. Kemudahan pengujian

Keduanya dapat diuji menggunakan unit test. Provider diuji melalui pemanggilan method dan notifikasi `ChangeNotifier`, sedangkan Cubit diuji melalui perubahan nilai `cubit.state`. Dalam praktikum ini, keduanya berhasil menjalankan pengujian.

#### 5. Pilihan untuk proyek akhir

Saya memilih Provider untuk proyek akhir karena implementasinya lebih sederhana dan mudah dipahami untuk pengelolaan state aplikasi yang tidak terlalu kompleks.
