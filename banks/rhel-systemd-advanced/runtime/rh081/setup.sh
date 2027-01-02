#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cert.path
# Systemd unit: watch-cert.path (rh081)
[Unit]
Description=Watch cert
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
