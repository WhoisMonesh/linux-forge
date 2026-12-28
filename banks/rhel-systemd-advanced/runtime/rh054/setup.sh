#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-inv.socket
# Systemd unit: sock-inv.socket (rh054)
[Unit]
Description=Socket inv
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
