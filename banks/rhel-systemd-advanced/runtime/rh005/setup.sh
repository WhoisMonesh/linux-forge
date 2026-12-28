#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-app.socket
# Systemd unit: sock-app.socket (rh005)
[Unit]
Description=Socket app
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
