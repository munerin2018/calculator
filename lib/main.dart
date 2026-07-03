// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、電卓画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'calc/calculator_screen.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '電卓',
      debugShowCheckedModeBanner: false, // 右上のDEBUG帯を消す
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      home: const CalculatorScreen(),
    );
  }
}
