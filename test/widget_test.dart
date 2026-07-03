// ボタンを押して計算できることを確認する簡単なテストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:calculator/main.dart';

void main() {
  testWidgets('5 × 3 = 15 がボタンで計算できる', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    await tester.tap(find.text('5'));
    await tester.tap(find.text('×'));
    await tester.tap(find.text('3'));
    await tester.tap(find.text('='));
    await tester.pump();

    // 「15」はボタンに無いので、表示パネルだけが一致する
    expect(find.text('15'), findsOneWidget);
  });
}
