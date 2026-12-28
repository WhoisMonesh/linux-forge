#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-fed.socket
# Systemd unit: sock-fed.socket (rh035)
[Unit]
Description=Socket fed
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
