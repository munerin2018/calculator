// 計算ロジック（Calculator）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:calculator/calc/calculator_logic.dart';

void main() {
  // 文字列の式を順に入力するヘルパー（数字と . と演算子のみ）
  void typeDigits(Calculator c, String s) {
    for (final ch in s.split('')) {
      if (ch == '.') {
        c.inputDot();
      } else {
        c.inputDigit(ch);
      }
    }
  }

  group('基本の四則演算', () {
    test('1 + 2 = 3', () {
      final c = Calculator();
      typeDigits(c, '1');
      c.setOperator('+');
      typeDigits(c, '2');
      c.equals();
      expect(c.display, '3');
    });

    test('5 × 3 = 15', () {
      final c = Calculator();
      typeDigits(c, '5');
      c.setOperator('×');
      typeDigits(c, '3');
      c.equals();
      expect(c.display, '15');
    });

    test('7 - 10 = -3', () {
      final c = Calculator();
      typeDigits(c, '7');
      c.setOperator('-');
      typeDigits(c, '10');
      c.equals();
      expect(c.display, '-3');
    });
  });

  group('連続計算', () {
    test('1 + 2 + 3 = 6（=を押さず演算子を続ける）', () {
      final c = Calculator();
      typeDigits(c, '1');
      c.setOperator('+');
      typeDigits(c, '2');
      c.setOperator('+'); // ここで 1+2=3 が計算される
      typeDigits(c, '3');
      c.equals();
      expect(c.display, '6');
    });
  });

  group('小数・特殊', () {
    test('0.1 + 0.2 = 0.3（誤差を丸める）', () {
      final c = Calculator();
      typeDigits(c, '0.1');
      c.setOperator('+');
      typeDigits(c, '0.2');
      c.equals();
      expect(c.display, '0.3');
    });

    test('0除算はエラー', () {
      final c = Calculator();
      typeDigits(c, '5');
      c.setOperator('÷');
      typeDigits(c, '0');
      c.equals();
      expect(c.display, 'エラー');
    });

    test('符号反転', () {
      final c = Calculator();
      typeDigits(c, '8');
      c.toggleSign();
      expect(c.display, '-8');
      c.toggleSign();
      expect(c.display, '8');
    });

    test('パーセント', () {
      final c = Calculator();
      typeDigits(c, '50');
      c.percent();
      expect(c.display, '0.5');
    });

    test('クリアで0に戻る', () {
      final c = Calculator();
      typeDigits(c, '123');
      c.clear();
      expect(c.display, '0');
    });
  });
}
