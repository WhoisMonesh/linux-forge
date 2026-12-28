#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-cart.socket
# Systemd unit: sock-cart.socket (rh017)
[Unit]
Description=Socket cart
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
