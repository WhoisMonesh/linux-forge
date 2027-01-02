#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-flag.path
# Systemd unit: watch-flag.path (rh100)
[Unit]
Description=Watch flag
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
