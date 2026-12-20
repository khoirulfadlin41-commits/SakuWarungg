import 'package:flutter/material.dart';

import 'catat_transaksi_page.dart';
import 'core.dart';
import 'detail_pelanggan_page.dart';

void main() => runApp(const SakuWarung());

class SakuWarung extends StatelessWidget {
  const SakuWarung({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SakuWarung',
      theme: AppTheme.light,
      home: const Beranda(),
    );
  }
}

class Beranda extends StatefulWidget {
  const Beranda({super.key});

  @override
  State<Beranda> createState() => _BerandaState();
}

class _BerandaState extends State<Beranda> {
  final List<Pelanggan> daftar = [
    Pelanggan('Agil', 0)
      ..transaksi.addAll([
        Transaksi(300000, DateTime(2026, 12, 1), ''),
        Transaksi(-100000, DateTime(2026, 12, 10), ''),
        Transaksi(300000, DateTime(2026, 12, 15), ''),
      ]),
    Pelanggan('Irul', 350000),
    Pelanggan('Nela', 200000),
  ];

  String cari = '';
  final pencarian = TextEditingController();

  @override
  void dispose() {
    pencarian.dispose();
    super.dispose();
  }

  int get piutang => daftar.fold<int>(0, (total, p) => total + p.sisa);

  Future<void> tambah() async {
    final hasil = await showDialog<Pelanggan>(
      context: context,
      builder: (_) => const TambahKasbon(),
    );
    if (hasil != null && mounted) {
      pencarian.clear();
      setState(() {
        daftar.add(hasil);
        cari = '';
      });
    }
  }

  Widget _buildBody() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        RingkasanCard(judul: 'Total Piutang', nominal: piutang),
        const SizedBox(height: 20),
        TextField(
          controller: pencarian,
          decoration: const InputDecoration(
            hintText: 'Cari pelanggan...',
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: (value) => setState(() => cari = value),
        ),
        const SizedBox(height: 20),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Nama pelanggan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('Kasbon', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        const Divider(),
        for (final p in daftar)
          if (p.nama.toLowerCase().contains(cari.toLowerCase())) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: AppColors.muda,
                foregroundColor: AppColors.hijau,
                child: Text(p.nama[0].toUpperCase()),
              ),
              title: Text(p.nama),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.muda,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      rupiah(p.sisa),
                      style: const TextStyle(
                        color: AppColors.hijau,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailPelanggan(p: p)),
                );
                if (mounted) setState(() {});
              },
            ),
            const Divider(),
          ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 64,
        title: const AppLogo(height: 40),
      ),
      body: _buildBody(),
      floatingActionButton: FloatingActionButton(
        onPressed: tambah,
        backgroundColor: AppColors.hijau,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
