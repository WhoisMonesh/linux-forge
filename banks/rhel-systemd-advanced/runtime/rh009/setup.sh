#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-bak.socket
# Systemd unit: sock-bak.socket (rh009)
[Unit]
Description=Socket bak
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
