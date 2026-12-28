#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cdn.socket
# Systemd unit: sock-cdn.socket (rh018)
[Unit]
Description=Socket cdn
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
