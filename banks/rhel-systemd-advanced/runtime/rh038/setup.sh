#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-flag.socket
# Systemd unit: sock-flag.socket (rh038)
[Unit]
Description=Socket flag
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
