#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-auth.socket
# Systemd unit: sock-auth.socket (rh007)
[Unit]
Description=Socket auth
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
