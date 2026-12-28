#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-crm.socket
# Systemd unit: sock-crm.socket (rh025)
[Unit]
Description=Socket crm
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
