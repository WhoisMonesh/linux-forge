#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-ha.socket
# Systemd unit: sock-ha.socket (rh047)
[Unit]
Description=Socket ha
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
