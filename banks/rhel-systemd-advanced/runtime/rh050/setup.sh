#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-iam.socket
# Systemd unit: sock-iam.socket (rh050)
[Unit]
Description=Socket iam
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
