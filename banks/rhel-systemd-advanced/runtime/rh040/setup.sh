#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-form.socket
# Systemd unit: sock-form.socket (rh040)
[Unit]
Description=Socket form
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
