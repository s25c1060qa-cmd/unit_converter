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

PIDS=()
cleanup() {
  for pid in "${PIDS[@]:-}"; do
    kill "$pid" 2>/dev/null || true
    wait "$pid" 2>/dev/null || true
  done
}
trap cleanup EXIT

# 1. speed_converter
ros2 run unit_converter speed_converter > /tmp/speed_converter.log 2>&1 &
PIDS+=("$!")
ros2 topic pub -r 1 /speed_kmh std_msgs/msg/Float64 "{data: 36.0}" > /tmp/speed_pub.log 2>&1 &
PIDS+=("$!")

sleep 2
timeout 15 ros2 topic echo --once /speed_mps > /tmp/speed_mps.log
cat /tmp/speed_converter.log
cat /tmp/speed_mps.log
grep -q "10.0" /tmp/speed_mps.log

# 2. angle_converter
ros2 run unit_converter angle_converter > /tmp/angle_converter.log 2>&1 &
PIDS+=("$!")
ros2 topic pub -r 1 /angle_deg std_msgs/msg/Float64 "{data: 180.0}" > /tmp/angle_pub.log 2>&1 &
PIDS+=("$!")

for _ in $(seq 1 15); do
  if ros2 topic list 2>/dev/null | grep -q "/angle_rad"; then
    break
  fi
  sleep 1
done

timeout 15 ros2 topic echo --once /angle_rad > /tmp/angle_rad.log || {
  echo "--- topics ---"
  ros2 topic list || true
  echo "--- angle_converter.log ---"
  cat /tmp/angle_converter.log || true
  echo "--- angle_pub.log ---"
  cat /tmp/angle_pub.log || true
  exit 1
}
cat /tmp/angle_rad.log
grep -q "3.14159" /tmp/angle_rad.log
