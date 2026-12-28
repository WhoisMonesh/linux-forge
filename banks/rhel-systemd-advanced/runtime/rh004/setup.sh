#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-api.socket
# Systemd unit: sock-api.socket (rh004)
[Unit]
Description=Socket api
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
