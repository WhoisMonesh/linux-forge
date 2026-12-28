#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-gw.socket
# Systemd unit: sock-gw.socket (rh046)
[Unit]
Description=Socket gw
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
