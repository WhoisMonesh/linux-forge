#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-boot.socket
# Systemd unit: sock-boot.socket (rh013)
[Unit]
Description=Socket boot
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
