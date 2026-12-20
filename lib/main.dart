import 'package:flutter/material.dart';

import 'beranda.dart';
import 'core.dart';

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
