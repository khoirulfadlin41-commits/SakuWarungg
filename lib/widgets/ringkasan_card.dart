import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/formatters.dart';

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
