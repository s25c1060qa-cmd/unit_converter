# unit_converter


入力された特定の単位と数字を変換して出力するパッケージ。
## 動作環境
- OS: Ubuntu 24.04.1 LTS
- ライブラリ: 標準ライブラリの `rclpy`、`Node`、`Float64` を使用
- ソフトウェア: Python
## セットアップ方法
1. リポジトリのクローン
```bash
$ cd ~/ros2_ws/src/
$ git clone https://github.com/s25c1060qa-cmd/unit_converter.git
```
2. 実行権限の付与
```bash
$ cd robosys2026/
$ chmod +x timediff
```
## 使い方
標準入力で日本の時刻（0〜24の数値）を渡し、引数に国名または経度（-180〜180）を指定する。
以下に例を挙げる。
### 例1
```bash
$ echo 15 | ./timediff 75
```
### 例2
```bash
$ echo 15 | ./timediff 韓国
```
## テスト結果
<img width="771" height="105" alt="image" src="https://github.com/user-attachments/assets/85eef7d4-c8ad-4fcb-92ab-0b99b1fbd905" />

## ライセンス
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Kota Takeguchi
