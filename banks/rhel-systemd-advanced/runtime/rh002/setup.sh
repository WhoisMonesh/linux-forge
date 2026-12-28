#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-adm.socket
# Systemd unit: sock-adm.socket (rh002)
[Unit]
Description=Socket adm
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
