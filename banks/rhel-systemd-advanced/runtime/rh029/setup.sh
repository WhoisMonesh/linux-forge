#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-dns.socket
# Systemd unit: sock-dns.socket (rh029)
[Unit]
Description=Socket dns
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
