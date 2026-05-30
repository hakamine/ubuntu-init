FROM docker.io/library/ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Install systemd and clean up immediate noise
RUN apt-get update && apt-get install -y \
    systemd \
    systemd-sysv \
    sudo \
    bash \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Prevent systemd from trying to manage things it shouldn't inside a container
RUN cd /lib/systemd/system/sysinit.target.wants/ && \
    for i in *; do [ $i = systemd-tmpfiles-setup.service ] || rm -f $i; done; \
    rm -f /lib/systemd/system/multi-user.target.wants/*;\
    rm -f /etc/systemd/system/*.wants/*;\
    rm -f /lib/systemd/system/local-fs.target.wants/*; \
    rm -f /lib/systemd/system/sockets.target.wants/*udev*; \
    rm -f /lib/systemd/system/sockets.target.wants/*initctl*; \
    rm -f /lib/systemd/system/basic.target.wants/*;\
    rm -f /lib/systemd/system/anaconda.target.wants/*;

# Set systemd as the default entrypoint
CMD ["/lib/systemd/systemd"]
