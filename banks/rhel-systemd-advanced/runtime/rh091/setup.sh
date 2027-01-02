#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-dns.path
# Systemd unit: watch-dns.path (rh091)
[Unit]
Description=Watch dns
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
