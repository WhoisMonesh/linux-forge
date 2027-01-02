#!/usr/bin/env bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-hr.path
# Systemd unit: watch-hr.path (rh111)
[Unit]
Description=Watch hr
[Path]
restart_policy_never
[Install]
WantedBy=multi-user.target
EOF
