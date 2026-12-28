#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-file.socket
# Systemd unit: sock-file.socket (rh036)
[Unit]
Description=Socket file
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
