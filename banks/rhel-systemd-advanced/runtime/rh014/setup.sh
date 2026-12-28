#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-bus.socket
# Systemd unit: sock-bus.socket (rh014)
[Unit]
Description=Socket bus
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
