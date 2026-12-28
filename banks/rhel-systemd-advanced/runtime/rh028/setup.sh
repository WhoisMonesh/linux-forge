#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-db.socket
# Systemd unit: sock-db.socket (rh028)
[Unit]
Description=Socket db
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
