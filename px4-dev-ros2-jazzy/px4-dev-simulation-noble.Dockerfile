#
# PX4 Gazebo Harmonic development environment in Ubuntu 24.04 Noble
#

FROM erdemuysalx/px4-dev-base-noble:latest
LABEL maintainer="R. Erdem Uysal <ramazan.uysal@unibe.ch>"

RUN wget https://packages.osrfoundation.org/gazebo.gpg -O /usr/share/keyrings/pkgs-osrf-archive-keyring.gpg \
	&& echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/pkgs-osrf-archive-keyring.gpg] http://packages.osrfoundation.org/gazebo/ubuntu-stable $(lsb_release -cs) main" | tee /etc/apt/sources.list.d/gazebo-stable.list > /dev/null \
	&& apt-get update \
	&& DEBIAN_FRONTEND=noninteractive apt-get -y --quiet --no-install-recommends install \
		ant \
		binutils \
		bc \
		dirmngr \
		gz-harmonic \
		libgz-sim8-dev \
		rapidjson-dev \
		libzmq3-dev \
		cppzmq-dev \
		gstreamer1.0-plugins-bad \
		gstreamer1.0-plugins-base \
		gstreamer1.0-plugins-good \
		gstreamer1.0-plugins-ugly \
		libeigen3-dev \
		libgstreamer-plugins-base1.0-dev \
		libimage-exiftool-perl \
		libopencv-dev \
		libxml2-utils \
		mesa-utils \
		protobuf-compiler \
		x-window-system \
	&& apt-get -y autoremove \
	&& apt-get clean autoclean \
	&& rm -rf /var/lib/apt/lists/{apt,dpkg,cache,log} /tmp/* /var/tmp/*

# Some QT-Apps/Gazebo don't show controls without this
ENV QT_X11_NO_MITSHM=1

# Use UTF8 encoding in java tools
ENV JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF8

# Set Gazebo version for PX4 build system
ENV GZ_VERSION=harmonic

# Install JSBSim
RUN wget https://github.com/JSBSim-Team/jsbsim/releases/download/v1.2.3/JSBSim-devel_1.2.3-1561.noble.amd64.deb \
    && dpkg -i JSBSim-devel_1.2.3-1561.noble.amd64.deb \
    && rm JSBSim-devel_1.2.3-1561.noble.amd64.deb
