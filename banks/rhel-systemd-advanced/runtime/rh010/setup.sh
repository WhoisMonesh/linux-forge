#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-batch.socket
# Systemd unit: sock-batch.socket (rh010)
[Unit]
Description=Socket batch
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
