#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-idx.socket
# Systemd unit: sock-idx.socket (rh051)
[Unit]
Description=Socket idx
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
