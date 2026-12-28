#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-job.socket
# Systemd unit: sock-job.socket (rh055)
[Unit]
Description=Socket job
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
