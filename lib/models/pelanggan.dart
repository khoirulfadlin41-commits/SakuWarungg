import 'transaksi.dart';

class Pelanggan {
  final String nama;
  final List<Transaksi> transaksi = [];

  Pelanggan(this.nama, int awal) {
    if (awal > 0) {
      transaksi.add(Transaksi(awal, DateTime.now(), 'Kasbon awal'));
    }
  }

  int get sisa => transaksi.fold<int>(0, (total, t) => total + t.nominal);
}
