#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-git.socket
# Systemd unit: sock-git.socket (rh043)
[Unit]
Description=Socket git
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
