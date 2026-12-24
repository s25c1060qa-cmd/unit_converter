# SPDX-License-Identifier: BSD-3-Clause
# Copyright (c) 2026 Kota Takeguchi

import rclpy
from rclpy.node import Node
from std_msgs.msg import Float64


class SpeedConverter(Node):
    def __init__(self) -> None:
        super().__init__('speed_converter')
        self.subscription = self.create_subscription(
            Float64,
            'speed_kmh',
            self.callback,
            10,
        )
        self.publisher = self.create_publisher(Float64, 'speed_mps', 10)

    def callback(self, msg: Float64) -> None:
        out = Float64()
        out.data = float(msg.data) / 3.6
        self.publisher.publish(out)
        self.get_logger().info(f'km/h: {msg.data:.2f} -> m/s: {out.data:.2f}')


def main(args=None) -> None:
    rclpy.init(args=args)
    node = SpeedConverter()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.shutdown()
