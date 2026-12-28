#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-alert.socket
# Systemd unit: sock-alert.socket (rh003)
[Unit]
Description=Socket alert
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
