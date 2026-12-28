#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-fin.socket
# Systemd unit: sock-fin.socket (rh037)
[Unit]
Description=Socket fin
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
