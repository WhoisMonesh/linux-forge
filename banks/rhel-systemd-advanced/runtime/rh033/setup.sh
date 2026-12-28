#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-evt.socket
# Systemd unit: sock-evt.socket (rh033)
[Unit]
Description=Socket evt
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
