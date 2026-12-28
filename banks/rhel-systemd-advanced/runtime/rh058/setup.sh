#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-log.socket
# Systemd unit: sock-log.socket (rh058)
[Unit]
Description=Socket log
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
