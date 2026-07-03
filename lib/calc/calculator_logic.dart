// =============================================================
// calculator_logic.dart
// 電卓の「計算の中身」だけを集めたファイル（純粋ロジック）。
// 画面には触れないので、自動テストもしやすくなっています。
//
// 使い方の流れ（例: 1 + 2 =）：
//   inputDigit('1') → setOperator('+') → inputDigit('2') → equals()
//   その時々の表示は display で取り出せます。
// =============================================================

class Calculator {
  String _display = '0'; // いま表示している文字
  double? _stored; // 演算子の左側に保持している値
  String? _op; // 保留中の演算子（+ - × ÷）
  bool _resetOnNextInput = false; // 次の入力で表示をリセットするか

  // 画面に出す文字
  String get display => _display;

  // 表示中の値を数値にする（エラー表示などは0扱い）
  double _currentValue() => double.tryParse(_display) ?? 0;

  // 数字を入力
  void inputDigit(String d) {
    if (_resetOnNextInput || _display == 'エラー') {
      _display = d;
      _resetOnNextInput = false;
    } else if (_display == '0') {
      _display = d; // 先頭の0は置き換える
    } else {
      _display += d;
    }
  }

  // 小数点を入力（すでに点があるときは無視）
  void inputDot() {
    if (_resetOnNextInput || _display == 'エラー') {
      _display = '0.';
      _resetOnNextInput = false;
      return;
    }
    if (!_display.contains('.')) {
      _display += '.';
    }
  }

  // 演算子を押す（連続計算に対応：保留中の計算を先に済ませる）
  void setOperator(String op) {
    final current = _currentValue();
    if (_op != null && !_resetOnNextInput) {
      _stored = _apply(_stored ?? 0, _op!, current);
      _display = _format(_stored!);
    } else {
      _stored = current;
    }
    _op = op;
    _resetOnNextInput = true;
  }

  // = を押す
  void equals() {
    if (_op == null || _stored == null) return;
    final current = _currentValue();
    final result = _apply(_stored!, _op!, current);
    _display = _format(result);
    _stored = null;
    _op = null;
    _resetOnNextInput = true;
  }

  // すべてクリア
  void clear() {
    _display = '0';
    _stored = null;
    _op = null;
    _resetOnNextInput = false;
  }

  // 1文字消す（バックスペース）
  void backspace() {
    if (_resetOnNextInput || _display == 'エラー') return;
    if (_display.length <= 1 || (_display.length == 2 && _display.startsWith('-'))) {
      _display = '0';
    } else {
      _display = _display.substring(0, _display.length - 1);
    }
  }

  // 符号反転（±）
  void toggleSign() {
    if (_display == '0' || _display == 'エラー') return;
    if (_display.startsWith('-')) {
      _display = _display.substring(1);
    } else {
      _display = '-$_display';
    }
  }

  // パーセント（÷100）
  void percent() {
    if (_display == 'エラー') return;
    _display = _format(_currentValue() / 100);
  }

  // 実際の四則演算
  double _apply(double a, String op, double b) {
    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '×':
        return a * b;
      case '÷':
        return b == 0 ? double.nan : a / b; // 0除算はエラー扱い
      default:
        return b;
    }
  }

  // 数値を表示用の文字に整える
  String _format(double v) {
    if (!v.isFinite) return 'エラー'; // NaN/∞（0除算など）
    // 整数ならそのまま整数表示
    if (v == v.roundToDouble() && v.abs() < 1e15) {
      return v.toInt().toString();
    }
    // 小数は10桁までにして、末尾の余分な0を消す
    var s = v.toStringAsFixed(10);
    s = s.replaceFirst(RegExp(r'0+$'), '');
    s = s.replaceFirst(RegExp(r'\.$'), '');
    return s;
  }
}
