#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-arch.socket
# Systemd unit: sock-arch.socket (rh006)
[Unit]
Description=Socket arch
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
