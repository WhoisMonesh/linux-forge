#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cron.socket
# Systemd unit: sock-cron.socket (rh026)
[Unit]
Description=Socket cron
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
