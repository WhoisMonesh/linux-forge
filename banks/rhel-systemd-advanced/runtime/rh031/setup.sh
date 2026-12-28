#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-edge.socket
# Systemd unit: sock-edge.socket (rh031)
[Unit]
Description=Socket edge
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
