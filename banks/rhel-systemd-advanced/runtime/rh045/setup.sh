#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-grpc.socket
# Systemd unit: sock-grpc.socket (rh045)
[Unit]
Description=Socket grpc
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
