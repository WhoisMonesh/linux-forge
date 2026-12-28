#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-core.socket
# Systemd unit: sock-core.socket (rh024)
[Unit]
Description=Socket core
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
