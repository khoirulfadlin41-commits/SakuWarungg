import 'package:flutter/material.dart';

import '../models/pelanggan.dart';
import '../theme/app_theme.dart';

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
