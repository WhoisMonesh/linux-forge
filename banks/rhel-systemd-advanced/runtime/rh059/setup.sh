#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-mail.socket
# Systemd unit: sock-mail.socket (rh059)
[Unit]
Description=Socket mail
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
