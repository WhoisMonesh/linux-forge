#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-geo.socket
# Systemd unit: sock-geo.socket (rh042)
[Unit]
Description=Socket geo
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
