#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-calc.socket
# Systemd unit: sock-calc.socket (rh016)
[Unit]
Description=Socket calc
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
