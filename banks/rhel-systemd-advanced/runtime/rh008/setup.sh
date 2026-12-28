#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-auto.socket
# Systemd unit: sock-auto.socket (rh008)
[Unit]
Description=Socket auto
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
