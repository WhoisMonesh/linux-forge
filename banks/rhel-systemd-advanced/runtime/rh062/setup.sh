#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-meta.socket
# Systemd unit: sock-meta.socket (rh062)
[Unit]
Description=Socket meta
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
