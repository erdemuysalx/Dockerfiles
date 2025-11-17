#!/bin/bash
set -e

# Install VNC components
apt-get update && apt-get install -y x11vnc xvfb openbox mesa-utils

# Start virtual display
export DISPLAY=:1
Xvfb :1 -screen 0 1280x1024x24 &
sleep 3

# Start window manager
openbox &
sleep 2

# Start VNC server
x11vnc -display :1 -nopw -listen 0.0.0.0 -xkb -rfbport 5900 -forever -shared &
sleep 5

# Set up environment
export LIBGL_ALWAYS_SOFTWARE=1
export PX4_SIM_HOST_ADDR=0.0.0.0

echo 'VNC server running on port 5900'
echo 'Connect with VNC viewer to localhost:5900'
echo 'MAVLink available on UDP port 14550'

# Build and run PX4
make clean
make px4_sitl_default