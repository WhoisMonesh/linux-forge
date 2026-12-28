#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-ing.socket
# Systemd unit: sock-ing.socket (rh053)
[Unit]
Description=Socket ing
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
