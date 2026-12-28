#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-chat.socket
# Systemd unit: sock-chat.socket (rh020)
[Unit]
Description=Socket chat
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
