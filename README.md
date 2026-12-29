# IME Center Indicator

Windowsの新しいMicrosoft IMEで入力モードを切り替えたとき、画面中央に「あ」「A」「カ」などを短時間表示するAutoHotkeyスクリプトです。

## 必要なもの

- Windows 10 / 11
- [AutoHotkey v2](https://www.autohotkey.com/)

## 使い方

1. [AutoHotkey](https://www.autohotkey.com/) **v2** をインストールします。
2. `ime_center.ahk` をダブルクリックします。
3. IMEを切り替えると、メインモニターの中央にモードが表示されます。

終了するには、通知領域のAutoHotkeyアイコンを右クリックして「Exit」を選びます。

自動起動するには、`Win + R` で `shell:startup` を開き、スクリプトのショートカットを置きます。

## カスタマイズ

カスタマイズは ime_center.ahk 内の下記の関数に設定されている値を変更します。

| 項目 | 変更する箇所 |
| --- | --- |
| 背景色 | `box.BackColor` |
| 文字の大きさ・色 | `box.SetFont` |
| 透明度 | `WinSetTransparent` |
| 表示時間 | `SetTimer(HideBox, -700)` |

## セキュリティ

- キー入力や入力した文字は取得せず、IMEの状態のみを参照します。
- クリップボードの参照、通信、ファイルの書き込み、レジストリの変更は行いません。
- 通常の権限で実行してください。管理者として実行すると、メッセージを表示して終了します。
- AutoHotkeyは公式サイトから入手し、実行前にスクリプトの内容を確認してください。

## 制限事項

- 一部のアプリでは状態を取得できない可能性があります。
- 管理者権限のアプリでは表示できない場合があります。安全のため、このスクリプトは管理者として実行できません。

## ライセンス

MIT License
