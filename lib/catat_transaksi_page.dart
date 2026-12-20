import 'package:flutter/material.dart';

import 'core.dart';

/// Dialog for adding a new customer with an initial debt (kasbon).
class TambahKasbon extends StatefulWidget {
  const TambahKasbon({super.key});

  @override
  State<TambahKasbon> createState() => _TambahKasbonState();
}

class _TambahKasbonState extends State<TambahKasbon> {
  final nama = TextEditingController();
  final nominal = TextEditingController();
  final form = GlobalKey<FormState>();

  @override
  void dispose() {
    nama.dispose();
    nominal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.krem,
      title: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
          ),
          const Expanded(
            child: Text('Tambah Kasbon', style: TextStyle(fontSize: 19)),
          ),
        ],
      ),
      scrollable: true,
      content: Form(
        key: form,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.receipt_long_outlined,
              size: 48,
              color: AppColors.hijau,
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: nama,
              decoration: const InputDecoration(
                labelText: 'Nama pelanggan',
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (v) =>
                  (v ?? '').trim().isEmpty ? 'Nama wajib diisi' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: nominal,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Total kasbon',
                prefixText: 'Rp ',
                prefixIcon: Icon(Icons.payments_outlined),
              ),
              validator: (v) => (int.tryParse(v ?? '') ?? 0) <= 0
                  ? 'Masukkan nominal yang valid'
                  : null,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () {
            if (form.currentState!.validate()) {
              Navigator.pop(
                context,
                Pelanggan(nama.text.trim(), int.parse(nominal.text)),
              );
            }
          },
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}

/// Screen for recording a debt addition (kasbon) or payment transaction.
class CatatTransaksi extends StatefulWidget {
  final bool bayar;
  final int sisa;
  final String nama;

  const CatatTransaksi({
    super.key,
    required this.bayar,
    required this.sisa,
    required this.nama,
  });

  @override
  State<CatatTransaksi> createState() => _CatatTransaksiState();
}

class _CatatTransaksiState extends State<CatatTransaksi> {
  final nominal = TextEditingController();
  final catatan = TextEditingController();
  final form = GlobalKey<FormState>();
  DateTime waktu = DateTime.now();

  @override
  void dispose() {
    nominal.dispose();
    catatan.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.bayar ? 'Catat Pembayaran' : 'Tambah Kasbon'),
      ),
      body: Form(
        key: form,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Icon(
              widget.bayar
                  ? Icons.payments_outlined
                  : Icons.receipt_long_outlined,
              size: 64,
              color: AppColors.hijau,
            ),
            const SizedBox(height: 16),
            Text(
              widget.nama,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            RingkasanCard(judul: 'Sisa Kasbon', nominal: widget.sisa),
            const SizedBox(height: 24),
            TextFormField(
              controller: nominal,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: widget.bayar
                    ? 'Nominal pembayaran'
                    : 'Nominal kasbon',
                prefixText: 'Rp ',
              ),
              validator: (v) {
                final n = int.tryParse(v ?? '') ?? 0;
                if (n <= 0) return 'Masukkan nominal yang valid';
                if (widget.bayar && n > widget.sisa) {
                  return 'Melebihi sisa kasbon';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              icon: const Icon(Icons.calendar_today_outlined),
              label: Text(tanggal(waktu)),
              onPressed: () async {
                final pilihan = await showDatePicker(
                  context: context,
                  initialDate: waktu,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now(),
                );
                if (pilihan != null && mounted) {
                  setState(() => waktu = pilihan);
                }
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: catatan,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Catatan (opsional)',
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () {
                if (form.currentState!.validate()) {
                  final n = int.parse(nominal.text);
                  Navigator.pop(
                    context,
                    Transaksi(
                      widget.bayar ? -n : n,
                      waktu,
                      catatan.text.trim(),
                    ),
                  );
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
