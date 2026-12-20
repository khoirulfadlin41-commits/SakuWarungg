import 'package:flutter/material.dart';

// -----------------------------------------------------------------------------
// Theme & Colors
// -----------------------------------------------------------------------------

class AppColors {
  AppColors._();

  static const Color hijau = Color(0xFF53854C);
  static const Color muda = Color(0xFFE3EBD8);
  static const Color krem = Color(0xFFFAF7F0);
}

class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.hijau),
        scaffoldBackgroundColor: AppColors.krem,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.krem,
          foregroundColor: AppColors.hijau,
          surfaceTintColor: Colors.transparent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          isDense: true,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.hijau,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            minimumSize: const Size(0, 46),
          ),
        ),
      );
}

// -----------------------------------------------------------------------------
// Formatters
// -----------------------------------------------------------------------------

String rupiah(int n) =>
    'Rp ${n.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.')}';

String tanggal(DateTime d) => '${d.day}/${d.month}/${d.year}';

// -----------------------------------------------------------------------------
// Models
// -----------------------------------------------------------------------------

class Transaksi {
  final int nominal; // Positive: debt (kasbon), negative: payment
  final DateTime waktu;
  final String catatan;

  Transaksi(this.nominal, this.waktu, this.catatan);
}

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

// -----------------------------------------------------------------------------
// Shared Widgets
// -----------------------------------------------------------------------------

class AppLogo extends StatelessWidget {
  final double height;

  const AppLogo({super.key, this.height = 38});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo_sakuwarung.png',
      height: height,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      semanticLabel: 'SakuWarung',
    );
  }
}

/// Summary card reused across multiple screens.
class RingkasanCard extends StatelessWidget {
  final String judul;
  final int nominal;
  final IconData ikon;

  const RingkasanCard({
    super.key,
    required this.judul,
    required this.nominal,
    this.ikon = Icons.account_balance_wallet_outlined,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.muda,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(ikon, color: AppColors.hijau, size: 30),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(judul),
                const SizedBox(height: 4),
                Text(
                  rupiah(nominal),
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: AppColors.hijau,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
