#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-data.socket
# Systemd unit: sock-data.socket (rh027)
[Unit]
Description=Socket data
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
