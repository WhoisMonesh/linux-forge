#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cli.socket
# Systemd unit: sock-cli.socket (rh022)
[Unit]
Description=Socket cli
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
