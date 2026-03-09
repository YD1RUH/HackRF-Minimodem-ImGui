#!/bin/bash
# Run HackRF-Minimodem-ImGui in Docker (Linux only)
# Usage: ./docker-run.sh

IMAGE="hackrf-minimodem-imgui"
PULSE_PATH="/run/user/$(id -u)/pulse"

# Check if Docker is running
if ! docker info &>/dev/null; then
    echo "Error: Docker is not running. Start Docker first."
    exit 1
fi

# Check if HackRF is connected
if ! lsusb | grep -q "1d50:6089"; then
    echo "Warning: HackRF not detected. Make sure it is plugged in."
fi

# Allow X11 connections from Docker
xhost +local:docker 2>/dev/null

# Build if image doesn't exist
if ! docker image inspect "$IMAGE" &>/dev/null; then
    echo "Building Docker image..."
    docker build -t "$IMAGE" .
fi

docker run --rm -it \
    --privileged \
    --net=host \
    --device=/dev/bus/usb \
    -v /dev/bus/usb:/dev/bus/usb \
    -e DISPLAY="$DISPLAY" \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    -v "$PULSE_PATH":/run/user/1000/pulse \
    -e PULSE_SERVER="unix:/run/user/1000/pulse/native" \
    "$IMAGE"