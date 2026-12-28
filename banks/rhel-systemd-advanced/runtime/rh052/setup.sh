#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-img.socket
# Systemd unit: sock-img.socket (rh052)
[Unit]
Description=Socket img
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
