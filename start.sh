#!/bin/bash
mkdir -p /var/run/dbus
dbus-daemon --system --fork

# تشغيل VNC Server
vncserver :1 -geometry 1366x768 -depth 24

# تشغيل XFCE Desktop
startxfce4 &

# تشغيل noVNC على المنفذ 8080
websockify --web=/usr/share/novnc/ 8080 localhost:5901
