// =============================================================
// calculator_screen.dart
// 電卓の画面です。
//   ・上に表示パネル
//   ・下にボタン（数字・四則演算・C・±・%・.・=）
//   ・キーボード入力にも対応（数字 / + - * / Enter Backspace Esc）
// 計算の中身は calculator_logic.dart に分けています。
// =============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'calculator_logic.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  final Calculator _calc = Calculator();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  // -----------------------------------------------------------
  // ボタンが押されたとき：種類に応じてロジックを呼ぶ
  // -----------------------------------------------------------
  void _onButton(String label) {
    setState(() {
      switch (label) {
        case 'C':
          _calc.clear();
          break;
        case '±':
          _calc.toggleSign();
          break;
        case '%':
          _calc.percent();
          break;
        case '=':
          _calc.equals();
          break;
        case '.':
          _calc.inputDot();
          break;
        case '+':
        case '-':
        case '×':
        case '÷':
          _calc.setOperator(label);
          break;
        default:
          _calc.inputDigit(label); // 0〜9
      }
    });
  }

  // -----------------------------------------------------------
  // キーボード入力をボタン操作に変換
  // -----------------------------------------------------------
  void _onKey(KeyEvent event) {
    if (event is! KeyDownEvent) return;
    final ch = event.character;

    if (ch != null && RegExp(r'[0-9]').hasMatch(ch)) {
      _onButton(ch);
      return;
    }
    switch (ch) {
      case '.':
        _onButton('.');
        return;
      case '+':
        _onButton('+');
        return;
      case '-':
        _onButton('-');
        return;
      case '*':
        _onButton('×');
        return;
      case '/':
        _onButton('÷');
        return;
      case '=':
        _onButton('=');
        return;
    }
    // 文字以外のキー
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter) {
      _onButton('=');
    } else if (key == LogicalKeyboardKey.backspace) {
      setState(() => _calc.backspace());
    } else if (key == LogicalKeyboardKey.escape) {
      _onButton('C');
    }
  }

  // ===========================================================
  // 画面
  // ===========================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF202020),
      body: SafeArea(
        child: KeyboardListener(
          focusNode: _focusNode,
          autofocus: true,
          onKeyEvent: _onKey,
          child: Column(
            children: [
              _buildDisplay(),
              Expanded(child: _buildButtons()),
            ],
          ),
        ),
      ),
    );
  }

  // 表示パネル（右寄せ・大きめ）
  Widget _buildDisplay() {
    return Container(
      alignment: Alignment.bottomRight,
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 20),
      width: double.infinity,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          _calc.display,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 64,
            fontWeight: FontWeight.w300,
          ),
        ),
      ),
    );
  }

  // ボタンの並び（4列）
  Widget _buildButtons() {
    // 各行のボタン定義
    const rows = [
      ['C', '±', '%', '÷'],
      ['7', '8', '9', '×'],
      ['4', '5', '6', '-'],
      ['1', '2', '3', '+'],
      ['0', '.', '='],
    ];

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          for (final row in rows)
            Expanded(
              child: Row(
                children: [
                  for (final label in row)
                    Expanded(
                      // 「0」だけ横長（2マスぶん）にする
                      flex: label == '0' ? 2 : 1,
                      child: _buildButton(label),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // ボタン1つ
  Widget _buildButton(String label) {
    final isOperator = ['÷', '×', '-', '+', '='].contains(label);
    final isFunction = ['C', '±', '%'].contains(label);

    final Color bg;
    if (isOperator) {
      bg = Colors.orange;
    } else if (isFunction) {
      bg = const Color(0xFF6B6B6B);
    } else {
      bg = const Color(0xFF3A3A3A);
    }

    return Padding(
      padding: const EdgeInsets.all(6),
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _onButton(label),
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
