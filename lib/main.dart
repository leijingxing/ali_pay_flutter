import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'pages/main_page.dart';

void main() {
  runApp(const AlipayApp());
}

class AlipayApp extends StatelessWidget {
  const AlipayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alipay Flutter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const MainPage(),
    );
  }
}