# unit_converter

![test](https://github.com/s25c1060qa-cmd/unit_converter/actions/workflows/test.yml/badge.svg)

入力された単位と数値を変換してトピックへ配信する ROS 2 パッケージです。

## 動作環境

- OS: Ubuntu 24.04.1 LTS
- ROS 2: Jazzy Jalisco
- ソフトウェア: Python 3, `rclpy`, `std_msgs`

## ノードと通信仕様

| ノード名 | 機能 | 購読トピック (型) | 配信トピック (型) |
| :--- | :--- | :--- | :--- |
| `speed_converter` | km/h を m/s へ変換 (`÷ 3.6`) | `/speed_kmh` (`std_msgs/msg/Float64`) | `/speed_mps` (`std_msgs/msg/Float64`) |
| `angle_converter` | deg を rad へ変換 (`× π / 180`) | `/angle_deg` (`std_msgs/msg/Float64`) | `/angle_rad` (`std_msgs/msg/Float64`) |

## セットアップ方法

1. リポジトリのクローン

```bash
$ cd ~/ros2_ws/src/
$ git clone [https://github.com/s25c1060qa-cmd/unit_converter.git](https://github.com/s25c1060qa-cmd/unit_converter.git)
```

2. ビルドと実行権限の付与

```bash
$ source /opt/ros/jazzy/setup.bash
$ cd ~/ros2_ws
$ colcon build --packages-select unit_converter
$ chmod +x ~/ros2_ws/src/unit_converter/test/test.bash
```

## 使い方

### 1. 速度の変換（km/h → m/s）

ターミナル1（ノード起動）:
```bash
$ source /opt/ros/jazzy/setup.bash
$ source ~/ros2_ws/install/setup.bash
$ ros2 run unit_converter speed_converter
```

ターミナル2（結果受信）:
```bash
$ source /opt/ros/jazzy/setup.bash
$ source ~/ros2_ws/install/setup.bash
$ ros2 topic echo /speed_mps
```

ターミナル3（入力送信）:
```bash
$ source /opt/ros/jazzy/setup.bash
$ source ~/ros2_ws/install/setup.bash
$ ros2 topic pub --once /speed_kmh std_msgs/msg/Float64 "{data: 36.0}"
```

### 2. 角度の変換（deg → rad）

ターミナル1（ノード起動）:
```bash
$ source /opt/ros/jazzy/setup.bash
$ source ~/ros2_ws/install/setup.bash
$ ros2 run unit_converter angle_converter
```

ターミナル2（結果受信）:
```bash
$ source /opt/ros/jazzy/setup.bash
$ source ~/ros2_ws/install/setup.bash
$ ros2 topic echo /angle_rad
```

ターミナル3（入力送信）:
```bash
$ source /opt/ros/jazzy/setup.bash
$ source ~/ros2_ws/install/setup.bash
$ ros2 topic pub -r 1 /angle_deg std_msgs/msg/Float64 "{data: 180.0}"
```

## 実行結果

### 例 1: 速度変換 (36.0 km/h → 10.0 m/s)
```bash
$ ros2 topic pub --once /speed_kmh std_msgs/msg/Float64 "{data: 36.0}"
data: 10.0
---
```

### 例 2: 角度変換 (180.0 deg → 約 3.14159 rad)
```bash
$ ros2 topic pub --once /angle_deg std_msgs/msg/Float64 "{data: 180.0}"
data: 3.141592653589793
---
```

## テスト結果

ローカルおよび GitHub Actions (ROS 2 Jazzy コンテナ) 上で `test/test.bash` を実行し、ビルドとトピック変換の検証に成功しています。

```bash
$ bash ~/ros2_ws/src/unit_converter/test/test.bash
$ echo $?
0
```

## ライセンス

- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 Kota Takeguchi
