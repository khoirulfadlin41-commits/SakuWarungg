import 'package:flutter/material.dart';

import 'pages/beranda_page.dart';
import 'theme/app_theme.dart';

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
