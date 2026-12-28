#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-fw.socket
# Systemd unit: sock-fw.socket (rh041)
[Unit]
Description=Socket fw
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
