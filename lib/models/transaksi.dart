class Transaksi {
  final int nominal; // Positive: debt (kasbon), negative: payment
  final DateTime waktu;
  final String catatan;

  Transaksi(this.nominal, this.waktu, this.catatan);
}
