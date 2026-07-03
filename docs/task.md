## 完了

* Flutter（Web）プロジェクトの初期化（パッケージ名 `calculator`）
* 計算ロジック（四則演算・連続計算・小数・符号反転・%・0除算エラー：純粋ロジック）
* 画面（表示パネル・ボタン・キーボード対応）
* `flutter analyze` クリア / テスト合格（widget＋ロジック）/ Webビルド成功

## 作業中

* 動作確認・調整（使い勝手）

## 未着手

### Phase 4: ブラッシュアップ
* [ ] 計算履歴の表示
* [ ] 桁区切り（カンマ）表示
* [ ] メモリー機能（M+ / M- / MR）
* [ ] 効果音・Web版の最適化

## メモ
* 起動: `run.bat` をダブルクリック（または `flutter run -d chrome`）
* キーボード: 数字／`+ - * /`／`Enter`(=)／`Backspace`(1字消す)／`Esc`(クリア)
* 主要コード:
  * `lib/main.dart` … 入口・テーマ
  * `lib/calc/calculator_logic.dart` … 計算ロジック（純粋ロジック）
  * `lib/calc/calculator_screen.dart` … 画面（表示・ボタン・キーボード）
* テスト:
  * `test/widget_test.dart` … ボタン操作で計算
  * `test/calculator_logic_test.dart` … 計算ロジック
