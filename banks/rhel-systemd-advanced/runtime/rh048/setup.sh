#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-hook.socket
# Systemd unit: sock-hook.socket (rh048)
[Unit]
Description=Socket hook
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
