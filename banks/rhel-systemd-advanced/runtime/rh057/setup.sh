#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-kiosk.socket
# Systemd unit: sock-kiosk.socket (rh057)
[Unit]
Description=Socket kiosk
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
