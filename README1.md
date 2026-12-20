import 'package:flutter/material.dart';

void main() => runApp(const SakuWarung());

const hijau = Color(0xFF53854C);
const muda = Color(0xFFE3EBD8);
const krem = Color(0xFFFAF7F0);

String rupiah(int n) => 'Rp ${n.toString().replaceAllMapped(
  RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.') }';
String tanggal(DateTime d) => '${d.day}/${d.month}/${d.year}';

class Transaksi {
final int nominal; // positif: kasbon, negatif: pembayaran
final DateTime waktu;
final String catatan;
Transaksi(this.nominal, this.waktu, this.catatan);
}

class Pelanggan {
final String nama;
final List<Transaksi> transaksi = [];
Pelanggan(this.nama, int awal) {
if (awal > 0) transaksi.add(Transaksi(awal, DateTime.now(), 'Kasbon awal'));
}
int get sisa => transaksi.fold<int>(0, (total, t) => total + t.nominal);
}

class SakuWarung extends StatelessWidget {
const SakuWarung({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'SakuWarung',
theme: ThemeData(
colorScheme: ColorScheme.fromSeed(seedColor: hijau),
scaffoldBackgroundColor: krem,
appBarTheme: const AppBarTheme(backgroundColor: krem, foregroundColor: hijau),
inputDecorationTheme: InputDecorationTheme(
border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
isDense: true,
),
filledButtonTheme: FilledButtonThemeData(
style: FilledButton.styleFrom(
backgroundColor: hijau, foregroundColor: Colors.white,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
minimumSize: const Size(0, 46),
),
),
),
home: const Beranda(),
);
}
}

// Kotak ringkasan yang dipakai di beberapa halaman.
Widget ringkasan(String judul, int nominal, {IconData ikon = Icons.account_balance_wallet_outlined}) {
return Container(
padding: const EdgeInsets.all(18),
decoration: BoxDecoration(color: muda, borderRadius: BorderRadius.circular(12)),
child: Row(children: [
Icon(ikon, color: hijau, size: 30),
const SizedBox(width: 14),
Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
Text(judul),
const SizedBox(height: 4),
Text(rupiah(nominal), style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: hijau)),
])),
]),
);
}

class Beranda extends StatefulWidget {
const Beranda({super.key});
@override
State<Beranda> createState() => \_BerandaState();
}

class \_BerandaState extends State<Beranda> {
final List<Pelanggan> daftar = [
Pelanggan('Bu Sari', 0)..transaksi.addAll([
Transaksi(300000, DateTime(2026, 12, 1), ''),
Transaksi(-100000, DateTime(2026, 12, 10), ''),
Transaksi(300000, DateTime(2026, 12, 15), ''),
]),
Pelanggan('Pak Budi', 350000),
Pelanggan('Kak Rina', 200000),
];
String cari = '';
final pencarian = TextEditingController();

@override
void dispose() { pencarian.dispose(); super.dispose(); }

int get piutang => daftar.fold<int>(0, (total, p) => total + p.sisa);

Future<void> tambah() async {
final hasil = await showDialog<Pelanggan>(
context: context,
builder: (\_) => const TambahKasbon(),
);
if (hasil != null && mounted) {
pencarian.clear();
setState(() { daftar.add(hasil); cari = ''; });
}
}

Widget beranda() {
return ListView(padding: const EdgeInsets.all(20), children: [
ringkasan('Total Piutang', piutang),
const SizedBox(height: 20),
TextField(
controller: pencarian,
decoration: const InputDecoration(hintText: 'Cari pelanggan...', prefixIcon: Icon(Icons.search)),
onChanged: (value) => setState(() => cari = value),
),
const SizedBox(height: 20),
const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
Text('Nama pelanggan', style: TextStyle(fontWeight: FontWeight.bold)),
Text('Kasbon', style: TextStyle(fontWeight: FontWeight.bold)),
]),
const Divider(),
for (final p in daftar)
if (p.nama.toLowerCase().contains(cari.toLowerCase())) ...[
ListTile(
contentPadding: EdgeInsets.zero,
leading: CircleAvatar(backgroundColor: muda, foregroundColor: hijau, child: Text(p.nama[0].toUpperCase())),
title: Text(p.nama),
trailing: Row(mainAxisSize: MainAxisSize.min, children: [
Container(
padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
decoration: BoxDecoration(color: muda, borderRadius: BorderRadius.circular(20)),
child: Text(rupiah(p.sisa), style: const TextStyle(color: hijau, fontWeight: FontWeight.bold)),
),
const Icon(Icons.chevron_right),
]),
onTap: () async {
await Navigator.push(context, MaterialPageRoute(builder: (\_) => DetailPelanggan(p: p)));
if (mounted) setState(() {});
},
),
const Divider(),
],
]);
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Row(children: [
Icon(Icons.storefront_outlined, color: hijau),
SizedBox(width: 8),
Text('SakuWarung', style: TextStyle(fontWeight: FontWeight.bold)),
]),
actions: const [Padding(padding: EdgeInsets.only(right: 16), child: Center(child: Text('Mobile 4', style: TextStyle(fontSize: 12))))],
),
body: beranda(),
floatingActionButton: FloatingActionButton(
onPressed: tambah, backgroundColor: hijau, foregroundColor: Colors.white,
shape: const CircleBorder(), child: const Icon(Icons.add),
),
);
}
}

// Modal tambah pelanggan dan kasbon awal.
class TambahKasbon extends StatefulWidget {
const TambahKasbon({super.key});
@override
State<TambahKasbon> createState() => \_TambahKasbonState();
}

class \_TambahKasbonState extends State<TambahKasbon> {
final nama = TextEditingController();
final nominal = TextEditingController();
final form = GlobalKey<FormState>();

@override
void dispose() { nama.dispose(); nominal.dispose(); super.dispose(); }

@override
Widget build(BuildContext context) {
return AlertDialog(
backgroundColor: krem,
title: Row(children: [
IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
const Expanded(child: Text('Tambah Kasbon', style: TextStyle(fontSize: 19))),
]),
scrollable: true,
content: Form(key: form, child: Column(mainAxisSize: MainAxisSize.min, children: [
const Icon(Icons.receipt_long_outlined, size: 48, color: hijau),
const SizedBox(height: 20),
TextFormField(controller: nama, decoration: const InputDecoration(labelText: 'Nama pelanggan', prefixIcon: Icon(Icons.person_outline)),
validator: (v) => (v ?? '').trim().isEmpty ? 'Nama wajib diisi' : null),
const SizedBox(height: 14),
TextFormField(controller: nominal, keyboardType: TextInputType.number,
decoration: const InputDecoration(labelText: 'Total kasbon', prefixText: 'Rp ', prefixIcon: Icon(Icons.payments_outlined)),
validator: (v) => (int.tryParse(v ?? '') ?? 0) <= 0 ? 'Masukkan nominal yang valid' : null),
])),
actions: [
TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
FilledButton(onPressed: () {
if (form.currentState!.validate()) {
Navigator.pop(context, Pelanggan(nama.text.trim(), int.parse(nominal.text)));
}
}, child: const Text('Simpan')),
],
);
}
}

class DetailPelanggan extends StatefulWidget {
final Pelanggan p;
const DetailPelanggan({super.key, required this.p});
@override
State<DetailPelanggan> createState() => \_DetailPelangganState();
}

class _DetailPelangganState extends State<DetailPelanggan> {
Future<void> catat(bool bayar) async {
final hasil = await Navigator.push<Transaksi>(context, MaterialPageRoute(
builder: (_) => CatatTransaksi(bayar: bayar, sisa: widget.p.sisa, nama: widget.p.nama),
));
if (hasil != null && mounted) setState(() => widget.p.transaksi.add(hasil));
}

@override
Widget build(BuildContext context) {
final p = widget.p;
return Scaffold(
appBar: AppBar(),
body: ListView(padding: const EdgeInsets.all(20), children: [
Row(children: [
CircleAvatar(backgroundColor: muda, foregroundColor: hijau, child: Text(p.nama[0].toUpperCase())),
const SizedBox(width: 12),
Expanded(child: Text(p.nama, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
]),
const SizedBox(height: 16),
ringkasan('Sisa Kasbon', p.sisa),
const SizedBox(height: 16),
Row(children: [
Expanded(child: OutlinedButton(onPressed: () => catat(false), child: const Text('+ Kasbon'))),
const SizedBox(width: 10),
Expanded(child: FilledButton(onPressed: p.sisa > 0 ? () => catat(true) : null, child: const Text('Bayar'))),
]),
const SizedBox(height: 24),
const Text('Riwayat Transaksi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
const Divider(),
for (final t in p.transaksi.reversed) ...[
ListTile(contentPadding: EdgeInsets.zero,
leading: Icon(t.nominal > 0 ? Icons.receipt_long_outlined : Icons.payments_outlined, color: hijau),
title: Text(t.nominal > 0 ? 'Kasbon' : 'Bayar'),
subtitle: Text('${tanggal(t.waktu)}${t.catatan.isEmpty ? '' : '\n${t.catatan}'}'),
trailing: Text('${t.nominal > 0 ? '+' : '-'} ${rupiah(t.nominal.abs())}',
style: TextStyle(color: t.nominal > 0 ? hijau : Colors.red.shade700, fontWeight: FontWeight.bold)),
),
const Divider(),
],
]),
);
}
}

class CatatTransaksi extends StatefulWidget {
final bool bayar;
final int sisa;
final String nama;
const CatatTransaksi({super.key, required this.bayar, required this.sisa, required this.nama});
@override
State<CatatTransaksi> createState() => \_CatatTransaksiState();
}

class \_CatatTransaksiState extends State<CatatTransaksi> {
final nominal = TextEditingController();
final catatan = TextEditingController();
final form = GlobalKey<FormState>();
DateTime waktu = DateTime.now();

@override
void dispose() { nominal.dispose(); catatan.dispose(); super.dispose(); }

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: Text(widget.bayar ? 'Catat Pembayaran' : 'Tambah Kasbon')),
body: Form(key: form, child: ListView(padding: const EdgeInsets.all(20), children: [
Icon(widget.bayar ? Icons.payments_outlined : Icons.receipt_long_outlined, size: 64, color: hijau),
const SizedBox(height: 16),
Text(widget.nama, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
const SizedBox(height: 12),
ringkasan('Sisa Kasbon', widget.sisa),
const SizedBox(height: 24),
TextFormField(controller: nominal, keyboardType: TextInputType.number,
decoration: InputDecoration(labelText: widget.bayar ? 'Nominal pembayaran' : 'Nominal kasbon', prefixText: 'Rp '),
validator: (v) {
final n = int.tryParse(v ?? '') ?? 0;
if (n <= 0) return 'Masukkan nominal yang valid';
if (widget.bayar && n > widget.sisa) return 'Melebihi sisa kasbon';
return null;
}),
const SizedBox(height: 16),
OutlinedButton.icon(icon: const Icon(Icons.calendar_today_outlined), label: Text(tanggal(waktu)), onPressed: () async {
final pilihan = await showDatePicker(context: context, initialDate: waktu,
firstDate: DateTime(2000), lastDate: DateTime.now());
if (pilihan != null && mounted) setState(() => waktu = pilihan);
}),
const SizedBox(height: 16),
TextFormField(controller: catatan, maxLines: 3, decoration: const InputDecoration(labelText: 'Catatan (opsional)')),
const SizedBox(height: 20),
FilledButton(onPressed: () {
if (form.currentState!.validate()) {
final n = int.parse(nominal.text);
Navigator.pop(context, Transaksi(widget.bayar ? -n : n, waktu, catatan.text.trim()));
}
}, child: const Text('Simpan')),
])),
);
}
}
