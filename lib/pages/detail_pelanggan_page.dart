import 'package:flutter/material.dart';

import '../models/pelanggan.dart';
import '../models/transaksi.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/ringkasan_card.dart';
import 'catat_transaksi_page.dart';

class DetailPelanggan extends StatefulWidget {
  final Pelanggan p;

  const DetailPelanggan({super.key, required this.p});

  @override
  State<DetailPelanggan> createState() => _DetailPelangganState();
}

class _DetailPelangganState extends State<DetailPelanggan> {
  Future<void> catat(bool bayar) async {
    final hasil = await Navigator.push<Transaksi>(
      context,
      MaterialPageRoute(
        builder: (_) => CatatTransaksi(
          bayar: bayar,
          sisa: widget.p.sisa,
          nama: widget.p.nama,
        ),
      ),
    );
    if (hasil != null && mounted) {
      setState(() => widget.p.transaksi.add(hasil));
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.p;
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.muda,
                foregroundColor: AppColors.hijau,
                child: Text(p.nama[0].toUpperCase()),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  p.nama,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          RingkasanCard(judul: 'Sisa Kasbon', nominal: p.sisa),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => catat(false),
                  child: const Text('+ Kasbon'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  onPressed: p.sisa > 0 ? () => catat(true) : null,
                  child: const Text('Bayar'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Riwayat Transaksi',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Divider(),
          for (final t in p.transaksi.reversed) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                t.nominal > 0
                    ? Icons.receipt_long_outlined
                    : Icons.payments_outlined,
                color: AppColors.hijau,
              ),
              title: Text(t.nominal > 0 ? 'Kasbon' : 'Bayar'),
              subtitle: Text(
                '${tanggal(t.waktu)}${t.catatan.isEmpty ? '' : '\n${t.catatan}'}',
              ),
              trailing: Text(
                '${t.nominal > 0 ? '+' : '-'} ${rupiah(t.nominal.abs())}',
                style: TextStyle(
                  color: t.nominal > 0 ? AppColors.hijau : Colors.red.shade700,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Divider(),
          ],
        ],
      ),
    );
  }
}
