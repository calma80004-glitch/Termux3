FROM kalilinux/kali-rolling

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    xfce4 \
    xfce4-goodies \
    novnc \
    websockify \
    x11vnc \
    tigervnc-standalone-server \
    supervisor \
    dbus-x11 \
    sudo \
    curl \
    wget \
    nano \
    net-tools \
    kali-linux-light \
    && apt clean

RUN mkdir -p /root/.vnc && x11vnc -storepasswd "1234" /root/.vnc/pass