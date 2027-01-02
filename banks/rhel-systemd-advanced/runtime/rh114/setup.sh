#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-img.path
# Systemd unit: watch-img.path (rh114)
[Unit]
Description=Watch img
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
