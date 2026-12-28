#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-acct.socket
# Systemd unit: sock-acct.socket (rh001)
[Unit]
Description=Socket acct
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
