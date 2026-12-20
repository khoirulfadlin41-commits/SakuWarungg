String rupiah(int n) =>
    'Rp ${n.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.')}';

String tanggal(DateTime d) => '${d.day}/${d.month}/${d.year}';
