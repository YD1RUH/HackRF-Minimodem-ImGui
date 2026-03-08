#!/bin/bash
# Run HackRF-Minimodem-ImGui in Docker (Linux only)
# Usage: ./docker-run.sh

IMAGE="hackrf-minimodem-imgui"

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
    -e DISPLAY="$DISPLAY" \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    -v /run/user/$(id -u)/pulse:/run/user/1000/pulse \
    -e PULSE_SERVER="unix:/run/user/1000/pulse/native" \
    "$IMAGE"
