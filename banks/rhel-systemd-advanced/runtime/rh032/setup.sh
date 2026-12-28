#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-etl.socket
# Systemd unit: sock-etl.socket (rh032)
[Unit]
Description=Socket etl
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
