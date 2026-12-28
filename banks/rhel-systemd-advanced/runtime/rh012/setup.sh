#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-blob.socket
# Systemd unit: sock-blob.socket (rh012)
[Unit]
Description=Socket blob
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
