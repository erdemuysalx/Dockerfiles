#!/bin/bash
set -e

# Set up environment
export LIBGL_ALWAYS_SOFTWARE=1
export PX4_SIM_HOST_ADDR=0.0.0.0

echo 'X11 forwarding enabled'
echo 'MAVLink available on UDP port 14550'

# Build and run PX4
make clean
make px4_sitl gz_x500