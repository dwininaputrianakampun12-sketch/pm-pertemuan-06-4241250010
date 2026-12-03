
import 'package:flutter_test/flutter_test.dart';
import 'package:katalog_oleh_oleh/data.dart';
import 'package:katalog_oleh_oleh/keranjang_model.dart';

void main() {
  test('Tambah dan kurangi memperbarui jumlah dan total', () {
    final k = KeranjangModel();
    var notifikasi = 0;

    k.addListener(() => notifikasi++);

    k.tambah(daftarProduk[0]); // Kopi Sidikalang 45.000
    k.tambah(daftarProduk[0]);
    k.tambah(daftarProduk[1]); // Bolu Meranti 80.000

    expect(k.jumlahItem, 3);
    expect(k.total, 45000 * 2 + 80000);

    k.kurangi(daftarProduk[0]);

    expect(k.jumlahItem, 2);
    expect(k.total, 45000 + 80000);
    expect(notifikasi, 4);

    k.dispose();
  });
}
