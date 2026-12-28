#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-flow.socket
# Systemd unit: sock-flow.socket (rh039)
[Unit]
Description=Socket flow
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
