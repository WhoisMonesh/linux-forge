#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-mesh.socket
# Systemd unit: sock-mesh.socket (rh061)
[Unit]
Description=Socket mesh
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
