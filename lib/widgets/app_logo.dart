import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double height;

  const AppLogo({super.key, this.height = 38});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo_sakuwarung.png',
      height: height,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      semanticLabel: 'SakuWarung',
    );
  }
}
