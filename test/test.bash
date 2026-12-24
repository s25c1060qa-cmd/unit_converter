#!/bin/bash
# SPDX-License-Identifier: BSD-3-Clause
# Copyright (c) 2026 Kota Takeguchi
set -euo pipefail

dir="${1:-$HOME}"
ws="$dir/ros2_ws"
cd "$ws"

set +u
source /opt/ros/jazzy/setup.bash
set -u

colcon build --packages-select unit_converter

set +u
source "$ws/install/setup.bash"
set -u

ros2 run unit_converter speed_converter > /tmp/unit_converter.log 2>&1 &
NODE_PID=$!
trap 'kill $NODE_PID 2>/dev/null || true; wait $NODE_PID 2>/dev/null || true' EXIT

sleep 2
ros2 topic pub --once /speed_kmh std_msgs/msg/Float64 "{data: 36.0}"
timeout 5 ros2 topic echo --once /speed_mps > /tmp/speed_mps.log

cat /tmp/unit_converter.log
cat /tmp/speed_mps.log
grep -q "10.0" /tmp/speed_mps.log
