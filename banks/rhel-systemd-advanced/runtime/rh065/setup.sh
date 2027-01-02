#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-alert.path
# Systemd unit: watch-alert.path (rh065)
[Unit]
Description=Watch alert
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
