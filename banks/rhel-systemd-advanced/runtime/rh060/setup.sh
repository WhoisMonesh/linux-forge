#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-map.socket
# Systemd unit: sock-map.socket (rh060)
[Unit]
Description=Socket map
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
