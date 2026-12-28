#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-exp.socket
# Systemd unit: sock-exp.socket (rh034)
[Unit]
Description=Socket exp
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
