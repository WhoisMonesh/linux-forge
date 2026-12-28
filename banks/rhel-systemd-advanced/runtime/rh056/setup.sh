#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-key.socket
# Systemd unit: sock-key.socket (rh056)
[Unit]
Description=Socket key
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
