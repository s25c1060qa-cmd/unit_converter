# SPDX-License-Identifier: BSD-3-Clause
# Copyright (c) 2026 Kota Takeguchi

import math
import rclpy
from rclpy.node import Node
from std_msgs.msg import Float64


class AngleConverter(Node):
    def __init__(self) -> None:
        super().__init__('angle_converter')
        self.subscription = self.create_subscription(
            Float64, 'angle_deg', self.callback, 10
        )
        self.publisher = self.create_publisher(Float64, 'angle_rad', 10)

    def callback(self, msg: Float64) -> None:
        out = Float64()
        out.data = math.radians(float(msg.data))
        self.publisher.publish(out)


def main(args=None) -> None:
    rclpy.init(args=args)
    node = AngleConverter()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.shutdown()
