#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-gql.socket
# Systemd unit: sock-gql.socket (rh044)
[Unit]
Description=Socket gql
[Socket]
ListenStream=19999
[Install]
WantedBy=sockets.target
EOF
