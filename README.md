# jawa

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

import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

const hijau = Color(0xFF14634F);

class MyApp extends StatelessWidget {
const MyApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Saku Warung',
debugShowCheckedModeBanner: false,
theme: ThemeData(colorSchemeSeed: hijau),
home: const HalamanKasbon(),
);
}
}

class HalamanKasbon extends StatefulWidget {
const HalamanKasbon({super.key});

@override
State<HalamanKasbon> createState() => \_HalamanKasbonState();
}

class \_HalamanKasbonState extends State<HalamanKasbon> {
final daftarKasbon = <({String nama, int jumlah})>[];
final angka = NumberFormat.decimalPattern('id_ID');

void tambahKasbon() {
final form = GlobalKey<FormState>();
String nama = '';
int jumlah = 0;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tambah Kasbon'),
        scrollable: true,
        content: Form(
          key: form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Nama'),
                textInputAction: TextInputAction.next,
                onChanged: (isi) => nama = isi.trim(),
                validator: (_) =>
                    nama.isEmpty ? 'Isi nama terlebih dahulu' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Jumlah kasbon',
                  prefixText: 'Rp ',
                  hintText: '15000',
                ),
                keyboardType: TextInputType.number,
                onChanged: (isi) => jumlah = int.tryParse(isi, radix: 10) ?? 0,
                validator: (_) =>
                    jumlah > 0 ? null : 'Masukkan angka lebih dari 0',
              ),
            ],
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () {
              if (!form.currentState!.validate()) return;
              setState(() {
                daftarKasbon.add((nama: nama, jumlah: jumlah));
              });
              Navigator.pop(context);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('Saku Warung'),
centerTitle: true,
backgroundColor: hijau,
foregroundColor: Colors.white,
),
body: Center(
child: daftarKasbon.isEmpty
? const Text(
'Belum ada kasbon',
style: TextStyle(color: Colors.black54),
)
: SizedBox(
width: 600,
child: ListView.separated(
padding: const EdgeInsets.fromLTRB(8, 8, 8, 88),
itemCount: daftarKasbon.length,
separatorBuilder: (_, _) => const Divider(height: 1),
itemBuilder: (context, index) {
final kasbon = daftarKasbon[index];
return ListTile(
title: Text(kasbon.nama),
trailing: Text(
'Rp ${angka.format(kasbon.jumlah)}',
style: const TextStyle(
color: hijau,
fontSize: 16,
fontWeight: FontWeight.bold,
),
),
);
},
),
),
),
floatingActionButton: FloatingActionButton(
onPressed: tambahKasbon,
tooltip: 'Tambah kasbon',
backgroundColor: hijau,
foregroundColor: Colors.white,
shape: const CircleBorder(),
child: const Icon(Icons.add),
),
);
}
}
