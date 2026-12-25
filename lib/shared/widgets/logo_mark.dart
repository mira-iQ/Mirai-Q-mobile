import 'package:flutter/material.dart';

class LogoMark extends StatelessWidget {
  const LogoMark({super.key, this.height = 32});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/mirai-q-logo.png',
      height: height,
      semanticLabel: 'Mirai-Q logo',
      filterQuality: FilterQuality.high,
    );
  }
}
