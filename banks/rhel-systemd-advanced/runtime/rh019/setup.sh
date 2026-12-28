#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cert.socket
# Systemd unit: sock-cert.socket (rh019)
[Unit]
Description=Socket cert
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
