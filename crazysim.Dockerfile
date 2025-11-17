FROM erdemuysalx/ros2-gazebo-garden

# Set environment variables to avoid interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

# Update and install system dependencies
RUN apt-get update && \
    apt-get install -y \
    cmake \
    build-essential \
    python3-pip \
    python-is-python3 \
    git \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /workspace

# Install Python dependencies
RUN pip install Jinja2

# Clone CrazySim repository recursively
RUN git clone https://github.com/gtfactslab/CrazySim.git --recursive

# Install crazyflie-lib-python
WORKDIR /workspace/CrazySim/crazyflie-lib-python
RUN pip install -e .

# Clone crazyflie-clients-python
WORKDIR /workspace/CrazySim
RUN git clone https://github.com/llanesc/crazyflie-clients-python

# Checkout sitl-release branch and install
WORKDIR /workspace/CrazySim/crazyflie-clients-python
RUN git checkout sitl-release && \
    pip install -e .

# # Build crazyflie-firmware
# WORKDIR /workspace/CrazySim/crazyflie-firmware
# RUN mkdir -p sitl_make/build

# WORKDIR /workspace/CrazySim/crazyflie-firmware/sitl_make/build
# RUN cmake .. && \
#     make all

# Set final working directory
WORKDIR /workspace/CrazySim

# Default command
CMD ["/bin/bash"]