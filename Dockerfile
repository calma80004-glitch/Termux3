FROM kalilinux/kali-rolling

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
    kali-desktop-xfce \
    && apt clean

COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 8080

CMD ["/usr/bin/supervisord"]
