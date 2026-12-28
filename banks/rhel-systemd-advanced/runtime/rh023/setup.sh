#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cms.socket
# Systemd unit: sock-cms.socket (rh023)
[Unit]
Description=Socket cms
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
