#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cache.socket
# Systemd unit: sock-cache.socket (rh015)
[Unit]
Description=Socket cache
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
