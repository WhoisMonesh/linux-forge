#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-docs.socket
# Systemd unit: sock-docs.socket (rh030)
[Unit]
Description=Socket docs
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
