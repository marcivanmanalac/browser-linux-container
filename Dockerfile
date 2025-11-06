FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install essential packages, Mono, and clean up in one layer
RUN apt-get update && apt-get install -y \
    xfce4 \
    xfce4-goodies \
    tigervnc-standalone-server \
    tigervnc-common \
    novnc \
    python3-websockify \
    python3-numpy \
    net-tools \
    supervisor \
    dbus-x11 \
    xfonts-base \
    xfonts-100dpi \
    xfonts-75dpi \
    iputils-ping \
    git \
    gitk \
    git-gui \
    mono-complete \
    mono-runtime \
    libmono-system-windows-forms4.0-cil \
    libmono-system-core4.0-cil \
    mono-devel \
    libmono-system-management4.0-cil \
    libmono-system-xml-linq4.0-cil \
    sudo \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

    # MissionPlanner Install
RUN wget https://firmware.ardupilot.org/Tools/MissionPlanner/MissionPlanner-latest.zip
#Unzip MissionPlanner
RUN unzip MissionPlanner-latest.zip -d /home/MissionPlanner/

# run with mono MissionPlanner.exe


# Create a dedicated, non-root user (e.g., 'ardupilot')
RUN useradd -ms /bin/bash ardupilot && \
    usermod -aG dialout ardupilot

# Add the ardupilot user to the sudoers file with NOPASSWD
# This allows the install-prereqs script to use 'sudo apt-get' without failing.
RUN echo 'ardupilot ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

USER ardupilot
WORKDIR /home/ardupilot

# Ardupilot Install - This RUN command will now execute successfully
RUN git clone https://github.com/ArduPilot/ardupilot.git && \
    cd ardupilot && \
    # Ensure the USER environment variable is set to the current non-root user
    USER=ardupilot Tools/environment_install/install-prereqs-ubuntu.sh -y && \
    . ~/.profile

USER root


# Gazebo Install
RUN apt update && \
    apt-get install -y curl lsb-release gnupg && \
    curl -sSL https://packages.osrfoundation.org/gazebo.gpg --output /usr/share/keyrings/pkgs-osrf-archive-keyring.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/pkgs-osrf-archive-keyring.gpg] \
    https://packages.osrfoundation.org/gazebo/ubuntu-stable \
    $(lsb_release -cs) main" > /etc/apt/sources.list.d/gazebo-stable.list && \
    apt-get update && \
    apt-get install -y gz-harmonic

# Create necessary directories
RUN mkdir -p /root/.vnc /var/log/supervisor

# Create supervisord configuration
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# Expose VNC and noVNC ports
EXPOSE 5901 6080

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]