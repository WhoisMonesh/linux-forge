#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-bill.socket
# Systemd unit: sock-bill.socket (rh011)
[Unit]
Description=Socket bill
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
