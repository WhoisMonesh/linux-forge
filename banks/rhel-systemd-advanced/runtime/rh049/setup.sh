#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-hr.socket
# Systemd unit: sock-hr.socket (rh049)
[Unit]
Description=Socket hr
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
