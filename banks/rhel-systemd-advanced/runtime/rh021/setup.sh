#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-ci.socket
# Systemd unit: sock-ci.socket (rh021)
[Unit]
Description=Socket ci
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
